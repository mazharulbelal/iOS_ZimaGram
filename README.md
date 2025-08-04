# 📱 ZimaGram

ZimaGram is a lightweight **SwiftUI demo project** that fetches and displays a paginated list of social media-style posts using clean architecture principles. It showcases how to manage network abstraction, dependency injection, and Combine in a modern iOS app.

---

## 🧩 Features

- ✅ Fetch posts from API with pagination  
- 🔁 Pull-to-refresh and infinite scroll  
- 📶 Abstracted network clients (URLSession / Alamofire / Mock)  
- ⚠️ Graceful error handling and UI messaging  
- 🧪 Easily testable and modular code  
- 🔄 Support for real, mocked, and test APIs with **loose coupling**

---

## 🏗 Architecture

We use a **Clean MVVM Architecture** with the following layers:

```
App
│
├── Presentation (Screens, ViewModels)
├── Domain (Entities, UseCases, Protocols)
├── Data (DTOs, Repositories, API Clients)
└── Resources, Support, and Tests
```

This separation ensures:

- 🔁 Testability  
- 🧩 Loose coupling  
- 🧼 Clean code ownership  
- ♻️ Easy scalability and maintainability  

---

## 🧰 Tech Stack

- **Swift 5.9+**
- **SwiftUI** – UI rendering and state management  
- **Combine** – Reactive data pipelines  
- **URLSession** – Lightweight native networking  
- **Alamofire** – Advanced HTTP client for production use  
- **Custom MockClient** – Instant UI preview & offline testing  
- **Dependency Injection** – Through protocol conformance and factories  

---

## 🌐 Multiple Network Clients

We support **three interchangeable API clients**, all conforming to a common `APIClientProtocol`:

1. **URLSessionAPIClient** – Clean and lightweight, using `dataTaskPublisher`  
2. **AlamofireAPIClient** – Production-grade, great for handling advanced networking (auth, retries, etc.)  
3. **MockAPIClient** – Useful for previews, tests, and development without live APIs  

🔁 **Easily switchable** via `AppDIContainer` depending on `APIEnvironment`.

---

## ⚠️ Error Handling

All API errors are:

- Logged clearly
- Translated into user-friendly messages
- Displayed in the UI via `errorMessage` observable

This allows developers to trace issues, and users to stay informed.

---

## 📜 Pagination & Load More

- Controlled by the `PostsViewModel`  
- Loads 20 items per request  
- Automatically triggers fetch when user scrolls near the bottom  
- Pull-to-refresh via `refresh()` method  

```swift
func loadMoreIfNeeded(current product: Post?) {
  guard let index = posts.firstIndex(where: { $0.id == product?.id }),
        index >= posts.count - 5 else { return }
  fetch()
}
```

---

## 🧩 Loose Coupling

- All major modules are defined by **protocols**
- ViewModel doesn’t know if the data comes from API, database, or mock
- **Swap dependencies** at any time using `AppDIContainer`
- This enables fast testing, previewing, and switching API behavior

---

## 📘 Documentation

- ✅ Every major class and method is documented
- ✅ Logical file structure, grouped by domain boundaries
- ✅ Protocol-based abstractions encourage easy onboarding
- ✅ Code comments where helpful, no clutter

---

## 🚀 Getting Started

1. Clone the repo  
2. Open `ZimaGram.xcodeproj`  
3. Choose API mode in `APIEnvironment.swift`:
   ```swift
   enum APIEnvironment {
       static let current: APIEnvironmentOption = .live // or .mock
   }
   ```

---

## 📂 Folder Structure

```
ZimaGram/
├── App
├── Presentation
│   └── ViewModels, Views
├── Domain
│   └── UseCases, Entities, Repositories
├── Data
│   └── DTOs, API, Mappers
└── Resources, SupportingFiles, Tests
```

---

## 🧪 Future Scope

- Unit Tests for each layer  
- Offline caching via CoreData  
- Filtering / Sorting support  

---


Developed by **Md Mazharul Islam** – Senior iOS Engineer  
[LinkedIn](https://www.linkedin.com/in/mazharul-belal) | [Portfolio](https://mazharulbelal.github.io)



# 📱 ZimaGram

ZimaGram — это лёгкий **демо-проект на SwiftUI**, который получает и отображает список постов в стиле социальной сети с пагинацией, используя принципы чистой архитектуры. Он демонстрирует, как управлять сетевой абстракцией, внедрением зависимостей и Combine в современном iOS-приложении.

---

## 🧩 Возможности

* ✅ Получение постов из API с пагинацией
* 🔁 Pull-to-refresh и бесконечная прокрутка
* 📶 Абстрагированные сетевые клиенты (URLSession / Alamofire / Mock)
* ⚠️ Гибкая обработка ошибок с сообщениями для UI
* 🧪 Легко тестируемый и модульный код
* 🔄 Поддержка реальных, моковых и тестовых API с **слабым связыванием**

---

## 🏗 Архитектура

Мы используем **чистую MVVM-архитектуру** со следующими слоями:

```
App
│
├── Presentation (экраны, ViewModel’и)
├── Domain (сущности, UseCase’ы, протоколы)
├── Data (DTO, репозитории, API-клиенты)
└── Ресурсы, поддержка и тесты
```

Такое разделение обеспечивает:

* 🔁 Тестируемость
* 🧩 Слабую связность
* 🧼 Чистое владение кодом
* ♻️ Простое масштабирование и сопровождение

---

## 🧰 Технологии

* **Swift 5.9+**
* **SwiftUI** – отрисовка UI и управление состоянием
* **Combine** – реактивные потоки данных
* **URLSession** – лёгкий встроенный сетевой клиент
* **Alamofire** – продвинутый HTTP-клиент для продакшена
* **Custom MockClient** – для UI превью и офлайн тестов
* **Dependency Injection** – через протоколы и фабрики

---

## 🌐 Несколько сетевых клиентов

Мы поддерживаем **три взаимозаменяемых API-клиента**, реализующих общий `APIClientProtocol`:

1. **URLSessionAPIClient** – чистый и лёгкий, использует `dataTaskPublisher`
2. **AlamofireAPIClient** – продакшн-клиент, хорошо подходит для авторизации, повторов и т.д.
3. **MockAPIClient** – полезен для превью, тестов и разработки без живого API

🔁 **Легко переключается** через `AppDIContainer` в зависимости от `APIEnvironment`.

---

## ⚠️ Обработка ошибок

Все ошибки API:

* Ясно логируются
* Преобразуются в понятные пользователю сообщения
* Отображаются в UI через наблюдаемый `errorMessage`

Это помогает разработчикам отлаживать ошибки, а пользователям — оставаться в курсе.

---

## 📜 Пагинация и подгрузка

* Управляется `PostsViewModel`
* Загружает по 20 элементов за раз
* Автоматически вызывает fetch при прокрутке к низу
* Pull-to-refresh через метод `refresh()`

```swift
func loadMoreIfNeeded(current product: Post?) {
  guard let index = posts.firstIndex(where: { $0.id == product?.id }),
        index >= posts.count - 5 else { return }
  fetch()
}
```

---

## 🧩 Слабое связывание

* Все основные модули определены через **протоколы**
* ViewModel не знает, откуда поступают данные — из API, базы или моков
* **Замена зависимостей** в любой момент через `AppDIContainer`
* Это ускоряет тестирование, превью и изменение поведения API

---

## 📘 Документация

* ✅ Все основные классы и методы документированы
* ✅ Логичная структура файлов, сгруппированных по слоям
* ✅ Абстракции на протоколах упрощают адаптацию
* ✅ Комментарии — только по делу, без лишнего

---

## 🚀 Начало работы

1. Клонируйте репозиторий
2. Откройте `ZimaGram.xcodeproj`
3. Выберите режим API в `APIEnvironment.swift`:

```swift
enum APIEnvironment {
    static let current: APIEnvironmentOption = .live // или .mock
}
```

---

## 📂 Структура проекта

```
ZimaGram/
├── App
├── Presentation
│   └── ViewModels, Views
├── Domain
│   └── UseCases, Entities, Repositories
├── Data
│   └── DTOs, API, Mappers
└── Resources, SupportingFiles, Tests
```

---

## 🧪 Будущие планы

* Юнит-тесты для каждого слоя
* Оффлайн-кэширование через CoreData
* Поддержка фильтрации и сортировки

---

Разработано **Md Mazharul Islam** – старший iOS-разработчик
[LinkedIn](https://www.linkedin.com/in/mazharul-belal) | [Портфолио](https://mazharulbelal.github.io)




