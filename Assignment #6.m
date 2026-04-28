for i = 1:3
    fprintf('Enter information for student %d:\n', i);
    
    students(i).firstName = input('First name: ', 's');
    students(i).lastName  = input('Last name: ', 's');
    students(i).ID        = input('Student ID: ');
    students(i).GPA       = input('GPA: ');
    
end

%% Problem 2 
function counts = countCellTypes(C)
    numCount = 0;
    charCount = 0;

    for i = 1:length(C)                                                     %Looping trough each cell :) and checking for conditions below
        item = C{i};

        if isnumeric(item)
            numCount = numCount + 1;

        elseif ischar(item) || isstring(item)
            charCount = charCount + 1;
        end
    end

    counts.numerical = numCount;
    counts.character = charCount;
end

%% Problem 3 

bag.Iron.ore = 15;
bag.Iron.ingot = 2;

bag.Wood.cedar = 15;
bag.Wood.oak = 25;

bag.Fish.salmon = 3;
bag.Fish.cod = 5;
bag.Fish.trout = 10;

bag.Corn.bushels = 5;

bag.Currency = 3335;

bag = updateBag(bag);

function bag = updateBag(bag)                                               %you can have same input and same output 

    bag.Currency = bag.Currency + 250;

    bag.Iron.ore = bag.Iron.ore + 15;

    bag.Wheat.bushels = 5;

end

%% Problem 4
% Create structure array
players(1).name = 'Trae Young';
players(1).assists = 11.6;
players(1).points = 24.1;

players(2).name = 'Nikola Jokic';
players(2).assists = 10.2;
players(2).points = 29.7;

players(3).name = 'Cade Cunningham';
players(3).assists = 9.2;
players(3).points = 25.7;

players(4).name = 'Tyrese Haliburton';
players(4).assists = 9.1;
players(4).points = 18.6;

players(5).name = 'James Harden';
players(5).assists = 8.6;
players(5).points = 22.5;

result = players([players.assists] > 10);

%% Problem #5

data = cell(7,3);                                                           %empty cell array 

total = 0;

for i = 1:7
    dayName = ['Day_' num2str(i)];
    
    hours = input(['Enter hours slept for ' dayName ': ']);
    
    data{i,1} = dayName;
    data{i,2} = hours;
    
    percent = (hours / 8) * 100;
    data{i,3} = percent;
    
    total = total + hours;                                                 
end

average = total / 7;                                                         %get aveage
