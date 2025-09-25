function plot2DPongAnimation(ball_traj, paddle_pos)
    T = size(ball_traj,1);
    paddle_x = 1; radius = 0.03;

    figure('position',[609         174        1640        1186]);
    for t = 1:T
        clf;

        % Draw field
        rectangle('Position', [0 0 1 1], 'EdgeColor', 'k');

        % Paddle
        rectangle('Position', [paddle_x-0.01, paddle_pos(t)-0.1, 0.01, 0.2], ...
                  'FaceColor', 'r', 'EdgeColor', 'r');

        % Ball
        ball_x = ball_traj(t,1); ball_y = ball_traj(t,3);
        rectangle('Position', [ball_x-radius/2, ball_y-radius/2, radius, radius], ...
                  'Curvature', [1 1], 'FaceColor', 'b');

        axis([0 1 0 1]); axis square; axis off;
        title(sprintf('Frame %d', t));
        drawnow;
        pause(0.03);
    end
end
