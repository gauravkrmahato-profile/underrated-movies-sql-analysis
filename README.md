# Underrated Movie Analysis – "The Hidden Gems" Project

_A strategic analysis of movie ratings and user tags to identify high-quality, low-visibility content for streaming platform acquisition using SQL and Excel._

---

## 📌 Table of Contents
- <a href="#overview">Overview</a>
- <a href="#business-problem">Business Problem</a>
- <a href="#data-architecture">Data Architecture</a>
- <a href="#tools--technologies">Tools & Technologies</a>
- <a href="#project-structure">Project Structure</a>
- <a href="#key-insights--findings">Key Insights & Findings</a>
- <a href="#sql-techniques-utilized">SQL Techniques Utilized</a>
- <a href="#data-visualization">Data Visualization</a>
- <a href="#how-to-run-this-project">How to Run This Project</a>
- <a href="#author--contact">Author & Contact</a>

---
<h2><a class="anchor" id="overview"></a>Overview</h2>

This project simulates a **Content Acquisition Strategy** for a streaming platform. By analyzing a dataset of movie ratings, tags, and metadata, the goal was to identify "Hidden Gems"—movies with exceptional viewer satisfaction scores (>4.0) but low visibility (low review counts). These titles represent high-ROI opportunities for platform differentiation.

---
<h2><a class="anchor" id="business-problem"></a>Business Problem</h2>

Streaming services (like Netflix or Hulu) face high licensing costs for blockbuster hits. To maximize **Return on Investment (ROI)** and improve **User Retention**, platforms need to discover undervalued content.

**This project addresses:**
- **Discovery:** Finding high-quality movies that are buried under mass-market hits.
- **Genre Saturation:** Identifying which genres are overcrowded and where niche opportunities (e.g., "Dark Comedy") exist.
- **Ranking Strategy:** Eliminating popularity bias by ranking top performers *within* their specific genres.

---
<h2><a class="anchor" id="data-architecture"></a>Data Architecture</h2>

The project relies on a normalized relational schema consisting of three linked tables. I designed this structure to ensure data integrity and efficient querying.

![Database Schema Diagram](images/db_schema.png)

- **`movies`**: The central dimension table containing metadata (Title, Year, Genre).
- **`ratings`**: Fact table linking Users to Movies with a quantitative score.
- **`tags`**: Fact table providing qualitative user-generated descriptors.

---
<h2><a class="anchor" id="tools--technologies"></a>Tools & Technologies</h2>

- **MySQL:** Advanced data extraction, data cleaning, and complex querying.
- **Excel:** Pivot Tables and Charts for data visualization and pattern validation.
- **PowerPoint:** Presentation of business insights.
- **Git & GitHub:** Version control and portfolio management.

---
<h2><a class="anchor" id="project-structure"></a>Project Structure</h2>

```

Underrated-Movies-SQL-Analysis/
│
├── README.md               # Project documentation
├── sql_queries/            # Core analysis scripts
│   └── analysis_queries.sql
│
├── data/                   # Raw datasets (movies, ratings, tags)
│   ├── movies.csv
│   ├── ratings.csv
│   └── tags.csv
│
├── images/                 # Charts and schema diagrams
│   ├── db_schema.png
│   ├── dark_comedy_chart.png
│   └── excel_analysis_preview.png
│
└── powerpoint/             # Final presentation deck
    └── Strategic_Content_Analysis.pptx

```

---
<h2><a class="anchor" id="key-insights--findings"></a>Key Insights & Findings</h2>

1. The "Hidden Gem" Segment
By filtering for movies with **Avg Rating > 4.0** and **Reviews between 10-30**, I isolated a list of 50 high-potential titles.
* **Insight:** Dramas and Documentaries dominate this segment.
* **Action:** These titles are prime candidates for a "Recommended for You" algorithm update, as they drive satisfaction without requiring expensive marketing campaigns.

2. Market Saturation vs. Opportunity
* **Saturation:** "Comedy" and "Action" are the most reviewed genres, making it difficult for new titles to break through.
* **Opportunity:** "Dark Comedy" (identified via tag analysis) has a higher average rating retention than standard Comedy. This suggests a loyal, underserved audience niche.

![Dark Comedy Analysis](images/dark_comedy_chart.png)

3. Balanced Content Ranking
Using Window Functions (`DENSE_RANK`), I successfully ranked the top 3 movies per genre.
* **Result:** This removes the bias where only "Blockbuster Action" movies appear in "Top Rated" lists, ensuring a diverse catalog presentation.

---
<h2><a class="anchor" id="sql-techniques-utilized"></a>SQL Techniques Utilized</h2>

This project moves beyond basic selection to demonstrate intermediate-to-advanced SQL capabilities:

* **Window Functions:** Used `DENSE_RANK() OVER (PARTITION BY ...)` to create dynamic rankings within categories.
* **Common Table Expressions (CTEs):** Used `WITH` clauses to structure complex ranking logic for readability.
* **Complex Joins:** `INNER JOIN` across 3 tables (`movies`, `ratings`, `tags`) to link metadata with user sentiment.
* **Aggregations & Filtering:** Extensively used `GROUP BY` combined with `HAVING` clauses to filter calculated metrics.
* **Data Cleaning:** Used `DELETE` statements with subqueries to enforce referential integrity and remove orphan records.

---
<h2><a class="anchor" id="data-visualization"></a>Data Visualization</h2>

I utilized Microsoft Excel to visualize the aggregated data extracted from SQL. I was able to validate the SQL findings and graphically represent the gap between "Popular" and "Underrated" content.

![Excel Analysis Preview](images/excel_analysis_preview.png)
*Figure: Analyzing the correlation between Release Year and Average Rating using Excel Pivot Tables.*

---
<h2><a class="anchor" id="how-to-run-this-project"></a>How to Run This Project</h2>

1. **Clone the Repository:**
   ```bash
   git clone [repository-link]
   ```

2. **Set up Database:**
   - Open your MySQL Workbench or CLI.
   - Create the schema:
     ```sql
     CREATE DATABASE gems;
     ```

3. **Import Data:**
   - Load the CSV files located in the `data/` folder into the `movies`, `ratings`, and `tags` tables.

4. **Run Analysis:**
   - Open `sql_queries/analysis_queries.sql`.
   - Execute the script to reproduce the cleaning steps and insights.

---
<h2><a class="anchor" id="author--contact"></a>Author & Contact</h2>

**Gaurav Kumar Mahato**

📧 **Email:** gaurav979mahato@gmail.com  
🔗 **LinkedIn:** [Gaurav Kumar Mahato](https://www.linkedin.com/in/gaurav-kumar-mahato/)