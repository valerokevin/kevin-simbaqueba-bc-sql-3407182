-- EQUIPMENT (5 registros)
CREATE TABLE equipment (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    name TEXT NOT NULL,
    type TEXT NOT NULL,
    brand TEXT,
    status TEXT
);

INSERT INTO equipment (name, type, brand, status) VALUES
('Consola DJ Pioneer', 'DJ', 'Pioneer', 'available'),
('Parlantes JBL 15"', 'Sonido', 'JBL', 'booked'),
('Luces LED RGB', 'Luces', 'Generic', 'available'),
('Máquina de humo', 'Efectos', 'Chauvet', 'maintenance'),
('Controlador DJ DDJ-400', 'DJ', 'Pioneer', 'available');


-- CLIENTS (5 registros)
CREATE TABLE clients (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    name TEXT NOT NULL,
    email TEXT,
    phone TEXT
);

INSERT INTO clients (name, email, phone) VALUES
('Juan Perez', 'juan@gmail.com', '3001234567'),
('Maria Lopez', 'maria@gmail.com', '3012345678'),
('Carlos Gomez', 'carlos@gmail.com', '3023456789'),
('Ana Torres', 'ana@gmail.com', '3034567890'),
('Luis Ramirez', 'luis@gmail.com', '3045678901');


-- EVENTS (5 registros)
CREATE TABLE events (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    name TEXT NOT NULL,
    location TEXT,
    event_date TEXT
);

INSERT INTO events (name, location, event_date) VALUES
('Boda Juan & Maria', 'Bogotá', '2026-04-01'),
('Fiesta Empresarial', 'Medellín', '2026-04-02'),
('Cumpleaños 18', 'Cali', '2026-04-03'),
('Evento Corporativo', 'Barranquilla', '2026-04-04'),
('Concierto Privado', 'Cartagena', '2026-04-05');


-- BOOKINGS (tabla principal - 15 registros)
CREATE TABLE bookings (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    equipment_id INTEGER,
    client_id INTEGER,
    event_id INTEGER,
    start_date TEXT,
    end_date TEXT,
    total_price REAL,
    FOREIGN KEY (equipment_id) REFERENCES equipment(id),
    FOREIGN KEY (client_id) REFERENCES clients(id),
    FOREIGN KEY (event_id) REFERENCES events(id)
);

INSERT INTO bookings (equipment_id, client_id, event_id, start_date, end_date, total_price) VALUES
(1, 1, 1, '2026-04-01', '2026-04-02', 200),
(2, 2, 2, '2026-04-02', '2026-04-04', 500),
(3, 3, 3, '2026-04-03', '2026-04-05', 350),
(4, 4, 4, '2026-04-04', '2026-04-06', 400),
(5, 5, 5, '2026-04-05', '2026-04-07', 300),

(1, 2, 1, '2026-04-06', '2026-04-07', 220),
(2, 3, 2, '2026-04-07', '2026-04-09', 550),
(3, 4, 3, '2026-04-08', '2026-04-10', 360),
(4, 5, 4, '2026-04-09', '2026-04-11', 420),
(5, 1, 5, '2026-04-10', '2026-04-12', 310),

(1, 3, 1, '2026-04-11', '2026-04-13', 250),
(2, 4, 2, '2026-04-12', '2026-04-14', 600),
(3, 5, 3, '2026-04-13', '2026-04-15', 370),
(4, 1, 4, '2026-04-14', '2026-04-16', 450),
(5, 2, 5, '2026-04-15', '2026-04-17', 320);