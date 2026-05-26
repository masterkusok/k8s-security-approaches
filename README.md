# Kubernetes Security Approaches

Комплексный практический проект по анализу и внедрению лучших практик безопасности Kubernetes.

## 📋 Описание

Проект демонстрирует:
- Аудит безопасности Kubernetes кластера с помощью CIS Benchmark
- Практические атаки на незащищенный кластер
- Внедрение многоуровневой защиты (Defense in Depth)
- Тестирование эффективности мер безопасности
- Использование современных инструментов (kube-bench, Trivy, Kyverno)

## 🎯 Результаты

- ✅ Выявлены и устранены критические уязвимости
- ✅ Внедрены Network Policies, Pod Security Standards, RBAC
- ✅ Настроен Kyverno для policy enforcement
- ✅ Проведено сканирование образов с Trivy
- ✅ Создан комплексный отчет с рекомендациями

## 🚀 Быстрый старт

```bash
# Запуск minikube
minikube start

# Развертывание приложения
make setup

# Аудит безопасности
make audit

# Применение мер защиты
make apply-security

# Тестирование атак
make attack-test
```

## 📁 Структура проекта

```
├── manifests/          # Kubernetes манифесты
│   ├── attacks/        # Тестовые атаки
│   └── security/       # Меры защиты
├── scripts/            # Автоматизация
│   ├── attacks/        # Скрипты атак
│   ├── audit/          # Аудит и сканирование
│   └── security/       # Применение защиты
├── logs/               # Результаты тестов
├── docs/               # Документация
└── REPORT.md           # Полный отчет
```

## 📊 Основные результаты

| Метрика | До | После |
|---------|-----|-------|
| Привилегированные поды | ❌ Разрешены | ✅ Заблокированы |
| Network Policies | ❌ Отсутствуют | ✅ Настроены |
| Security Context | ❌ Не применен | ✅ Применен |
| Policy Engine | ❌ Нет | ✅ Kyverno |
| Image Scanning | ❌ Нет | ✅ Trivy |

## 🛠️ Инструменты

- **kube-bench** - CIS Kubernetes Benchmark аудит
- **Trivy** - Сканирование уязвимостей образов
- **Kyverno** - Policy engine для Kubernetes
- **Falco** - Runtime security monitoring (документация)

## 📖 Документация

Полный отчет с детальным описанием: [REPORT.md](REPORT.md)

Включает:
- Архитектуру тестового стенда
- Результаты аудита безопасности
- Описание атак и их результаты
- Внедренные меры защиты
- Рекомендации по категориям
- План внедрения для компаний

## 🎓 Использованные стандарты

- CIS Kubernetes Benchmark
- MITRE ATT&CK for Kubernetes
- Kubernetes Security Best Practices
- NSA/CISA Kubernetes Hardening Guide

## 📝 Лицензия

MIT
