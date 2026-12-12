# Retail Sales Analysis

## О проекте / About project 

Анализ данных о продажах интернет-магазина за 2009-2011 годы. Проведен полный анализ данных: от первичной разведки, восстановления "пробелов" в базе данных до финальных аналитических выводов. Проект демонстрирует работу с реальным датасетом и проблемой качества данных (пропущенные строки, разный/нестандартный формат данных) с построением воспроизводимого пайплайна с помощью Python и SQL. 

Analysis of an online store's sales data from 2009 to 2011. A comprehensive analysis was conducted, spanning from initial data exploration and filling in data gaps to deriving final analytical insights. The project involved working with a real-world dataset and addressing data quality issues (such as missing values and inconsistent or non-standard formats) while building a reproducible pipeline using Python and SQL.

## Источник Данных / Data Source

Online Retail II (UCI Machine Learning Repository), период: 01.12.2009 – 09.12.2011

Online Retail II (UCI Machine Learning Repository), period: 01.12.2009 – 09.12.2011

## Data Quality

Исходный датасет содержал ряд проблем качества данных: пропущенные Customer ID (22.77% строк), нестандартные товарные коды (0.70%), отсутствующие описания товаров (0.41%) и неконсистентное форматирование стран (1.98%). Каждая проблема была исследована, задокументирована и обработана через систему булевых флагов (без физического удаления строк), сохраняющих гибкость для разных типов анализа. 
Полный отчёт — в [data_quality_report.md](reports/data_quality_report.md).

The initial dataset presented several data quality issues: missing Customer IDs (22.77% of rows), non-standard product codes (0.70%), missing product descriptions (0.41%), and inconsistent country formatting (1.98%). Each issue was investigated, documented, and handled using a system of Boolean flags—without physically removing rows—thereby maintaining flexibility for various types of analysis.
Full report - in [data_quality_report.md](reports/data_quality_report.md).

## Ключевые выводы / Key Points

**Продажи и сезонность**

1. Большая часть выручки по дням недели приходится на четверг (20.48 %), наименьшая - на субботу (0.05 %), вероятно, в этот день магазин был почти закрыт.
2. Самый прибыльный сезон - последний квартал года (окт-дек). 
3. Самый большой средний чек в году приходится на декабрь (в обоих годах, средняя чек выше 735), наименьший - в феврале и мае 2010 года (ниже 330).

**География**

4. Большая часть выручки приходится на United Kingdom (85.7 % выручки), наименьшая доля у Nigeria (<0.01%).
5. Лидер по чистой выручке (с вычетом отмен) - REGENCY CAKESTAND 3 TIER (327 813.65).

**Потери**

6. Соотношение отмененных продаж к общим продажам - 7.28 %, соотношение списанных долгов к общим продажам - 0.7 %, вместе - 7.98 %. Чистая выручка - 19 287 250.57 (92.02 % от продаж).

**Клиенты**

7. Зарегистрированные клиенты (5881) сделали 36 975 заказов, гости — 8 355 (без отменённых заказов и списаний).
8. Средний чек зарегистрированного клиента выше: 479.88 против 385.17 у гостя (на 24.6 %).

**Sales and Seasonality**

1. The largest share of revenue by day of the week occurs on Thursday (20.48%), while the smallest share is on Saturday (0.05%)—likely because the store was mostly closed on that day.
2. The most profitable season is the final quarter of the year (October–December).
3. The highest average transaction value (average ticket size) occurs in December (in both years, the average ticket exceeds 735), while the lowest occurs in February and May 2010 (below 330).

**Geography**

4. The United Kingdom accounts for the majority of revenue (85.7%), while Nigeria accounts for the smallest share (<0.01%).
5. The top product by net revenue (after accounting for cancellations) is the "REGENCY CAKESTAND 3 TIER" (327,813.65).

**Losses**

6. The ratio of cancelled sales to total sales is 7.28%, and the ratio of written-off debts to total sales is 0.7%, totaling 7.98%. Net revenue stands at 19,287,250.57 (92.02% of total sales).

**Customers**

7. Registered customers (5,881) placed 36,975 orders, while guests placed 8,355 (excluding cancelled orders and write-offs).
8. The average ticket size for a registered customer is higher: 479.88 versus 385.17 for a guest (24.6% higher).

## Структура репозитория / Repository Structure

```
.
├── data
│   ├── processed
│   │   ├── filtered_combined.parquet
│   │   └── retail_cleaned.parquet
│   └── raw
│       └── online_retail_II.xlsx
├── drafts
│   └── Data Quality.txt
├── notebooks
│   └── 01_cleaning_eda.ipynb
├── README.md
├── reports
│   ├── data_quality_report.md
│   └── summary_report.xlsx
├── requirements.txt
├── scripts
│   └── setup_env.sh
└── sql
    └── queries.sql
```

## Как запустить / How to Launch

```bash
git clone https://github.com/8803038/retail-sales.git
cd retail-sales
bash scripts/setup_env.sh
source venv/bin/activate
jupyter notebook
```

Откройте `notebooks/01_cleaning_eda.ipynb` и выполните `Kernel → Restart Kernel and Run All Cells`. Ноутбук создаст:
- `data/processed/retail_cleaned.parquet` — очищенные данные;
- `data/processed/retail.db` — база SQLite для запросов из `sql/queries.sql`;
- `reports/summary_tables.xlsx` — таблицы с результатами запросов.

Open `notebooks/01_cleaning_eda.ipynb` and execute `Kernel → Restart Kernel and Run All Cells`. The notebook will create:
- `data/processed/retail_cleaned.parquet` — cleaned data;
- `data/processed/retail.db` — SQLite database for queries from `sql/queries.sql`;
- `reports/summary_tables.xlsx` — tables with query results.

## Stack

- **Excel** — первичная разведка, сводные таблицы, графики итогового отчёта / initial exploration, pivot tables, charts for the final report
- **Python (pandas)** — очистка и профилирование данных / data cleaning and profiling
- **Parquet (pyarrow)** — быстрое хранение очищенных данных / efficient storage for cleaned data
- **SQLite + SQL** — аналитические запросы (CTE, оконные функции) / analytical queries (CTEs, window functions)
- **Bash, Git** — окружение, версионирование / environment management, version control
- **Jupyter, Ruff** — исследование и контроль качества кода / data exploration and code quality control