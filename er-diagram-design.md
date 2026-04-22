# Entity-Relationship & EER Diagram Design

**Course:** IFT 200 — Information Modeling, Storage & Retrieval  
**Institution:** Arizona State University

---

## 📋 Overview

The on-demand streaming database was designed using a bottom-up approach — starting with requirements analysis, identifying entities and relationships, building an ER diagram, then extending it to an Enhanced ER (EER) diagram with subclasses and specialization.

---

## 🔑 Entities & Relationships

### Core Entities

| Entity | Key Attributes | Role |
|---|---|---|
| CUSTOMER | CustomerID (PK), FirstName, LastName, Email, Address, PaymentMethod | Subscriber who watches content |
| SUBSCRIPTION | SubscriptionID (PK), Type, MonthlyRate | Service tier (Basic/Advanced/Unlimited) |
| CUSTOMERSUBSCRIPTION | CustomerID + SubscriptionID (Composite PK), StartDate, EndDate | Links customers to subscriptions |
| VIDEOITEM | VideoID (PK), Title, Description, ReleaseDate, Duration, Rating, SubscriptionLevel | Any watchable content item |
| GENRE | GenreID (PK), GenreName | Content category |
| VIDEOITEMGENRE | VideoID + GenreID (Composite PK) | Many-to-many: videos to genres |
| WATCHHISTORY | CustomerID + VideoID + WatchDate (Composite PK), ProgMinutes | Tracks viewing activity |
| PAYMENT | PaymentID (PK), CustomerID, SubscriptionID, Amount, PaymentDate, PaymentMethod | Transaction records |

---

## 🔗 Cardinality Constraints

| Relationship | Cardinality | Meaning |
|---|---|---|
| CUSTOMER → CUSTOMERSUBSCRIPTION | 1:N | One customer can have many subscriptions over time |
| SUBSCRIPTION → CUSTOMERSUBSCRIPTION | 1:N | One subscription type can have many customers |
| CUSTOMER → WATCHHISTORY | 1:N | One customer can watch many videos |
| VIDEOITEM → WATCHHISTORY | 1:N | One video can be watched by many customers |
| VIDEOITEM → VIDEOITEMGENRE | N:M | Videos can belong to multiple genres |
| CUSTOMER → PAYMENT | 1:N | One customer can make many payments |

---

## 🌲 EER Diagram — Subclass Specialization

The VIDEOITEM entity was extended using **specialization** to model different content types:

```
         VIDEOITEM (Superclass)
              |
         _____|_____
        |     d     |          ← Disjoint constraint (d)
        |           |          ← Total participation (double line)
   MOVIE_ITEM    TV_EPISODE
                     |
                  TV_SHOW
```

**Design Decisions:**
- **Disjoint (d):** A video item is either a Movie OR a TV Episode — not both simultaneously
- **Total Participation:** Every VideoItem must be classified as one of the subclasses
- **Inheritance:** Subclasses inherit VideoID (PK) and all attributes from VIDEOITEM

---

## 🔧 Tools Used

- **Draw.io** — Primary ER/EER diagram tool (familiar from prior coursework)
- **ERD Plus** — Evaluated as alternative (cleaner UI, more beginner-friendly)

---

[← Back to Portfolio](README.md)
