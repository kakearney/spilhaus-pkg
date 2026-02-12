function hg = spilhausgrid(opt)
%SPILHAUSGRID Add lat/lon grid to spilhaus plot
%
% hg = spilhausgrid(opt)
%
% This function adds lat/lon grid "lines" to a Spilhaus-projected plot.
% The lines are plotted as patch object edges to allow for transparency,
% similar to the appearance of Matlab axis grid lines.
%
% Optional input variables (passed as parameter/value pairs, default in []):
%
%   lon:    vector of longitude values where meridian lines will be placed
%           [0:10:350]
%
%   lat:    vector of latitude values where parallel lines will be placed
%           [-90:10:90]
%
%   res:    resolution of points along each grid line, in degrees [1]
%
% Output variables:
%
%   hg:     (nmer+npar)x1 array of patch object handles to the plotted grid
%           "lines", where nmer is the number of meridian lines and npar is
%           the number of parallel lines; meridian handles precede parallel
%           handles.

% Copyright 2026 Kelly Kearney

arguments
    opt.lon {mustBeVector, mustBeNumeric, mustBeInRange(opt.lon,-180,360)} =0:10:350
    opt.lat {mustBeVector, mustBeNumeric, mustBeInRange(opt.lat,-90,90)} =-90:10:90
    opt.res (1,1) {mustBeNumeric} =1
end

% Coordinates for lat/lon lines

[lnmer, ltmer] = ndgrid(opt.lon, -90:opt.res:90);
[lnpar, ltpar] = ndgrid(0:opt.res:360, opt.lat);

ltmer = num2cell(ltmer', 1);
lnmer = num2cell(lnmer', 1);
ltpar = num2cell(ltpar , 1);
lnpar = num2cell(lnpar , 1);

% Project line coordinates

[xgrid, ygrid] = cellfun(@(lt,ln) spilhaus(lt, ln, 'tesselate', true, 'addpoints', 'line'), ...
    [ltmer ltpar], [lnmer lnpar], 'uni', 0);

% Add to plt

hg = cellfun(@(x,y) patch([x; NaN], [y; NaN], 'w'), xgrid, ygrid);
set(hg, 'edgecolor', [1 1 1]*0.8, 'linestyle', '-', 'edgealpha', 0.5);