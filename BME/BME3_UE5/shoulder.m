% Berechnen der Muskelkraft für die Bewegung des ausgestreckten Armes mit
% einer Hantel in der Frontalebene
function [] = shoulder()
    % Bewegung, ACHTUNG: Winkel in rad
    N = 100;
    phi_min = 0;
    phi_max = deg2rad(25);
    T = 2;
    [t, phi, dphi, ddphi] = movement(phi_min, phi_max, T, N, "cos");
    
    % Parameter
    H = 1.75;               % Körpergröße
    M = 75;                 % Körpergewicht
    g = 9.81;
    mA = 0.05*M;            % Masse Arm
    m0 = 2;                 % Masse Hantel
    c = (0.818-0.485)*H;    % Länge Arm
    b = 0.53*c;             % Schwerpunkt Arm
    a = 0.4*0.186*H;        % Abstand Deltoideus
    theta = deg2rad(15);    % Winkel Deltoideus
    rT = 0.645*c;           % Trägheitsradius Arm

    % Massenträgheitsmoment Gesamt (Arm+Hantel)
    Theta_zz = mA*rT^2 + m0*c^2;
    
    % Muskelkraft (dynamisch, statisch)
    Fm = (Theta_zz*ddphi + (mA*b + m0*c)*g*cos(phi))/(a*sin(theta));
    Fm_stat = (mA*b + m0*c)*g*cos(phi)/(a*sin(theta));
    
    % Muskelkraftverlauf
    figure(1);
    tl = tiledlayout(3,1);
    
    nexttile;
    plot(t, rad2deg(phi), LineWidth=2);
    grid on;
    xlabel("t (s)");
    ylabel("phi (°)");

    nexttile;
    plot(t, Fm/(M*g), t, Fm_stat/(M*g), LineWidth=2);
    grid on;
    xlabel("t (s)");
    ylabel("Fm/BW (1)");
    legend("dynamisch", "statisch")
    
    nexttile;
    plot(rad2deg(phi), Fm/(M*g), rad2deg(phi), Fm_stat/(M*g), LineWidth=2);
    grid on;
    xlabel("phi (°)");
    ylabel("Fm/BW (1)");
    legend("dynamisch", "statisch")

    title(tl, "Muskelkraft Deltoideus")

end

% Winkelverlauf und dessen Ableitungen
function [t, phi, dphi, ddphi] = movement(phi_min, phi_max, T, N, type)
    t = linspace(0, T, N);
    % entweder "cos" oder "minjerk"
    if strcmp(type, "cos")
        phi = (phi_max+phi_min)/2 - (phi_max-phi_min)/2*cos(2*pi*t/T);
        dphi = (phi_max-phi_min)/2*(2*pi/T)*sin(2*pi*t/T);
        ddphi = (phi_max-phi_min)/2*(2*pi/T)^2*cos(2*pi*t/T);
    elseif strcmp(type, "minjerk")
        T1 = T/3;
        T2 = T/3;
        ind_t1 = find(t<=T1);
        ind_t3 = length(t)-length(ind_t1)+1:length(t);
        ind_t2 = ind_t1(end)+1:ind_t3(1)-1;
        t1 = t(ind_t1);        
        % Beschleunigungsphase
        phi(ind_t1) = phi_min + (phi_max-phi_min)*(10*(t1/T1).^3-15*(t1/T1).^4+6*(t1/T1).^5);
        dphi(ind_t1) = (phi_max-phi_min)*1/T1*(3*10*(t1/T1).^2-15*4*(t1/T1).^3+6*5*(t1/T1).^4);
        ddphi(ind_t1) = (phi_max-phi_min)*(1/T1)^2*(6*10*(t1/T1)-15*12*(t1/T1).^2+6*20*(t1/T1).^3);
        % Konstantphase
        phi(ind_t2) = phi_max;
        dphi(ind_t2) = 0;
        ddphi(ind_t2) = 0;
        % Verzögerungsphase
        phi(ind_t3) = fliplr(phi(ind_t1));
        dphi(ind_t3) = -dphi(ind_t1);
        ddphi(ind_t3) = fliplr(ddphi(ind_t1));
    end
end