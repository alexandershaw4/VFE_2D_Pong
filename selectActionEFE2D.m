function a_next = selectActionEFE2D(x_est, paddle_y, theta)
    actions = [-1, 0, 1];
    efe = zeros(size(actions));

    for i = 1:length(actions)
        a = actions(i);
        paddle_next = min(max(paddle_y + a * theta.step_size, 0), 1);

        % Predict ball next y-position
        y_pos_next = x_est(3) + x_est(4);
        if y_pos_next < 0 || y_pos_next > 1
            x_est(4) = -x_est(4);
            y_pos_next = x_est(3) + x_est(4);
        end

        % Surprise = squared distance between paddle and ball
        efe(i) = (paddle_next - y_pos_next)^2;
    end

    [~, idx] = min(efe);
    a_next = actions(idx);
end
