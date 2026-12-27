function lychrels = find_lychrel_numbers(N_max, N_min)
% find_lychrel_numbers : function to find the Lychrel numbers in a given
% range.
%
%%% Author : nicolas.douillet9 (at) gmail.com, 2026.
%
%
%%% INPUT ARGUMENTS
%
% - N_max : positive integer scalar double, the maximum search range value. Mandatory argument. 
%
% - N_min : positive integer scalar double, the mainimum search range value. Optional argument.
% 
%
%%% OUTPUT ARGUMENT
%
% - lychrels : positive interger vector double, the resulting Lychrel
%              number list.
%
%
%%% USE EXAMPLES
%
% find_lychrel_numbers(1000) % list of Lychrel numbers <= 1000
%
% >> [196 295 394 493 592 689 691 788 790 879 887 978 986]
%
% find_lychrel_numbers(300,100) % list of Lychrel numbers in the range [100; 300]
%
% >> [196 295]
%
%
% DEPENDENCY
%
% - Matlab symbolic toolbox required.


if nargin < 2
   
    N_min = 1;
    
else % if nargin > 1
    
    if N_min > N_max
        
        error('Maximum search range value must be greater than minimum search range value !');
        
    end
    
end


tic

lychrels = N_min:N_max;
lychrel_tests = false(1,N_max-N_min+1);


for k = 1:numel(lychrels)
   
    lychrel_tests(1,k) = is_lychrel_number(lychrels(k));
    
end

lychrels = lychrels(1,lychrel_tests);

toc;


end % find_lychrel_numbers