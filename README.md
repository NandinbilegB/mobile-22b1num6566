# ShopLite — Мобайл апп хөгжүүлэлт (Flutter)

**Нэр:** Б.Нандинбилэг  
**Оюутны код:** 22b1num6566

Энэ репозиторид 6 долоо хоногийн турш бүх лабораторийн кодоо хадгална.

## Төслийн бүтэц

```text
starter/
├── README.md
├── screenshots/
│   ├── flutter_doctor.png
│   └── shoplite.png
├── lab1_dart/
│   ├── lib/
│   └── test/
└── shoplite/
    ├── android/
    ├── lib/
    │   └── main.dart
    ├── web/
    ├── pubspec.yaml
    └── ...
```

## Код хадгалах

Лаборатори бүрийн төгсгөлд GitHub-д кодоо хадгална.

```bash
git add .
git commit -m "Lab 1: Dart модель, ShopLite апп"
git push
git tag v0.1
git push origin v0.1
```

Push хийсний дараа GitHub-ийн **Actions** табаас автомат тестийн үр дүнг шалгана.

**Анхаарах зүйл:** `lab1_dart/test/` болон `.github/` хавтасны файлуудыг өөрчлөхгүй.

---

# Лаборатори 1

## Flutter орчны тохиргоо

Flutter SDK болон Android SDK тохиргоог хийж, `flutter doctor` командаар шалгасан.

![Flutter Doctor](screenshots/flutter_doctor.png)

## ShopLite апп

`flutter create shoplite` командаар Flutter апп үүсгэж, Chrome дээр ажиллуулж шалгасан.

![ShopLite App](screenshots/shoplite.png)

## C. lab1_dart

Dart-ийн үндсэн 5 даалгавар болон бонус B1-ийг гүйцэтгэсэн.

**Үндсэн тест:**

```bash
dart test test/lab1_test.dart
```

Үр дүн: **25 / 25 — All tests passed!**

**Бонус B1:**

```bash
dart test test/bonus_test.dart
```

Үр дүн: **All tests passed!**

**Нийт тест:**

```bash
dart test
```

Үр дүн: **26 / 26 — All tests passed!**

**Кодын шинжилгээ:**

```bash
dart analyze
```

Үр дүн: **No issues found!**

Мөн `dart run` командаар програмыг амжилттай ажиллуулж, даалгавруудын үр дүнг шалгасан.

---

## D2. Төслийн бүтэц

**1. `lib/main.dart`-д ямар классууд байна? Аль нь StatelessWidget, аль нь StatefulWidget вэ?**

`main.dart` файлд `ShopLiteApp`, `MyHomePage`, `_MyHomePageState` гэсэн 3 класс байна.

- `ShopLiteApp` нь `StatelessWidget` бөгөөд аппын үндсэн тохиргоо, theme болон нүүр хуудсыг тодорхойлно.
- `MyHomePage` нь `StatefulWidget` бөгөөд өөрчлөгдөх төлөвтэй нүүр хуудсыг үүсгэнэ.
- `_MyHomePageState` нь `MyHomePage`-ийн төлөвийг хадгалж, сагсны тоог удирдана.

**2. `pubspec.yaml`-д ямар сангууд байна?**

`pubspec.yaml` файл нь төслийн нэр, хувилбар, хамааралтай сангууд болон бусад тохиргоог тодорхойлдог.

`dependencies` хэсэгт Flutter SDK-ийн `flutter` сан болон `cupertino_icons` зэрэг сангууд, `dev_dependencies` хэсэгт тест хийхэд ашиглах `flutter_test`, кодын дүрэм шалгах `flutter_lints` зэрэг сангууд байна.

**3. `android/` хавтас юунд хэрэгтэй вэ? Та ихэвчлэн аль хавтсанд код бичих вэ?**

`android/` хавтас нь Flutter аппыг Android төхөөрөмж дээр ажиллуулахад шаардлагатай платформын тохиргоо болон native Android файлуудыг агуулна.

Би ихэвчлэн аппын үндсэн кодоо `lib/` хавтсанд, тухайлбал `lib/main.dart` файлд бичнэ.

---

## D3. ShopLite аппын хэрэгжүүлэлт

Дараах шаардлагуудыг хэрэгжүүлсэн.

- Аппын нэрийг `ShopLite` болгож өөрчилсөн.
- AppBar-ийн гарчгийг `ShopLite — Сагс` болгосон.
- Сагсанд байгаа барааны тоог харуулсан.
- Нэмэх болон хасах товч нэмсэн.
- Тоо 0-ээс бага болохоос хамгаалсан.
- Тоо 10 хүрэхэд нэмэх товчийг идэвхгүй болгосон.
- 10 барааны хязгаарт хүрсэн үед анхааруулах текст харуулдаг болгосон.
- Refresh товчоор тоог 0 болгох үйлдэл нэмсэн.
- `flutter test` командаар Widget тестүүдийг шалгасан.

**Widget тестийн үр дүн:**

```bash
flutter test
```

Үр дүн: **6 / 6 — All tests passed!**

---

## D4. Hot reload ба hot restart

Hot reload болон hot restart-ийн ялгааг туршиж үзсэн.

| Өөрчлөлт | Hot reload (`r`) | Hot restart (`R`) |
|---|---|---|
| AppBar-ийн гарчгийг өөрчлөх | Гарчиг шууд өөрчлөгдөнө | Гарчиг өөрчлөгдөнө |
| Seed өнгийг солих | Өнгө шууд өөрчлөгдөнө | Өнгө өөрчлөгдөнө |
| Тоолуурын анхны утгыг 0-ээс 5 болгох | Өмнөх State хадгалагдаж, утга хэвээр үлдэнэ | State шинээр үүсэж, тоолуур 5 болно |
| `main()` дотор `print('start');` нэмэх | `main()` дахин ажиллахгүй | `main()` дахин ажиллаж, `start` хэвлэгдэнэ |

**Дүгнэлт:**

Hot reload хийх үед аппын одоогийн State хадгалагддаг тул тоолуурын утга хэвээр үлдэнэ. Харин hot restart хийхэд апп дахин эхэлж, State шинээр үүсдэг тул тоолуур анхны утгадаа шилжинэ.

Мөн `main()` функц hot reload үед дахин ажиллахгүй, харин hot restart үед дахин ажиллаж `start` гэсэн текстийг Terminal дээр хэвлэнэ.

---

**Лаборатори 1 — Дууссан.**
