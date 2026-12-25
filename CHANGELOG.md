# Changelog

## [0.7.1](https://github.com/dchernykh1984/GarminRaceStats/compare/garmin-race-stats-v0.7.0...garmin-race-stats-v0.7.1) (2026-12-25)


### Bug Fixes

* **field:** the last race's place and gaps are not shown for the next one: with another race or bib set the field shows -- until the site answers for it ([359246c](https://github.com/dchernykh1984/GarminRaceStats/commit/359246c911c11ea03c5982d86df37c397902ee43))

## [0.7.0](https://github.com/dchernykh1984/GarminRaceStats/compare/garmin-race-stats-v0.6.1...garmin-race-stats-v0.7.0) (2026-10-15)


### Features

* **stats:** display neighbouring participant pack gaps and sizes ([58978d0](https://github.com/dchernykh1984/GarminRaceStats/commit/58978d03ad13d158a9eebbfea0a1689b90b41a0c))


### Bug Fixes

* **i18n:** distinguish participant packs from classification groups ([f290e53](https://github.com/dchernykh1984/GarminRaceStats/commit/f290e536c1e57982928353bf83308b4a700642b0))

## [0.6.1](https://github.com/dchernykh1984/GarminRaceStats/compare/garmin-race-stats-v0.6.0...garmin-race-stats-v0.6.1) (2026-07-15)


### Bug Fixes

* draw round screens in bands so the bezel cannot clip text ([fc50ae1](https://github.com/dchernykh1984/GarminRaceStats/commit/fc50ae1489006e22a54d231de908ca9c0d1f40e6))
* drop round rows until every two-column band keeps its captions ([a5ea415](https://github.com/dchernykh1984/GarminRaceStats/commit/a5ea415349128dcd1ae9f7f3d7612f2bc7fe84f4))
* keep round captions consistent and cap rows to those that fit ([d5c9aee](https://github.com/dchernykh1984/GarminRaceStats/commit/d5c9aee3c549877a98dc770c1587a3df53e7ed7c))

## [0.6.0](https://github.com/dchernykh1984/GarminRaceStats/compare/garmin-race-stats-v0.5.0...garmin-race-stats-v0.6.0) (2026-07-10)


### Features

* show -- placeholder instead of blank when a value is missing ([c30be3e](https://github.com/dchernykh1984/GarminRaceStats/commit/c30be3e0010d5ec781d26548270bcb2d83c2c5d4))

## [0.5.0](https://github.com/dchernykh1984/GarminRaceStats/compare/garmin-race-stats-v0.4.0...garmin-race-stats-v0.5.0) (2026-07-10)


### Features

* dedicate a public app id and add a privacy policy for store release ([7192217](https://github.com/dchernykh1984/GarminRaceStats/commit/71922171f2c1810109bd59ae18d1792b08469767))

## [0.4.0](https://github.com/dchernykh1984/GarminRaceStats/compare/garmin-race-stats-v0.3.0...garmin-race-stats-v0.4.0) (2026-07-10)


### Features

* add an auto two-column grid layout like the native data screen ([e1a2569](https://github.com/dchernykh1984/GarminRaceStats/commit/e1a25696e52f8b8aef68867b451a4ae92466fb28))
* ship English as an explicit language alongside the default ([66713b1](https://github.com/dchernykh1984/GarminRaceStats/commit/66713b1bbe6725a221119c7b046e2ed908bd6f82))
* support up to 10 metric rows with slot-aware font sizing ([2aa726e](https://github.com/dchernykh1984/GarminRaceStats/commit/2aa726ed48b3b48f30545b800ce63e1f2efd9737))


### Bug Fixes

* give row-count list entries real localized string resources ([23b42b0](https://github.com/dchernykh1984/GarminRaceStats/commit/23b42b08f3028249ad17d0a04931ba2dc9391f68))
* never crash the field when a settings key cannot be read ([62099a4](https://github.com/dchernykh1984/GarminRaceStats/commit/62099a4a17c6d04ccb229b28ae870b357990f28f))
* stop the background fetch after the ride and read stats on draw ([c58f0d4](https://github.com/dchernykh1984/GarminRaceStats/commit/c58f0d4b3c74167fda5884c982b2d6dda54ed80c))

## [0.3.0](https://github.com/dchernykh1984/GarminRaceStats/compare/garmin-race-stats-v0.2.0...garmin-race-stats-v0.3.0) (2026-07-09)


### Features

* add leader-gap and per-lap gap-delta metrics ([d69aa48](https://github.com/dchernykh1984/GarminRaceStats/commit/d69aa48306e76dffeb42c444e36dc31083dc386e))
* draw several configurable metric rows in one data field ([7b9b17c](https://github.com/dchernykh1984/GarminRaceStats/commit/7b9b17c6562967ddc17ba51780ef9b66c2a0fa31))
* localize field labels and settings into 10 languages ([25a8673](https://github.com/dchernykh1984/GarminRaceStats/commit/25a8673a213dd5b2010e2b52829c26e0ec5d3821))
* shorten field labels to 11 chars and fold qty into place ([31a596c](https://github.com/dchernykh1984/GarminRaceStats/commit/31a596c16a6db379e1e20990725de49a83e1c7dc))
* support all 143 datafield-capable Edge and watch devices ([e20c73f](https://github.com/dchernykh1984/GarminRaceStats/commit/e20c73f819a8a12047393e6c9e027e3e43c432e9))
* use chronometer launcher icon at each device native size ([fd31312](https://github.com/dchernykh1984/GarminRaceStats/commit/fd31312d16fa8a44de40315ab2742feeaf685cbc))


### Bug Fixes

* define AppName string for every shipped language ([1f6d6cc](https://github.com/dchernykh1984/GarminRaceStats/commit/1f6d6cc4011441bb7335ba3d90d8bba36b32fb29))
* drop descentmk343mm product to keep local SDK builds working ([f4a7b61](https://github.com/dchernykh1984/GarminRaceStats/commit/f4a7b6104b72a7f717272551c64ee872dd20f0e3))
* label gaps by the other rider's position, not the reader's ([ae764db](https://github.com/dchernykh1984/GarminRaceStats/commit/ae764dbdf24dd811662f465e04b13e59269e7962))
* reload row settings when the rider changes them ([f18a5d8](https://github.com/dchernykh1984/GarminRaceStats/commit/f18a5d8684faa463a00d347f2f924efca215042e))
* rename field labels to Gap/Dynam scheme and cap at 12 chars ([1a2bd08](https://github.com/dchernykh1984/GarminRaceStats/commit/1a2bd08503336d32cf9c2a587624a6032211e8a0))

## [0.2.0](https://github.com/dchernykh1984/GarminRaceStats/compare/garmin-race-stats-v0.1.0...garmin-race-stats-v0.2.0) (2026-07-08)


### Features

* scaffold Connect IQ data field with background stats fetch ([c99626e](https://github.com/dchernykh1984/GarminRaceStats/commit/c99626ee4aca5250c56cabaccf2c3a6e180122a5))
