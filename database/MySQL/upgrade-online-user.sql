-- 备份并停止所有应用实例，在当前 AppBox 数据库执行。不要重新导入初始化脚本。
-- 同一用户只保留最后活跃的记录。未记录活动时间时按登录时间，时间相同时保留较大的 ID。
DELETE older
FROM onlines AS older
JOIN onlines AS newer ON newer.UserID = older.UserID
    AND (COALESCE(newer.UpdateTime, newer.LoginTime), newer.ID)
      > (COALESCE(older.UpdateTime, older.LoginTime), older.ID);

-- MySQL 的索引变更会隐式提交。整个升级期间保持应用离线。
SET @online_index_sql = IF(EXISTS (
    SELECT 1
    FROM information_schema.statistics
    WHERE table_schema = DATABASE() AND table_name = 'onlines' AND non_unique = 0
    GROUP BY index_name
    HAVING COUNT(*) = 1 AND MAX(column_name) = 'UserID'
), 'SELECT 1', 'CREATE UNIQUE INDEX UX_Onlines_UserID ON onlines (UserID)');

PREPARE online_index FROM @online_index_sql;
EXECUTE online_index;
DEALLOCATE PREPARE online_index;
