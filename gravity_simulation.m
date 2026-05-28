clear
clc

g = 9.81 ;
dt = 0.02;

vx = input("Enter the Horizontal Motion (X):");
vy = input("Enter the Vertical Motion (Y):");

u = sqrt((vx)^2 + (vy)^2);

pos = [0 , 10] ;

vel = [vx , vy] ;

v_impact_y = -sqrt(vy^2 + 2 * g * pos(2)); 

t_flight = (v_impact_y - vy) / -g;
max_height = max(pos(2), (pos(2) + (vy^2)/(2*g)));
max_range = vx * t_flight;

figure('Color', 'w', 'Name', 'Projectile Simulation');
axis([0 max_range 0 max_height]);  
grid on;
hold on;
xlabel('Distance (m)'); ylabel('Height (m)');
title('Projectile motion (g = 9.81 m/s^2)');


ball = plot(pos(1), pos(2), 'o', 'MarkerSize', 12,'MarkerFaceColor', 'r', 'MarkerEdgeColor', 'k');
trail = animatedline('Color','b' , 'LineWidth', 1) ;


    
for t = 1:1000
        % Velocity Update: v = u + at
        vel(2) = vel(2) - (g * dt); 
        
        % Position Update: s = s + vt
        pos = pos + (vel * dt);
        
        addpoints(trail, pos(1), pos(2));
    set(ball, 'XData', pos(1), 'YData', pos(2));
    drawnow; 
end
        




%%
clear; 
clc; 
close all;


    g = 9.81;           
    dt = 0.02;          
    restitution = 0.85; 
                        

    pos = [0, 10];      
    
    vel = [1, 1];       

    figure('Color', 'w', 'Name', 'Gravity Simulation');
    axis([0 30 0 15]);  
    grid on;
    hold on;
    xlabel('Distance (m)'); ylabel('Height (m)');
    title('Simulation of Gravity (g = 9.81 m/s^2)');
    
    ball = plot(pos(1), pos(2), 'o', 'MarkerSize', 12,'MarkerFaceColor', 'b', 'MarkerEdgeColor', 'k');
    trail = animatedline('Color', 'r', 'LineWidth', 1);
    

    for t = 1:1000
        % Velocity Update: v = u + at
        vel(2) = vel(2) - (g * dt); 
        
        % Position Update: s = s + vt
        pos = pos + (vel * dt);
        
        if pos(2) <= 0
            pos(2) = 0;                
            vel(2) = -vel(2) * restitution; 
            
            if abs(vel(2)) < 0.5
                break; 
            end
        end
        
    addpoints(trail, pos(1), pos(2));
    set(ball, 'XData', pos(1), 'YData', pos(2));
    drawnow; 
    end
