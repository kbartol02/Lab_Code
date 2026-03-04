%todo: fix funciton
function sweep = align_min(i, t_begin, t_end, align, buffer)
    %returns cropped sweep aligned by 
    %minimum value in bounds and set by align
    unaligned_crop = i(t_begin:t_end); 
    [val, index] = min(unaligned_crop);
    l_align = index - align; 
    distance = t_end - t_begin;
    r_align = l_align + distance;
    l_set = min(l_align, buffer);
    r_set = l_set + distance;
    sweep = i(t_begin-l_set:t_begin+r_set);
end

%s = 0.8; %seconds you want to start your trace
%Set zoom of final trace
trace_begin = 1 * s;
trace_end = trace_begin + 6000 - 1;

%baseliine adjustment region = trace_begin - 1000 -> trace_begin
baseline_begin = trace_begin - 1000;

%Set up working directory and grab .abf files
my_dir = uigetdir; %get working directory
files = dir(fullfile(my_dir, '*.abf')); %extract only.abf files
%average traces from all files
added_sweeps = zeros(trace_end-trace_begin + 1,1);
sweeps_array = [];
num_sweeps_to_avg = 0;

sweeps_to_include = {{1, 4}, {6, 7, 8}};
%for i=1:numel(sweeps_to_include)
for i=1:length(files) 
    filename = files(i).name;
    [a,b,c] = abfload(filename);
    %a(:, [2, 3], :) = [];
    [x,y,sweeps] = size(a);

    %for j=1:numel(sweeps_to_include{i})
    for j=1:sweeps
      %[sweep] = a(:,:,j);
      [sweep] = a(:,:,j);
      %baseline_adj = mean(sweep(baseline_begin:trace_begin));
      %zoomed_sweep = align_min(sweep, trace_begin, trace_end, 0, 0);
      zoomed_sweep = sweep(trace_begin:trace_end); %zoom sweep
      baseline_adjusted_sweep = zoomed_sweep - baseline_adj;
      added_sweeps = added_sweeps + baseline_adjusted_sweep;
      sweeps_array(:, j) =baseline_adjusted_sweep;
      num_sweeps_to_avg = num_sweeps_to_avg + 1; %tally num of sweeps to average over
   % average_sweep = average_sweep + sweep;
    end
    %average_sweep = added_sweeps/sweeps;

    [sweep1] = a(:,:,1);

    %baseline_adj = mean(sweep1(1900:20000));

    %baseline_adjusted_sweep1 = sweep1 - baseline_adj;

    %zoomed_sweep1 = baseline_adjusted_sweep1(20000:30000);

end

average_sweep = added_sweeps / num_sweeps_to_avg;
average_sweep = lowpass(average_sweep, 2000, 20000); 

%plot average sweep
plot(average_sweep(:,end),YDataSource = 'average_sweep(:,end)');
linkdata on;
ylabel("average_sweep(:,end)");
title("average_sweep(:,end)");
legend("show");

writematrix(average_sweep, "10umKSEB.csv")

[a, b, c] = abfload("spont_saline_traces.abf")

writematrix(a, "spont_saline_traces.csv")