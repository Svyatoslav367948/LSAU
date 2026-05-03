Sim1 = sim('Lab_4_LSAC.slx','ReturnWorkspaceOutputs','on');

% Временные данные
t = Sim1.tout;

h = figure;
 set(h,'DefaultAxesFontSize', 12, 'DefaultAxesFontName','Times New Roman');
 %plot(Sim1.y,'LineWidth',2)
 hold on
 plot(Sim1.y_16,'r','LineWidth',2,'LineStyle','--')
 plot(Sim1.y_15,'b','LineWidth',2,'LineStyle','-')
 %plot(Sim1.y_3,'g', 'LineWidth',2,'LineStyle','--')
 %plot(Sim1.y_4,'LineWidth',2,'LineStyle','--')
 title('Моделирование системы')
 xlabel('$t,c$','Interpreter','latex') 
 ylabel('$y(t)$','Interpreter','latex')
 grid on
 legend('$g(t)$','$k=5$','$k=$','Interpreter','latex')


% Ошибки

% Выходы системы для разных значений k
y_13 = Sim1.y_13.Data; % Отклик системы для k=5
y_14 = Sim1.y_14.Data;
y_15 = Sim1.y_15.Data;
%y_6 = Sim1.y_6; % Отклик системы для k=6
% Добавьте другие выходы, если необходимо, например: y_3, y_4

% Характеристики задающего воздействия
g_A = 1; % Ступенчатое воздействие g(t) = A (где A = 1)
g_Vt = t; % Линейное воздействие g(t) = Vt (где V = 1)

% Расчет установившихся ошибок
e_13_A = g_A - y_13; % Для k=5, g(t)=A
e_14_A = g_A - y_14; % Для k=6, g(t)=A
e_15_A = g_A - y_15;
%e_ust_8_Vt = g_Vt(end) - y_8(end); % Для k=5, g(t)=Vt
%e_ust_6_Vt = g_Vt(end) - y_6(end); % Для k=6, g(t)=Vt

% Построение графиков установившихся ошибок
figure;
%plot(Sim1.y_6, 'r','LineWidth',2,'LineStyle','--');
hold on
plot(t, e_13_A, 'b', 'LineWidth', 2, 'LineStyle', '--');
plot(t, e_14_A, 'g', 'LineWidth', 2, 'LineStyle', '--');
plot(t, e_15_A, 'm', 'LineWidth', 2, 'LineStyle', '--');
title('Установившиеся ошибки');
xlabel('$t,c$','Interpreter','latex') 
ylabel('e', 'Interpreter', 'latex')
%set(gca, 'XTickLabel', {'$g(t)=A$', '$g(t)=Vt$'}, 'Interpreter', 'latex');
legend('$e - k=0.1$', '$e - k=2$', '$e - k=5$', 'Interpreter', 'latex');
grid on;

% Сравнение систем
h = figure;
 set(h,'DefaultAxesFontSize', 12, 'DefaultAxesFontName','Times New Roman');
 %plot(Sim1.y,'LineWidth',2)
 hold on
 plot(Sim1.y_16,'r','LineWidth',2,'LineStyle','--')
 plot(Sim1.y_13,'b','LineWidth',2,'LineStyle','-')
 plot(Sim1.y_14,'g', 'LineWidth',2,'LineStyle','-')
 plot(Sim1.y_15,'m','LineWidth',2,'LineStyle','-')
 title('Сравнение систем')
 xlabel('$t,c$','Interpreter','latex') 
 ylabel('$y(t)$','Interpreter','latex')
 grid on
 legend('$g(t)$', '$k=0.1$', '$k=2$', '$k=5$','Interpreter','latex')



% ПУНКТ 2

Sim1 = sim('Lab_4_LSAC.slx','ReturnWorkspaceOutputs','on');
h = figure;
 set(h,'DefaultAxesFontSize', 12, 'DefaultAxesFontName','Times New Roman');
 %plot(Sim1.y,'LineWidth',2)
 hold on
 plot(Sim1.y_17,'r','LineWidth',2,'LineStyle','--')
 plot(Sim1.y_20,'b','LineWidth',2,'LineStyle','-')
 %plot(Sim1.y_3,'g', 'LineWidth',2,'LineStyle','--')
 %plot(Sim1.y_4,'LineWidth',2,'LineStyle','--')
 title('Моделирование системы')
 xlabel('$t,c$','Interpreter','latex') 
 ylabel('$y(t)$','Interpreter','latex')
 grid on
 legend('$g(t)$','$k=5$','$k=$','Interpreter','latex')

% Ошибки

% Выходы системы для разных значений k
y_18 = Sim1.y_18.Data; % Отклик системы для k=5
y_19 = Sim1.y_19.Data;
y_20 = Sim1.y_20.Data;
%y_6 = Sim1.y_6; % Отклик системы для k=6
% Добавьте другие выходы, если необходимо, например: y_3, y_4

% Характеристики задающего воздействия
g_A = 1; % Ступенчатое воздействие g(t) = A (где A = 1)
%g_Vt = t; % Линейное воздействие g(t) = Vt (где V = 1)

% Расчет установившихся ошибок
e_18_A = g_Vt - y_18; % Для k=5, g(t)=A
e_19_A = g_Vt - y_19; % Для k=6, g(t)=A
e_20_A = g_Vt - y_20;
%e_ust_8_Vt = g_Vt(end) - y_8(end); % Для k=5, g(t)=Vt
%e_ust_6_Vt = g_Vt(end) - y_6(end); % Для k=6, g(t)=Vt

% Построение графиков установившихся ошибок
figure;
%plot(Sim1.y_6, 'r','LineWidth',2,'LineStyle','--');
hold on
plot(t, e_18_A, 'b', 'LineWidth', 2, 'LineStyle', '--');
plot(t, e_19_A, 'g', 'LineWidth', 2, 'LineStyle', '--');
plot(t, e_20_A, 'm', 'LineWidth', 2, 'LineStyle', '--');
title('Установившиеся ошибки');
xlabel('$t,c$','Interpreter','latex') 
ylabel('e', 'Interpreter', 'latex')
%set(gca, 'XTickLabel', {'$g(t)=A$', '$g(t)=Vt$'}, 'Interpreter', 'latex');
legend('$e - k=0.1$', '$e - k=2$', '$e - k=5$', 'Interpreter', 'latex');
grid on;

% Сравнение систем
h = figure;
 set(h,'DefaultAxesFontSize', 12, 'DefaultAxesFontName','Times New Roman');
 %plot(Sim1.y,'LineWidth',2)
 hold on
 plot(Sim1.y_17,'r','LineWidth',2,'LineStyle','--')
 plot(Sim1.y_18,'m','LineWidth',2,'LineStyle','-')
 plot(Sim1.y_19,'g', 'LineWidth',2,'LineStyle','-')
 plot(Sim1.y_20,'b','LineWidth',2,'LineStyle','-')
 title('Сравнение систем')
 xlabel('$t,c$','Interpreter','latex') 
 ylabel('$y(t)$','Interpreter','latex')
 grid on
 legend('$g(t)$', '$k=0.1$', '$k=2$', '$k=5$','Interpreter','latex')




 % ПУНКТ 3

Sim1 = sim('Lab_4_LSAC.slx','ReturnWorkspaceOutputs','on');
h = figure;
 set(h,'DefaultAxesFontSize', 12, 'DefaultAxesFontName','Times New Roman');
 %plot(Sim1.y,'LineWidth',2)
 hold on
 plot(Sim1.y_21,'r','LineWidth',2,'LineStyle','--')
 plot(Sim1.y_24,'b','LineWidth',2,'LineStyle','-')
 %plot(Sim1.y_3,'g', 'LineWidth',2,'LineStyle','--')
 %plot(Sim1.y_4,'LineWidth',2,'LineStyle','--')
 title('Моделирование системы')
 xlabel('$t,c$','Interpreter','latex') 
 ylabel('$y(t)$','Interpreter','latex')
 grid on
 legend('$g(t)$','$k=5$','$k=$','Interpreter','latex')

% Ошибки

% Выходы системы для разных значений k
y_22 = Sim1.y_22.Data; % Отклик системы для k=5
y_23 = Sim1.y_23.Data;
y_24 = Sim1.y_24.Data;
%y_6 = Sim1.y_6; % Отклик системы для k=6
% Добавьте другие выходы, если необходимо, например: y_3, y_4

% Характеристики задающего воздействия
g_A = 1; % Ступенчатое воздействие g(t) = A (где A = 1)
%g_Vt = t; % Линейное воздействие g(t) = Vt (где V = 1)
g_a = 0.45*t.^2;
% Расчет установившихся ошибок
e_22_A = g_a - y_22; % Для k=5, g(t)=A
e_23_A = g_a - y_23; % Для k=6, g(t)=A
e_24_A = g_a - y_24;
%e_ust_8_Vt = g_Vt(end) - y_8(end); % Для k=5, g(t)=Vt
%e_ust_6_Vt = g_Vt(end) - y_6(end); % Для k=6, g(t)=Vt

% Построение графиков установившихся ошибок
figure;
%plot(Sim1.y_6, 'r','LineWidth',2,'LineStyle','--');
hold on
plot(t, e_22_A, 'b', 'LineWidth', 2, 'LineStyle', '--');
plot(t, e_23_A, 'g', 'LineWidth', 2, 'LineStyle', '--');
plot(t, e_24_A, 'm', 'LineWidth', 2, 'LineStyle', '--');
title('Установившиеся ошибки');
xlabel('$t,c$','Interpreter','latex') 
ylabel('e', 'Interpreter', 'latex')
%set(gca, 'XTickLabel', {'$g(t)=A$', '$g(t)=Vt$'}, 'Interpreter', 'latex');
legend('$e - k=0.1$', '$e - k=2$', '$e - k=5$', 'Interpreter', 'latex');
grid on;

% Сравнение систем
h = figure;
 set(h,'DefaultAxesFontSize', 12, 'DefaultAxesFontName','Times New Roman');
 %plot(Sim1.y,'LineWidth',2)
 hold on
 plot(Sim1.y_21,'r','LineWidth',2,'LineStyle','--')
 plot(Sim1.y_22,'m','LineWidth',2,'LineStyle','-')
 plot(Sim1.y_23,'g', 'LineWidth',2,'LineStyle','-')
 plot(Sim1.y_24,'b','LineWidth',2,'LineStyle','-')
 title('Сравнение систем')
 xlabel('$t,c$','Interpreter','latex') 
 ylabel('$y(t)$','Interpreter','latex')
 grid on
 legend('$g(t)$', '$k=0.1$', '$k=2$', '$k=5$','Interpreter','latex')