INSERT INTO Moneda(
    Moneda,
    Sigla,
    Simbolo,
    Emisor
)

VALUES(
    'Dolar Americano',
    'USD',
    '$',
    'Reserva Federal'
)

ON CONFLICT(Moneda)

DO NOTHING;

-- Insertar cambio
INSERT INTO CambioMoneda(
    IdMoneda,
    Fecha,
    Cambio
)

VALUES(
    1,
    CURRENT_DATE,
    4200
)

ON CONFLICT(IdMoneda, Fecha)

DO UPDATE
SET Cambio = EXCLUDED.Cambio;

-- Alimentar los ultimos 2 meses
DO $$

DECLARE

    fecha_actual DATE;
    moneda_actual RECORD;

BEGIN

    FOR fecha_actual IN

        SELECT generate_series(
            CURRENT_DATE - INTERVAL '60 days',
            CURRENT_DATE,
            '1 day'
        )::DATE

    LOOP

        FOR moneda_actual IN
            SELECT * FROM Moneda

        LOOP

            INSERT INTO CambioMoneda(
                IdMoneda,
                Fecha,
                Cambio
            )

            VALUES(
                moneda_actual.Id,
                fecha_actual,
                ROUND((RANDOM()*5000 + 1000)::NUMERIC,2)
            )

            ON CONFLICT(IdMoneda, Fecha)

            DO UPDATE
            SET Cambio = EXCLUDED.Cambio;

        END LOOP;

    END LOOP;

END $$;