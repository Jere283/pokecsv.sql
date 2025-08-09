CREATE PROCEDURE pokequeue.create_poke_request
(
    @type NVARCHAR(255),
    @sample_size INT = NULL  -- optional parameter with default NULL
)
AS
BEGIN
    SET NOCOUNT ON;

    INSERT INTO pokequeue.requests (
        [type],
        [url],
        id_status,
        sample_size
    )
    VALUES (
        @type,
        '',
        (SELECT id FROM pokequeue.status WHERE description = 'sent'),
        @sample_size
    );

    SELECT MAX(id) AS id FROM pokequeue.requests;
END;
