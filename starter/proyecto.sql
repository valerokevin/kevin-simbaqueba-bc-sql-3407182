-- CLIENTS
CREATE TABLE IF NOT EXISTS clients (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    name TEXT NOT NULL,
    email TEXT UNIQUE,
    phone TEXT UNIQUE,
    created_at TEXT DEFAULT CURRENT_TIMESTAMP
);

-- EQUIPMENT
CREATE TABLE IF NOT EXISTS equipment (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    name TEXT NOT NULL,
    type TEXT NOT NULL,
    brand TEXT,
    status TEXT NOT NULL DEFAULT 'available'
        CHECK (status IN ('available', 'booked', 'maintenance'))
);

-- BOOKINGS (tabla principal)
CREATE TABLE IF NOT EXISTS bookings (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    equipment_id INTEGER NOT NULL,
    client_id INTEGER NOT NULL,
    start_date TEXT NOT NULL,
    end_date TEXT NOT NULL,
    total_price REAL NOT NULL CHECK (total_price >= 0),

    FOREIGN KEY (equipment_id) REFERENCES equipment(id),
    FOREIGN KEY (client_id) REFERENCES clients(id)
);

-- INSERT CLIENTS (5)
INSERT INTO clients (name, email, phone) VALUES
('Juan Perez', 'juan@gmail.com', '3001234567'),
('Maria Lopez', 'maria@gmail.com', '3012345678'),
('Carlos Gomez', 'carlos@gmail.com', '3023456789'),
('Ana Torres', 'ana@gmail.com', '3034567890'),
('Luis Ramirez', 'luis@gmail.com', '3045678901');

-- INSERT EQUIPMENT (5)
INSERT INTO equipment (name, type, brand, status) VALUES
('Consola DJ Pioneer', 'DJ', 'Pioneer', 'available'),
('Parlantes JBL 15"', 'Sonido', 'JBL', 'booked'),
('Luces LED RGB', 'Luces', 'Generic', 'available'),
('Máquina de humo', 'Efectos', 'Chauvet', 'maintenance'),
('Controlador DJ DDJ-400', 'DJ', 'Pioneer', 'available');

-- INSERT BOOKINGS (15)
INSERT INTO bookings (equipment_id, client_id, start_date, end_date, total_price) VALUES
(1, 1, '2026-04-01', '2026-04-02', 200),
(2, 2, '2026-04-02', '2026-04-04', 500),
(3, 3, '2026-04-03', '2026-04-05', 350),
(4, 4, '2026-04-04', '2026-04-06', 400),
(5, 5, '2026-04-05', '2026-04-07', 300),

(1, 2, '2026-04-06', '2026-04-07', 220),
(2, 3, '2026-04-07', '2026-04-09', 550),
(3, 4, '2026-04-08', '2026-04-10', 360),
(4, 5, '2026-04-09', '2026-04-11', 420),
(5, 1, '2026-04-10', '2026-04-12', 310),

(1, 3, '2026-04-11', '2026-04-13', 250),
(2, 4, '2026-04-12', '2026-04-14', 600),
(3, 5, '2026-04-13', '2026-04-15', 370),
(4, 1, '2026-04-14', '2026-04-16', 450),
(5, 2, '2026-04-15', '2026-04-17', 320);