-- =====================================================
-- QUERY 1: DOCUMENTS CREATED BY EACH USER
-- =====================================================

SELECT
    u.id AS user_id,
    u.full_name,
    COUNT(d.id) AS total_documents

FROM users AS u

LEFT JOIN documents AS d
    ON u.id = d.user_id
    AND d.deleted_at IS NULL

GROUP BY
    u.id,
    u.full_name

ORDER BY
    total_documents DESC;

-- =====================================================
-- QUERY 2: DOCUMENTS PER CATEGORY
-- =====================================================

SELECT
    c.id AS category_id,
    c.name AS category_name,
    COUNT(d.id) AS total_documents

FROM categories AS c

LEFT JOIN documents AS d
    ON c.id = d.category_id
    AND d.deleted_at IS NULL

GROUP BY
    c.id,
    c.name

ORDER BY
    total_documents DESC;

-- =====================================================
-- QUERY 3: MOST FREQUENTLY USED TAGS
-- =====================================================

SELECT
    t.id AS tag_id,
    t.name AS tag_name,
    COUNT(dt.document_id) AS total_documents

FROM tags AS t

INNER JOIN document_tags AS dt
    ON t.id = dt.tag_id

INNER JOIN documents AS d
    ON dt.document_id = d.id

WHERE d.deleted_at IS NULL

GROUP BY
    t.id,
    t.name

ORDER BY
    total_documents DESC,
    t.name ASC

LIMIT 5;

-- =====================================================
-- QUERY 4: USERS WITH MORE THAN THREE DOCUMENTS
-- =====================================================

SELECT
    u.id AS user_id,
    u.full_name,
    COUNT(d.id) AS total_documents

FROM users AS u

INNER JOIN documents AS d
    ON u.id = d.user_id

WHERE d.deleted_at IS NULL

GROUP BY
    u.id,
    u.full_name

HAVING COUNT(d.id) > 3

ORDER BY
    total_documents DESC;

-- =====================================================
-- QUERY 5: DOCUMENT COUNT FOR EACH TAG
-- =====================================================

SELECT
    t.id AS tag_id,
    t.name AS tag_name,
    COUNT(DISTINCT d.id) AS total_documents

FROM tags AS t

LEFT JOIN document_tags AS dt
    ON t.id = dt.tag_id

LEFT JOIN documents AS d
    ON dt.document_id = d.id
    AND d.deleted_at IS NULL

GROUP BY
    t.id,
    t.name

ORDER BY
    total_documents DESC,
    t.name ASC;