# FingprintAgent для iOS

Библиотека для получения идентификатора пользователя через Fingprint API.
Требования: iOS 15+ и Swift 5.9+. Для `get()` нужен публичный API-ключ.

[Документация iOS SDK](https://docs.fingprint.com/docs/integrations/ios).

## Подключение

Текущая версия — `1.3.0`.

1. В Xcode откройте **File → Add Package Dependencies**.
2. Введите URL этого репозитория.
3. Выберите **Up to Next Major Version** от `1.3.0`.
4. Добавьте **FingprintAgent** в target приложения.

## Использование

```swift
import FingprintAgent

let configuration = Configuration(apiKey: "YOUR_PUBLIC_API_KEY")
let agent = FingprintAgent(configuration)

Task {
    do {
        let result = try await agent.get()
        print(result.user)
    } catch {
        print("Ошибка Fingprint:", error)
    }
}
```

Для геолокации добавьте `allowUseOfLocationData: true` в `Configuration`
и предварительно получите разрешение в приложении. По умолчанию она выключена.

## Разрешения и Info.plist

SDK не читает камеру, микрофон, медиатеку и биометрию и не показывает системных
диалогов. Значения этих сигналов передаёт приложение: при загрузке сборки в App
Store одна лишь ссылка на такие API требует purpose string в `Info.plist`,
поэтому читает их приложение-хост.

Реализуйте `FingprintPermissionProviding` и передайте объект в конфигурацию.
Любой метод можно не реализовывать или вернуть `nil` — тогда сигнал придёт со
статусом `unavailable`.

```swift
import AVFoundation
import FingprintAgent

final class Permissions: FingprintPermissionProviding {
  func cameraPermission() -> PermissionStatus? {
    switch AVCaptureDevice.authorizationStatus(for: .video) {
    case .authorized: return .authorized
    case .denied: return .denied
    case .restricted: return .restricted
    case .notDetermined: return .notDetermined
    @unknown default: return nil
    }
  }
}

let configuration = Configuration(apiKey: "YOUR_PUBLIC_API_KEY", permissions: Permissions())
```

Обязательный ключ `Info.plist` только один: `NSLocationWhenInUseUsageDescription`,
если включён сбор геоданных (`allowUseOfLocationData: true`). Ключи
`NSCameraUsageDescription`, `NSMicrophoneUsageDescription`,
`NSAppleMusicUsageDescription` и `NSFaceIDUsageDescription` объявляйте только
тогда, когда приложение само использует соответствующий API: текст ключа
описывает, что приложение делает с данными.

Условия использования — [лицензия](LICENSE).
