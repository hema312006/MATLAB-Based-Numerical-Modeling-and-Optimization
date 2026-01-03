function T = landing_thrust(t)
% LANDING_THRUST Defines thrust profile for powered landing
%
% Returns thrust force as function of time

    if t < 5
        T = 0;  % Free fall phase
    elseif t < 20
        T = 6000 + 200*t;  % Increasing thrust
    else
        T = 10000;  % Maximum thrust
    end
end
