numberIncrementer(7)
function myNewNumber = numberIncrementer (x)
%Demo for how to create and use a function

    if ~isnumeric(x) || x<0
        error('input must be positive number')
    end

myNewNumber = x+5;
end