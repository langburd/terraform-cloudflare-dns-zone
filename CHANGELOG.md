# Changelog

All notable changes to this project will be documented in this file.

## [2.0.0](https://github.com/langburd/terraform-cloudflare-dns-zone/compare/v1.3.0...v2.0.0) (2026-12-09)

### ⚠ BREAKING CHANGES

* export only non-deprecated zone fields
* requires Cloudflare provider >= 5.30.0 and Terraform
  >= 1.8 or OpenTofu >= 1.11.12 / 1.12.4. Apply module 1.x with provider
  4.52.5 once before upgrading; see "Upgrading from 1.x" in the README.

### Features

* export only non-deprecated zone fields ([475a1b8](https://github.com/langburd/terraform-cloudflare-dns-zone/commit/475a1b864622c6272a10838bed6432dec8b8a65f))
* support Cloudflare provider v5 and stable record keys ([2037c06](https://github.com/langburd/terraform-cloudflare-dns-zone/commit/2037c06d03e75be809364337d957e9a5a663f2b3))

## 1.3.0 (2026-10-23)

* feat: pass the proxied record attribute to Cloudflare ([a08cbca](https://github.com/langburd/terraform-cloudflare-dns-zone/commit/a08cbca))
* chore(deps): update actions/checkout action to v5 (#55) ([1acf10a](https://github.com/langburd/terraform-cloudflare-dns-zone/commit/1acf10a)), closes [#55](https://github.com/langburd/terraform-cloudflare-dns-zone/issues/55)
* chore(deps): update actions/checkout action to v6 (#73) ([0871f1a](https://github.com/langburd/terraform-cloudflare-dns-zone/commit/0871f1a)), closes [#73](https://github.com/langburd/terraform-cloudflare-dns-zone/issues/73)
* chore(deps): update actions/checkout action to v7 (#91) ([26ed476](https://github.com/langburd/terraform-cloudflare-dns-zone/commit/26ed476)), closes [#91](https://github.com/langburd/terraform-cloudflare-dns-zone/issues/91)
* chore(deps): update actions/checkout digest to 3d3c42e (#96) ([66a6b56](https://github.com/langburd/terraform-cloudflare-dns-zone/commit/66a6b56)), closes [#96](https://github.com/langburd/terraform-cloudflare-dns-zone/issues/96)
* chore(deps): update actions/checkout digest to 8e8c483 (#74) ([46dbc36](https://github.com/langburd/terraform-cloudflare-dns-zone/commit/46dbc36)), closes [#74](https://github.com/langburd/terraform-cloudflare-dns-zone/issues/74)
* chore(deps): update actions/checkout digest to 93cb6ef (#70) ([3f10850](https://github.com/langburd/terraform-cloudflare-dns-zone/commit/3f10850)), closes [#70](https://github.com/langburd/terraform-cloudflare-dns-zone/issues/70)
* chore(deps): update actions/checkout digest to de0fac2 (#81) ([440e665](https://github.com/langburd/terraform-cloudflare-dns-zone/commit/440e665)), closes [#81](https://github.com/langburd/terraform-cloudflare-dns-zone/issues/81)
* chore(deps): update actions/checkout digest to df4cb1c (#88) ([cae2980](https://github.com/langburd/terraform-cloudflare-dns-zone/commit/cae2980)), closes [#88](https://github.com/langburd/terraform-cloudflare-dns-zone/issues/88)
* chore(deps): update actions/setup-node action to v5 (#60) ([7976c61](https://github.com/langburd/terraform-cloudflare-dns-zone/commit/7976c61)), closes [#60](https://github.com/langburd/terraform-cloudflare-dns-zone/issues/60)
* chore(deps): update actions/setup-node action to v6 (#65) ([9d9dc3c](https://github.com/langburd/terraform-cloudflare-dns-zone/commit/9d9dc3c)), closes [#65](https://github.com/langburd/terraform-cloudflare-dns-zone/issues/65)
* chore(deps): update actions/setup-node action to v7 (#94) ([62cea23](https://github.com/langburd/terraform-cloudflare-dns-zone/commit/62cea23)), closes [#94](https://github.com/langburd/terraform-cloudflare-dns-zone/issues/94)
* chore(deps): update actions/setup-node digest to 2499707 (#93) ([1085a6f](https://github.com/langburd/terraform-cloudflare-dns-zone/commit/1085a6f)), closes [#93](https://github.com/langburd/terraform-cloudflare-dns-zone/issues/93)
* chore(deps): update actions/setup-node digest to 395ad32 (#75) ([62ad1e6](https://github.com/langburd/terraform-cloudflare-dns-zone/commit/62ad1e6)), closes [#75](https://github.com/langburd/terraform-cloudflare-dns-zone/issues/75)
* chore(deps): update actions/setup-node digest to 48b55a0 (#86) ([fc9243c](https://github.com/langburd/terraform-cloudflare-dns-zone/commit/fc9243c)), closes [#86](https://github.com/langburd/terraform-cloudflare-dns-zone/issues/86)
* chore(deps): update actions/setup-node digest to 53b8394 (#83) ([79c7939](https://github.com/langburd/terraform-cloudflare-dns-zone/commit/79c7939)), closes [#83](https://github.com/langburd/terraform-cloudflare-dns-zone/issues/83)
* chore(deps): update actions/setup-node digest to 6044e13 (#80) ([390c3d4](https://github.com/langburd/terraform-cloudflare-dns-zone/commit/390c3d4)), closes [#80](https://github.com/langburd/terraform-cloudflare-dns-zone/issues/80)
* chore(deps): update actions/setup-node digest to 949feb2 (#105) ([b93c520](https://github.com/langburd/terraform-cloudflare-dns-zone/commit/b93c520)), closes [#105](https://github.com/langburd/terraform-cloudflare-dns-zone/issues/105)
* chore(deps): update amannn/action-semantic-pull-request action to v6 (#56) ([908d21a](https://github.com/langburd/terraform-cloudflare-dns-zone/commit/908d21a)), closes [#56](https://github.com/langburd/terraform-cloudflare-dns-zone/issues/56)
* chore(deps): update amannn/action-semantic-pull-request action to v6.1.0 (#57) ([4ca6d8d](https://github.com/langburd/terraform-cloudflare-dns-zone/commit/4ca6d8d)), closes [#57](https://github.com/langburd/terraform-cloudflare-dns-zone/issues/57)
* chore(deps): update amannn/action-semantic-pull-request action to v6.1.1 (#58) ([0f49b52](https://github.com/langburd/terraform-cloudflare-dns-zone/commit/0f49b52)), closes [#58](https://github.com/langburd/terraform-cloudflare-dns-zone/issues/58)
* chore(deps): update clowdhaus/terraform-composite-actions action to v1.13.0 (#59) ([4b3de1a](https://github.com/langburd/terraform-cloudflare-dns-zone/commit/4b3de1a)), closes [#59](https://github.com/langburd/terraform-cloudflare-dns-zone/issues/59)
* chore(deps): update clowdhaus/terraform-composite-actions action to v1.14.0 (#68) ([d59eee6](https://github.com/langburd/terraform-cloudflare-dns-zone/commit/d59eee6)), closes [#68](https://github.com/langburd/terraform-cloudflare-dns-zone/issues/68)
* chore(deps): update clowdhaus/terraform-min-max action to v2 (#63) ([58d1d17](https://github.com/langburd/terraform-cloudflare-dns-zone/commit/58d1d17)), closes [#63](https://github.com/langburd/terraform-cloudflare-dns-zone/issues/63)
* chore(deps): update clowdhaus/terraform-min-max action to v3 (#84) ([3b6175c](https://github.com/langburd/terraform-cloudflare-dns-zone/commit/3b6175c)), closes [#84](https://github.com/langburd/terraform-cloudflare-dns-zone/issues/84)
* chore(deps): update cycjimmy/semantic-release-action action to v6 (#85) ([d1eb0fe](https://github.com/langburd/terraform-cloudflare-dns-zone/commit/d1eb0fe)), closes [#85](https://github.com/langburd/terraform-cloudflare-dns-zone/issues/85)
* chore(deps): update cycjimmy/semantic-release-action action to v7 (#106) ([603b6fe](https://github.com/langburd/terraform-cloudflare-dns-zone/commit/603b6fe)), closes [#106](https://github.com/langburd/terraform-cloudflare-dns-zone/issues/106)
* chore(deps): update cycjimmy/semantic-release-action action to v7.1.2 (#107) ([5fd90c9](https://github.com/langburd/terraform-cloudflare-dns-zone/commit/5fd90c9)), closes [#107](https://github.com/langburd/terraform-cloudflare-dns-zone/issues/107)
* chore(deps): update cycjimmy/semantic-release-action action to v8 (#108) ([4f60ad1](https://github.com/langburd/terraform-cloudflare-dns-zone/commit/4f60ad1)), closes [#108](https://github.com/langburd/terraform-cloudflare-dns-zone/issues/108)
* chore(deps): update cycjimmy/semantic-release-action action to v8.0.1 (#109) ([34114d0](https://github.com/langburd/terraform-cloudflare-dns-zone/commit/34114d0)), closes [#109](https://github.com/langburd/terraform-cloudflare-dns-zone/issues/109)
* chore(deps): update cycjimmy/semantic-release-action action to v8.0.2 (#110) ([fc8b3d4](https://github.com/langburd/terraform-cloudflare-dns-zone/commit/fc8b3d4)), closes [#110](https://github.com/langburd/terraform-cloudflare-dns-zone/issues/110)
* chore(deps): update cycjimmy/semantic-release-action action to v8.1.0 (#111) ([b080309](https://github.com/langburd/terraform-cloudflare-dns-zone/commit/b080309)), closes [#111](https://github.com/langburd/terraform-cloudflare-dns-zone/issues/111)
* chore(deps): update cycjimmy/semantic-release-action action to v8.1.2 ([5a9d092](https://github.com/langburd/terraform-cloudflare-dns-zone/commit/5a9d092))
* chore(deps): update cycjimmy/semantic-release-action action to v8.1.3 ([e4c5939](https://github.com/langburd/terraform-cloudflare-dns-zone/commit/e4c5939))
* chore(deps): update dependency node to v24 (#69) ([300692b](https://github.com/langburd/terraform-cloudflare-dns-zone/commit/300692b)), closes [#69](https://github.com/langburd/terraform-cloudflare-dns-zone/issues/69)
* chore(deps): update dependency semantic-release to v23.0.8 (#101) ([a2070c0](https://github.com/langburd/terraform-cloudflare-dns-zone/commit/a2070c0)), closes [#101](https://github.com/langburd/terraform-cloudflare-dns-zone/issues/101)
* chore(deps): update dependency semantic-release to v23.1.1 (#102) ([5dea79e](https://github.com/langburd/terraform-cloudflare-dns-zone/commit/5dea79e)), closes [#102](https://github.com/langburd/terraform-cloudflare-dns-zone/issues/102)
* chore(deps): update dependency semantic-release to v25 (#103) ([230f270](https://github.com/langburd/terraform-cloudflare-dns-zone/commit/230f270)), closes [#103](https://github.com/langburd/terraform-cloudflare-dns-zone/issues/103)
* chore(deps): update pre-commit hook adrienverge/yamllint to v1.38.0 (#79) ([a11c6ca](https://github.com/langburd/terraform-cloudflare-dns-zone/commit/a11c6ca)), closes [#79](https://github.com/langburd/terraform-cloudflare-dns-zone/issues/79)
* chore(deps): update pre-commit hook antonbabenko/pre-commit-terraform to v1.100.1 (#61) ([b3352d9](https://github.com/langburd/terraform-cloudflare-dns-zone/commit/b3352d9)), closes [#61](https://github.com/langburd/terraform-cloudflare-dns-zone/issues/61)
* chore(deps): update pre-commit hook antonbabenko/pre-commit-terraform to v1.101.0 (#62) ([bdf6d4c](https://github.com/langburd/terraform-cloudflare-dns-zone/commit/bdf6d4c)), closes [#62](https://github.com/langburd/terraform-cloudflare-dns-zone/issues/62)
* chore(deps): update pre-commit hook antonbabenko/pre-commit-terraform to v1.101.1 (#64) ([683b7b4](https://github.com/langburd/terraform-cloudflare-dns-zone/commit/683b7b4)), closes [#64](https://github.com/langburd/terraform-cloudflare-dns-zone/issues/64)
* chore(deps): update pre-commit hook antonbabenko/pre-commit-terraform to v1.102.0 (#66) ([ed30323](https://github.com/langburd/terraform-cloudflare-dns-zone/commit/ed30323)), closes [#66](https://github.com/langburd/terraform-cloudflare-dns-zone/issues/66)
* chore(deps): update pre-commit hook antonbabenko/pre-commit-terraform to v1.103.0 (#67) ([0f3efb1](https://github.com/langburd/terraform-cloudflare-dns-zone/commit/0f3efb1)), closes [#67](https://github.com/langburd/terraform-cloudflare-dns-zone/issues/67)
* chore(deps): update pre-commit hook antonbabenko/pre-commit-terraform to v1.104.0 (#72) ([6459e87](https://github.com/langburd/terraform-cloudflare-dns-zone/commit/6459e87)), closes [#72](https://github.com/langburd/terraform-cloudflare-dns-zone/issues/72)
* chore(deps): update pre-commit hook antonbabenko/pre-commit-terraform to v1.104.1 (#77) ([6878882](https://github.com/langburd/terraform-cloudflare-dns-zone/commit/6878882)), closes [#77](https://github.com/langburd/terraform-cloudflare-dns-zone/issues/77)
* chore(deps): update pre-commit hook antonbabenko/pre-commit-terraform to v1.105.0 (#78) ([6d92a4c](https://github.com/langburd/terraform-cloudflare-dns-zone/commit/6d92a4c)), closes [#78](https://github.com/langburd/terraform-cloudflare-dns-zone/issues/78)
* chore(deps): update pre-commit hook antonbabenko/pre-commit-terraform to v1.106.0 (#87) ([e40d07f](https://github.com/langburd/terraform-cloudflare-dns-zone/commit/e40d07f)), closes [#87](https://github.com/langburd/terraform-cloudflare-dns-zone/issues/87)
* chore(deps): update pre-commit hook antonbabenko/pre-commit-terraform to v1.107.0 (#90) ([19c100c](https://github.com/langburd/terraform-cloudflare-dns-zone/commit/19c100c)), closes [#90](https://github.com/langburd/terraform-cloudflare-dns-zone/issues/90)
* chore(deps): update pre-commit hook antonbabenko/pre-commit-terraform to v1.108.0 (#92) ([542d952](https://github.com/langburd/terraform-cloudflare-dns-zone/commit/542d952)), closes [#92](https://github.com/langburd/terraform-cloudflare-dns-zone/issues/92)
* chore(deps): update pre-commit hook antonbabenko/pre-commit-terraform to v1.109.0 (#99) ([3da3512](https://github.com/langburd/terraform-cloudflare-dns-zone/commit/3da3512)), closes [#99](https://github.com/langburd/terraform-cloudflare-dns-zone/issues/99)
* chore(deps): update pre-commit hook antonbabenko/pre-commit-terraform to v1.109.1 (#100) ([22a1577](https://github.com/langburd/terraform-cloudflare-dns-zone/commit/22a1577)), closes [#100](https://github.com/langburd/terraform-cloudflare-dns-zone/issues/100)
* chore(deps): update pre-commit hook antonbabenko/pre-commit-terraform to v1.109.2 (#104) ([f035d8e](https://github.com/langburd/terraform-cloudflare-dns-zone/commit/f035d8e)), closes [#104](https://github.com/langburd/terraform-cloudflare-dns-zone/issues/104)
* chore(deps): update pre-commit hook antonbabenko/pre-commit-terraform to v1.109.3 (#114) ([57e0049](https://github.com/langburd/terraform-cloudflare-dns-zone/commit/57e0049)), closes [#114](https://github.com/langburd/terraform-cloudflare-dns-zone/issues/114)
* chore(deps): update pre-commit hook igorshubovych/markdownlint-cli to v0.46.0 (#71) ([d9c399f](https://github.com/langburd/terraform-cloudflare-dns-zone/commit/d9c399f)), closes [#71](https://github.com/langburd/terraform-cloudflare-dns-zone/issues/71)
* chore(deps): update pre-commit hook igorshubovych/markdownlint-cli to v0.47.0 (#76) ([a4751bd](https://github.com/langburd/terraform-cloudflare-dns-zone/commit/a4751bd)), closes [#76](https://github.com/langburd/terraform-cloudflare-dns-zone/issues/76)
* chore(deps): update pre-commit hook igorshubovych/markdownlint-cli to v0.48.0 (#82) ([e157242](https://github.com/langburd/terraform-cloudflare-dns-zone/commit/e157242)), closes [#82](https://github.com/langburd/terraform-cloudflare-dns-zone/issues/82)
* chore(deps): update pre-commit hook igorshubovych/markdownlint-cli to v0.49.0 (#89) ([725965b](https://github.com/langburd/terraform-cloudflare-dns-zone/commit/725965b)), closes [#89](https://github.com/langburd/terraform-cloudflare-dns-zone/issues/89)
* chore(deps): update pre-commit hook igorshubovych/markdownlint-cli to v0.49.1 (#95) ([420b75d](https://github.com/langburd/terraform-cloudflare-dns-zone/commit/420b75d)), closes [#95](https://github.com/langburd/terraform-cloudflare-dns-zone/issues/95)

## [1.2.1](https://github.com/langburd/terraform-cloudflare-dns-zone/compare/v1.2.0...v1.2.1) (2025-08-11)


### Bug Fixes

* Change pre-commit hook url ([8c776bb](https://github.com/langburd/terraform-cloudflare-dns-zone/commit/8c776bbb7a36eb42d22aae4999ced7a0ff90a981))

## [1.2.0](https://github.com/langburd/terraform-cloudflare-dns-zone/compare/v1.1.3...v1.2.0) (2025-03-25)


### Features

* Add comment to DNS record ([d356c17](https://github.com/langburd/terraform-cloudflare-dns-zone/commit/d356c17beeca70044347018eaf6d6ef4b5ed26a5))

## [1.1.3](https://github.com/langburd/terraform-cloudflare-dns-zone/compare/v1.1.2...v1.1.3) (2025-02-27)


### Bug Fixes

* Change Cloudflare provider version constraint ([0a1355b](https://github.com/langburd/terraform-cloudflare-dns-zone/commit/0a1355baf14da4a37c28adb30074c9eb12a08f6c))

## [1.1.2](https://github.com/langburd/terraform-cloudflare-dns-zone/compare/v1.1.1...v1.1.2) (2024-11-17)


### Bug Fixes

* Update scope for lowercase function ([b2b111a](https://github.com/langburd/terraform-cloudflare-dns-zone/commit/b2b111a499149fa2ac0896fdbda9c1a40793008a))

## [1.1.1](https://github.com/langburd/terraform-cloudflare-dns-zone/compare/v1.1.0...v1.1.1) (2024-11-14)

### Bug Fixes

* Remove default for 'zones_file' variable ([b9bc7ba](https://github.com/langburd/terraform-cloudflare-dns-zone/commit/b9bc7ba6b93e17430b9263e4fa3681c4a0008bb1))

## [1.1.0](https://github.com/langburd/terraform-cloudflare-dns-zone/compare/v1.0.2...v1.1.0) (2024-11-14)

### Features

* Add lowercase for record's name and content ([3479acb](https://github.com/langburd/terraform-cloudflare-dns-zone/commit/3479acb01d39211afb90a9f05c5251ea3e73aa97))

## [1.0.2](https://github.com/langburd/terraform-cloudflare-dns-zone/compare/v1.0.1...v1.0.2) (2024-11-10)

### Bug Fixes

* Remove comments ([28a8eea](https://github.com/langburd/terraform-cloudflare-dns-zone/commit/28a8eea2664b8783a012e742017609b27150dcd4))

## [1.0.1](https://github.com/langburd/terraform-cloudflare-dns-zone/compare/v1.0.0...v1.0.1) (2024-11-09)

### Bug Fixes

* Adjust README files ([1b9116a](https://github.com/langburd/terraform-cloudflare-dns-zone/commit/16d73d36646e360093d2aa30f8ee75ed8fd756be))

## [1.0.0](https://github.com/langburd/terraform-cloudflare-dns-zone/releases/tag/v1.0.0) (2024-11-09)

### Initial release

* Add initial code with example ([97549e9](https://github.com/langburd/terraform-cloudflare-dns-zone/commit/725c913fcc95364d13296757a1c02bc8de41519c))
