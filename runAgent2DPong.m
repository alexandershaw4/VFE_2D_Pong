function runAgent2DPong()
T = 1000;
theta.obs_noise = 0.02;
theta.step_size = 0.05;

H = 5;       % rollout horizon
gamma = 0.95;  % discount factor

% Simulate environment
[y, x_true, a, paddle_pos] = simulate2DPong(T, theta);

% Inference setup
m0 = [0.5; 0; 0.5; 0]; S0 = eye(4)*0.1;
inferred_x = zeros(T,4); a = zeros(T,1);

paddle_y = 0.5;

for t = 1:T

    % Online inference of ball state
    f = @(x) spm_vec(predictObsFromState2D(x));
    [mu,V,D] = fitVariationalLaplaceThermo(spm_vec(y(t,:)),f, m0, S0,100, 0,0);

    result.mu = mu;
    result.Sigma = (V*V')+D;


    x_est = result.mu;
    inferred_x(t,:) = x_est';

    % Select action
    a(t) = selectActionEFE2D_rollout(x_est, paddle_y, theta, H, gamma);
    %a(t) = selectActionEFE2D(x_est, paddle_y, theta);
    paddle_y = min(max(paddle_y + a(t)*theta.step_size, 0), 1);
    paddle_pos(t) = paddle_y;

    % Prior update
    m0 = x_est;
    S0 = result.Sigma;
end

%plot2DPongAnimation(x_true, paddle_pos);
plot2DPongAnimation_withBelief(x_true, paddle_pos, inferred_x);

end
