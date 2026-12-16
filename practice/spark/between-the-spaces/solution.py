from pyspark.sql.functions import col,length,regexp_replace,lit

result_df = chat_msgs.select(col("msg_id"), (length(col("content")) - length(regexp_replace(col("content")," ", ""))+lit(1)).alias("word_count"))

result_df.show(truncate=False)
