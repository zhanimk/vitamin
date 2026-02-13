# Инструкция 
## Локальный запуск
```bash
flutter test
```
## Имеющиеся тесты
### Unit-тесты
- **Email-валидация:**
  - `returns error string for invalid email`
  - `returns null for valid email`
- **Пароль-валидация:**
  - `returns error string for invalid password`
  - `returns null for valid password`
### Integration-тест
- **Добавление и удаление из избранного:**
  - `adds and removes product from wishlist`
- **Добавление и удаление из корзины:**
  - `adds and removes product from cart`
- **Добавление и удаление адреса:**
  - `adds and removes address`
### UI-тесты
- **Проверка начального экрана:**
  - `welcomes user and shows login button`
- **Проверка входа в систему:**
  - `logs in user and navigates to home screen`
- **Проверка регистрации:**
  - `registers user and navigates to home screen`
## Необходимые данные
Для запуска тестов не требуются специальные данные или учетные записи. Все необходимые данные мокируются.
