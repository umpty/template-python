def spdx:
  "(Unlicense|WTFPL|[Pp]roprietary|0BSD|ISC|MIT|MIT-0|MIT-CMU|Zlib|CNRI-Python|[A-Z][A-Za-z]*(-[A-Za-z]+)*-[0-9][0-9.]*[+]?(-[A-Za-z0-9]+)*)" as $id
  | test("^[(]*\($id)[)]*( (AND|OR|WITH) [(]*(\($id)|[A-Za-z]+-exception)[)]*)*$");
{
  "3-Clause BSD License": "BSD-3-Clause",
  "Apache 2.0": "Apache-2.0",
  "Apache License 2.0": "Apache-2.0",
  "Apache License, Version 2.0": "Apache-2.0",
  "Apache Software License": "Apache-2.0",
  "BSD": "BSD-3-Clause",
  "BSD 3-Clause": "BSD-3-Clause",
  "BSD License": "BSD-3-Clause",
  "Boost Software License 1.0 (BSL-1.0)": "BSL-1.0",
  "CC0 1.0 Universal (CC0 1.0) Public Domain Dedication": "CC0-1.0",
  "ISC License": "ISC",
  "ISC License (ISCL)": "ISC",
  "MIT License": "MIT",
  "MIT No Attribution License (MIT-0)": "MIT-0",
  "Mozilla Public License 2.0 (MPL 2.0)": "MPL-2.0",
  "Python Software Foundation License": "PSF-2.0",
  "SIL Open Font License 1.1 (OFL-1.1)": "OFL-1.1",
  "Zero-Clause BSD (0BSD)": "0BSD",
  "zlib/libpng License": "Zlib"
} as $names
| def stated:
    if ."License-Expression" != "UNKNOWN" then [{expression: ."License-Expression"}]
    else
      [."License-Classifier", ."License-Metadata"] | map(select(. != "UNKNOWN")) | (first // "UNKNOWN") | split("; ")
      | map(. as $text | (if $text | spdx then $text else $names[$text] end) as $known
          | if $known then {expression: $known} else {license: {name: $text}} end)
    end;
{components: [.[] | {name: .Name, version: .Version, purl: .Name, licenses: stated}]}
