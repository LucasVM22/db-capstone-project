-- -----------------------------------------------------
-- Table `LittleLemonDB`.`Bookings`
-- -----------------------------------------------------
/*
  `BookingID` INT NOT NULL,
  `Date` DATE NULL,
  `TableNumber` INT NULL,
  `BookingsCustomerID` INT NOT NULL,
  PRIMARY KEY (`BookingID`),
  INDEX `BookingsCustomerID_idx` (`BookingsCustomerID` ASC),
  CONSTRAINT `BookingsCustomerID`
    FOREIGN KEY (`BookingsCustomerID`)
    REFERENCES `LittleLemonDB`.`Customer` (`CustomerID`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION
*/

--Create a new procedure called AddBooking to add a new table booking record.

CREATE PROCEDURE AddBooking(IN bookingDate DATE, IN tableNum INT, IN customerId INT)
BEGIN
    INSERT INTO Bookings (Date, TableNumber, BookingsCustomerID)
    VALUES (bookingDate, tableNum, customerId);
END;

--calling
CALL AddBooking('2023-10-10', 5, 1);

--Create a new procedure called UpdateBooking that they can use to update existing bookings in the booking table. The procedure should have two input parameters in the form of booking id and booking date. You must also include an UPDATE statement inside the procedure. 

CREATE PROCEDURE UpdateBooking(IN bookingId INT, IN bookingDate DATE)
BEGIN
    UPDATE Bookings
    SET Date = bookingDate
    WHERE BookingID = bookingId;
END;

--calling
CALL UpdateBooking(1, '2023-10-15');

--Create a new procedure called CancelBooking that they can use to cancel or remove a booking. The procedure should have one input parameter in the form of booking id. You must also write a DELETE statement inside the procedure. 

CREATE PROCEDURE CancelBooking(IN bookingId INT)
BEGIN
    DELETE FROM BOOKINGS
    WHERE BookingID = bookingId;
END;

--calling
CALL CancelBooking(1);