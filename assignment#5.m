
%(a) 65536 iterations 
% (b) 0 iterations
%(c) 1 iteration
%(d) 5 iterations 

%% Problem 2 
 nNumber = input("Hello, please give me any number n to determine the nth Fibonacci number: ");

nthFibonacci = 0; 

while nNumber > 2 
    nthFibonacci = (nNumber - 1) + (nNumber - 2);
    disp(nthFibonacci); 
    break;
end

%% problem 3 

for ii = 1:75
    if mod(ii, 2) == 0
        squaredEven = ii^2; 
        disp(squaredEven); 
    end
end

%% problem 4 
vector = input("Please input a vector, I will add its negative elements: "); 

sum = 0; 

for ii = 1:length(vector)
    if vector(ii) < 0 
        sum = sum + vector(ii); 
    end
end

disp(sum); 

%% problem 5 
electronCharge = 1.602e-19;
kCons = 1.38e-23;
iLeakage = 2.0e-6;  % LOOK 1A = 1,000,000 muA
                 % and 1 mua = 10^-6 A!!!!!!!


for tempF = 75:25:125
    for voltage = -1:0.1:0.6
        tempK = (tempF - 32) * 5/9 + 273.15;  % eq requires temp to be in kelvin
        currentFlow = iLeakage * (exp((electronCharge*voltage)/(kCons*tempK)) - 1);  
        disp(currentFlow); 
    end
    fprintf("thats all for %d\n\n", tempF); 
end


%% problem 6 (Also attached with hw)
%function [ capitalized] = capWord(inputWord)

inputWord = char(inputWord); 
inputWord = lower(inputWord);
capitalized = inputWord; 
 
sentenceLength = length(inputWord); 

for ii= 2:sentenceLength
    if inputWord(ii-1) == ' '                   %if previous element is a blank space
       capitalized(1) = upper(capitalized(1));
        capitalized(ii) = upper(inputWord(ii)); 
        %disp(capitalized); 
    end
end

