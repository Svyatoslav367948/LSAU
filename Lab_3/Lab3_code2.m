% Исследование системы 3-го порядка для одного набора вещественных полюсов
%clear;
%clc;

% Задание набора полюсов (только вещественные значения)
poles = [-1, -2, -2.5]; % Пример набора вещественных полюсов

% Проверка на вещественность полюсов
if any(imag(poles) ~= 0)
    error('Полюса должны быть только вещественными числами!');
end

% Временной вектор
t = 0:0.01:10; % время моделирования

% Нахождение коэффициента числителя |λ1λ2λ3|
numerator = abs(prod(poles));

% Проверка на кратные корни
if length(unique(poles)) == 1
    % Если все полюса одинаковы
    lambda = poles(1); % Кратный корень
    impulse_response = @(t) numerator * t.^2 .* exp(lambda * t) / factorial(2); % Формула для кратных корней
else
    % Общий случай
    impulse_response = @(t) numerator * ( ...
        exp(poles(1) * t) / prod(poles(1) - poles([2, 3])) + ...
        exp(poles(2) * t) / prod(poles(2) - poles([1, 3])) + ...
        exp(poles(3) * t) / prod(poles(3) - poles([1, 2])));
end

% Расчет отклика системы
y = arrayfun(@(t_val) impulse_response(t_val), t);
y = cumsum(y) * (t(2) - t(1)); % Интегрирование для получения переходной характеристики

% Анализ переходной характеристики вручную
overshoot = (max(y) - 1) * 100; % Перерегулирование
settling_index = find(abs(y - 1) < 0.02, 1, 'last');
settlingTime = t(settling_index); % Время установления

% Построение графика
figure;
plot(t, y, 'LineWidth', 1.5);
grid on;
title(sprintf('Переходная характеристика для полюсов [%s]', ...
    strjoin(arrayfun(@num2str, poles, 'UniformOutput', false), ', ')));
xlabel('Время (с)');
ylabel('y(t)');

% Вывод результатов
fprintf('Результаты анализа переходной характеристики:\n');
fprintf('Полюса: [%s]\n', strjoin(arrayfun(@num2str, poles, 'UniformOutput', false), ', '));
fprintf('Перерегулирование: %.2f%%\n', overshoot);
fprintf('Время установления: %.2f с\n', settlingTime);
