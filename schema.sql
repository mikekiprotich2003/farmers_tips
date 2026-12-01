DROP TABLE IF EXISTS tips;

CREATE TABLE tips (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    category TEXT NOT NULL,
    content TEXT NOT NULL,
);

-- Coffee tips
INSERT INTO tips (category, content, date) VALUES
('coffee', 'Use shade trees to protect coffee plants from direct sunlight.'),
('coffee', 'Prune coffee plants regularly to improve airflow.'),
('coffee', 'Apply organic mulch to retain soil moisture.', ''),
('coffee', 'Harvest cherries only when fully ripe for best quality.'),
('coffee', 'Control pests like coffee borer beetles early.', '');

-- Maize tips
INSERT INTO tips (category, content, date) VALUES
('maize', 'Plant maize at the onset of rains for better germination.', '2026-09-13'),
('maize', 'Use nitrogen fertilizer during early growth stages.', '2026-09-13'),
('maize', 'Practice crop rotation to reduce soil depletion.', '2026-09-13'),
('maize', 'Space plants properly to avoid overcrowding.', '2026-09-13'),
('maize', 'Control fall armyworm with safe pesticides.', '2026-09-13');

-- Wheat tips
INSERT INTO tips (category, content, date) VALUES
('wheat', 'Rotate wheat with legumes to improve soil fertility.', '2026-09-13'),
('wheat', 'Irrigate during critical growth stages.', '2026-09-13'),
('wheat', 'Use certified seeds to ensure high yields.', '2026-09-13'),
('wheat', 'Apply fungicides to prevent rust disease.', '2026-09-13'),
('wheat', 'Harvest when grains are fully mature.', '2026-09-13');

-- Animal tips
INSERT INTO tips (category, content, date) VALUES
('animals', 'Provide clean water daily to livestock.', '2026-09-13'),
('animals', 'Vaccinate animals to prevent common diseases.', '2026-09-13'),
('animals', 'Ensure proper housing with ventilation.', '2026-09-13'),
('animals', 'Feed balanced diets for better productivity.', '2026-09-13'),
('animals', 'Regularly deworm animals to maintain health.', '2026-09-13');
