%function [y_hat, J] = predictObsFromState(x)

function [y_hat, J] = predictObsFromState(x)
    % x = [pos, vel]
    pos = x(1); vel = x(2);

    % Simulate visual observation with a sigmoid response
    obs_pos = 1 / (1 + exp(-10 * (pos - 0.5)));  % maps pos ∈ [0,1] to ∈ [0,1]
    obs_vel = 0;  % velocity unobservable

    y_hat = [obs_pos, obs_vel];

    % Jacobian of sigmoid wrt position
    dsigmoid = 10 * exp(-10 * (pos - 0.5)) / (1 + exp(-10 * (pos - 0.5)))^2;
    J = [dsigmoid, 0; 0, 0];
end

%y_hat = x(:)';
%    J = eye(2); % Identity Jacobian
%end
