function [yhat, J] = generativeModel(theta, action_seq)
    % theta = [pos0, vel0, noise_sd]
    T = length(action_seq);
    pos = theta(1); vel = theta(2); paddle = 0.5;
    yhat = zeros(T,2);

    for t = 1:T
        pos = pos + vel;
        if pos > 1 || pos < 0, vel = -vel; end
        paddle = min(max(paddle + action_seq(t)*0.1, 0), 1);
        yhat(t,:) = [pos, vel];  % Noiseless prediction
    end

    J = []; % Jacobian if needed
end
