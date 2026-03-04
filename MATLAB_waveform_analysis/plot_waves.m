function fig = plot_waves(tab)
%takes a table of waves and plots them all against eachother
%input: 
%   tab -> a table in format: row1 = time(in ms), row2:end = amplitude 
%output:
%  plt -> a plot of row 2:end against row1
    tab_x = tab{:, 1};
    tab_y = tab{:, 2:end};

    fig = uifigure;
    ax = uiaxes(fig);

    plot(ax, tab_x, tab_y);

end

