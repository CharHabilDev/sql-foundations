# Les contraintes SQL

Les contraintes permettent de garantir l'intégrité des données d'une base de données.

---

## PRIMARY KEY

Identifie de manière unique chaque ligne d'une table.

### Création

```sql
id SERIAL PRIMARY KEY
```

### Après création

```sql
ALTER TABLE students
ADD CONSTRAINT pk_students
PRIMARY KEY (id);
```

---

## UNIQUE

Empêche les doublons.

### Création

```sql
email VARCHAR(150)
    CONSTRAINT uq_students_email UNIQUE
```

### Après création

```sql
ALTER TABLE students
ADD CONSTRAINT uq_students_email
UNIQUE (email);
```

---

## NOT NULL

Empêche les valeurs NULL.

### Création

```sql
firstname VARCHAR(100) NOT NULL
```

### Après création

```sql
ALTER TABLE students
ALTER COLUMN firstname
SET NOT NULL;
```

---

## DEFAULT

Définit une valeur par défaut.

### Création

```sql
is_active BOOLEAN DEFAULT TRUE
```

### Après création

```sql
ALTER TABLE students
ALTER COLUMN is_active
SET DEFAULT TRUE;
```

---

## CHECK

Valide une condition.

### Création

```sql
average_grade NUMERIC(4,2)
CONSTRAINT ck_students_average_grade
CHECK (average_grade BETWEEN 0 AND 20)
```

### Après création

```sql
ALTER TABLE students
ADD CONSTRAINT ck_students_average_grade
CHECK (average_grade BETWEEN 0 AND 20);
```

---

## FOREIGN KEY

Lie une table à une autre.

### Création

```sql
classroom_id INT
CONSTRAINT fk_students_classroom
REFERENCES classrooms(id)
```

### Après création

```sql
ALTER TABLE students
ADD CONSTRAINT fk_students_classroom
FOREIGN KEY (classroom_id)
REFERENCES classrooms(id);
```

---

# Résumé

| Contrainte | Création | Modification |
|------------|----------|--------------|
| PRIMARY KEY | ✔️ | ✔️ |
| UNIQUE | ✔️ | ✔️ |
| CHECK | ✔️ | ✔️ |
| FOREIGN KEY | ✔️ | ✔️ |
| NOT NULL | ✔️ | `ALTER COLUMN ... SET NOT NULL` |
| DEFAULT | ✔️ | `ALTER COLUMN ... SET DEFAULT` |