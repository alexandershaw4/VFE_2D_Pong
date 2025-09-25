function plotPongAnimation(pos_log, paddle_pos)
    % Parameters
    T = length(pos_log);
    field_height = 1;
    paddle_y = 0.1;
    ball_y = 0.9;
    radius = 0.05;

    figure;
    for t = 1:T
        clf;

        % Draw playfield
        rectangle('Position', [0 0 1 1], 'EdgeColor', 'k');

        % Draw paddle
        rectangle('Position', [paddle_pos(t)-radius/2, paddle_y, radius, 0.02], ...
                  'FaceColor', 'r', 'EdgeColor', 'r');

        % Draw ball
        rectangle('Position', [pos_log(t)-radius/2, ball_y, radius, radius], ...
                  'Curvature', [1 1], 'FaceColor', 'b', 'EdgeColor', 'b');

        % Aesthetic
        axis([0 1 0 1]);
        axis square;
        axis off;
        title(sprintf('Time: %d', t));
        drawnow;

        pause(0.03); % adjust speed
    end
end
