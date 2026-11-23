import os
from contextlib import closing
from pathlib import Path

import psycopg2
from dotenv import load_dotenv


def main():
    load_dotenv(Path(__file__).with_name(".env"), override=True)
    database_url = os.environ["DATABASE_URL"]

    with closing(psycopg2.connect(database_url)) as connection:
        with connection.cursor() as cursor:
            cursor.execute("SELECT COUNT(*) FROM public.projects")
            project_count = cursor.fetchone()[0]

    print(f"Projects in gradforge_db: {project_count}")


if __name__ == "__main__":
    main()