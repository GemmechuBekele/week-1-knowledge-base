
-- =====================================================
-- KNOWLEDGE BASE / SUPPORT DOCS API
-- Phase 2 - Week 1
-- Database Schema
-- =====================================================

BEGIN;

-- =====================================================
-- 1. USERS TABLE
-- =====================================================

CREATE TABLE users (
    id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,

    full_name VARCHAR(100) NOT NULL,

    email VARCHAR(150) NOT NULL UNIQUE,

    password_hash VARCHAR(255) NOT NULL,

    role VARCHAR(20) NOT NULL DEFAULT 'user',

    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,

    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT users_role_check
        CHECK (role IN ('admin', 'editor', 'user')),

    CONSTRAINT users_full_name_check
        CHECK (LENGTH(TRIM(full_name)) > 0),

    CONSTRAINT users_email_lowercase_check
        CHECK (email = LOWER(email))
);


-- =====================================================
-- 2. CATEGORIES TABLE
-- =====================================================

CREATE TABLE categories (
    id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,

    name VARCHAR(100) NOT NULL UNIQUE,

    description TEXT,

    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,

    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT categories_name_check
        CHECK (LENGTH(TRIM(name)) > 0)
);


-- =====================================================
-- 3. TAGS TABLE
-- =====================================================

CREATE TABLE tags (
    id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,

    name VARCHAR(50) NOT NULL UNIQUE,

    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,

    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT tags_name_check
        CHECK (LENGTH(TRIM(name)) > 0)
);


-- =====================================================
-- 4. DOCUMENTS TABLE
-- =====================================================

CREATE TABLE documents (
    id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,

    title VARCHAR(200) NOT NULL,

    slug VARCHAR(220) NOT NULL UNIQUE,

    content TEXT NOT NULL,

    user_id INTEGER NOT NULL,

    category_id INTEGER NOT NULL,

    status VARCHAR(20) NOT NULL DEFAULT 'draft',

    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,

    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,

    deleted_at TIMESTAMPTZ DEFAULT NULL,

    CONSTRAINT documents_user_fk
        FOREIGN KEY (user_id)
        REFERENCES users(id)
        ON DELETE RESTRICT,

    CONSTRAINT documents_category_fk
        FOREIGN KEY (category_id)
        REFERENCES categories(id)
        ON DELETE RESTRICT,

    CONSTRAINT documents_status_check
        CHECK (status IN ('draft', 'published', 'archived')),

    CONSTRAINT documents_title_check
        CHECK (LENGTH(TRIM(title)) > 0),

    CONSTRAINT documents_slug_check
        CHECK (LENGTH(TRIM(slug)) > 0)
);


-- =====================================================
-- 5. DOCUMENT_TAGS TABLE
-- =====================================================

CREATE TABLE document_tags (
    document_id INTEGER NOT NULL,

    tag_id INTEGER NOT NULL,

    CONSTRAINT document_tags_pk
        PRIMARY KEY (document_id, tag_id),

    CONSTRAINT document_tags_document_fk
        FOREIGN KEY (document_id)
        REFERENCES documents(id)
        ON DELETE CASCADE,

    CONSTRAINT document_tags_tag_fk
        FOREIGN KEY (tag_id)
        REFERENCES tags(id)
        ON DELETE CASCADE
);


-- =====================================================
-- 6. AUTOMATIC updated_at FUNCTION
-- STRETCH TASK 2
-- =====================================================

CREATE OR REPLACE FUNCTION update_updated_at()
RETURNS TRIGGER AS $$
BEGIN
    NEW.updated_at = CURRENT_TIMESTAMP;
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;


-- =====================================================
-- 7. CREATE UPDATED_AT TRIGGERS
-- =====================================================

CREATE TRIGGER users_updated_at_trigger
BEFORE UPDATE ON users
FOR EACH ROW
EXECUTE FUNCTION update_updated_at();


CREATE TRIGGER categories_updated_at_trigger
BEFORE UPDATE ON categories
FOR EACH ROW
EXECUTE FUNCTION update_updated_at();


CREATE TRIGGER tags_updated_at_trigger
BEFORE UPDATE ON tags
FOR EACH ROW
EXECUTE FUNCTION update_updated_at();


CREATE TRIGGER documents_updated_at_trigger
BEFORE UPDATE ON documents
FOR EACH ROW
EXECUTE FUNCTION update_updated_at();


COMMIT;

-- =====================================================
-- END OF SCHEMA
-- =====================================================
