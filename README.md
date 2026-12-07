<div align="center">

<img src="docs/assets/truckstart-banner.svg" alt="TruckStart USA — работа за рулём с ясными цифрами" width="100%">

# TruckStart USA

**Инструменты для водителя: считай доход, сравнивай предложения и проверяй договор до подписания.**

[![Flutter](https://img.shields.io/badge/Flutter-02569B?logo=flutter&logoColor=white)](https://flutter.dev/)
[![Dart](https://img.shields.io/badge/Dart-0175C2?logo=dart&logoColor=white)](https://dart.dev/)
[![Platform](https://img.shields.io/badge/platform-Web%20%7C%20Android%20%7C%20iOS-informational)](#запуск)

<a href="https://github.com/mosaicin/usa/issues/new">
  Предложить функцию
</a>
·
<a href="https://github.com/mosaicin/usa/issues">
  Сообщить о проблеме
</a>

</div>

---

## Зачем TruckStart USA

Трудно принять решение по перегруженным ставкам и мелкому шрифту договора.
TruckStart превращает ключевые цифры предложения в понятную месячную оценку.

| Функция | Что делает |
|---|---|
| **Расчёт дохода** | Считает оплату за оплаченные мили с учётом введённых расходов |
| **Сравнение предложений** | Показывает разницу между двумя вариантами до налогов |
| **Проверка перевозчика** | Ведёт к официальным базам FMCSA и объясняет, что проверить |
| **Чек-лист договора** | Помогает не пропустить ставку, удержания и оплату простоя |

<div align="center">

### Сравнивай предложения до подписания

<img src="docs/assets/feature-comparison.svg" alt="Сравнение двух предложений о работе" width="49%">
<img src="docs/assets/feature-carrier.svg" alt="Проверка перевозчика в базах FMCSA" width="49%">

### Не пропускай важные условия договора

<img src="docs/assets/feature-contract.svg" alt="Чек-лист проверки договора" width="49%">

</div>

## Почему проект стоит попробовать

- Быстрое и понятное мобильное UX
- Без скрытых расчётов и обещаний заработка
- Ссылки на официальные источники проверки компании
- Основан на реальных вопросах водителей перед подписанием
- Легко развивать: Flutter, единый код и понятная структура

## Roadmap

- [ ] Сохранение и сравнение нескольких предложений
- [ ] История расчётов
- [ ] Автоматическая проверка перевозчиков через API
- [ ] Расчёт налогов и рабочих расходов
- [ ] Тёмная тема
- [ ] Английская и русская локализация
- [ ] Экспорт расчёта в PDF или изображение

Предлагайте следующую функцию в
[GitHub Issues](https://github.com/mosaicin/usa/issues).

## Запуск

### Требования

- Flutter SDK
- Chrome для веб-запуска или настроенный Android/iOS-эмулятор

### Локальная разработка

```bash
flutter pub get
flutter run -d chrome
```

Для генерации платформенных папок:

```bash
flutter create --platforms android,ios,web .
```

### Тесты

```bash
flutter test
```

## Важная информация

Расчёт исключает налоги, льготы, неоплаченные мили, detention, layover и любые
расходы, которые пользователь не указал. Результат — оценка до налогов, а не
гарантия заработка.

Приложение пока не проверяет перевозчиков автоматически. Для ручной проверки:

- [FMCSA SAFER](https://safer.fmcsa.dot.gov/)
- [Licensing & Insurance](https://li-public.fmcsa.dot.gov/)

## Поддержать проект

TruckStart USA создаётся как независимый open-source инструмент. Поддержка
поможет оплачивать хостинг, тестирование на устройствах и разработку следующих
функций.

<div align="center">

<a href="https://github.com/mosaicin/usa/issues/new?title=Поддержать%20проект">
 <img src="https://img.shields.io/badge/Поддержать-проект-176B5B?style=for-the-badge&logo=github-sponsors&logoColor=white" alt="Поддержать проект">
</a>

</div>

> Наиболее полезные способы участия:
> звезда репозитория, тестирование, issue с ошибкой или pull request.

## Участие

Pull request-ы приветствуются:

1. Сделайте fork репозитория
2. Создайте ветку: `git checkout -b feature/my-feature`
3. Зафиксируйте изменения: `git commit -m "Добавлена новая функция"`
4. Отправьте ветку: `git push origin feature/my-feature`
5. Откройте pull request

---

<div align="center">

Если проект полезен — поставьте репозиторию ⭐

</div>
