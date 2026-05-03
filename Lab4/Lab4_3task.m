Sim1 = sim('Lab_4_LSAC.slx','ReturnWorkspaceOutputs','on');
h = figure;
 set(h,'DefaultAxesFontSize', 12, 'DefaultAxesFontName','Times New Roman');
 %plot(Sim1.y,'LineWidth',2)
 hold on
 plot(Sim1.y_5,'LineWidth',2,'LineStyle','-')
 plot(Sim1.y_6,'LineWidth',2,'LineStyle','--')
 %plot(Sim1.y_3,'g', 'LineWidth',2,'LineStyle','--')
 %plot(Sim1.y_4,'LineWidth',2,'LineStyle','--')
 title('Моделирование системы')
 xlabel('$t,c$','Interpreter','latex') 
 ylabel('$y(t)$','Interpreter','latex')
 grid on
 legend('$k=2$','$g(t)$','$k=$','Interpreter','latex')



 % Запуск моделирования Simulink-модели
Sim1 = sim('Lab_4_LSAC.slx', 'ReturnWorkspaceOutputs', 'on');

% Временные данные
t = Sim1.tout;

% Выходы системы для разных значений k
y_5 = Sim1.y_5.Data; % Отклик системы для k=5
y_7 = Sim1.y_7.Data;
y_8 = Sim1.y_8.Data;
%y_6 = Sim1.y_6; % Отклик системы для k=6
% Добавьте другие выходы, если необходимо, например: y_3, y_4

% Характеристики задающего воздействия
g_A = 1; % Ступенчатое воздействие g(t) = A (где A = 1)
g_Vt = t; % Линейное воздействие g(t) = Vt (где V = 1)

% Расчет установившихся ошибок
e_5_A = g_A - y_5; % Для k=5, g(t)=A
e_7_A = g_A - y_7; % Для k=6, g(t)=A
e_8_A = g_A - y_8;
%e_ust_8_Vt = g_Vt(end) - y_8(end); % Для k=5, g(t)=Vt
%e_ust_6_Vt = g_Vt(end) - y_6(end); % Для k=6, g(t)=Vt

% Построение графиков установившихся ошибок
figure;
%plot(Sim1.y_6, 'r','LineWidth',2,'LineStyle','--');
hold on
plot(t, e_8_A, 'b', 'LineWidth', 2, 'LineStyle', '-');
%plot(t, e_7_A, 'g', 'LineWidth', 2, 'LineStyle', '-');
%plot(t, e_8_A, 'm', 'LineWidth', 2, 'LineStyle', '-');
title('Установившаяся ошибка');
xlabel('$t,c$','Interpreter','latex') 
ylabel('e', 'Interpreter', 'latex')
%set(gca, 'XTickLabel', {'$g(t)=A$', '$g(t)=Vt$'}, 'Interpreter', 'latex');
legend('$e - k=20$', 'Interpreter', 'latex');
grid on;

% Сравнение систем
Sim1 = sim('Lab_4_LSAC.slx','ReturnWorkspaceOutputs','on');
h = figure;
 set(h,'DefaultAxesFontSize', 12, 'DefaultAxesFontName','Times New Roman');
 %plot(Sim1.y,'LineWidth',2)
 hold on
 plot(Sim1.y_6,'r','LineWidth',2,'LineStyle','--')
 plot(Sim1.y_5,'b','LineWidth',2,'LineStyle','-')
 plot(Sim1.y_7,'g', 'LineWidth',2,'LineStyle','-')
 plot(Sim1.y_8,'m','LineWidth',2,'LineStyle','-')
 title('Сравнение систем')
 xlabel('$t,c$','Interpreter','latex') 
 ylabel('$y(t)$','Interpreter','latex')
 grid on
 legend('$g(t)$', '$k=2$', '$k=14$', '$k=20$','Interpreter','latex')



%С ПОСТОЯННОЙ СКОРОСТЬЮ

Sim1 = sim('Lab_4_LSAC.slx','ReturnWorkspaceOutputs','on');
h = figure;
set(h,'DefaultAxesFontSize', 12, 'DefaultAxesFontName','Times New Roman');
%plot(Sim1.y,'LineWidth',2)
hold on
plot(Sim1.y_9, 'R', 'LineWidth',2,'LineStyle','--')
plot(Sim1.y_12,'b','LineWidth',2,'LineStyle','-')
%plot(Sim1.y_3,'g', 'LineWidth',2,'LineStyle','--')
%plot(Sim1.y_4,'LineWidth',2,'LineStyle','--')
title('Моделирование системы')
xlabel('$t,c$','Interpreter','latex') 
ylabel('$y(t)$','Interpreter','latex')
grid on
legend('$g(t)$','$k=20$','$k=$','Interpreter','latex')



% Временные данные
t = Sim1.tout;

% Выходы системы для разных значений k
y_10 = Sim1.y_10.Data; % Отклик системы для k=5
y_11 = Sim1.y_11.Data;
y_12 = Sim1.y_12.Data;
%y_6 = Sim1.y_6; % Отклик системы для k=6
% Добавьте другие выходы, если необходимо, например: y_3, y_4

% Характеристики задающего воздействия
g_A = 1; % Ступенчатое воздействие g(t) = A (где A = 1)
g_Vt = t; % Линейное воздействие g(t) = Vt (где V = 1)

% Расчет установившихся ошибок
e_10_A = g_Vt - y_10; % Для k=5, g(t)=A
e_11_A = g_Vt - y_11; % Для k=6, g(t)=A
e_12_A = g_Vt - y_12;
%e_ust_8_Vt = g_Vt(end) - y_8(end); % Для k=5, g(t)=Vt
%e_ust_6_Vt = g_Vt(end) - y_6(end); % Для k=6, g(t)=Vt

% Построение графиков установившихся ошибок
figure;
%plot(Sim1.y_9, 'r','LineWidth',2,'LineStyle','--');
hold on
plot(t, e_10_A, 'b', 'LineWidth', 2, 'LineStyle', '-');
plot(t, e_11_A, 'g', 'LineWidth', 2, 'LineStyle', '-');
plot(t, e_12_A, 'm', 'LineWidth', 2, 'LineStyle', '-');
title('Установившиеся ошибки');
xlabel('$t,c$','Interpreter','latex') 
ylabel('e', 'Interpreter', 'latex')
%set(gca, 'XTickLabel', {'$g(t)=A$', '$g(t)=Vt$'}, 'Interpreter', 'latex');
legend('$e - k=2$', '$e - k=14$', '$e - k=20$', 'Interpreter', 'latex');
grid on;


% Сравнение систем
Sim1 = sim('Lab_4_LSAC.slx','ReturnWorkspaceOutputs','on');
h = figure;
 set(h,'DefaultAxesFontSize', 12, 'DefaultAxesFontName','Times New Roman');
 %plot(Sim1.y,'LineWidth',2)
 hold on
 plot(Sim1.y_9,'r','LineWidth',2,'LineStyle','--')
 plot(Sim1.y_10,'b','LineWidth',2,'LineStyle','-')
 plot(Sim1.y_11,'g', 'LineWidth',2,'LineStyle','-')
 plot(Sim1.y_12,'m','LineWidth',2,'LineStyle','-')
 title('Сравнение систем')
 xlabel('$t,c$','Interpreter','latex') 
 ylabel('$y(t)$','Interpreter','latex')
 grid on
 legend('$g(t)$', '$k=2$', '$k=14$', '$k=20$','Interpreter','latex')
