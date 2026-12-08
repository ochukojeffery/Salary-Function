# Salary-Function

A Python notebook that explores the San Francisco employee salary dataset (2011–2018) and builds a robust employee lookup tool on top of it. Given an employee's name, the tool returns their pay records across all years, and can export those records to a CSV inside a zipped folder named **Employee Profile**.

## Contents

- `sf-salary.ipynb` – the full notebook (exploration, lookup function, dictionary processing, error handling, export)
- `Total.csv` – the dataset (not included here; see [Dataset](#dataset))

## Dataset

The notebook uses the *2011–2018 Salaries for San Francisco* dataset (`Total.csv`). Each row is one employee in one year.

| Column | Description |
|---|---|
| `EmployeeName` | Name of the employee |
| `JobTitle` | Job title for that year |
| `BasePay` | Base salary |
| `OvertimePay` | Overtime pay |
| `OtherPay` | Other pay |
| `Benefits` | Benefits value |
| `TotalPay` | Total pay (without benefits) |
| `TotalPayBenefits` | Total pay including benefits |
| `Year` | Year of the record |

Place `Total.csv` in the same folder as the notebook before running it.

## What the notebook does

### 1. Exploratory data analysis
- Loads the data with pandas and checks its shape, types and summary statistics.
- Converts `BasePay`, `OvertimePay`, `OtherPay` and `Benefits` to numeric (non-numeric text such as "Not Provided" becomes `NaN`).
- Lists the years covered, shows yearly averages, and counts distinct job titles per year.
- Visualises the `TotalPay` and `BasePay` distributions (KDE plot) and average `TotalPay` by year (bar plot) using seaborn.

### 2. Employee lookup function
`get_employee_details(name)` takes an employee's name and returns all of that employee's records, one dictionary per year, sorted by year.

- Matching ignores letter case and extra spaces.
- Raises a clear error for empty or invalid input, or for a name that is not found.

### 3. Dictionary-based processing
- Builds `employee_dict`, where the key is the normalised (uppercase, single-spaced) employee name and the value is a list of that employee's yearly records.
- Builds `employee_summary`, giving each employee's years worked and total earned.
- The lookup function was refactored to use the dictionary for fast access.

### 4. Error handling
- `load_salary_data()` handles a missing file, an empty file, parse errors and permission errors, and checks that all required columns exist.
- `build_employee_dict()` skips rows with missing names instead of crashing.
- `get_employee_details()` raises `TypeError`, `ValueError` or `LookupError` as appropriate, and suggests close matches when a name isn't found (e.g. "Did you mean…?").
- `safe_lookup()` wraps the lookup and prints errors instead of raising them.
- A test loop covers valid names, a misspelling, empty strings, a number, `None` and an unknown name.

### 5. Export to CSV in a zipped folder
`export_employee_profile(name)` looks up an employee and writes their records to a CSV (e.g. `JOANNE_HAYES_WHITE_details.csv`) inside a folder called `Employee Profile`, which is saved as `Employee Profile.zip`. It returns the full path of the zip file.

## Requirements

- Python 3
- numpy
- pandas
- seaborn
- matplotlib
- Jupyter Notebook or JupyterLab

Install the dependencies with:

```bash
pip install numpy pandas seaborn matplotlib jupyter
```

## Usage

1. Clone the repository and place `Total.csv` next to the notebook.
2. Open `sf-salary.ipynb` and run the cells from top to bottom.
3. Look up an employee:

```python
details = get_employee_details("joanne hayes-white")
for record in details:
    print(record)
```

4. Handle errors gracefully:

```python
safe_lookup("zzz")   # prints an error message and returns None
```

5. Export an employee profile:

```python
path = export_employee_profile("joanne hayes-white")
print("Saved to:", path)   # Employee Profile.zip
```

## Notes

- Run the notebook cells in order: the final `get_employee_details` depends on `employee_dict` and `normalise`, which are defined in earlier cells.
- The first data-loading cell reads from a Kaggle path (`../input/...`). Later cells read `Total.csv` from the local folder, so use the local path when running outside Kaggle.

## Author

Ochuko Jeffery Obavbonovbe
