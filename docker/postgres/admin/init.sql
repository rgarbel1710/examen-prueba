CREATE TABLE IF NOT EXISTS mensajes (
    id      SERIAL PRIMARY KEY,
    nombre  VARCHAR(100) NOT NULL,
    email   VARCHAR(200) NOT NULL,
    mensaje TEXT NOT NULL,
    fecha   TIMESTAMPTZ DEFAULT now()
);
ALTER TABLE mensajes OWNER TO :"usuario";
