% Problem 1 

names = {'George', 'Sam', 'Betty', 'Charlie', 'Suzie'};
contributions = [15, 5, 10, 5, 15];

total = sum(contributions);
                                                                            % Create pie chart
figure;
pie(contributions, names);
title('Contribution to Going-Away Present');

sam_contribution = contributions(2); % Sam is second
sam_percentage = (sam_contribution / total) * 100;

fprintf("Sam paid %.2f%% of the total cost.\n", sam_percentage);

%%
x = -10:1:10;

y1 = exp(-0.2 * x);                                                         %(Plot 1)

figure;
plot(x, y1, 'ro', 'MarkerSize', 8, 'MarkerFaceColor', 'r'); % red filled circles
xlabel('x values');
ylabel('e^{-0.2x}');
title('Plot of e^{-0.2x}');
grid on; % property 1
set(gca, 'FontSize', 12); % property 2

y2 = asinh(x.^3 + x);                                                       %plot 2 

figure;
plot(x, y2, 'bs', 'MarkerSize', 8, 'MarkerFaceColor', 'b'); % blue squares
xlabel('x values');
ylabel('asinh(x^3 + x)');
title('Plot of asinh(x^3 + x)');
grid on;
set(gca, 'LineWidth', 1.5);

y3 = x .* cosd(75);                                                         %Plot 3 

figure;
plot(x, y3, 'g^', 'MarkerSize', 8, 'MarkerFaceColor', 'g'); % green triangles
xlabel('x values');
ylabel('x * cos(75°)');
title('Plot of x * cos(75°)');
grid on;

%%
t = 0:0.1:4;  

f = (1 + 0.25i).*t - 2;

amplitude = abs(f);
phase = angle(f);

figure;
subplot(2,1,1); 
plot(t, amplitude, 'b-o');
title('Amplitude of f(t)');
xlabel('t');
ylabel('|f(t)|');
grid on;

subplot(2,1,2); % position 2
plot(t, phase, 'r-s');
title('Phase of f(t)');
xlabel('t');
ylabel('Phase (radians)');
grid on;

%%
%Problem 4 :) 

t = 0:1:100;

y0_1 = 55;
y0_2 = 6;
y0_3 = 37;
y0_4 = 23;
y0_5 = 342;

k = 0.02;

y1 = y0_1 * exp(k * t);
y2 = y0_2 * exp(k * t);
y3 = y0_3 * exp(k * t);
y4 = y0_4 * exp(k * t);
y5 = y0_5 * exp(k * t);

figure;
hold on;

plot(t, y1, 'r');
plot(t, y2, 'b--');
plot(t, y3, 'g:');
plot(t, y4, 'm-.');
plot(t, y5, 'k');

xlabel('time');
ylabel('population');
title('bacteria growth');

legend('b1','b2','b3','b4','b5');

%%
weights = {}; 
i= 1; 

while true 
    promptCell = {"Enter a value for the weight on earth: "}; 
    weightCell = inputdlg(promptCell, "Weight on Earth", 1); 

    weights{i} = weightCell{1};                                               %Saving all user asnwers 
    i = i +1; 

    choice = questdlg('Do you wanna add more weights???', "question", 'Yes', 'No'); 

    if strcmp(choice, 'No')                                                  %strcmp() compares two strings for exact equality
        break
    end
end