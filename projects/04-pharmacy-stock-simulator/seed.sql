-- ===========================
-- INSERTION TABLE categories
-- ===========================

INSERT INTO categories (name, description)
VALUES
('Pain Relief', 'Pain relief medicines'),
('Antibiotics', 'Medicines against bacterial infections'),
('Vitamins', 'Dietary supplements'),
('Digestive', 'Digestive system medicines'),
('Allergy', 'Anti-allergy medicines'),
('Dermatology', 'Skin care medicines');



-- ===========================
-- INSERTION TABLE suppliers
-- ===========================

INSERT INTO suppliers (
    name,
    phone_number,
    email,
    address
)
VALUES
(
    'MediSupply',
    '+2290100000001',
    'contact@medisupply.com',
    'Cotonou'
),
(
    'Health Pharma',
    '+2290100000002',
    'sales@healthpharma.com',
    'Porto-Novo'
),
(
    'BioMed Africa',
    '+2290100000003',
    'info@biomedafrica.com',
    'Parakou'
),
(
    'Global Drugs',
    '+2290100000004',
    'contact@globaldrugs.com',
    'Abomey'
),
(
    'LifeCare',
    '+2290100000005',
    'support@lifecare.com',
    'Bohicon'
);



-- ===========================
-- INSERTION TABLE medicines
-- ===========================

INSERT INTO medicines (
    name,
    dosage,
    price,
    stock,
    expiration_date,
    category_id,
    supplier_id
)
VALUES
('Paracetamol', '500 mg', 3.50, 120, '2028-03-15', 1, 1),
('Ibuprofen', '400 mg', 5.20, 80, '2027-11-20', 1, 2),
('Amoxicillin', '500 mg', 12.90, 45, '2027-08-10', 2, 1),
('Azithromycin', '250 mg', 18.50, 18, '2027-06-01', 2, 3),
('Vitamin C', '1000 mg', 6.80, 200, '2029-02-01', 3, 4),
('Vitamin D3', '1000 IU', 8.50, 160, '2028-10-10', 3, 5),
('Omeprazole', '20 mg', 9.30, 55, '2027-12-18', 4, 2),
('Smecta', '3 g', 7.90, 95, '2028-05-05', 4, 3),
('Cetirizine', '10 mg', 4.90, 70, '2028-01-22', 5, 5),
('Loratadine', '10 mg', 5.10, 9, '2027-09-12', 5, 4),
('Hydrocortisone Cream', '1%', 11.50, 12, '2028-04-09', 6, 2),
('Antiseptic Gel', '250 ml', 14.90, 30, '2029-06-30', 6, 1),
('Diclofenac', '50 mg', 10.20, 15, '2027-07-17', 1, 3),
('Probiotic', 'Capsules', 16.80, 25, '2028-08-14', 4, 5),
('Multivitamin', 'Tablets', 15.50, 140, '2029-03-25', 3, 4);