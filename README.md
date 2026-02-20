# Analytics Demo — Data Warehouse con dbt + Snowflake

Questo progetto implementa un moderno data warehouse utilizzando **dbt** per la modellazione, la documentazione e i test, e **Snowflake** come data platform.  
L’obiettivo è dimostrare un flusso completo di trasformazione dati basato su best practice: staging, modelli intermedi, star schema e documentazione automatica.

---

## 🎯 Motivazione del progetto

Questo progetto nasce con l’obiettivo di dimostrare competenze reali nella costruzione di un moderno data warehouse utilizzando strumenti oggi fondamentali nel mondo della Data Engineering.

In particolare, il progetto vuole mostrare:

- la capacità di progettare un flusso dati completo, dalla raw layer allo star schema
- l’utilizzo di dbt per trasformazioni modulari, test di qualità e documentazione automatica
- la gestione di un ambiente Snowflake con modelli puliti, riproducibili e versionati
- l’adozione di best practice professionali (naming, folder structure, staging → intermediate → mart)
- la creazione di un progetto presentabile a team tecnici, recruiter e collaboratori

L’obiettivo finale è fornire un esempio concreto e verificabile del mio approccio alla Data Engineering:  
**strutturato, documentato, testato e orientato alla qualità.**

--

## 📁 Struttura del progetto

```
analytics_demo/
  ├── models/
  │   ├── staging/
  │   │   ├── stg_customers.sql
  │   │   ├── stg_customers.yml
  │   │   ├── stg_products.sql
  │   │   ├── stg_products.yml
  │   │   ├── stg_sales.sql
  │   │   └── stg_sales.yml
  │   ├── intermediate/
  │   │   ├── int_sales_enriched.sql
  │   │   └── int_sales_enriched.yml
  │   ├── mart/
  │   │   ├── dim_customers.sql
  │   │   ├── dim_customers.yml
  │   │   ├── dim_products.sql
  │   │   ├── dim_products.yml
  │   │   ├── dim_date.sql
  │   │   ├── dim_date.yml
  │   │   ├── sales_summary.sql
  │   │   └── sales_summary.yml
  │   └── snapshots/
  │       └── customers_snapshot.sql
  ├── seeds/
  ├── docs/
  ├── tests/
  ├── macros/
  ├── dbt_project.yml
  └── README.md
```

---

## 🧱 Architettura dei modelli

### **1. Staging**
Normalizzazione e pulizia dei dati provenienti dalle tabelle raw:

- `stg_customers`
- `stg_products`
- `stg_sales`

Ogni modello include test di:

- `not_null`
- `unique`
- `relationships` (dove applicabile)

---

### **2. Intermediate**
Arricchimento dei dati tramite join:

- `int_sales_enriched`  
  Combina vendite, clienti e prodotti in un unico dataset arricchito.

---

### **3. Star Schema (Mart Layer)**

#### **Dimensioni**
- `dim_customers`
- `dim_products`
- `dim_date`

#### **Fatto**
- `sales_summary`

Tutti i modelli includono:

- descrizioni
- test di qualità
- documentazione dbt
- lineage automatico

---

## 📊 Documentazione dbt

Il progetto include:

- descrizioni dei modelli
- descrizioni delle colonne
- test documentati
- lineage grafico
- screenshot della documentazione generata

Per generare la documentazione:

```
dbt docs generate
dbt docs serve
```

---

## 🧪 Esecuzione dei modelli e dei test

### Eseguire i modelli:
```
dbt run
```

### Eseguire i test:
```
dbt test
```

---

## 🖼️ Screenshot inclusi

Il progetto contiene 5 screenshot ufficiali:

1. Struttura del progetto  
2. Lineage  
3. Documentazione `dim_date`  
4. Documentazione `sales_summary`  
5. Test dei modelli  

Tutti salvati nella cartella:

```
docs/
```

---

## 👤 Autore

**Carlos Alberto Nichele**  
Data Engineer — Modern Data Stack  
dbt • Snowflake • SQL • Python

