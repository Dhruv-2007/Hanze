# Bundled fonts

Static TrueType fonts, unmodified. `BundledFonts` lists them in order of preference. PDFBox can only embed glyf outlines,
so do not replace them with variable or CFF (OTF) builds such as Noto CJK.

| File | Version | SHA-256 |
|---|---|---|
| DroidSansFallbackFull.ttf | Android 6.0.1_r1 | `acb6440a713d880a13a21b468ba7cd43f5a2b2934972e51be791c880730777b8` |
| NanumGothic-Regular.ttf | commit 1c96438dec81 | `76f45ef4a6bcff344c837c95a7dcc26e017e38b5846d5ae0cdcb5b86be2e2d31` |
| NotoSans-Bold.ttf | 2.015 (hinted) | `1df075a380fc7cb898acf64c1f7b3b4dd780de3caa860178bf929de35817a913` |
| NotoSans-Regular.ttf | 2.015 (hinted) | `478c558ea716033cd60c03438f628dfa75694dcf6b5f6d505a2f05fd2b4f3823` |
| NotoSansArabic-Bold.ttf | 2.013 (unhinted) | `f4cb79f842a07d1bcf597879574358fb7010f73761396d1d0f2445dfedb4d2ca` |
| NotoSansArabic-Regular.ttf | 2.013 (unhinted) | `bd86ca02f087d7f3c3788ba458fb6b73744c7639ed276b8d870dba6def6c40d0` |
| NotoSansDevanagari-Bold.ttf | 2.007 (unhinted) | `ff2f76a23aad41e0608c2d7dbc4bacd247ff3bec78f0ec2a8fb106b561636e58` |
| NotoSansDevanagari-Regular.ttf | 2.007 (unhinted) | `9c7d935139ea6a1e6ad9dbac4f6d27ece1e04bca8123c8888d00a0f9df4724cd` |
| NotoSansHebrew-Bold.ttf | 3.001 (unhinted) | `dfdb3056de1f4542b888c77a1a8a750548a802e271479f56e52152423b64dde8` |
| NotoSansHebrew-Regular.ttf | 3.001 (unhinted) | `04272f5600d0ec816d31d0df73b23aa8d3501ea359ebe820da31c11ffcf00853` |
| NotoSansMath-Regular.ttf | 3.000 (unhinted) | `b127e84699212b6b2ef50aff58e0ebebeec04ffe6db1b9eb9e209c8c3d97b4aa` |
| NotoSansMono-Bold.ttf | 2.015 (hinted) | `036922e0b16d008fec7ced395a26c8bc6b110cc15cdb8b7757c433ff1864959b` |
| NotoSansMono-Regular.ttf | 2.015 (hinted) | `db4d43374dcaf3d613296f6305c98b6c6a6a479fafa0c59fc4b5f3d3fafbf7d0` |
| NotoSansSymbols-Regular.ttf | 2.003 (unhinted) | `6eea9cb4cd39269ea9f95ba5c2735f80ae74049dfc9e1a7c932a5cfc8f0c3030` |
| NotoSansSymbols2-Regular.ttf | 2.008 (unhinted) | `c4a0a80f0041ce4be81e2478faad22776d23edb98ae3f0d19bd37044820ecf9d` |
| NotoSansThai-Bold.ttf | 2.002 (unhinted) | `5227602d7f9108252cfb7d75d6f7b2a26bdb2fc2fa89a702f9063758fb2f86c7` |
| NotoSansThai-Regular.ttf | 2.002 (unhinted) | `d4303fe9c63ebb72759ca8b6d2040c8ae81689f7d08d7b91c656154382b49313` |
| NotoSerif-Bold.ttf | 2.015 (hinted) | `96656aa5cec8f1d6fd0e804c1fad397e1a1cfa082e6642124e0bda68cd8363ce` |
| NotoSerif-Regular.ttf | 2.015 (hinted) | `19e72cd8d595fae5bd74a5206f5d938512e1183d4fed7abb1ec1be1d7efa5f88` |

Origin of the Noto files (SIL Open Font License 1.1, see `LICENSE-Noto-OFL.txt`), each from the release archive
`https://github.com/notofonts/<repository>/releases/download/<family>-v<version>/<family>-v<version>.zip`:

| Repository | Families |
|---|---|
| latin-greek-cyrillic | NotoSans, NotoSerif, NotoSansMono |
| arabic, hebrew, devanagari, thai, math | NotoSansArabic, NotoSansHebrew, NotoSansDevanagari, NotoSansThai, NotoSansMath |
| symbols | NotoSansSymbols, NotoSansSymbols2 |

Droid Sans Fallback (Chinese, Japanese; Apache License 2.0, see `LICENSE-DroidSansFallback-Apache-2.0.txt`):
<https://android.googlesource.com/platform/frameworks/base/+/refs/tags/android-6.0.1_r1/data/fonts/DroidSansFallbackFull.ttf>

Nanum Gothic (Korean; SIL Open Font License 1.1, see `LICENSE-NanumGothic-OFL.txt`):
<https://github.com/google/fonts/blob/1c96438dec81b2b5078557d91315e31fb29b9462/ofl/nanumgothic/NanumGothic-Regular.ttf>
