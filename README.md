# Netflix-SQL-Project
Analysed a Netflix dataset using PostgreSQL, solving 15 business problems involving window functions, CTEs, string parsing, date functions, and aggregations. Queried multi-valued fields like cast, genre, and country to uncover content trends. Applied conditional logic to classify content by keywords.

# Tools used
1) group by: Count content by type, genre, country
2) rank() over partition by: Most common rating per content type
3) unnest(): Expanded genre, country, cast into individual rows
4) string_to_array(): Splited comma-separated fields into arrays
5) split part(): Extracted season count from duration field
6) to_date(): Converted date_added text into date format
7) extract(): Pulled year from date for trend analysis
8) ilike: Case insensitive search for director, actor and genre
9) is null: Found content with missing director information
10) case when: Labeled content as bad or good based on keywords
11) ::numeric: Cast seasoncount and percentages for calculation
12) interval: Filtered content added in the last 5 years
13) max(): Identified the longest movie by duration
14) with: Structured the content categorisation query
15) current_date: Refernces today's date for interval filtering

