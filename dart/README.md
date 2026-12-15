# Rhyming Words API - Dart/Flutter Client

Rhyming Words finds matching rhymes for any query word, returning a list of rhyming words and a total match count. Paid plans can adjust the maximum number of rhymes returned.

[![pub package](https://img.shields.io/pub/v/apiverve_wordrhymes.svg)](https://pub.dev/packages/apiverve_wordrhymes)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)

This is the Dart/Flutter client for the [Rhyming Words API](https://apiverve.com/marketplace/wordrhymes?utm_source=dart&utm_medium=referral&utm_content=readme).

## Installation

Add this to your `pubspec.yaml`:

```yaml
dependencies:
  apiverve_wordrhymes: ^1.2.8
```

Then run:

```bash
dart pub get
# or for Flutter
flutter pub get
```

## Usage

```dart
import 'package:apiverve_wordrhymes/apiverve_wordrhymes.dart';

void main() async {
  final client = WordrhymesClient('YOUR_API_KEY');

  try {
    final response = await client.execute({
      'word': 'blue',
      'limit': 10
    });

    print('Status: ${response.status}');
    print('Data: ${response.data}');
  } catch (e) {
    print('Error: $e');
  }
}
```

## Response

```json
{
  "status": "ok",
  "error": null,
  "data": {
    "word": "blue",
    "rhymeCount": 10,
    "totalRhymes": 477,
    "rhymes": [
      "flew",
      "crew",
      "do",
      "drew",
      "due",
      "few",
      "grew",
      "into",
      "knew",
      "new"
    ]
  }
}
```

## API Reference

- **API Home:** [Rhyming Words API](https://apiverve.com/marketplace/wordrhymes?utm_source=dart&utm_medium=referral&utm_content=readme)
- **Documentation:** [docs.apiverve.com/ref/wordrhymes](https://docs.apiverve.com/ref/wordrhymes?utm_source=dart&utm_medium=referral&utm_content=readme)

## Authentication

All requests require an API key. Get yours at [apiverve.com](https://apiverve.com?utm_source=dart&utm_medium=referral&utm_content=readme).

## License

MIT License - see [LICENSE](LICENSE) for details.

---

Built with Dart for [APIVerve](https://apiverve.com?utm_source=dart&utm_medium=referral&utm_content=readme)
