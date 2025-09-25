function [y, x, a, paddle_pos] = simulate2DPong(T, theta)
    ball = [0.5, 0.01, 0.5, 0.015]; % [x, x_dot, y, y_dot]
    paddle_y = 0.5;

    x = zeros(T,4);
    y = zeros(T,4);
    a = zeros(T,1);
    paddle_pos = zeros(T,1);

    for t = 1:T
        % Update ball
        ball(1) = ball(1) + ball(2);
        ball(3) = ball(3) + ball(4);

        if ball(1) < 0 || ball(1) > 1
            ball(2) = -ball(2);
        end
        if ball(3) < 0 || ball(3) > 1
            ball(4) = -ball(4);
        end

        x(t,:) = ball;
        y(t,:) = ball + randn(1,4) * theta.obs_noise;

        % Random initial action
        a(t) = randi([-1, 1]);
        paddle_y = min(max(paddle_y + a(t)*theta.step_size, 0), 1);
        paddle_pos(t) = paddle_y;
    end
end
