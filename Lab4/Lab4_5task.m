Sim1 = sim('Lab_4_LSAC.slx','ReturnWorkspaceOutputs','on');

% Временные данные
t = Sim1.tout;

h = figure;
 set(h,'DefaultAxesFontSize', 12, 'DefaultAxesFontName','Times New Roman');
 %plot(Sim1.y,'LineWidth',2)
 hold on
 plot(Sim1.y_25,'r','LineWidth',2,'LineStyle','--')
 plot(Sim1.y_26,'m','LineWidth',2,'LineStyle','-')
 plot(Sim1.y_27,'g', 'LineWidth',2,'LineStyle','-')
 plot(Sim1.y_28,'b','LineWidth',2,'LineStyle','-')
 %plot(Sim1.y_3,'g', 'LineWidth',2,'LineStyle','--')
 %plot(Sim1.y_4,'LineWidth',2,'LineStyle','--')
 title('Моделирование системы')
 xlabel('$t,c$','Interpreter','latex') 
 ylabel('$y(t)$','Interpreter','latex')
 grid on
 legend('$g(t)$', 'k_и1=1, k_п1=5', 'k_и1=1, k_п2=7', 'k_и1=1, k_п3=15', 'Interpreter','latex')


% Ошибки

% Выходы системы для разных значений k
y_26 = Sim1.y_26.Data; % Отклик системы для k=5
y_27 = Sim1.y_27.Data;
y_28 = Sim1.y_28.Data;
%y_6 = Sim1.y_6; % Отклик системы для k=6
% Добавьте другие выходы, если необходимо, например: y_3, y_4

% Характеристики задающего воздействия
g_A = 1; % Ступенчатое воздействие g(t) = A (где A = 1)
g_Vt = t; % Линейное воздействие g(t) = Vt (где V = 1)

% Расчет установившихся ошибок
e_26_A = g_Vt - y_26; % Для k=5, g(t)=A
e_27_A = g_Vt - y_27; % Для k=6, g(t)=A
e_28_A = g_Vt - y_28;
%e_ust_8_Vt = g_Vt(end) - y_8(end); % Для k=5, g(t)=Vt
%e_ust_6_Vt = g_Vt(end) - y_6(end); % Для k=6, g(t)=Vt

% Построение графиков установившихся ошибок
figure;
set(h,'DefaultAxesFontSize', 12, 'DefaultAxesFontName','Times New Roman');
%plot(Sim1.y_6, 'r','LineWidth',2,'LineStyle','--');
hold on
plot(t, e_26_A, 'b', 'LineWidth', 2, 'LineStyle', '--');
plot(t, e_27_A, 'g', 'LineWidth', 2, 'LineStyle', '--');
plot(t, e_28_A, 'm', 'LineWidth', 2, 'LineStyle', '--');
title('Установившиеся ошибки');
xlabel('$t,c$','Interpreter','latex') 
ylabel('e', 'Interpreter', 'latex')
%set(gca, 'XTickLabel', {'$g(t)=A$', '$g(t)=Vt$'}, 'Interpreter', 'latex');
legend('e - k_и1=1, k_п1=5', 'e - k_и2=5, k_п1=5', 'e - k_и3=10, k_п1=5', 'Interpreter','latex');
grid on;



% ПУНКТ 2


Sim1 = sim('Lab_4_LSAC.slx','ReturnWorkspaceOutputs','on');

% Временные данные
t = Sim1.tout;

h = figure;
 set(h,'DefaultAxesFontSize', 12, 'DefaultAxesFontName','Times New Roman');
 %plot(Sim1.y,'LineWidth',2)
 hold on
 plot(Sim1.y_29,'r','LineWidth',2,'LineStyle','--')
 plot(Sim1.y_30,'m','LineWidth',2,'LineStyle','-')
 plot(Sim1.y_31,'g', 'LineWidth',2,'LineStyle','-')
 plot(Sim1.y_32,'b','LineWidth',2,'LineStyle','-')
 %plot(Sim1.y_3,'g', 'LineWidth',2,'LineStyle','--')
 %plot(Sim1.y_4,'LineWidth',2,'LineStyle','--')
 title('Моделирование системы')
 xlabel('$t,c$','Interpreter','latex') 
 ylabel('$y(t)$','Interpreter','latex')
 grid on
 legend('$g(t)$', 'k_и1=1, k_п1=5', 'k_и2=5, k_п1=5', 'k_и3=10, k_п1=5', 'Interpreter','latex')


% Ошибки

% Выходы системы для разных значений k
y_29 = Sim1.y_29.Data;
y_30 = Sim1.y_30.Data; % Отклик системы для k=5
y_31 = Sim1.y_31.Data;
y_32 = Sim1.y_32.Data;
%y_6 = Sim1.y_6; % Отклик системы для k=6
% Добавьте другие выходы, если необходимо, например: y_3, y_4

% Характеристики задающего воздействия
g_A = 1; % Ступенчатое воздействие g(t) = A (где A = 1)
g_Vt = t; % Линейное воздействие g(t) = Vt (где V = 1)
g_asin = sin(0.45*t);

% Расчет установившихся ошибок
e_30_A = y_29 - y_30; % Для k=5, g(t)=A
e_31_A = y_29 - y_31; % Для k=6, g(t)=A
e_32_A = y_29 - y_32;
%e_ust_8_Vt = g_Vt(end) - y_8(end); % Для k=5, g(t)=Vt
%e_ust_6_Vt = g_Vt(end) - y_6(end); % Для k=6, g(t)=Vt

% Построение графиков установившихся ошибок
figure;
set(h,'DefaultAxesFontSize', 12, 'DefaultAxesFontName','Times New Roman');
%plot(Sim1.y_6, 'r','LineWidth',2,'LineStyle','--');
hold on
plot(t, e_30_A, 'b', 'LineWidth', 2, 'LineStyle', '--');
plot(t, e_31_A, 'g', 'LineWidth', 2, 'LineStyle', '--');
plot(t, e_32_A, 'm', 'LineWidth', 2, 'LineStyle', '--');
title('Установившиеся ошибки');
xlabel('$t,c$','Interpreter','latex') 
ylabel('e', 'Interpreter', 'latex')
%set(gca, 'XTickLabel', {'$g(t)=A$', '$g(t)=Vt$'}, 'Interpreter', 'latex');
legend('e - k_и1=1, k_п2=15', 'e - k_и2=5, k_п2=15', 'e - k_и3=10, k_п2=15', 'Interpreter','latex');
grid on;