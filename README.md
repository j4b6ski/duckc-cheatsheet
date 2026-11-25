[PDF](cpp-to-duckling.pdf) · [Source](cpp-to-duckling.md)

```sh
pandoc cpp-to-duckling.md -f gfm -t html5 |
  SOURCE_DATE_EPOCH=0 PYTHONHASHSEED=0 weasyprint -e utf-8 - cpp-to-duckling.pdf
```
