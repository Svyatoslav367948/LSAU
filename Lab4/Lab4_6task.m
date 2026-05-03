Sim1 = sim('Lab_4_LSAC.slx','ReturnWorkspaceOutputs','on');

% Временные данные
t = Sim1.tout;

h = figure;
 set(h,'DefaultAxesFontSize', 12, 'DefaultAxesFontName','Times New Roman');
 %plot(Sim1.y,'LineWidth',2)
 hold on
 plot(Sim1.y_33,'r','LineWidth',2,'LineStyle','--')
 plot(Sim1.y_34,'m','LineWidth',2,'LineStyle','-')
 plot(Sim1.y_35,'g', 'LineWidth',2,'LineStyle','-')
 plot(Sim1.y_36,'b','LineWidth',2,'LineStyle','-')
 %plot(Sim1.y_3,'g', 'LineWidth',2,'LineStyle','--')
 %plot(Sim1.y_4,'LineWidth',2,'LineStyle','--')
 title('Моделирование системы')
 xlabel('$t,c$','Interpreter','latex') 
 ylabel('$y(t)$','Interpreter','latex')
 grid on
 legend('$g(t)$', 'k_0=1, k_1=2, k_2=7', 'k_0=3, k_1=6, k_2=14', 'k_0=8, k_1=12, k_2=17', 'Interpreter','latex')


% Ошибки

% Выходы системы для разных значений k
y_33 = Sim1.y_33.Data;
y_34 = Sim1.y_34.Data; % Отклик системы для k=5
y_35 = Sim1.y_35.Data;
y_36 = Sim1.y_36.Data;
%y_6 = Sim1.y_6; % Отклик системы для k=6
% Добавьте другие выходы, если необходимо, например: y_3, y_4

% Характеристики задающего воздействия
g_A = 1; % Ступенчатое воздействие g(t) = A (где A = 1)
g_Vt = t; % Линейное воздействие g(t) = Vt (где V = 1)
g_asin = sin(0.45*t);

% Расчет установившихся ошибок
e_34_A = y_33 - y_34; % Для k=5, g(t)=A
e_35_A = y_33 - y_35; % Для k=6, g(t)=A
e_36_A = y_33 - y_36;
%e_ust_8_Vt = g_Vt(end) - y_8(end); % Для k=5, g(t)=Vt
%e_ust_6_Vt = g_Vt(end) - y_6(end); % Для k=6, g(t)=Vt

% Построение графиков установившихся ошибок
figure;
set(h,'DefaultAxesFontSize', 12, 'DefaultAxesFontName','Times New Roman');
%plot(Sim1.y_6, 'r','LineWidth',2,'LineStyle','--');
hold on
plot(t, e_34_A, 'm', 'LineWidth', 2, 'LineStyle', '--');
plot(t, e_35_A, 'g', 'LineWidth', 2, 'LineStyle', '--');
plot(t, e_36_A, 'b', 'LineWidth', 2, 'LineStyle', '--');
title('Установившиеся ошибки');
xlabel('$t,c$','Interpreter','latex') 
ylabel('e', 'Interpreter', 'latex')
%set(gca, 'XTickLabel', {'$g(t)=A$', '$g(t)=Vt$'}, 'Interpreter', 'latex');
legend('e - k_0=1, k_1=2, k_2=7', 'e - k_0=3, k_1=6, k_2=14', 'e - k_0=8, k_1=12, k_2=17', 'Interpreter','latex');
grid on;
