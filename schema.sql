/*
 * File: schema.sql
 * Author: Ryan Baker
 * Course: IFT 200 - Information Modeling, Storage & Retrieval
 * Institution: Arizona State University
 * Description: Full relational database schema for an On-Demand Streaming Platform.
 *              Models customers, subscriptions, video content, watch history,
 *              payments, and genre associations.
 */

-- ============================================================
-- CUSTOMER TABLE
-- Core entity representing platform subscribers
-- ============================================================
CREATE TABLE CUSTOMER
(
    CustomerID      INT PRIMARY KEY,
    FirstName       NVARCHAR(50),
    LastName        NVARCHAR(50),
    Email           NVARCHAR(100),
    ADDRESS         NVARCHAR(200),
    PAYMENTMETHOD   NVARCHAR(50),
    PhoneNumber     NVARCHAR(20),
    CONSTRAINT UQ_CUSTOMER_EMAIL UNIQUE (Email)
);

-- ============================================================
-- SUBSCRIPTION TABLE
-- Defines available subscription tiers and pricing
-- ============================================================
CREATE TABLE DBO.SUBSCRIPTION (
    SubscriptionID      INT IDENTITY(1,1) PRIMARY KEY,
    CustomerID          INT NOT NULL,
    StartDate           DATE,
    EndDate             DATE,
    SubscriptionType    NVARCHAR(50) NOT NULL,
    MONTHLY_RATE        DECIMAL(10, 2) NOT NULL,
    FOREIGN KEY (CustomerID) REFERENCES DBO.CUSTOMER(CustomerID)
);

-- ============================================================
-- CUSTOMERSUBSCRIPTION TABLE
-- Junction table linking customers to subscriptions (N:M)
-- Includes date validation constraint
-- ============================================================
CREATE TABLE DBO.CUSTOMERSUBSCRIPTION (
    CUSTOMER_ID         INT NOT NULL,
    SUBSCRIPTION_ID     INT NOT NULL,
    START_DATE          DATE NOT NULL,
    END_DATE            DATE NOT NULL,
    CONSTRAINT PK_CUSTOMERSUBSCRIPTION
        PRIMARY KEY (CUSTOMER_ID, SUBSCRIPTION_ID),
    CONSTRAINT FK_CUSTOMERSUBSCRIPTION_CUSTOMER
        FOREIGN KEY (CUSTOMER_ID) REFERENCES DBO.CUSTOMER(CustomerID),
    CONSTRAINT FK_CUSTOMERSUBSCRIPTION_SUBSCRIPTION
        FOREIGN KEY (SUBSCRIPTION_ID) REFERENCES DBO.SUBSCRIPTION(SubscriptionID),
    CONSTRAINT CHK_CUSTOMERSUBSCRIPTION_DATES
        CHECK (END_DATE > START_DATE)
);

-- ============================================================
-- VIDEOITEM TABLE
-- Core content entity - parent of MOVIE_ITEM and TV_EPISODE
-- Includes rating and duration validation constraints
-- ============================================================
CREATE TABLE DBO.VIDEOITEM (
    VIDEO_ID            INT IDENTITY(1,1) PRIMARY KEY,
    TITLE               NVARCHAR(255) NOT NULL,
    DESCRIPTION         NVARCHAR(MAX) NOT NULL,
    RELEASE_DATE        DATE NULL,
    DURATION_MINUTES    INT NULL,
    RATING              DECIMAL(3, 1),
    SUBSCRIPTION_LEVEL  NVARCHAR(50) NOT NULL,

    CONSTRAINT CHK_VIDEOITEM_DURATION
        CHECK (DURATION_MINUTES IS NULL OR DURATION_MINUTES >= 0),
    CONSTRAINT CHK_VIDEOITEM_RATING
        CHECK (RATING IS NULL OR (RATING >= 0 AND RATING <= 10))
);

-- ============================================================
-- GENRE TABLE
-- Content classification categories
-- ============================================================
CREATE TABLE DBO.GENRE
(
    GENRE_ID    INT IDENTITY(1,1) PRIMARY KEY,
    GENRE_NAME  NVARCHAR(100) NOT NULL,
    CONSTRAINT UQ_GENRE_NAME UNIQUE (GENRE_NAME)
);

-- ============================================================
-- VIDEOITEMGENRE TABLE
-- Junction table linking videos to genres (N:M)
-- ============================================================
CREATE TABLE DBO.VIDEOITEMGENRE
(
    VIDEO_ID    INT NOT NULL,
    GENRE_ID    INT NOT NULL,
    CONSTRAINT PK_VIDEOITEMGENRE
        PRIMARY KEY (VIDEO_ID, GENRE_ID),
    CONSTRAINT FK_VIDEOITEMGENRE_VIDEOITEM
        FOREIGN KEY (VIDEO_ID) REFERENCES DBO.VIDEOITEM(VIDEO_ID),
    CONSTRAINT FK_VIDEOITEMGENRE_GENRE
        FOREIGN KEY (GENRE_ID) REFERENCES DBO.GENRE(GENRE_ID)
);

-- ============================================================
-- WATCHHISTORY TABLE
-- Tracks customer viewing activity
-- Composite primary key: customer + video + datetime
-- ============================================================
CREATE TABLE DBO.WATCHHISTORY
(
    CUSTOMER_ID     INT NOT NULL,
    VIDEO_ID        INT NOT NULL,
    WATCH_DATE      DATETIME2(0) NOT NULL,
    PROG_MINUTES    INT NULL,

    CONSTRAINT PK_WATCHHISTORY
        PRIMARY KEY (CUSTOMER_ID, VIDEO_ID, WATCH_DATE),
    CONSTRAINT FK_WATCHHISTORY_CUSTOMER
        FOREIGN KEY (CUSTOMER_ID) REFERENCES DBO.CUSTOMER(CustomerID),
    CONSTRAINT FK_VIDEOITEM
        FOREIGN KEY (VIDEO_ID) REFERENCES DBO.VIDEOITEM(VIDEO_ID),
    CONSTRAINT CK_WATCHHISTORY_PROG_MINUTES
        CHECK (PROG_MINUTES IS NULL OR PROG_MINUTES >= 0)
);

-- ============================================================
-- PAYMENT TABLE
-- Records all financial transactions
-- ============================================================
CREATE TABLE DBO.PAYMENT
(
    PAYMENT_ID      INT IDENTITY(1,1) PRIMARY KEY,
    CUSTOMER_ID     INT NOT NULL,
    SUBSCRIPTION_ID INT NOT NULL,
    AMOUNT          DECIMAL(10, 2) NOT NULL,
    PAYMENT_DATE    DATETIME2(0) NOT NULL,
    PAYMENT_METHOD  NVARCHAR(50) NOT NULL,

    CONSTRAINT FK_PAYMENT_CUSTOMER
        FOREIGN KEY (CUSTOMER_ID) REFERENCES DBO.CUSTOMER(CustomerID),
    CONSTRAINT FK_PAYMENT_SUBSCRIPTION
        FOREIGN KEY (SUBSCRIPTION_ID) REFERENCES DBO.SUBSCRIPTION(SubscriptionID),
    CONSTRAINT CK_PAYMENT_AMOUNT
        CHECK (AMOUNT >= 0)
);

-- ============================================================
-- MOVIE_ITEM TABLE
-- Subclass of VIDEOITEM for movie content
-- Inherits VIDEO_ID as both PK and FK
-- ============================================================
CREATE TABLE DBO.MOVIE_ITEM
(
    MOVIE_ID INT IDENTITY(1,1) PRIMARY KEY,
    CONSTRAINT FK_MOVIE_ITEM_VIDEOITEM
        FOREIGN KEY (MOVIE_ID) REFERENCES DBO.VIDEOITEM(VIDEO_ID)
);

-- ============================================================
-- TV_EPISODE TABLE
-- Subclass of VIDEOITEM for individual TV episodes
-- ============================================================
CREATE TABLE DBO.TV_EPISODE
(
    TV_EPISODE_ID   INT IDENTITY(1,1) PRIMARY KEY,
    EPISODE_NUM     INT NOT NULL,
    SEASON_NUM      INT NOT NULL,
    VIDEO_ID        INT NOT NULL,
    CONSTRAINT FK_TV_EPISODE_VIDEOITEM
        FOREIGN KEY (VIDEO_ID) REFERENCES DBO.VIDEOITEM(VIDEO_ID)
);

-- ============================================================
-- TV_SHOW TABLE
-- Groups TV episodes into shows with season/episode structure
-- ============================================================
CREATE TABLE DBO.TV_SHOW
(
    EPISODE_ID  INT IDENTITY(1,1) PRIMARY KEY,
    SHOW_ID     INT NOT NULL,
    SEASON_NUM  INT NOT NULL,
    EPISODE_NUM INT NOT NULL,
    VIDEO_ID    INT NOT NULL,
    CONSTRAINT FK_TV_SHOW_VIDEOITEM
        FOREIGN KEY (VIDEO_ID) REFERENCES DBO.VIDEOITEM(VIDEO_ID)
);
