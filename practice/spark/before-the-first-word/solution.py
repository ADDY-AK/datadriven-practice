from pyspark.sql.functions import ltrim,col

result_df = search_queries.select(col("query_id"),ltrim(col("search_term")).alias("search_term"))

result_df_2 = search_queries.withColumn("search_term",ltrim(col("search_term"))).select("query_id","search_term")

result_df_2.show(truncate=false)
