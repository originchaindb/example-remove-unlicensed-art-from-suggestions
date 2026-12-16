-- Remove unlicensed art from suggestions
-- Run each statement separately in a fresh development database.

CREATE TABLE unishop.artwork (id TEXT PRIMARY KEY, icon TEXT, usable BIGINT);

INSERT INTO unishop.artwork VALUES ('A', 'Sun', 0), ('B', 'Cloud', 1), ('C', 'Rain', 1);

SELECT id, icon, usable
FROM unishop.artwork
ORDER BY id;

SELECT id, icon
FROM unishop.artwork
WHERE usable = 1
ORDER BY id;
