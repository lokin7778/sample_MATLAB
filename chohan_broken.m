% A game of chohan with 2 players
clc
clear

% set up some constants to refer to odd and even. The specific numbers used
% here are arbitrary, and we are really just making the code more readable.
odd = 1;
even = 2;

Name1 = input("Enter Player1's name: ",'s');

    % BUG - There is incorrect placement of the quotation mark as it
    %       disrupts the code's flow. 

    % FIX - Change the opening quotation to be of double quotes and let the
    %       in text quotation be a single quote. Added a colon and a space
    %       for better readability of the code while inputting.

Name2 = input("Enter Player2's name: ",'s');

    % BUG - There is yet anothe incorrect placement of the quotation mark
    %       while taking in the string input.
    
    % FIX - Change the opening quotes to be of double quotation marks and
    %       let the in-text quotation be as single quotes. Added a colon 
    %       and a space for better readability of the code while inputting.       

% Player 1
% Print current player and give instructions
fprintf('%s, choose your bet.\n',Name1);

    % BUG - While using frpintf(), in the placeholder's place, there is a
    %       %i which means displaying an integer value, but here we need to
    %       display a string value, Name1.

    % FIX - Change the %i to be %s in order to read from the string Name1

%  input 
input_bet1 = input('Enter 1 for odd or 2 for even: ','s');
input_bet1 = str2num(input_bet1);

    % BUG - Similarly here, the input() function should read an integer
    %       according to the prompt but here they have used a 's' formatter
    %       which inputs a string while we need to input an integer.

    % FIX - To fix this, create a new line which converts the string to a
    %       numeric value. This should fix the error. Then assign
    %       input_bet1 to hold the value of the converted number's value.

% Record the bet in the player bet vector. 
if input_bet1 == odd ||  input_bet1 == even
    player1_bet = input_bet1;

    % BUG - In the above lines of code, they have used the && logical
    %       operator which shouldn't be used as a number can't be even or
    %       odd at the same time.

    % FIX - Change the '&&' logical operator to '||' logical operator.
else
% if the user put anything else default to even
    fprintf('Invalid bet, defaulting to even.\n')
    player1_bet = even;
end

% Player 2
fprintf('%s, choose your bet.\n',Name2)
    
%  input 
input_bet2 = input('Enter 1 for odd or 2 for even: ','s');
input_bet2 = str2num(input_bet2);

    % BUG - This input() function was taking in a string input, but we
    %       needed a integer input.

    % FIX - Declare a variable input_bet2 and let it hold the value of the
    %       converted string to number's value after using the str2num
    %       function.
    
% Record the bet in the player bet vector. 
if input_bet2 == odd && input_bet2 == even
    player2_bet = input_bet2;
else
% if the user put anything else default to even
    fprintf('Invalid bet, defaulting to even.\n')
    player2_bet = even;
end


% Roll the dice! 
% This generates a 1 by 6 matrix of random integers from 1 to 6
% See "help randi" for more details
roll_vector = randi(6,1,6);

% Display the rolled dice % Need to create an error here. 
fprintf('The dice rolled are: %f',roll_vector);



% Calculate if the roll was even or odd using the mod() function  to
% calculate the remainder when divided by 2
total_roll = sum(roll_vector);
fprintf('\nThe sum of the dice rolled is %f \n',total_roll);
if mod(total_roll,2) == 1
    result = odd;
else
    result = even;
end

% announce winners

if player1_bet == result

    % BUG - Here, they have used an single equals which means an assignment
    %       operator, but we are not assigning anything.

    % FIX - In order to fix this, we need to change the '=' to '==' which
    %       compares the values for the equality.


    fprintf('Player 1 Wins! :)\n');
else
    fprintf('Player 1 Loses! :(\n');
end


if player2_bet == result

    % BUG - Here, they have used an single equals which means an assignment
    %       operator, but we are not assigning anything.

    % FIX - In order to fix this, we need to change the '=' to '==' which
    %       compares the values for the equality.

    fprintf('Player 2 Wins! :)\n');
else
    fprintf('Player 2 Loses! :(\n');
end

