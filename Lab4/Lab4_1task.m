Sim1 = sim('Lab_4_LSAC.slx','ReturnWorkspaceOutputs','on');
h = figure;
 set(h,'DefaultAxesFontSize', 12, 'DefaultAxesFontName','Times New Roman');
 %plot(Sim1.y,'LineWidth',2)
 hold on
 plot(Sim1.y_,'LineWidth',2,'LineStyle','-')
 %plot(Sim1.y_1,'LineWidth',2,'LineStyle','-') 2 график вроде
 %plot(Sim1.y_2,'LineWidth',2,'LineStyle','--')
 %plot(Sim1.y_3,'g', 'LineWidth',2,'LineStyle','--')
 %plot(Sim1.y_4,'LineWidth',2,'LineStyle','--')
 title('Моделирование системы')
 xlabel('$t,c$','Interpreter','latex') 
 ylabel('$y(t)$','Interpreter','latex')
 grid on
 legend('$y(t)_{task1}$','$T=0.15$','$T=0.1$','$T=0.05$','Interpreter','latex')