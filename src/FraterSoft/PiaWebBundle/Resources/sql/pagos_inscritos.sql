BEGIN;

CREATE TABLE piaaccess.trpagosinscritos (
    idpago bigint NOT NULL,
    idinscrito bigint NOT NULL,
    CONSTRAINT pk_trpagosinscritos PRIMARY KEY (idpago, idinscrito),
    CONSTRAINT fk_trpagosinscritos_pago FOREIGN KEY (idpago)
        REFERENCES piaaccess.tmpagos (id) ON DELETE CASCADE,
    CONSTRAINT fk_trpagosinscritos_inscrito FOREIGN KEY (idinscrito)
        REFERENCES piaaccess.tminscritos (id) ON DELETE CASCADE
);

CREATE INDEX idx_trpagosinscritos_idinscrito
    ON piaaccess.trpagosinscritos (idinscrito);

-- Backfill payments whose registration was stored in tmpagos.idinscrito.
-- Historical group links that were never persisted cannot be inferred safely here.
INSERT INTO piaaccess.trpagosinscritos (idpago, idinscrito)
SELECT p.id, p.idinscrito
FROM piaaccess.tmpagos p
WHERE p.idinscrito IS NOT NULL;

COMMIT;
