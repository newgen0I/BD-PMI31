SET NOCOUNT ON;

SELECT id, full_name, phone FROM Client ORDER BY id;

BEGIN TRANSACTION;

    UPDATE Client
    SET phone = N'+79009990001'
    WHERE id = 1;

    INSERT INTO Client (full_name, passport_series, passport_number, address, phone)
    VALUES (N'Тестов Тест Тестович', N'7899', N'999000', N'г. Ярославль, ул. Тестовая, д. 1', N'+79009990002');

    IF @@ROWCOUNT = 0
    BEGIN
        ROLLBACK TRANSACTION;
        THROW 50001, N'Не удалось добавить тестового клиента', 1;
    END

    SAVE TRANSACTION sp_after_insert;

    UPDATE Client
    SET address = N'г. Ярославль, временно изменено'
    WHERE id = 1;

    ROLLBACK TRANSACTION sp_after_insert;

    SELECT id, full_name, address, phone
    FROM Client
    WHERE id = 1 OR full_name = N'Тестов Тест Тестович';

ROLLBACK TRANSACTION;

SELECT id, full_name, address, phone
FROM Client
WHERE id = 1 OR full_name = N'Тестов Тест Тестович';

BEGIN TRANSACTION;

    INSERT INTO Client (full_name, passport_series, passport_number, address, phone)
    VALUES (N'Тестов Тест Тестович', N'7899', N'999000', N'г. Ярославль, ул. Тестовая, д. 1', N'+79009990002');

    UPDATE Client
    SET phone = N'+79009990099'
    WHERE full_name = N'Тестов Тест Тестович';

    IF EXISTS (SELECT 1 FROM Client WHERE full_name = N'Тестов Тест Тестович' AND phone = N'+79009990099')
        COMMIT TRANSACTION;
    ELSE
        ROLLBACK TRANSACTION;

SELECT id, full_name, address, phone
FROM Client
WHERE full_name = N'Тестов Тест Тестович';