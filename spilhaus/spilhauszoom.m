function spilhauszoom(ax)
%SPILHAUSZOOM Zoom to relvant region in Spilhaus axis
%
% spilhauszoom
% spilhauszoom(ax)
%
% This function sets the axis limits to xlim = [-2.3993 2.1237] and ylim =
% [-2.0451 2.1994], sets the data aspect ratio to be 1:1:1, and turns off
% visibility of the axis box.
%
% Input variables:
%
%   ax: handle to axis to be modified.  If not include, current axis will
%       be used.

% Copyright 2026 Kelly Kearney

if nargin < 1
    ax = gca;
end

set(ax, 'xlim', [-2.3993 2.1237], ...
        'ylim', [-2.0451 2.1994], ...
        'visible', 'off', ...
        'dataaspectratio', [1 1 1]);

end