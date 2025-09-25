function plot2DPongAnimation_withBelief(x_true, paddle_pos, mu)
T = size(x_true, 1);
paddle_x = 1;
radius = 0.03;

figure('position',[495 124 1640 1186],'Color', [0.1 0.1 0.2]);  % dark blue-grey background

for t = 1:T
    clf;
    set(gca, 'Color', [0.1 0.1 0.2]);  % axes background

    % Draw field outline
    rectangle('Position', [0 0 1 1], 'EdgeColor', [0.6 0.6 0.8], 'LineWidth', 1.2);

    % Paddle
    rectangle('Position', [paddle_x - 0.01, paddle_pos(t) - 0.1, 0.01, 0.2], ...
        'FaceColor', [1 0.2 0.2], 'EdgeColor', 'none');  % red

    % True ball (blue solid)
    true_x = x_true(t,1); true_y = x_true(t,3);
    rectangle('Position', [true_x - radius/2, true_y - radius/2, radius, radius], ...
        'Curvature', [1 1], 'FaceColor', [0.3 0.5 1], 'EdgeColor', 'none');

    % Inferred ball (bright green cross + outline halo)
    mu_x = mu(t,1); mu_y = mu(t,3);

    % Halo ring
    rectangle('Position', [mu_x - radius/2, mu_y - radius/2, radius, radius], ...
        'Curvature', [1 1], 'EdgeColor', [0.6 1 0.6], ...
        'LineStyle', '-', 'LineWidth', 1.5);

    % Green cross marker
    line([mu_x - radius/2, mu_x + radius/2], [mu_y, mu_y], 'Color', [0.6 1 0.6], 'LineWidth', 1.5);
    line([mu_x, mu_x], [mu_y - radius/2, mu_y + radius/2], 'Color', [0.6 1 0.6], 'LineWidth', 1.5);

    % Labels
    text(0.03, 1.03, sprintf('Frame %d', t), 'Color', 'w', 'FontSize', 10);
    text(0.03, 0.97, '\color[rgb]{0.3,0.5,1}True', 'FontSize', 9);
    text(0.13, 0.97, '\color[rgb]{0.6,1,0.6}Belief', 'FontSize', 9);

    axis([0 1 0 1]); axis square; axis off;
    drawnow;
    pause(0.03);
end
end


%function plot2DPongAnimation_withBelief(x_true, paddle_pos, mu)
%     T = size(x_true, 1);
%     paddle_x = 1; radius = 0.03;
%
%     figure;
%     for t = 1:T
%         clf;
%
%         % Draw field
%         rectangle('Position', [0 0 1 1], 'EdgeColor', 'k');
%
%         % Paddle
%         rectangle('Position', [paddle_x - 0.01, paddle_pos(t) - 0.1, 0.01, 0.2], ...
%                   'FaceColor', 'r', 'EdgeColor', 'r');
%
%         % True ball
%         true_x = x_true(t,1); true_y = x_true(t,3);
%         rectangle('Position', [true_x - radius/2, true_y - radius/2, radius, radius], ...
%                   'Curvature', [1 1], 'FaceColor', 'b');
%
%         % Inferred belief (in green dashed circle)
%         mu_x = mu(t,1); mu_y = mu(t,3);
%         rectangle('Position', [mu_x - radius/2, mu_y - radius/2, radius, radius], ...
%                   'Curvature', [1 1], 'EdgeColor', 'g', 'LineStyle', '--', 'LineWidth', 1.5);
%
%         % Labels
%         legend('off');
%         text(0.05, 1.02, sprintf('Frame %d', t), 'FontSize', 10);
%         text(0.05, 0.95, '\color{blue}True', 'FontSize', 9);
%         text(0.15, 0.95, '\color{green}Belief', 'FontSize', 9);
%
%         axis([0 1 0 1]); axis square; axis off;
%         drawnow;
%         pause(0.03);
%     end
% end
