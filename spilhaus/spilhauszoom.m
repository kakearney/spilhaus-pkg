function spilhauszoom(ax)

if nargin < 1
    ax = gca;
end

set(ax, 'xlim', [-2.3993 2.1237], ...
        'ylim', [-2.0451 2.1994], ...
        'visible', 'off', ...
        'dataaspectratio', [1 1 1]);

end