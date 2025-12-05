
BEGIN TRY
    BEGIN TRANSACTION;

    -- Get System Admin ID
    DECLARE @SystemAdminId INT;
    SELECT @SystemAdminId = Id FROM Users WHERE Role = 2;

    -- Insert Users only if they don't exist
    INSERT INTO Users (Name, Role, Email, SendEmail, Pin, CreatedTime, CreatedBy)
    SELECT Name, Role, Email, SendEmail, Pin, SYSDATETIMEOFFSET(), @SystemAdminId
    FROM (
        VALUES
        ('Gayathri', 1, 'gayathrisr855@gmail.com', 1, '1001'),
        ('Gokul', 1, 'gokulakrishnans122@gmail.com', 1, '1001'),
        ('Kiruthika', 1, 'kiruthika@trip.com', 1, '1001'),
        ('Narendran', 1, 'narendranashok58@gmail.com', 1, '1001'),
        ('Navin', 1, 'navinnavin95951@gmail.com', 1, '1001'),
        ('Sangeetha', 1, 'sangeethajayakumar12@gmail.com', 1, '1001'),
        ('Sarath', 1, 'sarathofficial95000@mail.com', 1, '1001')
    ) AS NewUsers(Name, Role, Email, SendEmail, Pin)
    WHERE NOT EXISTS (SELECT 1 FROM Users U WHERE U.Email = NewUsers.Email);

    UPDATE SystemSettings
    SET ArrivalLabel = 'Carmelram',
        DepartureLabel = 'Coimbatore',
        UpdatedBy = @SystemAdminId,
        UpdatedTime = SYSDATETIMEOFFSET()
    WHERE SettingsId = 1; 

    COMMIT TRANSACTION;
    PRINT 'Release script executed successfully.';
END TRY
BEGIN CATCH
    ROLLBACK TRANSACTION;
    PRINT 'Error occurred: ' + ERROR_MESSAGE();
END CATCH;
