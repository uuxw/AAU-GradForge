BEGIN;

-- This seed is intended for the empty GradForge project archive.
-- Stop before inserting anything if projects are already present.
DO $$
BEGIN
    IF EXISTS (SELECT 1 FROM public.projects) THEN
        RAISE EXCEPTION 'Seed requires an empty projects table.';
    END IF;
END;
$$;

WITH archive (title, description, specialization, difficulty, year, keywords) AS (
    VALUES
    -- 2021
    ('Campus Wi-Fi Coverage Map',
     'Maps signal readings by building and highlights low-coverage study areas.',
     'Networking', 2, 2021, ARRAY['wifi', 'coverage', 'signal strength', 'campus']),

    ('Student Club Event Calendar',
     'Lets club organizers publish activities and students filter events by date.',
     'Software Development', 1, 2021, ARRAY['calendar', 'student clubs', 'events', 'scheduling']),

    ('Library Book Demand Forecast',
     'Uses past borrowing totals to estimate monthly demand for each book category.',
     'Data Science and AI', 2, 2021, ARRAY['forecasting', 'library', 'borrowing', 'time series']),

    ('Phishing Awareness Quiz for Students',
     'Uses fictional email examples to teach students how to recognize suspicious messages.',
     'Cybersecurity', 1, 2021, ARRAY['phishing', 'awareness', 'email safety', 'quiz']),

    ('Campus Room Inventory',
     'Records classroom equipment and allows staff to filter rooms by available facilities.',
     'Software Development', 1, 2021, ARRAY['inventory', 'classrooms', 'equipment', 'facilities']),

    -- 2022
    ('Network Link Availability Monitor',
     'Summarizes connection availability and outage duration from lab device logs.',
     'Networking', 2, 2022, ARRAY['availability', 'network links', 'uptime', 'monitoring']),

    ('Electricity Use Forecast for Campus Buildings',
     'Predicts daily electricity demand from historical meter readings and the academic calendar.',
     'Data Science and AI', 3, 2022, ARRAY['energy', 'forecasting', 'meter readings', 'buildings']),

    ('Lab Equipment Booking System',
     'Lets students reserve lab equipment and prevents overlapping bookings.',
     'Software Development', 2, 2022, ARRAY['equipment booking', 'laboratory', 'reservations', 'scheduling']),

    ('File Integrity Change Reporter',
     'Compares file checksums with a saved baseline and reports changed or missing files.',
     'Cybersecurity', 2, 2022, ARRAY['file integrity', 'checksums', 'baseline', 'reporting']),

    ('Student Bus Ridership Dashboard',
     'Charts passenger counts by route and hour to identify crowded campus bus services.',
     'Data Science and AI', 1, 2022, ARRAY['ridership', 'transportation', 'dashboard', 'aggregation']),

    -- 2023
    -- Similar pair 1: compare with Campus Wi-Fi Coverage Map.
    ('Campus Wi-Fi Coverage Mapper',
     'Combines student signal measurements into floor maps of campus wireless coverage.',
     'Networking', 2, 2023, ARRAY['wifi', 'coverage', 'signal strength', 'floor maps']),

    ('Research Consent Record Manager',
     'Tracks participant consent decisions and withdrawal dates for student research studies.',
     'Software Development', 2, 2023, ARRAY['consent', 'research', 'records', 'participants']),

    ('Backup Recovery Verification Dashboard',
     'Compares scheduled backup records with restore-test results to identify unverified backups.',
     'Cybersecurity', 2, 2023, ARRAY['backups', 'recovery', 'verification', 'dashboard']),

    ('Campus Water Leak Prediction',
     'Flags unusual water consumption using hourly meter readings and building occupancy.',
     'Data Science and AI', 3, 2023, ARRAY['water consumption', 'anomaly detection', 'meters', 'occupancy']),

    ('Networking Lab Address Planner',
     'Calculates subnet ranges from class sizes and checks a proposed lab address plan for overlaps.',
     'Networking', 1, 2023, ARRAY['subnetting', 'address planning', 'ipv4', 'laboratory']),

    -- 2024
    -- Similar pair 2: compare with Phishing Awareness Quiz for Students.
    ('Student Phishing Awareness Quiz',
     'Measures how accurately students recognize warning signs in fictional emails before and after a lesson.',
     'Cybersecurity', 2, 2024, ARRAY['phishing', 'awareness', 'email safety', 'learning assessment']),

    ('Cafeteria Meal Demand Estimator',
     'Estimates how many portions to prepare using historical sales and class schedules.',
     'Data Science and AI', 2, 2024, ARRAY['meal demand', 'sales', 'cafeteria', 'regression']),

    ('Accessible Campus Route Directory',
     'Helps students find routes between buildings that match their accessibility needs.',
     'Software Development', 2, 2024, ARRAY['accessibility', 'routes', 'campus maps', 'navigation']),

    ('Voice Call Quality Analyzer',
     'Compares delay, jitter, and packet loss across recorded campus network measurements.',
     'Networking', 3, 2024, ARRAY['voice quality', 'jitter', 'latency', 'packet loss']),

    ('Department Access Review Tracker',
     'Helps department supervisors review access assignments and record approval decisions.',
     'Cybersecurity', 1, 2024, ARRAY['access review', 'permissions', 'audit records', 'approvals']),

    -- 2025
    -- Similar pair 3: compare with Lab Equipment Booking System.
    ('Laboratory Equipment Booking Portal',
     'Manages equipment reservations across shared laboratories and displays booking conflicts.',
     'Software Development', 2, 2025, ARRAY['equipment booking', 'laboratory', 'reservations', 'conflicts']),

    ('Campus Network Capacity Forecast',
     'Uses historical link utilization to estimate which campus links will reach capacity first.',
     'Networking', 3, 2025, ARRAY['capacity planning', 'bandwidth', 'utilization', 'network links']),

    ('Recycling Bin Fill-Level Classifier',
     'Classifies bin sensor readings into collection priorities and evaluates predictions against pickup records.',
     'Data Science and AI', 3, 2025, ARRAY['classification', 'recycling', 'sensors', 'collection']),

    ('Privacy Notice Readability Dashboard',
     'Compares sample privacy notices by reading level and labels the topics each notice covers.',
     'Cybersecurity', 1, 2025, ARRAY['privacy', 'readability', 'notices', 'dashboard']),

    ('Academic Advising Queue Manager',
     'Issues appointment tickets and shows students their position in an advising queue.',
     'Software Development', 1, 2025, ARRAY['advising', 'queue', 'appointments', 'tickets'])
),
inserted_projects AS (
    INSERT INTO public.projects (
        title, description, specialization, difficulty, year, status, student_id
    )
    SELECT title, description, specialization, difficulty, year, 'completed', NULL
    FROM archive
    RETURNING id, title
)
INSERT INTO public.project_keywords (project_id, keyword)
SELECT p.id, k.keyword
FROM inserted_projects AS p
JOIN archive AS a ON a.title = p.title
CROSS JOIN LATERAL unnest(a.keywords) AS k(keyword);

COMMIT;