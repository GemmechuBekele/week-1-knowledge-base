
-- =====================================================
-- KNOWLEDGE BASE / SUPPORT DOCS API
-- Phase 2 - Week 1
-- Sample Data (seed.sql)
-- =====================================================

BEGIN;

-- =====================================================
-- 1. INSERT USERS
-- =====================================================

INSERT INTO users (
    full_name,
    email,
    password_hash,
    role
)
VALUES
(
    'Abebe Kebede',
    'abebe@example.com',
    'SEED_ONLY_NOT_A_REAL_PASSWORD_HASH',
    'admin'
),
(
    'Hana Mohammed',
    'hana@example.com',
    'SEED_ONLY_NOT_A_REAL_PASSWORD_HASH',
    'editor'
),
(
    'Dawit Alemu',
    'dawit@example.com',
    'SEED_ONLY_NOT_A_REAL_PASSWORD_HASH',
    'editor'
),
(
    'Sara Bekele',
    'sara@example.com',
    'SEED_ONLY_NOT_A_REAL_PASSWORD_HASH',
    'user'
),
(
    'Meron Tadesse',
    'meron@example.com',
    'SEED_ONLY_NOT_A_REAL_PASSWORD_HASH',
    'user'
)
ON CONFLICT (email) DO NOTHING;


-- =====================================================
-- 2. INSERT CATEGORIES
-- =====================================================

INSERT INTO categories (
    name,
    description
)
VALUES
(
    'Python Programming',
    'Tutorials and guides about Python programming.'
),
(
    'Django Development',
    'Documentation about Django web development.'
),
(
    'Database Management',
    'Database design, SQL, PostgreSQL, and optimization.'
),
(
    'API Development',
    'REST APIs, authentication, and backend services.'
),
(
    'Software Engineering',
    'Software architecture, testing, and development practices.'
)
ON CONFLICT (name) DO NOTHING;


-- =====================================================
-- 3. INSERT TAGS
-- =====================================================

INSERT INTO tags (name)
VALUES
('Python'),
('Django'),
('PostgreSQL'),
('SQL'),
('REST API'),
('Authentication'),
('Testing'),
('Database Design'),
('Backend'),
('Programming'),
('Performance'),
('Security'),
('Git'),
('Deployment'),
('Software Architecture')
ON CONFLICT (name) DO NOTHING;

COMMIT;

-- =====================================================
-- 4. INSERT 20 KNOWLEDGE BASE DOCUMENTS
-- =====================================================

BEGIN;

INSERT INTO documents (
    title,
    slug,
    content,
    user_id,
    category_id,
    status
)
SELECT
    sample.title,
    sample.slug,
    sample.content,
    u.id,
    c.id,
    sample.status
FROM (
    VALUES

    (
        'Introduction to Python',
        'introduction-to-python',
        'Python is a high-level programming language known for its simple syntax and readability. It is widely used in web development, automation, data science, and artificial intelligence.',
        'abebe@example.com',
        'Python Programming',
        'published'
    ),

    (
        'Python Variables and Data Types',
        'python-variables-data-types',
        'Variables are used to store data in Python. Common data types include integers, floats, strings, booleans, lists, tuples, dictionaries, and sets.',
        'hana@example.com',
        'Python Programming',
        'published'
    ),

    (
        'Python Functions Explained',
        'python-functions-explained',
        'Functions are reusable blocks of code. Python functions are defined using the def keyword and can accept parameters and return values.',
        'dawit@example.com',
        'Python Programming',
        'published'
    ),

    (
        'Python Object Oriented Programming',
        'python-object-oriented-programming',
        'Object-oriented programming organizes code using classes and objects. Python supports inheritance, encapsulation, and polymorphism.',
        'abebe@example.com',
        'Python Programming',
        'published'
    ),

    (
        'Python Exception Handling',
        'python-exception-handling',
        'Exception handling allows developers to manage runtime errors. Python uses try, except, else, and finally blocks to handle exceptions.',
        'meron@example.com',
        'Python Programming',
        'draft'
    ),

    (
        'Introduction to Django',
        'introduction-to-django',
        'Django is a high-level Python web framework that encourages rapid development and clean, maintainable code.',
        'hana@example.com',
        'Django Development',
        'published'
    ),

    (
        'Django Models and ORM',
        'django-models-and-orm',
        'Django models define the structure of application data. The Object Relational Mapper allows developers to interact with databases using Python objects.',
        'dawit@example.com',
        'Django Development',
        'published'
    ),

    (
        'Django Views and URL Routing',
        'django-views-url-routing',
        'Django views handle incoming requests and return responses. URL routing connects application URLs to the appropriate views.',
        'sara@example.com',
        'Django Development',
        'published'
    ),

    (
        'Django Templates',
        'django-templates',
        'Django templates separate presentation from application logic. They support template variables, filters, tags, and inheritance.',
        'hana@example.com',
        'Django Development',
        'draft'
    ),

    (
        'Django Admin Panel',
        'django-admin-panel',
        'The Django administration interface provides tools for managing application data. Developers can customize the admin panel by registering models.',
        'abebe@example.com',
        'Django Development',
        'published'
    ),

    (
        'Introduction to PostgreSQL',
        'introduction-to-postgresql',
        'PostgreSQL is an open-source relational database management system. It supports SQL, transactions, constraints, and advanced database features.',
        'dawit@example.com',
        'Database Management',
        'published'
    ),

    (
        'SQL Primary and Foreign Keys',
        'sql-primary-foreign-keys',
        'Primary keys uniquely identify records, while foreign keys establish relationships between tables and maintain referential integrity.',
        'abebe@example.com',
        'Database Management',
        'published'
    ),

    (
        'Database Normalization',
        'database-normalization',
        'Database normalization organizes relational data to reduce unnecessary duplication and improve data integrity. Common normal forms include 1NF, 2NF, and 3NF.',
        'hana@example.com',
        'Database Management',
        'published'
    ),

    (
        'SQL JOIN Operations',
        'sql-join-operations',
        'SQL JOIN operations combine related records from multiple tables. Common types include INNER JOIN, LEFT JOIN, RIGHT JOIN, and FULL OUTER JOIN.',
        'meron@example.com',
        'Database Management',
        'published'
    ),

    (
        'PostgreSQL Indexes',
        'postgresql-indexes',
        'Indexes help PostgreSQL locate records more efficiently. B-tree indexes are commonly used for equality and range comparisons.',
        'sara@example.com',
        'Database Management',
        'draft'
    ),

    (
        'Introduction to REST APIs',
        'introduction-to-rest-apis',
        'REST is an architectural style for designing networked applications. REST APIs commonly use HTTP methods such as GET, POST, PUT, PATCH, and DELETE.',
        'abebe@example.com',
        'API Development',
        'published'
    ),

    (
        'HTTP Methods and Status Codes',
        'http-methods-status-codes',
        'HTTP methods describe the actions clients perform on resources. Status codes communicate the result of an HTTP request.',
        'dawit@example.com',
        'API Development',
        'published'
    ),

    (
        'API Authentication',
        'api-authentication',
        'API authentication verifies the identity of a client. Common approaches include session authentication, token authentication, and JSON Web Tokens.',
        'hana@example.com',
        'API Development',
        'published'
    ),

    (
        'Unit Testing in Python',
        'unit-testing-in-python',
        'Unit testing verifies individual components of a program. Python developers commonly use unittest and pytest to create automated tests.',
        'sara@example.com',
        'Software Engineering',
        'published'
    ),

    (
        'Git and Version Control',
        'git-version-control',
        'Git is a distributed version control system. It helps developers track code changes, collaborate through branches, and manage project history.',
        'meron@example.com',
        'Software Engineering',
        'draft'
    )

) AS sample(
    title,
    slug,
    content,
    user_email,
    category_name,
    status
)
JOIN users AS u
    ON u.email = sample.user_email
JOIN categories AS c
    ON c.name = sample.category_name

ON CONFLICT (slug) DO NOTHING;

COMMIT;

-- =====================================================
-- 5. INSERT DOCUMENT-TAG RELATIONSHIPS
-- =====================================================

BEGIN;

INSERT INTO document_tags (
    document_id,
    tag_id
)
SELECT
    d.id,
    t.id
FROM (
    VALUES

    ('introduction-to-python', 'Python'),
    ('introduction-to-python', 'Programming'),
    ('introduction-to-python', 'Backend'),

    ('python-variables-data-types', 'Python'),
    ('python-variables-data-types', 'Programming'),
    ('python-variables-data-types', 'Testing'),

    ('python-functions-explained', 'Python'),
    ('python-functions-explained', 'Programming'),
    ('python-functions-explained', 'Testing'),

    ('python-object-oriented-programming', 'Python'),
    ('python-object-oriented-programming', 'Programming'),
    ('python-object-oriented-programming', 'Software Architecture'),

    ('python-exception-handling', 'Python'),
    ('python-exception-handling', 'Testing'),
    ('python-exception-handling', 'Backend'),

    ('introduction-to-django', 'Django'),
    ('introduction-to-django', 'Python'),
    ('introduction-to-django', 'Backend'),

    ('django-models-and-orm', 'Django'),
    ('django-models-and-orm', 'Database Design'),
    ('django-models-and-orm', 'PostgreSQL'),

    ('django-views-url-routing', 'Django'),
    ('django-views-url-routing', 'Backend'),
    ('django-views-url-routing', 'REST API'),

    ('django-templates', 'Django'),
    ('django-templates', 'Programming'),
    ('django-templates', 'Backend'),

    ('django-admin-panel', 'Django'),
    ('django-admin-panel', 'Database Design'),
    ('django-admin-panel', 'Security'),

    ('introduction-to-postgresql', 'PostgreSQL'),
    ('introduction-to-postgresql', 'SQL'),
    ('introduction-to-postgresql', 'Database Design'),

    ('sql-primary-foreign-keys', 'SQL'),
    ('sql-primary-foreign-keys', 'Database Design'),
    ('sql-primary-foreign-keys', 'PostgreSQL'),

    ('database-normalization', 'Database Design'),
    ('database-normalization', 'SQL'),
    ('database-normalization', 'PostgreSQL'),

    ('sql-join-operations', 'SQL'),
    ('sql-join-operations', 'Database Design'),
    ('sql-join-operations', 'PostgreSQL'),

    ('postgresql-indexes', 'PostgreSQL'),
    ('postgresql-indexes', 'SQL'),
    ('postgresql-indexes', 'Performance'),

    ('introduction-to-rest-apis', 'REST API'),
    ('introduction-to-rest-apis', 'Backend'),
    ('introduction-to-rest-apis', 'Security'),

    ('http-methods-status-codes', 'REST API'),
    ('http-methods-status-codes', 'Backend'),
    ('http-methods-status-codes', 'Testing'),

    ('api-authentication', 'REST API'),
    ('api-authentication', 'Authentication'),
    ('api-authentication', 'Security'),

    ('unit-testing-in-python', 'Python'),
    ('unit-testing-in-python', 'Testing'),
    ('unit-testing-in-python', 'Programming'),

    ('git-version-control', 'Git'),
    ('git-version-control', 'Deployment'),
    ('git-version-control', 'Software Architecture')

) AS relationships(document_slug, tag_name)

JOIN documents AS d
    ON d.slug = relationships.document_slug

JOIN tags AS t
    ON t.name = relationships.tag_name

ON CONFLICT (document_id, tag_id) DO NOTHING;

COMMIT;
