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
| {components: [.[] | {name: .Name, version: .Version, purl: .Name, licenses: ([."License-Expression", ."License-Classifier", ."License-Metadata"] | map(select(. != "UNKNOWN")) | (first // "UNKNOWN") | split("; ") | map({expression: ($names[.] // .)}))}]}
