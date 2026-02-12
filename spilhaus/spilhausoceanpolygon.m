function p = spilhausoceanpolygon(mode)
%SPILHAUSOCEANPOLYGON Returns polyshape defining Spilhaus-projected ocean
%
% p = spilhausoceanpolygon
% p = spilhausoceanpolygon(mode)
%
% This function returns a polyshape object representing the boundary
% (plus a small buffer) for the enclosed ocean portion of a Spilaus plot.
% When plotting, this is generally the coordinate space that one would want
% to depict.  This polygon can be used to trim plotted objects to the the
% desired space, or the inverse can be used as a mask.
%
% Input variables:
%
%   mode:   mode to run:
%
%           'default':  returns the ocean+buffer polygon
%
%           'inverse':  returns the a polygon covering the box of potential
%                       tesselated spilhaus coordinates (+/- 1.8541) with
%                       the ocean+buffer region as a hole.
%
%           'rebuild':  recalculate and save data for the default and
%                       inverse polygons.  For convenience and speed, these
%                       values are saved to a .mat file in the spilhaus/
%                       folder.  The rebuild will be automatically run if 
%                       there is no existing file with this data.

% Copyright 2026 Kelly Kearney

arguments
    mode {mustBeText, mustBeMember(mode, {'default', 'inverse', 'rebuild'})} ='default'
end

rbflag = strcmp(mode, 'rebuild');

if rbflag || ~exist('spilhausoceanpolygondata.mat', 'file')

    T = load('topo', 'topo');
    [T.lt, T.ln] = ndgrid(-89:90, 0:359);
    
    [xtopo, ytopo] = spilhaus(T.lt(:), T.ln(:), 'tesselate', true);
    ztopo = repmat(T.topo(:), 5, 1);

    inbox = @(x,y) x >= -2.2 & x <= 2 & abs(y)<=2;
    
    isin = inbox(xtopo,ytopo);
    xtopo = xtopo(isin);
    ytopo = ytopo(isin);
    ztopo = ztopo(isin);
    
    % isin = inbox(bx,by);
    % bx(~isin) = NaN;
    % by(~isin) = NaN;
    
    xycut = [...
         -0.57856       2.01    % Extra Black and Caspian
         -0.57856       1.922
         -0.1948        1.6786
          0.73043       1.6661
          0.76197       2.01
         -0.57856       2.01
          NaN           NaN     % Issyk Kul
         -0.016063      1.2668
          0.08382       1.2668
          0.08382       1.1794
         -0.016063      1.1794
         -0.016063      1.2668 
          NaN           NaN     % Extra Bering Sea
          2.0234       -0.38492
          1.776        -0.61508
          1.7225       -0.94841
          1.9231       -1.2976
          2.0501       -1.3056
          2.0234       -0.38492
          NaN NaN
          0.91382      -1.5595  % Extra Gulf of Mexico and Great Lakes
          1.4116       -1.8532
          1.3893       -2.0913
          0.33432      -2.0913
          0.39376      -1.9087
          0.74294      -1.5992
          0.91382      -1.5595
          NaN NaN
         -2.2568        0.69158 % Extra east of Central America
         -1.8046        0.21048
         -1.8131       -0.61426
         -2.2654       -0.65722
         -2.3166        0.79467
          ];
    
       
    isocean = ztopo < 0 & ~inpolygon(xtopo, ytopo, xycut(:,1), xycut(:,2));
    
    shp = alphaShape(xtopo(isocean), ytopo(isocean), 'holethreshold', 1);

    [bf, perim] = boundaryFacets(shp);
    pocean = polyshape(perim(:,1), perim(:,2));
    p = polybuffer(pocean, 0.2);

    xmax = 1.8541*3;
    psquare = polyshape([-1 -1 1 1 -1]*xmax, [-1 1 1 -1 -1]*xmax);
    pinv = subtract(psquare, p);

    fname = fullfile(fileparts(mfilename('fullpath')), 'spilhausoceanpolygondata');
    save(fname, 'p', 'pinv');

else
    switch mode
        case 'default'
            p = load('spilhausoceanpolygondata.mat', 'p');
            p = p.p;
        case 'inverse'
            p = load('spilhausoceanpolygondata.mat', 'pinv');
            p = p.pinv;
    end
end
