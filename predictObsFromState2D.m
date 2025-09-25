% function [y_hat, J] = predictObsFromState2D(x)
%     % x = [x_pos, x_vel, y_pos, y_vel]
%     % Only observe [x_pos, y_pos]
%     y_hat = [x(1), x(3)];
%     J = [1 0 0 0;
%          0 0 1 0];
% end


function [y_hat, J] = predictObsFromState2D(x)
    y_hat = x(:)';
    J = eye(4);  % Full state observed (can make partial later)
end
