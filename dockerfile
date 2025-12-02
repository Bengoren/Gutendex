FROM python:3.9
WORKDIR /app


RUN apt-get update && \
    apt-get install -y \
    rsync \
    libpq-dev \
    && rm -rf /var/lib/apt/lists/*
# copy the requirements.txt file
COPY requirements.txt /app/

# install dependencies
RUN pip install -r requirements.txt

# copy necessary files
COPY static /app/static/
COPY manage.py /app/
COPY gutendex /app/gutendex/
COPY catalog_files/tmp/catalog.tar.bz2 /app/catalog_files/tmp/catalog.tar.bz2
COPY books /app/books/

# copy and run entrypoint script
COPY entrypoint.sh /app/
RUN chmod +x /app/entrypoint.sh
ENTRYPOINT ["./entrypoint.sh"]