function [a, k] = is_lychrel_number(n, k_max)
% is_lychrel_number : function to test if an integer is a Lychrel number.
%
%%% Author : nicolas.douillet9 (at) gmail.com, 2026.
%
%
%%% INPUT ARGUMENT
%
% - n : positive integer scalar double, the integer to test. Mandatory argument.
%
% - k_max : positive integer scalar double, the maximum number of computation steps.
%           Threshold set to 30 by default. Optional argument.
% 
%
%%% OUTPUT ARGUMENTS
%
% - a : logical true/false | boolean 1/0, the result of the Lychrel test.
%
% - k : positive integer scalar, the number of iterations of the search (operations flip / mirror + addition)
%
%
%%% USE EXAMPLE
%
% is_lychrel_number(196) % 196 is the 1st lychrel number
%
% >> 1
%
%
% DEPENDENCY
%
% - Matlab symbolic toolbox required.
%
% 
%%% DEFINITION
%
% A Lychrel number n is a positive integer that doesn't form a palindrome
% number after a finite positive number of the iterations of the recursive
% operation : 
%
% n = n + mirror(n) % where mirror is a function to reverse the digits of n
%
%
%%% PROPERTIES
%
% - None of the palindrome integers (101) are Lychrel number since k = 0;
% - If one integer is (respectively not) a Lychrel one, then its palindrome
%   also is (respectively not) a Lychrel integer.
% 
% 
%%% LIST OF LYCHREL NUMBERS < 1000
%
% (196, 295, 394, 493, 592, 689, 691, 788, 790, 879, 887, 978, 986)


if nargin < 2
   
    k_max = 50; % k = 24 pour 89, et k = 53 pour 10 677.
    
end

n = sym(n);
k = 0;

while ~strcmp(flip(char(n)),char(n)) && k < k_max
   
    n = n + str2sym(flip(char(n)));
    k = k + 1;
    
end

a = ~strcmp(flip(char(n)),char(n));


end % is_lyrchel_number