function [x,y] = spilhaus(lat, lon, varargin)
%SPILHAUS Project lat/lon coordinates to a Spilhaus projection
%
% [x,y] = spilhaus(lat, lon, varargin)
%
% This function projects geographical coordinates to a Spilhaus projection,
% a somewhat obscure ocean-centric projection developed in 1942 and
% popularized via social media around 2018.  This projection presents the
% world's oceans as a single connected body of water.
%
% Input variables:
%
%   lat:        latitude values, array of any size
%
%   lon:        longitude values, array of any size (matching lat size),
%               Accepts -180-180 and/or 0-360 conventions.
%
% Optional input variables (passed as parameter/value pairs, defaults in []):
%
%   pole:       [lat lon] coordinates corresponding to the location of the
%               "south pole" used in the underlying Adams Square II
%               projection.  The default, places this pole over Argentina,
%               with a corresponding antipode at [115 30] over south China.
%               [[-35 -65]]
%
%   spin:       spin, in degrees, used to set location of the "cut" where
%               the Adams Square II projection is opened.  The default value
%               places this cut across the Bering Strait.
%               [-160]
%
%   addpoints:  Add extra points to input data to deal with boundary
%               artifacts.  These adjustments allow for easier plotting of
%               data that crosses the new edges of the map.
%               'none': do not add any adjustments to the data
%               'line': Add additional coordinates and NaNs such that any
%                       coordinates defining a line segment that crosses
%                       the boundaries is divided into 2 NaN-separated line
%                       segments.
%               ['none']
%
%
%   tesselate:  Logical scalar, true to return tesselated output that
%               repeats (and flips) the projected data across a 1-3-1 grid
%               in such a way that an enclosed ocean polygon emerges.
%               
    
p = inputParser;
p.addParameter('pole', [-65 -30], @(x) validateattributes(x, {'numeric'}, {'vector', 'numel', 2})); % lon, lat
p.addParameter('spin', -160, @(x) validateattributes(x, {'numeric'}, {'scalar', '>=', -180, '<=', 360}));
p.addParameter('addpoints', 'none', @(x) validateattributes(x, {'char', 'string'}, {'scalartext'}));
p.addParameter('tesselate', false, @(x) validateattributes(x, {'logical'}, {'scalar'}));

p.parse(varargin{:});
Opt = p.Results;

% Adjust input to deal with boundaries

Opt.addpoints = validatestring(Opt.addpoints, {'none', 'line', 'polygon'});

switch Opt.addpoints
    case 'line'
        
        tmp = rotated_grid_transform([360-Opt.spin 0], 2, Opt.pole);
        cutlat = -tmp(2); % antipode of above
        cutlon = -wrapTo180(180-tmp(1));
        
        antilat = -Opt.pole(2);
        antilon = -wrapTo180(180-Opt.pole(1));
        
        [cutlat, cutlon] = track('gc', [Opt.pole(2) cutlat antilat], ...
                                       [Opt.pole(1) cutlon antilon], ...
                                 referenceEllipsoid('unit sphere'), ...
                                 'degrees', 100);
        cutlon = wrapTo360(cutlon);
        
        [xi,yi,ii] = polyxpoly(wrapTo360(lon), lat, cutlon, cutlat);
        
        [ii, isrt] = sortrows(ii, 1);
        xi = xi(isrt);
        yi = yi(isrt);
        
        nper = diff([0; ii(:,1); length(lon)]);
        
        lat = mat2cell(lat(:), nper, 1);
        lon = mat2cell(lon(:), nper, 1);
        
        lat = catwithnan(lat, 1);
        lon = catwithnan(lon, 1);
        
    case 'polygon'
        % TODO
end

% Project to Spilhaus

new = rotated_grid_transform([lon(:) lat(:)], 1, Opt.pole);
phi = reshape(new(:,2), size(lat));
lam = reshape(new(:,1), size(lon));

lam = wrapTo180(lam + Opt.spin);

[x,y] = adamssquare2(deg2rad(phi), deg2rad(lam));

% Add tesselated borders

if Opt.tesselate
    
    lim = 1.8541;
    
    xdata = {          y, ...
             -y-lim*2  x  -y+lim*2, ...
                       y};
             
    ydata = {    -x+lim*2, ...
             x    y        x, ...
                 -x-lim*2};
             
    switch Opt.addpoints
        case 'none'
            x = cat(1, xdata{:});
            y = cat(1, ydata{:});
        case 'line'
            if isnan(x(end)) && isnan(y(end))
                x = cat(1, xdata{:});
                y = cat(1, ydata{:});
            else
                x = catwithnan(xdata,1);
                y = catwithnan(ydata,1);
            end
    end
    
%     h.ln(ii,1) = plot(h.ax(2,2), Tmp(ii).x, Tmp(ii).y, 'color', cmap(cidx,:)); 
%     h.ln(ii,2) = plot(h.ax(2,3), -Tmp(ii).y, Tmp(ii).x, 'color', cmap(cidx,:));
%     h.ln(ii,3) = plot(h.ax(2,1), -Tmp(ii).y, Tmp(ii).x, 'color', cmap(cidx,:));
%     h.ln(ii,4) = plot(h.ax(1,2), Tmp(ii).y, -Tmp(ii).x, 'color', cmap(cidx,:));
%     h.ln(ii,5) = plot(h.ax(3,2), Tmp(ii).y, -Tmp(ii).x, 'color', cmap(cidx,:));
%         
    
    %     axes(h.ax(2,2));
%     h.obj{2,2} = fun(h.ax(2,2),x,y);
%     h.obj{2,3} = fun(h.ax(2,3), -y,  x);
%     h.obj{2,1} = fun(h.ax(2,1), -y,  x);
%     h.obj{1,2} = fun(h.ax(1,2),  y, -x);
%     h.obj{3,2} = fun(h.ax(3,2),  y, -x);
%     h.obj{1,1} = fun(h.ax(1,1), -x, -y);
%     h.obj{3,3} = fun(h.ax(3,3), -x, -y);
%     h.obj{1,3} = fun(h.ax(1,3), -x, -y);
%     h.obj{3,1} = fun(h.ax(3,1), -x, -y);
    
    
end
    
           

