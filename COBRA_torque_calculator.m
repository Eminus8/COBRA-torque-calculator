%%=============EXPLANATIONS==============
% [1]   this is the length between the two axis of rotation of a single module
%       this was used instead of module length because module halves could be different
% [2]   counted in half modules even though interval length is axis to axis.
%       this was done to allow ending modules as well
% [3]   batteries counted on odd numbers because 5th module (head/tail) will have batteries but no ending motors
% [4]   motors counted on even numbers because 5th module will not have motors on their ends

%%===============VARIABLES===============
modIL = 4;    % module interval length (mm) [1]
modhW = 10;   % module half weight (g)
modhC = 5;    % module half count [2]

mtrW = 10;    % motor weight (g)
mtrC = 1;     % motor count per axis

batW = 10;    % battery weight (g)
batPFM = 1;   % batteries per full module

degree = 60;  % degrees one module rotates before the next

%%===============CALCULATIONS===============
torque = 0;

angMod = 1;   % start at 1 so length updates initially
indLen = 0;   % index length

fprintf('-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-\n');
for i = 1:modhC

    fprintf('=================================\n');
    fprintf('current mod half: %.0f \n', i);    
    fprintf('current length: %.2f mm\n', indLen);    

    % every two modules angle gets changed (new rotation)
    % happens on odd modules because a pair of halves is odd then even
    if (mod(i,2) == 1 && i ~= 1)
        angMod = angMod * cosd(degree);
    end
    
    if (mod(i,2) == 1)
        % module starting half (odd number batteries counted) [3]
        torque = torque + (indLen + 0.5*modIL*angMod) * (batW * batPFM);
        fprintf('Batteries at: %.2f mm\n', indLen + 0.5*modIL*angMod);
    else
        % module ending half (even number motors counted) [4]
        torque = torque + (indLen + 0.5*modIL*angMod) * (mtrW * mtrC);
        fprintf('Motors at: %.2f mm\n', indLen + 0.5*modIL*angMod);
    end
    
    % module mass torque included with every module
    torque = torque + (indLen + 0.25*modIL*angMod) * (modhW);
    fprintf('Module halves at: %.2f mm\n', indLen + 0.25*modIL*angMod);

    indLen = indLen + modIL * 0.5 * angMod; 
    
end

torque = torque*1e-6; % conversion from (grams)*(m/s^2)*(mm) to Nm

fprintf('=================================');
fprintf('\nDesign torque: %.6f Nm\n', torque);
fprintf('-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-\n');
