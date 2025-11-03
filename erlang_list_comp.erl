-module(erlang_list_comp).
-export([generate_and_save/0, random_filename/0]).

% Generate a sequence using list comprehension and save to a random filename
generate_and_save() ->
    % Generate a sequence using list comprehension (e.g., squares of numbers 1 to 10)
    Sequence = [X * X || X <- lists:seq(1, 10)],
    
    % Generate a random filename
    Filename = random_filename(),
    
    % Convert the sequence to a string for writing to file
    Content = io_lib:format("~p~n", [Sequence]),
    
    % Write the sequence to the file
    case file:write_file(Filename, Content) of
        ok ->
            io:format("Sequence ~p saved to file: ~s~n", [Sequence, Filename]);
        {error, Reason} ->
            io:format("Error writing to file ~s: ~p~n", [Filename, Reason])
    end.

% Generate a random filename
random_filename() ->
    % Get current timestamp to make it unique
    {MegaSecs, Secs, MicroSecs} = erlang:timestamp(),
    RandomPart = integer_to_list(MegaSecs) ++ integer_to_list(Secs) ++ integer_to_list(MicroSecs),
    "sequence_output_" ++ RandomPart ++ ".txt".