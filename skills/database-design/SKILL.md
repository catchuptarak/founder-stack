---
name: database-design
version: 1.0.0
description: "Design a database schema for a software product. Use for: database design, schema design, data model, tables, what data should I store, database structure, SQL schema, Postgres schema."
allowed-tools:
  - Read
  - Write
  - Bash
  - AskUserQuestion
triggers:
  - database-design
  - schema design
  - data model
  - what data should I store
  - database structure
  - SQL schema
  - design my tables
---

## Purpose

Design a clear, normalized database schema for a software product. Balance correctness with simplicity. Produce SQL or ORM schema code ready to use.

---

## Step 1 — Read context

```bash
cat .claude/context/mvp-scope.md 2>/dev/null
cat .claude/context/tech-decisions.md 2>/dev/null
cat .claude/context/architecture.md 2>/dev/null
cat .claude/context/founder-profile.md 2>/dev/null
# Check for existing schema files
find . -name "schema.prisma" -o -name "models.py" -o -name "*.sql" 2>/dev/null | grep -v node_modules | grep -v __pycache__ | head -10
```

---

## Step 2 — Understand the data

Ask:
1. **What are the main "things" in your product?** (e.g., users, posts, orders, tasks, projects)
2. **How do they relate to each other?** (e.g., a user has many orders, an order has many items)
3. **What data does each thing need to store?**
4. **Who can see or change each piece of data?** (All users? Only the owner? Admins only?)
5. **Is there any data that must never be deleted?** (Audit logs, financial records)

---

## Step 3 — Design the schema

Apply these principles:
- **Every table needs a primary key** (UUID preferred over sequential integer for distributed systems)
- **Soft deletes for important data** (`deleted_at TIMESTAMPTZ` instead of hard delete)
- **Audit timestamps on every table** (`created_at`, `updated_at`)
- **Foreign keys enforce relationships**
- **Indexes on columns used in WHERE clauses**
- **Row-level security for multi-tenant data**

---

## Step 4 — Produce schema output

### PostgreSQL / Supabase format

```sql
-- Example output format
CREATE TABLE users (
  id          UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  email       TEXT NOT NULL UNIQUE,
  name        TEXT,
  created_at  TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  updated_at  TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

-- Row Level Security example
ALTER TABLE [table] ENABLE ROW LEVEL SECURITY;

CREATE POLICY "[table]_owner_policy"
  ON [table]
  FOR ALL
  USING (user_id = auth.uid());
```

### Prisma format

```prisma
model User {
  id        String   @id @default(cuid())
  email     String   @unique
  name      String?
  createdAt DateTime @default(now())
  updatedAt DateTime @updatedAt
  posts     Post[]
}
```

---

## Step 5 — Document the schema

```markdown
## Database Schema: [Product Name]

### Entity Map
[Diagram or list showing entities and relationships]

### Tables

#### [table_name]
| Column | Type | Constraints | Purpose |
|---|---|---|---|
| id | UUID | PK | Unique identifier |
| [col] | [type] | [constraints] | [what it stores] |

**Relationships:**
- [table] belongs to [other table] via [foreign key]

**Indexes:**
- [column] — [reason]

**Row Level Security:**
- [Policy description]

---

### Design Decisions
| Decision | Rationale |
|---|---|
| [Decision] | [Why] |

### Migration Strategy
[How to apply this schema — first time or migration from existing]

### Future Considerations
[Tables or columns not needed now but likely later]
```

---

## Step 6 — Multi-tenant isolation

If the product serves multiple customers/organizations, always add tenant isolation:

```sql
-- Add organization concept
CREATE TABLE organizations (
  id         UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  name       TEXT NOT NULL,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

-- Add org_id to all user-data tables
ALTER TABLE [your_table] ADD COLUMN org_id UUID REFERENCES organizations(id) NOT NULL;

-- RLS policy ensures users only see their org's data
CREATE POLICY "[table]_org_isolation"
  ON [your_table]
  FOR ALL
  USING (
    org_id IN (
      SELECT org_id FROM org_members WHERE user_id = auth.uid()
    )
  );
```

---

## Step 7 — Save schema

Write the schema to `db/schema.sql` or `prisma/schema.prisma` as appropriate.

Document design decisions in `.claude/context/database-design.md`.

---

## Founder Mode guidance

Explain databases:
> "Think of your database like a set of spreadsheets that your app reads and writes automatically. Each 'table' is one spreadsheet. Each 'row' is one record — one user, one order, one task. The design we're doing now decides what columns those spreadsheets will have, and how they link to each other."

---

## Constraints

- **Don't over-normalize.** For an early-stage product, a few denormalized fields are fine if they simplify queries.
- **Multi-tenant products must have data isolation from day one.** This is not optional. Retrofitting tenant isolation is expensive and error-prone.
- **Never store passwords in plaintext or as reversible encryption.** Use bcrypt, argon2 or delegate entirely to an auth provider.
- **Prefer PostgreSQL.** It supports every pattern needed at any scale. Only deviate with a clear reason.
