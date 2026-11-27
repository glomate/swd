### Автоматизована перевірка норм кодування програмного коду

Лабораторна робота №4. Репозиторій: `Laboratory-work-4`, гілка `laboratory-work-4`.

Файли `*.yml` також скопійовано до `.github/workflows/` (GitHub запускає лише звідти).

## 2.2 Версії програмного забезпечення

Файл: [PrintSoftwareVersions.yml](PrintSoftwareVersions.yml). За UML-діаграмою розгортання:

- робота `PrintLanguageVersions` (рівень обробки даних, BL): Node.js, npm, js-aruco2;
- робота `PrintDBMSVersions` (рівень доступу до даних, AL): PostgreSQL; виконується після першої (`needs`).

Результат: ![ПЗ](PrintSoftwareVersionsResult.jpg) ![СУБД](PrintDBMSVersionsResult.jpg)

## 2.3 Норми кодування схеми даних (SQL, sqlfluff, діалект PostgreSQL)

Файл: [DataSchemaCodeConvention.yml](DataSchemaCodeConvention.yml). Матриця з двох файлів, тож один запуск дає обидва експерименти.

- Експеримент 1: [DataSchema.sql](DataSchema.sql) — порушень немає (`All Finished!`). Знімок: ![](DataSchemaCodeConventionResult.jpg)
- Експеримент 2: [DataSchemaModified.sql](DataSchemaModified.sql) — малі літери ключових слів, табуляції, зайві пропуски, немає `;`. Знімок: ![](DataSchemaModifiedCodeConventionResult.jpg)

## 2.4 Норми кодування програмного модуля (JavaScript, Biome)

Мова — JavaScript (Node.js, за UML-діаграмою). Файл: [ProgramCodeConvention.yml](ProgramCodeConvention.yml).

- Експеримент 1: [ProgramCode.js](ProgramCode.js) — порушень немає. Знімок: ![](ProgramCodeConventionResult.jpg)
- Експеримент 2: [ProgramCodeModified.js](ProgramCodeModified.js) — `var`, одинарні лапки, відсутні `;`, зайві пробіли, невикористана змінна. Знімок: ![](ProgramCodeModifiedCodeConventionResult.jpg)

## Висновок

Перевірка норм кодування виконується автоматично при кожному `push`; код завершення лінтера (0 або ненульовий) визначає успіх чи невдачу workflow.
