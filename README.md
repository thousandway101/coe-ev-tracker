# Singapore COE and EV Adoption Tracker

Electric cars rose from 11.7% of new car registrations in 2022 to 45.0% in 2025.

## Key findings
- **EV growth:** electric cars make up 66% of new cars so far in 2026.
- **COE:** registrations follow the COE quota (correlation 0.96) more closely than the COE price (0.62).
- **Brands:** BYD gained the most share (+3.9 points). B.M.W. lost the most (-4.6 points).

## Dashboards
Interactive Tableau version: https://public.tableau.com/app/profile/tim.rock1852/viz/SGElectricalcaradoption/Dashboard1?publish=yes

### Electric cars rose from 12% to over 60% of new cars
*Electric share of new car registrations. Source: LTA*

![Charts of electric car share by month and by year](images/ev_growth.png)

### Registrations rose as the COE quota rose
*Monthly COE premiums, car quota and new car registrations. Source: LTA*

![Line charts of COE premiums, quota and registrations](images/coe_supply.png)

### BYD overtook Toyota to lead Singapore's new car market
*Share of new car registrations, 3-month rolling. Source: LTA*

![Line chart of new car market share by brand, with BYD passing Toyota](images/brands.png)

## Tools
Python (pandas), SQL (SQLite), Power BI, Tableau

## How it works
1. Fetch data from the data.gov.sg API and LTA DataMall
2. Clean it in Python and load it into SQLite
3. Answer each question with SQL (see the `sql` folder)
4. Present the results in Power BI and Tableau

## Data notes
- LTA has labelled electric cars separately only since July 2022, so monthly EV analysis starts there.
- data.gov.sg registrations end in May 2025. Later months come from LTA DataMall.
- Monthly totals were checked against LTA's annual totals.

## Limits
This shows association, not cause. Rebates and car prices are not included.

## Run it yourself
1. Run `pip install -r requirements.txt`
2. Create a `.env` file containing `DATAGOV_API_KEY=your_key`
3. Open `coe_ev_tracker.ipynb` in Jupyter and run all cells