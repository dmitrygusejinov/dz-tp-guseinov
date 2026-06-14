# Docker. Bash

Проект генерирует CSV-файл и создаёт по нему HTML-отчёт в отдельных Docker-контейнерах.

## Запуск

```bash
chmod +x run.sh
./run.sh build_generator
./run.sh build_reporter
./run.sh run_generator
./run.sh run_reporter
```

После запуска в папке `data` появятся файлы `data.csv` и `report.html`.

## Команды

```bash
./run.sh build_generator
./run.sh run_generator
./run.sh create_local_data
./run.sh build_reporter
./run.sh run_reporter
./run.sh structure
./run.sh clear_data
./run.sh inside_generator
./run.sh inside_reporter
```
