"""Reference signature-input encoder and Ed25519 vectors (Python cryptography).

Run with --write to regenerate signing-v2.json, or without arguments to check it.
This is a test/reference implementation, not an authorization verifier.
Copyright Gerbil contributors.
"""
import base64
import json
from pathlib import Path
import struct
import sys

from cryptography.hazmat.primitives.asymmetric.ed25519 import Ed25519PrivateKey
from cryptography.hazmat.primitives.serialization import Encoding, PublicFormat


def text(value):
    data = value.encode("utf-8")
    return struct.pack(">I", len(data)) + data


def optional_bytes(value):
    data = b"" if value is None else bytes.fromhex(value)
    return struct.pack(">I", len(data)) + data


def signing_bytes(token):
    result = bytearray(b"ucan/v2")
    leaf = True
    seen = set()
    while token is not None:
        if id(token) in seen:
            raise ValueError("cyclic chain")
        seen.add(id(token))
        result += bytes([token["type"]])
        for field in ("issuer", "audience", "subject", "protocol"):
            result += text(token[field])
        group = token["group"]
        if group == "":
            raise ValueError("group must be nonempty or absent")
        result += text("" if group is None else group)
        result += struct.pack(">I", len(token["args"]))
        for arg in token["args"]:
            result += text(arg)
        result += struct.pack(">Q", token["expire"])
        result += optional_bytes(token["nonce"])
        result += optional_bytes(None if leaf else token["signature"])
        token = token["chain"]
        result += b"\x00" if token is None else b"\x01"
        leaf = False
    return bytes(result)


def did(key):
    raw = key.public_key().public_bytes(Encoding.Raw, PublicFormat.Raw)
    return "did:key:u" + base64.urlsafe_b64encode(b"\xed\x01" + raw).decode().rstrip("=")


def vectors():
    first = Ed25519PrivateKey.from_private_bytes(bytes([1]) * 32)
    second = Ed25519PrivateKey.from_private_bytes(bytes([2]) * 32)
    parent = dict(type=0, issuer=did(first), audience=did(second), subject="*", protocol="/svc",
                  group=None, args=["read", "λ", "", "a\u0000b"], expire=4102444800,
                  nonce=bytes(range(16)).hex(), signature=None, chain=None)
    parent["signature"] = first.sign(signing_bytes(parent)).hex()
    child = dict(type=1, issuer=did(second), audience=did(first), subject=did(first), protocol="/svc/read",
                 group=None, args=["file name"], expire=4102444700,
                 nonce=bytes(range(16, 32)).hex(), signature=None, chain=parent)
    child["signature"] = second.sign(signing_bytes(child)).hex()
    return [dict(seed=(bytes([n]) * 32).hex(), token=token,
                 signing_hex=signing_bytes(token).hex())
            for n, token in ((1, parent), (2, child))]


if __name__ == "__main__":
    path = Path(__file__).with_suffix(".json")
    expected = vectors()
    if sys.argv[1:] == ["--write"]:
        path.write_text(json.dumps(expected, ensure_ascii=True, indent=2) + "\n")
    else:
        assert not sys.argv[1:], "usage: signing-v2.py [--write]"
        assert json.loads(path.read_text()) == expected
        print("Both canonical encoding and Ed25519 vectors match.")
