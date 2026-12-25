SELECT
  msg_id,
  CASE
    WHEN content IS NULL THEN NULL
    ELSE LENGTH(TRIM(content)) - LENGTH(REPLACE(TRIM(content), ' ', '')) + 1
  END AS word_count
FROM chat_msgs
