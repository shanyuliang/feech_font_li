## Command to update dependencies

Use `flutter packages get` to fetch new packages.

## Command to publish the package

Use `dart pub publish` to publish new packages. Before that, make sure you have push the code to the main branch.

## How to generate the generated classes

```shell
dart run build_runner build
```

## Example usage

The font is registered by the package and can be used with the `LiShu` family:

```dart
Text(
  '你好，世界',
  style: const TextStyle(
    fontFamily: 'LiShu',
    package: 'feech_font_li',
  ),
)
```

```dart
Text(
  '你好，世界',
  style: const TextStyle(
    fontFamily: 'packages/feech_font_li/LiShu',
  ),
)
```

## Additional information

Contact me via shanyuliang@gmail.com
