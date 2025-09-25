function a_next = selectActionEFE(pos_est, vel_est, paddle, theta)
    actions = [-1, 0, 1];
    efe = zeros(size(actions));

    for i = 1:length(actions)
        a = actions(i);
        paddle_next = min(max(paddle + a * theta.step_size, 0), 1);

        pos_pred = pos_est + vel_est;
        if pos_pred > 1 || pos_pred < 0
            vel_est = -vel_est;
            pos_pred = pos_est + vel_est;
        end

        % Surprise: squared distance
        efe(i) = (paddle_next - pos_pred)^2;
    end

    [~, idx] = min(efe);
    a_next = actions(idx);
end