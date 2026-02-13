# Инструкция по тестированию
Этот документ описывает, как запускать тесты в проекте и какие сценарии они покрывают.
## Локальный запуск
```bash
flutter test
```
### Unit-тесты
- **Email-валидация:**
  - `returns error string for invalid email`
  - `returns null for valid email`
- **Пароль-валидация:**
  - `returns error string for invalid password`
  - `returns null for valid password`
### Integration-тесты
- **Управление планом приема витаминов:**
  - `adds a vitamin to the plan`
  - `removes a vitamin from the plan`
  - `toggles the taken status of a vitamin`
### UI-тесты
- **Проверка начального экрана:**
  - `welcomes user and shows login button`
- **Добавление витамина через UI:**
  - `adds a vitamin through the UI`
- **Проверка входа в систему:**
  - `logs in user and navigates to home screen`
- **Проверка регистрации:**
  - `registers user and navigates to home screen`
## Необходимые данные
Для запуска тестов не требуются специальные данные или реальные учетные записи. Вся внешняя логика (например, аутентификация через Firebase) и работа с API мокируется, что обеспечивает стабильность и независимость тестов от внешних сервисов.