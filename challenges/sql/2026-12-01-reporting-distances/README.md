# Reporting distances

The `employees` table is an organizational hierarchy: `manager_id` references another employee, and `NULL` means the employee is at the top level.

Write a query that returns every manager/report pair reachable through one or more management links. For each pair, return:

- `manager_id`
- `report_id`
- `levels_below` — `1` for a direct report, `2` for a report of a report, and so on

Do not return a person as their own report. Sort by `manager_id`, `report_id`. Create a temporary view named `answer`.

```sh
npm test
```

## Example

Given `A` manages `B`, and `B` manages `C`, the result includes:

| manager_id | report_id | levels_below |
| --- | --- | --- |
| A | B | 1 |
| A | C | 2 |
| B | C | 1 |
