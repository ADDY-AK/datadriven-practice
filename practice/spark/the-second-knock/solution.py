# app_event_deliveries holds one row per delivery attempt.
deliveries = spark.table("app_event_deliveries")

valid_delivery_df = deliveries.filter(col("user_id").isNotNull() & col("event_uuid").isNotNull())

first_delivered_df= Window.partitionBy("event_uuid").orderBy(col("received_ts").asc(),col("delivery_id").asc())

result = valid_delivery_df.withColumn("rn" , row_number().over(first_delivered_df)).filter(col("rn") == 1).select(col("event_uuid"), col("user_id"), lower(trim(col("event_name"))).alias("event_name"),col("event_ts"),col("received_ts"))

result
