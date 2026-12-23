from pyspark.sql.functions import col, year, countDistinct

result_df = api_tokens.filter(year(col("issued"))==2026).agg(countDistinct(col("owner_id"))).alias("distinct_owner")

result_df.show()
