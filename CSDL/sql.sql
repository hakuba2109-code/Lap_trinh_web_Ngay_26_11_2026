-- =============================================
-- CSDL: baitap_web_26_11_2026 (PostgreSQL)
-- =============================================

CREATE TABLE IF NOT EXISTS users (
    id          BIGSERIAL PRIMARY KEY,
    username    VARCHAR(50)  NOT NULL UNIQUE,
    password    VARCHAR(255) NOT NULL,
    fullname    VARCHAR(100) NOT NULL,
    email       VARCHAR(100) NOT NULL UNIQUE,
    role        VARCHAR(20)  DEFAULT 'USER'
);

CREATE TABLE IF NOT EXISTS categories (
    id          BIGSERIAL PRIMARY KEY,
    name        VARCHAR(100) NOT NULL UNIQUE,
    description VARCHAR(255)
);

-- Tài khoản admin mẫu (mật khẩu: admin123)
INSERT INTO users (username, password, fullname, email, role)
VALUES ('admin', 'admin123', 'Administrator', 'admin@example.com', 'ADMIN')
ON CONFLICT (username) DO NOTHING;
