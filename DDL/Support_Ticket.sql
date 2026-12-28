-- 1. ROLE
CREATE TABLE role (
    role_id INT IDENTITY(1,1) PRIMARY KEY,
    role_name VARCHAR(50) NOT NULL,
    description VARCHAR(255) NULL,
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT uq_role_role_name UNIQUE (role_name)
);
-- 2. USER
CREATE TABLE [user] (
    user_id INT IDENTITY(1,1) PRIMARY KEY,
    role_id INT NOT NULL,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    phone VARCHAR(20) NULL,
    is_active BIT NOT NULL DEFAULT 1,
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT uq_user_email UNIQUE (email),

    CONSTRAINT fk_user_role FOREIGN KEY (role_id)
        REFERENCES role(role_id)
        ON DELETE NO ACTION ON UPDATE NO ACTION
);

-- 3. CUSTOMER_PROFILE
CREATE TABLE customer_profile (
    profile_id INT IDENTITY(1,1) PRIMARY KEY,
    user_id INT NOT NULL,
    company_name VARCHAR(150) NULL,
    country VARCHAR(80) NULL,
    preferred_language VARCHAR(30) NULL,
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT uq_customer_profile_user_id UNIQUE (user_id),

    CONSTRAINT fk_customer_profile_user FOREIGN KEY (user_id)
        REFERENCES [user](user_id)
        ON DELETE CASCADE ON UPDATE NO ACTION
);

-- 4. TICKET_CATEGORY
CREATE TABLE ticket_category (
    category_id INT IDENTITY(1,1) PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL,
    description VARCHAR(255) NULL,
    parent_category_id INT NULL,
    is_active BIT NOT NULL DEFAULT 1,

    CONSTRAINT uq_ticket_category_category_name UNIQUE (category_name),

    CONSTRAINT fk_ticket_category_parent FOREIGN KEY (parent_category_id)
        REFERENCES ticket_category(category_id)
        ON DELETE NO ACTION ON UPDATE NO ACTION
);

-- 5. TICKET
CREATE TABLE ticket (
    ticket_id INT IDENTITY(1,1) PRIMARY KEY,
    ticket_number VARCHAR(30) NOT NULL,
    requester_id INT NOT NULL,
    category_id INT NOT NULL,
    subject VARCHAR(150) NOT NULL,
    description VARCHAR(MAX) NOT NULL,
    channel VARCHAR(20) NOT NULL,
    priority VARCHAR(20) NOT NULL DEFAULT 'MEDIUM',
    status VARCHAR(30) NOT NULL DEFAULT 'OPEN',
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    closed_at DATETIME NULL,

    CONSTRAINT uq_ticket_ticket_number UNIQUE (ticket_number),

    CONSTRAINT fk_ticket_requester FOREIGN KEY (requester_id)
        REFERENCES [user](user_id)
        ON DELETE NO ACTION ON UPDATE NO ACTION,

    CONSTRAINT fk_ticket_category FOREIGN KEY (category_id)
        REFERENCES ticket_category(category_id)
        ON DELETE NO ACTION ON UPDATE NO ACTION,

    CONSTRAINT ck_ticket_channel CHECK
        (channel IN ('EMAIL', 'PHONE', 'WEB', 'CHAT')),

    CONSTRAINT ck_ticket_priority CHECK
        (priority IN ('LOW', 'MEDIUM', 'HIGH', 'URGENT')),

    CONSTRAINT ck_ticket_status CHECK
        (status IN ('OPEN', 'IN_PROGRESS', 'RESOLVED', 'CLOSED')),

    CONSTRAINT ck_ticket_closed_at CHECK
        (status <> 'CLOSED' OR closed_at IS NOT NULL)
);

-- 6. TICKET_ASSIGNMENT
CREATE TABLE ticket_assignment (
    assignment_id INT IDENTITY(1,1) PRIMARY KEY,
    ticket_id INT NOT NULL,
    agent_id INT NOT NULL,
    assigned_by INT NOT NULL,
    assigned_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    responsibility VARCHAR(50) NOT NULL,
    is_active BIT NOT NULL DEFAULT 1,

    CONSTRAINT uq_ticket_assignment_ticket_agent UNIQUE (ticket_id, agent_id),

    CONSTRAINT fk_ticket_assignment_ticket FOREIGN KEY (ticket_id)
        REFERENCES ticket(ticket_id)
        ON DELETE CASCADE ON UPDATE NO ACTION,

    CONSTRAINT fk_ticket_assignment_agent FOREIGN KEY (agent_id)
        REFERENCES [user](user_id)
        ON DELETE NO ACTION ON UPDATE NO ACTION,

    CONSTRAINT fk_ticket_assignment_assigned_by FOREIGN KEY (assigned_by)
        REFERENCES [user](user_id)
        ON DELETE NO ACTION ON UPDATE NO ACTION
);

-- 7. TAG
CREATE TABLE tag (
    tag_id INT IDENTITY(1,1) PRIMARY KEY,
    tag_name VARCHAR(50) NOT NULL,
    description VARCHAR(255) NULL,
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT uq_tag_tag_name UNIQUE (tag_name)
);

-- 8. TICKET_TAG
CREATE TABLE ticket_tag (
    ticket_tag_id INT IDENTITY(1,1) PRIMARY KEY,
    ticket_id INT NOT NULL,
    tag_id INT NOT NULL,
    tagged_by INT NOT NULL,
    tagged_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT uq_ticket_tag_ticket_tag UNIQUE (ticket_id, tag_id),

    CONSTRAINT fk_ticket_tag_ticket FOREIGN KEY (ticket_id)
        REFERENCES ticket(ticket_id)
        ON DELETE CASCADE ON UPDATE NO ACTION,

    CONSTRAINT fk_ticket_tag_tag FOREIGN KEY (tag_id)
        REFERENCES tag(tag_id)
        ON DELETE CASCADE ON UPDATE NO ACTION,

    CONSTRAINT fk_ticket_tag_tagged_by FOREIGN KEY (tagged_by)
        REFERENCES [user](user_id)
        ON DELETE NO ACTION ON UPDATE NO ACTION
);

-- 9. TICKET_MESSAGE
CREATE TABLE ticket_message (
    message_id INT IDENTITY(1,1) PRIMARY KEY,
    ticket_id INT NOT NULL,
    author_id INT NOT NULL,
    message_body VARCHAR(MAX) NOT NULL,
    is_internal BIT NOT NULL DEFAULT 0,
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_ticket_message_ticket FOREIGN KEY (ticket_id)
        REFERENCES ticket(ticket_id)
        ON DELETE CASCADE ON UPDATE NO ACTION,

    CONSTRAINT fk_ticket_message_author FOREIGN KEY (author_id)
        REFERENCES [user](user_id)
        ON DELETE NO ACTION ON UPDATE NO ACTION
);

-- 10. TICKET_ATTACHMENT
CREATE TABLE ticket_attachment (
    attachment_id INT IDENTITY(1,1) PRIMARY KEY,
    message_id INT NOT NULL,
    uploaded_by INT NOT NULL,
    file_name VARCHAR(255) NOT NULL,
    file_path VARCHAR(500) NOT NULL,
    file_type VARCHAR(50) NOT NULL,
    file_size_bytes BIGINT NOT NULL,
    uploaded_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_ticket_attachment_message FOREIGN KEY (message_id)
        REFERENCES ticket_message(message_id)
        ON DELETE CASCADE ON UPDATE NO ACTION,

    CONSTRAINT fk_ticket_attachment_uploaded_by FOREIGN KEY (uploaded_by)
        REFERENCES [user](user_id)
        ON DELETE NO ACTION ON UPDATE NO ACTION
);
