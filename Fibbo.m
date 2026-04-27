clc; clear;
n_terminos = input('¿Cuántos términos quieres analizar?: ');
% Definimos la matriz de transición
M = [1, 1; 1, 0];
% Inicializamos vectores para almacenar resultados
serie = zeros(1, n_terminos);
razones = zeros(1, n_terminos - 1);

fprintf('\nCalculando términos mediante potencias matriciales...\n');

for n = 1:n_terminos
    % Elevamos la matriz a la potencia n
    % La propiedad es: M^n = [F(n+1), F(n); F(n), F(n-1)]
    M_n = M^n;
    serie(n) = M_n(1, 2); % Extraemos el término actual de la serie

    % Calculamos la razón entre el término actual y el anterior (si existe)
    if n > 1
        razones(n-1) = serie(n) / serie(n-1);
    endif
endfor

% Resultados
fprintf('Último término calculado: %.0f\n', serie(end));
phi_real = (1 + sqrt(5)) / 2;
fprintf('Diferencia con el número áureo: %e\n', abs(razones(end) - phi_real));

% Visualización de la Convergencia
figure;
subplot(2,1,1);
plot(serie, 'b-o', 'LineWidth', 2);
title('Crecimiento Exponencial de Fibonacci');
grid on;

subplot(2,1,2);
plot(razones, 'r-s', 'LineWidth', 2);
line([1, n_terminos], [phi_real, phi_real], 'Color', 'k', 'LineStyle', '--');
title('Convergencia hacia la Razón Áurea (\phi)');
legend('Razón calculada', 'Valor real de \phi');
grid on;
