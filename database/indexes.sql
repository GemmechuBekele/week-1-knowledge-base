-- Index for finding active documents by category.
-- Excludes documents that have been soft-deleted.

CREATE INDEX IF NOT EXISTS idx_documents_category_active
ON documents (category_id)
WHERE deleted_at IS NULL;