/* Q1)
Write a procedure called AddNewRoom.
Ensure this procedure will add a new Room to the Rooms Table.
The Procedure should have 4 parameters, for building, room_number, 
number_seats, description.
Make sure you complete the code and compile it.*/

/**CREATE OR REPLACE PROCEDURE AddNewRoom (
    p_building rooms.building%TYPE,
    p_room_number rooms.room_number%TYPE,
    p_number_seats rooms.number_seats%TYPE,
    p_description rooms.description%TYPE)
AS 
BEGIN 
-- Insert a new row in the rooms table. 
-- Use rooms_sequence to generate the new room id. 
INSERT INTO rooms 
VALUES (rooms_sequence.nextval, p_building, p_room_number,
p_number_seats, p_description);
END AddNewRoom;**/


/* Q2) 
Write an anonymous block of code to test the AddNewRoom procedure with the values:
'Building 8', 410, 40, 'Small Lab'. 

BEGIN
    ADDNEWROOM('Building 8', 410, 40, 'Small Lab')
END; **/


/* Q3)
Write a GetRoomSeats function to return the number of seats in a room, 
identified by its room ID.
Hint: uses a room-id parameter. This function should also print the building and room
number of the room. 

CREATE OR REPLACE FUNCTION GetRoomSeats(p_room_id, rooms.room_id%TYPE)
RETURN NUMBER -- Function always return a value
IS  
    v_seats rooms.number_seats%TYPE;
    v_building rooms.building%TYPE;
    v_number rooms.room_number%TYPE;
BEGIN  
-- Get the current and maximum students for the requested course. 
SELECT number_seats, building, room_number 
    INTO v_seats, v_building, v_number 
    FROM rooms
    WHERE room_id = p_room_id;

DBMS_OUTPUT.PUT_LINE('Building: ' || v_building || ' , Room: ' || v_number);

RETURN v_seats; -- Notice the return statement information being sent back to the calling statement.
END GetRoomSeats; **/



/* Q4: Write an anonymous block of code to test the GetRoomSeats function using 
room code 20005.
The code is to print a formatted response such as: Number of seats available: 10


BEGIN
    DBMS_OUTPUT.PUT_LINE('Number of seats available: ' || GetRoomSeats(20005));
    END; */



/* Q5: Modify the code in GetRoomSeats to include an exception block to handle 
the case where no row is 
-- found to match the parameterised room-id. In this case, it is to print the message:
-- 'No room found for id: nnnnn' where nnnnn is the parameterised room ID.
-- In addition, this same message is to be inserted into the log_table table.

CREATE OR REPLACE FUNCTION GetRoomSeats(p_room_id rooms.room_id%TYPE)
RETURN NUMBER -- Functions always return a value
IS 
    v_seats rooms.number_seats%TYPE;
    v_building rooms.building%TYPE;
    v_number rooms.room_number%TYPE;
    v_message log_table.message%TYPE;
BEGIN
  -- Get the current and maximum students for the requested course.
  SELECT number_seats, building, room_number, log_table 
      INTO v_seats, v_building, v_number, v_message 
      FROM rooms 
      WHERE room_id = p_room_id;
  
  DBMS_OUTPUT.PUT_LINE('Building: ' || v_building || ', Room: ' || v_number);

  RETURN v_seats; -- Notice the return statement information being sent back to the calling statement.

END GetRoomSeats; */


/* Q6: Write an anonymous block of code to test the GetRoomSeats function using room
code 20005, which we know does not exist. 
Also, execute the following code to check for the message in the log_table.

SELECT *
FROM log_table;*/

/*BEGIN 
    DBMS_OUTPUT.PUT_LINE('Number of seats available: ' || GetRoomSeats(20005));
END;*/



/* Q7: Write a procedure ListRooms to lis/printt the id, building and room number 
of all the rooms in the rooms table.
The procedure is to include the cursor to iterate over the rooms. Include code to
test the procedure. 

CREATE OR REPLACE PROCEDURE ListRooms 
IS
    CURSOR c_rooms IS
       SELECT * 
       FROM rooms;
BEGIN  
    FOR r_room in c_rooms LOOP 
    DBMS_OUTPUT.PUT_LINE(r_room.room_id || ', ' || r_room.building || ', ' 
    || r_room.room_number);
    END LOOP;
END ListRooms;

BEGIN
    ListRooms();
END;*/


/* Q8: Write a IncreaseCredits function to adjust/update the number of credits for
each student upwards by 1 or 2.
The function to include the following:
 Include a parameter to indicate whether a student gets 1 or 2 credits based on 
the following criteria.
 If the student has the parameterised number of credits or less, add 1 credit to the student's credits.
 If the student has more than the parameterised credits, add 2 credits to the student's credits.
 Include a Major parameter to restrict the updates to single major.
 Count the number of students that got an extra credit and the number of students that got 2 extra credits.
 After the processing of the students, print the two totals in formatted messages to the screen.
 Return the total number of credits granted and print this number in the calling code,
 in the format, for example where 33 credits were allocated to History students and the thresold was 15 credits:
    -- Total Credits allocated to History students: 33, threshold is 15.

CREATE OR REPLACE FUNCTION IncreaseCredits(p_threshold students.current_credits%TYPE,
                            p_major students.major%TYPE)
RETURN NUMBER 
IS
    CURSOR c_students IS  
       SELECT *
       FROM students  
       WHERE major = p_major 
       FOR UPDATE OF current_credits;

    v_credits students.current_credits%TYPE;
    v_singles NUMBER := 0;
    v_doubles NUMBER := 0;
    v_total NUMBER := 0;
BEGIN 
   FOR r_student in c_students LOOP 
       DBMS_OUTPUT.PUT_LINE('Pre-Update: ' || r_student.first_name || ' ' || 
       r_student.last_name || ', ' || r_student.current_credits);
       IF r_student.current_credits <= p_threshold THEN 
           v_singles := v_singles + 1;
           v_credits := r_student.current_credits + 1;
       ELSE 
           v_doubles := v_doubles + 1;
           v_credits := r_student.current_credits + 2;
       END IF;
       UPDATE students 
       SET current_credits = v_credits 
       WHERE CURRENT OF c_students;
    END LOOP;
    DBMS_OTUPUT.PUT_LINE('Number of students with a single increment: ' || v_singles);
    DBMS_OTUPUT.PUT_LINE('Number of students with a double increment: ' || v_doubles);
    v_total := v_singles + (v_doubles * 2);
    RETURN v_total;
END IncreaseCredits;*/



/*
Q9: Include anonymous code to test the function for a threshold of 10 and a major 
of 'Computer Science'. 

DECLARE 
    v_threshold students.current_credits%TYPE := 10;
    v_major students.major%TYPE := 'Computer Science';
    v_increments NUMBER := 0; 
BEGIN 
    v_increments := IncreaseCredits(v_threshold, v_major);
    DBMS_OUTPUT.PUT_LINE('Total Credits allocated to ' || v_major || ' students: '
    || v_increments || ', threshold is ' || v_threshold || '.');
END;**/