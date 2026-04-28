promptCell = {'Please tell me what the temperature outside is: '};

farenheitCell = inputdlg(promptCell, "Farenheit Temp", 1);                  %answer is returned as a cell array of character vectors (string of characters/ TEXT)
                                                                            %each input is one element in the array 
                
farenheitNum = str2double(farenheitCell);                                   %careful need to change from text to number to perform math!!!! 
CelsiusConv = (5/9)*(farenheitNum - 32); 

fprintf("The temperature in celsius is %.2f degrees :) \n\n", CelsiusConv);

%% Problem #2

weights = [];
i = 1;

while true
    weightCell = inputdlg('Enter weight on Earth:', 'Weight');
    
    earthWeight = str2double(weightCell{1});
    
    moonWeight = 0.165 * earthWeight;
    marsWeight = 0.38 * earthWeight;
    
    msgbox(['Earth: ', num2str(earthWeight), '   Moon: ', num2str(moonWeight),  'Mars: ', num2str(marsWeight)]);

    weights(i) = earthWeight;
    i = i + 1;
    
    choice = questdlg('Do you want to add another weight?','Question', 'Yes', 'No', 'Yes');
    
    if strcmp(choice, 'No')
        break
    end
    
end

%% my prob #2 

i= 1; 
while true                                                                  % we use this true statement to run loop foreer until something stops it --> use the break 
    earthWeight = inputdlg("Input a weight: ", 'earth weight', 1);          %gives me a cell array -- earthWeight → the whole container and earthWeight{1} → what’s inside the container

    massObject = str2double(earthWeight{1});                                %everytime loop runs it reassigns value of first element of arrya to vairbale so there is only one and only one element everytime no need to i

    weightMoon = massObject * 0.165; 
    weightMars = massObject * 0.38; 

    display = msgbox(["MOON: ", num2str(weightMoon), " MARS: ", num2str(weightMars)]);  %WARNING! msgbox() only undersands text not numbers use str2double 

    question = questdlg("do u wanna add more weights? ", 'question', 'Yes', 'No', 'Yes'); %its got 2 options and one default 

    if strcmp(question, 'No')                                               %strcmp() Compares weather two strings or cvectors are dientical
        break; 
    end
end



