# HTML name identifiers

The HTML parser represents frequently used names by integer identifiers.
Known names start at one. Zero represents the absence of a known name. These
numbers belong to the generated table.

A parser compares the same small set of names on nearly every page. An integer
comparison can answer whether a tag is a paragraph or a table while the
original text remains available for unfamiliar names.

```scheme
(import :std/text/markup/html/atoms)
```

## Exports

| Binding | Description |
| --- | --- |
| [Atom identifiers](#atom-identifiers) | Numeric identifiers for known HTML names |
| [`known-atom-count`](#known-atom-count) | Constant `377` |
| [`known-atom-names`](#known-atom-names) | Look up the spelling of a known HTML atom by its numeric identifier. |
| [`known-atom-slots`](#known-atom-slots) | Lookup table for recognizing known HTML atom names. |

See also [HTML](../html.md).

## Reference

### Constants

#### Atom identifiers

| Binding | Value |
| --- | ---: |
| `atom-a` | `1` |
| `atom-abbr` | `2` |
| `atom-accept` | `3` |
| `atom-accept-charset` | `4` |
| `atom-accesskey` | `5` |
| `atom-acronym` | `6` |
| `atom-action` | `7` |
| `atom-address` | `8` |
| `atom-align` | `9` |
| `atom-allowfullscreen` | `10` |
| `atom-allowpaymentrequest` | `11` |
| `atom-allowusermedia` | `12` |
| `atom-alt` | `13` |
| `atom-annotation` | `14` |
| `atom-annotation-xml` | `15` |
| `atom-applet` | `16` |
| `atom-area` | `17` |
| `atom-article` | `18` |
| `atom-as` | `19` |
| `atom-aside` | `20` |
| `atom-async` | `21` |
| `atom-audio` | `22` |
| `atom-autocomplete` | `23` |
| `atom-autofocus` | `24` |
| `atom-autoplay` | `25` |
| `atom-b` | `26` |
| `atom-base` | `27` |
| `atom-basefont` | `28` |
| `atom-bdi` | `29` |
| `atom-bdo` | `30` |
| `atom-bgsound` | `31` |
| `atom-big` | `32` |
| `atom-blink` | `33` |
| `atom-blockquote` | `34` |
| `atom-body` | `35` |
| `atom-br` | `36` |
| `atom-button` | `37` |
| `atom-canvas` | `38` |
| `atom-caption` | `39` |
| `atom-center` | `40` |
| `atom-challenge` | `41` |
| `atom-charset` | `42` |
| `atom-checked` | `43` |
| `atom-cite` | `44` |
| `atom-class` | `45` |
| `atom-code` | `46` |
| `atom-col` | `47` |
| `atom-colgroup` | `48` |
| `atom-color` | `49` |
| `atom-cols` | `50` |
| `atom-colspan` | `51` |
| `atom-command` | `52` |
| `atom-content` | `53` |
| `atom-contenteditable` | `54` |
| `atom-contextmenu` | `55` |
| `atom-controls` | `56` |
| `atom-coords` | `57` |
| `atom-crossorigin` | `58` |
| `atom-data` | `59` |
| `atom-datalist` | `60` |
| `atom-datetime` | `61` |
| `atom-dd` | `62` |
| `atom-decoding` | `63` |
| `atom-default` | `64` |
| `atom-defer` | `65` |
| `atom-definitionurl` | `66` |
| `atom-del` | `67` |
| `atom-desc` | `68` |
| `atom-details` | `69` |
| `atom-dfn` | `70` |
| `atom-dialog` | `71` |
| `atom-dir` | `72` |
| `atom-dirname` | `73` |
| `atom-disabled` | `74` |
| `atom-div` | `75` |
| `atom-dl` | `76` |
| `atom-download` | `77` |
| `atom-draggable` | `78` |
| `atom-dropzone` | `79` |
| `atom-dt` | `80` |
| `atom-em` | `81` |
| `atom-embed` | `82` |
| `atom-encoding` | `83` |
| `atom-enctype` | `84` |
| `atom-face` | `85` |
| `atom-fieldset` | `86` |
| `atom-figcaption` | `87` |
| `atom-figure` | `88` |
| `atom-font` | `89` |
| `atom-footer` | `90` |
| `atom-for` | `91` |
| `atom-foreignobject` | `92` |
| `atom-form` | `93` |
| `atom-formaction` | `94` |
| `atom-formenctype` | `95` |
| `atom-formmethod` | `96` |
| `atom-formnovalidate` | `97` |
| `atom-formtarget` | `98` |
| `atom-frame` | `99` |
| `atom-frameset` | `100` |
| `atom-h1` | `101` |
| `atom-h2` | `102` |
| `atom-h3` | `103` |
| `atom-h4` | `104` |
| `atom-h5` | `105` |
| `atom-h6` | `106` |
| `atom-head` | `107` |
| `atom-header` | `108` |
| `atom-headers` | `109` |
| `atom-height` | `110` |
| `atom-hgroup` | `111` |
| `atom-hidden` | `112` |
| `atom-high` | `113` |
| `atom-hr` | `114` |
| `atom-href` | `115` |
| `atom-hreflang` | `116` |
| `atom-html` | `117` |
| `atom-http-equiv` | `118` |
| `atom-i` | `119` |
| `atom-icon` | `120` |
| `atom-id` | `121` |
| `atom-iframe` | `122` |
| `atom-image` | `123` |
| `atom-img` | `124` |
| `atom-inert` | `125` |
| `atom-input` | `126` |
| `atom-inputmode` | `127` |
| `atom-ins` | `128` |
| `atom-integrity` | `129` |
| `atom-is` | `130` |
| `atom-isindex` | `131` |
| `atom-ismap` | `132` |
| `atom-itemid` | `133` |
| `atom-itemprop` | `134` |
| `atom-itemref` | `135` |
| `atom-itemscope` | `136` |
| `atom-itemtype` | `137` |
| `atom-kbd` | `138` |
| `atom-keygen` | `139` |
| `atom-keytype` | `140` |
| `atom-kind` | `141` |
| `atom-label` | `142` |
| `atom-lang` | `143` |
| `atom-legend` | `144` |
| `atom-li` | `145` |
| `atom-link` | `146` |
| `atom-list` | `147` |
| `atom-listing` | `148` |
| `atom-loading` | `149` |
| `atom-loop` | `150` |
| `atom-low` | `151` |
| `atom-main` | `152` |
| `atom-malignmark` | `153` |
| `atom-manifest` | `154` |
| `atom-map` | `155` |
| `atom-mark` | `156` |
| `atom-marquee` | `157` |
| `atom-math` | `158` |
| `atom-max` | `159` |
| `atom-maxlength` | `160` |
| `atom-media` | `161` |
| `atom-mediagroup` | `162` |
| `atom-menu` | `163` |
| `atom-menuitem` | `164` |
| `atom-meta` | `165` |
| `atom-meter` | `166` |
| `atom-method` | `167` |
| `atom-mglyph` | `168` |
| `atom-mi` | `169` |
| `atom-min` | `170` |
| `atom-minlength` | `171` |
| `atom-mn` | `172` |
| `atom-mo` | `173` |
| `atom-ms` | `174` |
| `atom-mtext` | `175` |
| `atom-multiple` | `176` |
| `atom-muted` | `177` |
| `atom-name` | `178` |
| `atom-nav` | `179` |
| `atom-nobr` | `180` |
| `atom-noembed` | `181` |
| `atom-noframes` | `182` |
| `atom-nomodule` | `183` |
| `atom-nonce` | `184` |
| `atom-noscript` | `185` |
| `atom-novalidate` | `186` |
| `atom-object` | `187` |
| `atom-ol` | `188` |
| `atom-onabort` | `189` |
| `atom-onafterprint` | `190` |
| `atom-onautocomplete` | `191` |
| `atom-onautocompleteerror` | `192` |
| `atom-onauxclick` | `193` |
| `atom-onbeforeprint` | `194` |
| `atom-onbeforeunload` | `195` |
| `atom-onblur` | `196` |
| `atom-oncancel` | `197` |
| `atom-oncanplay` | `198` |
| `atom-oncanplaythrough` | `199` |
| `atom-onchange` | `200` |
| `atom-onclick` | `201` |
| `atom-onclose` | `202` |
| `atom-oncontextmenu` | `203` |
| `atom-oncopy` | `204` |
| `atom-oncuechange` | `205` |
| `atom-oncut` | `206` |
| `atom-ondblclick` | `207` |
| `atom-ondrag` | `208` |
| `atom-ondragend` | `209` |
| `atom-ondragenter` | `210` |
| `atom-ondragexit` | `211` |
| `atom-ondragleave` | `212` |
| `atom-ondragover` | `213` |
| `atom-ondragstart` | `214` |
| `atom-ondrop` | `215` |
| `atom-ondurationchange` | `216` |
| `atom-onemptied` | `217` |
| `atom-onended` | `218` |
| `atom-onerror` | `219` |
| `atom-onfocus` | `220` |
| `atom-onhashchange` | `221` |
| `atom-oninput` | `222` |
| `atom-oninvalid` | `223` |
| `atom-onkeydown` | `224` |
| `atom-onkeypress` | `225` |
| `atom-onkeyup` | `226` |
| `atom-onlanguagechange` | `227` |
| `atom-onload` | `228` |
| `atom-onloadeddata` | `229` |
| `atom-onloadedmetadata` | `230` |
| `atom-onloadend` | `231` |
| `atom-onloadstart` | `232` |
| `atom-onmessage` | `233` |
| `atom-onmessageerror` | `234` |
| `atom-onmousedown` | `235` |
| `atom-onmouseenter` | `236` |
| `atom-onmouseleave` | `237` |
| `atom-onmousemove` | `238` |
| `atom-onmouseout` | `239` |
| `atom-onmouseover` | `240` |
| `atom-onmouseup` | `241` |
| `atom-onmousewheel` | `242` |
| `atom-onoffline` | `243` |
| `atom-ononline` | `244` |
| `atom-onpagehide` | `245` |
| `atom-onpageshow` | `246` |
| `atom-onpaste` | `247` |
| `atom-onpause` | `248` |
| `atom-onplay` | `249` |
| `atom-onplaying` | `250` |
| `atom-onpopstate` | `251` |
| `atom-onprogress` | `252` |
| `atom-onratechange` | `253` |
| `atom-onrejectionhandled` | `254` |
| `atom-onreset` | `255` |
| `atom-onresize` | `256` |
| `atom-onscroll` | `257` |
| `atom-onsecuritypolicyviolation` | `258` |
| `atom-onseeked` | `259` |
| `atom-onseeking` | `260` |
| `atom-onselect` | `261` |
| `atom-onshow` | `262` |
| `atom-onsort` | `263` |
| `atom-onstalled` | `264` |
| `atom-onstorage` | `265` |
| `atom-onsubmit` | `266` |
| `atom-onsuspend` | `267` |
| `atom-ontimeupdate` | `268` |
| `atom-ontoggle` | `269` |
| `atom-onunhandledrejection` | `270` |
| `atom-onunload` | `271` |
| `atom-onvolumechange` | `272` |
| `atom-onwaiting` | `273` |
| `atom-onwheel` | `274` |
| `atom-open` | `275` |
| `atom-optgroup` | `276` |
| `atom-optimum` | `277` |
| `atom-option` | `278` |
| `atom-output` | `279` |
| `atom-p` | `280` |
| `atom-param` | `281` |
| `atom-pattern` | `282` |
| `atom-picture` | `283` |
| `atom-ping` | `284` |
| `atom-placeholder` | `285` |
| `atom-plaintext` | `286` |
| `atom-playsinline` | `287` |
| `atom-popover` | `288` |
| `atom-poster` | `289` |
| `atom-pre` | `290` |
| `atom-preload` | `291` |
| `atom-progress` | `292` |
| `atom-prompt` | `293` |
| `atom-public` | `294` |
| `atom-q` | `295` |
| `atom-radiogroup` | `296` |
| `atom-rb` | `297` |
| `atom-readonly` | `298` |
| `atom-referrerpolicy` | `299` |
| `atom-rel` | `300` |
| `atom-required` | `301` |
| `atom-reversed` | `302` |
| `atom-role` | `303` |
| `atom-rows` | `304` |
| `atom-rowspan` | `305` |
| `atom-rp` | `306` |
| `atom-rt` | `307` |
| `atom-rtc` | `308` |
| `atom-ruby` | `309` |
| `atom-s` | `310` |
| `atom-samp` | `311` |
| `atom-sandbox` | `312` |
| `atom-scope` | `313` |
| `atom-scoped` | `314` |
| `atom-script` | `315` |
| `atom-seamless` | `316` |
| `atom-search` | `317` |
| `atom-section` | `318` |
| `atom-select` | `319` |
| `atom-selected` | `320` |
| `atom-selectedcontent` | `321` |
| `atom-shape` | `322` |
| `atom-size` | `323` |
| `atom-sizes` | `324` |
| `atom-slot` | `325` |
| `atom-small` | `326` |
| `atom-sortable` | `327` |
| `atom-sorted` | `328` |
| `atom-source` | `329` |
| `atom-spacer` | `330` |
| `atom-span` | `331` |
| `atom-spellcheck` | `332` |
| `atom-src` | `333` |
| `atom-srcdoc` | `334` |
| `atom-srclang` | `335` |
| `atom-srcset` | `336` |
| `atom-start` | `337` |
| `atom-step` | `338` |
| `atom-strike` | `339` |
| `atom-strong` | `340` |
| `atom-style` | `341` |
| `atom-sub` | `342` |
| `atom-summary` | `343` |
| `atom-sup` | `344` |
| `atom-svg` | `345` |
| `atom-system` | `346` |
| `atom-tabindex` | `347` |
| `atom-table` | `348` |
| `atom-target` | `349` |
| `atom-tbody` | `350` |
| `atom-td` | `351` |
| `atom-template` | `352` |
| `atom-textarea` | `353` |
| `atom-tfoot` | `354` |
| `atom-th` | `355` |
| `atom-thead` | `356` |
| `atom-time` | `357` |
| `atom-title` | `358` |
| `atom-tr` | `359` |
| `atom-track` | `360` |
| `atom-translate` | `361` |
| `atom-tt` | `362` |
| `atom-type` | `363` |
| `atom-typemustmatch` | `364` |
| `atom-u` | `365` |
| `atom-ul` | `366` |
| `atom-updateviacache` | `367` |
| `atom-usemap` | `368` |
| `atom-value` | `369` |
| `atom-var` | `370` |
| `atom-video` | `371` |
| `atom-wbr` | `372` |
| `atom-width` | `373` |
| `atom-workertype` | `374` |
| `atom-wrap` | `375` |
| `atom-xmlns` | `376` |
| `atom-xmp` | `377` |

#### known-atom-count

```scheme def
(def known-atom-count 377)
```

Number of names in the generated HTML atom table.

#### known-atom-names

```scheme def
known-atom-names
```

Look up the spelling of a known HTML atom by its numeric identifier.

#### known-atom-slots

```scheme def
known-atom-slots
```

Lookup table for recognizing known HTML atom names.
