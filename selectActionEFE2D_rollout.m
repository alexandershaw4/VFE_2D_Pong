function a_next = selectActionEFE2D_rollout(x_est, paddle_y, theta, H, gamma)
    actions = [-1, 0, 1];
    efe = zeros(size(actions));

    for i = 1:length(actions)
        a0 = actions(i);
        x_sim = x_est;
        paddle_sim = paddle_y;
        total_cost = 0;

        for h = 1:H
            % Paddle update
            if h == 1
                a_h = a0;
            else
                a_h = 0;  % no further adaptation 
            end
            paddle_sim = min(max(paddle_sim + a_h * theta.step_size, 0), 1);

            % Ball motion
            x_sim(1) = x_sim(1) + x_sim(2);  % x-pos
            if x_sim(1) < 0 || x_sim(1) > 1
                x_sim(2) = -x_sim(2);
                x_sim(1) = x_sim(1) + x_sim(2);
            end
            x_sim(3) = x_sim(3) + x_sim(4);  % y-pos
            if x_sim(3) < 0 || x_sim(3) > 1
                x_sim(4) = -x_sim(4);
                x_sim(3) = x_sim(3) + x_sim(4);
            end

            % Proximity weighting: closeness to x = 1 (paddle's x-position)
            proximity = max(1 - abs(x_sim(1) - 1), 0);  % ∈ [0,1]
            %proximity = exp(-10 * abs(x_sim(1) - 1));

            % Surprise = proximity-weighted vertical distance
            cost = proximity * (paddle_sim - x_sim(3))^2;
            total_cost = total_cost + gamma^h * cost;
        end

        efe(i) = total_cost;
    end

    [~, idx] = min(efe);
    a_next = actions(idx);
end


% function a_next = selectActionEFE2D_rollout(x_est, paddle_y, theta, H, gamma)
%     actions = [-1, 0, 1];
%     efe = zeros(size(actions));
% 
%     for i = 1:length(actions)
%         a0 = actions(i);
%         x_sim = x_est;
%         paddle_sim = paddle_y;
%         total_cost = 0;
% 
%         for h = 1:H
%             % Update paddle (fixed or reactive)
%             if h == 1
%                 a_h = a0;
%             else
%                 a_h = 0;  % assume no further action OR simulate policy
%             end
%             paddle_sim = min(max(paddle_sim + a_h * theta.step_size, 0), 1);
% 
%             % Predict ball position at next step
%             x_sim(1) = x_sim(1) + x_sim(2);  % x_pos + x_vel
%             if x_sim(1) < 0 || x_sim(1) > 1
%                 x_sim(2) = -x_sim(2);
%                 x_sim(1) = x_sim(1) + x_sim(2);
%             end
%             x_sim(3) = x_sim(3) + x_sim(4);  % y_pos + y_vel
%             if x_sim(3) < 0 || x_sim(3) > 1
%                 x_sim(4) = -x_sim(4);
%                 x_sim(3) = x_sim(3) + x_sim(4);
%             end
% 
%             % Surprise = squared distance between paddle and y-position of ball
%             cost = (paddle_sim - x_sim(3))^2;
% 
%             % Discounted accumulation
%             total_cost = total_cost + gamma^h * cost;
%         end
% 
%         efe(i) = total_cost;
%     end
% 
%     [~, idx] = min(efe);
%     a_next = actions(idx);
% end
