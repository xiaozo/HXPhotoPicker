```swift
dependencies: [
    .package(url: "https://github.com/SilenceLove/HXPhotoPicker.git", .upToNextMajor(from: "5.0.4"))
]
```

```
1.Sources/HXPhotoPicker/Core/Util/PhotoManager.swift
 var indicatorType: IndicatorType = .system
->  var indicatorType: IndicatorType = .circle
```