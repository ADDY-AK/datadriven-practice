from pyspark.sql.functions import ltrim,col

result_df = search_queries.select(col("query_id"),ltrim(col("search_term")).alias("search_term"))

result_df.show(truncate=false)
