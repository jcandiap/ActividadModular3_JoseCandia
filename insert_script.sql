USE veterinary_clinic;

INSERT INTO owner (name, address, phone)
VALUES ('Juan Pérez', 'Calle Falsa 123', '555-1234'),
('Ana Gómez', 'Avenida Siempre Viva 456', '555-5678'),
('Carlos Ruiz', 'Calle 8 de octubre 789', '555-8765');

INSERT INTO pet_type (description) VALUES ('Perro');
INSERT INTO pet_type (description) VALUES ('Gato');

INSERT INTO pet (name, type, birthdate, owner_id) VALUES ('Rex', 1, '2020-05-10', 1);
INSERT INTO pet (name, type, birthdate, owner_id) VALUES ('Luna', 2, '2019-02-20', 2);
INSERT INTO pet (name, type, birthdate, owner_id) VALUES ('Fido', 1, '2021-03-15', 3);

INSERT INTO specialty (description) VALUES ('Veterinario'),
('Especialista en dermatología'),
('Cardiólogo veterinario');

INSERT INTO professional (name, specialty_id) VALUES ('Dr. Martínez', 1);
INSERT INTO professional (name, specialty_id) VALUES ('Dr. Pérez', 2);
INSERT INTO professional (name, specialty_id) VALUES ('Dr. López', 3);

INSERT INTO attention (attention_date, description, pet_id, professional_id) VALUES ('2025-03-01', 'Chequeo general', 1, 1);
INSERT INTO attention (attention_date, description, pet_id, professional_id) VALUES ('2025-03-05', 'Tratamiento dermatológico', 2, 2);
INSERT INTO attention (attention_date, description, pet_id, professional_id) VALUES ('2025-03-07', 'Consulta cardiológica', 3, 3);