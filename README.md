# MakanDuluCore

[![CI](https://github.com/Rea1kah2/MakanDuluCore/actions/workflows/ci.yml/badge.svg)](https://github.com/Rea1kah2/MakanDuluCore/actions/workflows/ci.yml)

Modul fondasi **Clean Architecture + Generic Protocols + Combine** murni Swift (`Foundation` & `Combine`) untuk ekosistem aplikasi **MakanDulu**. Bebas dependensi UI, networking, maupun database sehingga mudah dipakai ulang lintas modul dan proyek iOS.

## Fitur Utama
- **Generic Clean Architecture Contracts**:
  - `DataSource`, `LocaleDataSource`, `Repository`
  - `Mapper`, `DomainMapper`
  - `UseCase`, `Interactor<Request, Response, R>`, `AnyUseCase<Request, Response>`
- **Network Helpers**:
  - `APIResponseProtocol` untuk validasi response API generik
  - `URLQueryBuilder` berbasis `URLComponents` dengan strict RFC 3986 percent-encoding (`&` -> `%26`, `+` -> `%2B`, `#` -> `%23`, `?` -> `%3F`)
- **Shared Core Types**:
  - `AppError` (dilengkapi `localizationKey` untuk lokalisasi lintas bahasa)
  - `ViewState<Value>` (`idle`, `loading`, `loaded`, `empty`, `error`)

## Instalasi via Swift Package Manager
Tambahkan dependency pada `Package.swift`:

```swift
dependencies: [
    .package(url: "https://github.com/Rea1kah2/MakanDuluCore.git", exact: "1.0.0")
]
```

Atau di Xcode melalui **File -> Add Packages...** dengan URL:
`https://github.com/Rea1kah2/MakanDuluCore.git`

## Pengujian
```bash
swift test
```

## Lisensi
MIT License (c) 2026 M. Ariel Afriza
