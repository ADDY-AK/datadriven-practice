# select region, min(amount) as min_cost from cloud_costs group by region;


from pyspark.sql import functions as f,SparkSession

spark = SparkSession.builder.appName("cCost").getOrCreate()

cost_df = spark.table("cloud_costs")

result_df = (cost_df.groupBy("region").agg(f.min("amount").alias("min_cost")).orderBy(f.col("region").asc()))

result_df.show(truncate=False)
