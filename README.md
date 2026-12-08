# Library Management System — SQL Analytics

Кітапхананы басқару жүйесіне арналған MySQL 8.0+ SQL жобасы. Жоба бастапқы `SQL.sql` файлындағы 40 `SELECT` сұранысын тақырыптар бойынша 6 файлға бөледі.

## Жоба құрылымы

```text
library-management-system/
├── README.md
├── docs/
│   ├── project_brief.md
│   └── database_documentation.md
├── database/
│   └── README.md
├── queries/
│   ├── 01_basic_queries.sql
│   ├── 02_filtering.sql
│   ├── 03_aggregation.sql
│   ├── 04_joins.sql
│   ├── 05_case_update_delete.sql
│   └── 06_business_analysis.sql
├── results/
│   ├── query_results/
│   └── analysis_summary.md
└── presentation/
    └── README.md
```

## 40 сұраныстың бөлінуі

| SQL файлы | Есептер | Саны |
|---|---:|---:|
| `01_basic_queries.sql` | 1–14 | 14 |
| `02_filtering.sql` | 15–17 | 3 |
| `03_aggregation.sql` | 18–22 | 5 |
| `04_joins.sql` | 23–30 | 8 |
| `05_case_update_delete.sql` | 31–36 | 6 |
| `06_business_analysis.sql` | 37–40 | 4 |
| **Барлығы** | **1–40** | **40** |

## Қолдану

1. MySQL 8.0 немесе одан жоғары нұсқасын пайдаланыңыз.
2. `library_db` дерекқорын және бастапқы кестелерді дайындаңыз.
3. MySQL Workbench ішінде `queries/` қалтасындағы SQL файлдарын ашып орындаңыз.
4. Нәтижелерді `results/query_results/` ішіне сақтаңыз.

> Ескерту: берілген бастапқы файлда тек `SELECT` сұраныстары бар. `CREATE TABLE`, `INSERT`, constraints SQL-дері, ERD және PDF презентация берілмегендіктен, бұл архивке ойдан жасалып қосылған жоқ. Сондай-ақ `05_case_update_delete.sql` атауы бастапқы құрылымнан сақталды, бірақ оның ішіндегі 31–36 сұраныстар да `SELECT` болып табылады.
