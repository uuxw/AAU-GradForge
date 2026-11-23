BEGIN;

CREATE TABLE public.users (
    id SERIAL PRIMARY KEY,
    full_name TEXT,
    email TEXT NOT NULL UNIQUE,
    password_hash TEXT NOT NULL,
    role TEXT NOT NULL CHECK (role IN ('student', 'professor')),
    specialization TEXT,
    interests TEXT,
    created_at TIMESTAMP DEFAULT NOW()
);

CREATE TABLE public.projects (
    id SERIAL PRIMARY KEY,
    title TEXT NOT NULL,
    description TEXT,
    specialization TEXT,
    difficulty INTEGER NOT NULL CHECK (difficulty BETWEEN 1 AND 3),
    status TEXT NOT NULL DEFAULT 'pending'
        CHECK (status IN ('pending', 'approved', 'rejected', 'completed')),
    year INTEGER,
    student_id INTEGER REFERENCES public.users (id),
    reviewed_by INTEGER REFERENCES public.users (id),
    professor_feedback TEXT,
    created_at TIMESTAMP DEFAULT NOW()
);

CREATE TABLE public.project_keywords (
    id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES public.projects (id) ON DELETE CASCADE,
    keyword TEXT NOT NULL CHECK (keyword = LOWER(keyword))
);

CREATE TABLE public.progress_updates (
    id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES public.projects (id) ON DELETE CASCADE,
    progress_percent INTEGER NOT NULL CHECK (progress_percent BETWEEN 0 AND 100),
    note TEXT,
    created_at TIMESTAMP DEFAULT NOW()
);

CREATE INDEX idx_projects_status ON public.projects (status);
CREATE INDEX idx_projects_student_id ON public.projects (student_id);
CREATE INDEX idx_project_keywords_keyword ON public.project_keywords (keyword);

COMMIT;