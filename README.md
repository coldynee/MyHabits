# MyHabits

[![Swift](https://img.shields.io/badge/Swift-5.9-orange.svg)](https://swift.org)
[![iOS](https://img.shields.io/badge/iOS-16.0+-blue.svg)](https://developer.apple.com/ios/)
[![UIKit](https://img.shields.io/badge/UIKit-100000?logo=uikit&logoColor=white)](https://developer.apple.com/documentation/uikit)

**MyHabits** — iOS-приложение для отслеживания полезных привычек. Помогает формировать ежедневные ритуалы и следить за прогрессом.

## Возможности

- **Список привычек** — все привычки в виде коллекции с тенями и скруглёнными углами
- **Создание привычки** — название, цвет (встроенный UIColorPicker) и время выполнения
- **Ежедневная отметка** — нажатие на круглый индикатор отмечает выполнение, кнопка блокируется до следующего дня
- **Прогресс дня** — UIProgressView показывает процент выполненных привычек
- **История активности** — таблица с датами выполнения и галочками, относительное форматирование ("Сегодня", "Вчера")
- **Редактирование и удаление** — полное управление привычками с подтверждением удаления
- **Сохранение данных** — UserDefaults + Codable

## Технологии

- UIKit (кодовая вёрстка, AutoLayout)
- UICollectionView / UITableView
- Протоколы и делегаты
- NotificationCenter
- UserDefaults + Codable
- DateFormatter / Calendar

## Требования

- Xcode 15.0+
- iOS 16.0+
- Swift 5.9

## Лицензия

Образовательный проект.
