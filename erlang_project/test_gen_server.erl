-module(test_gen_server).
-export([run_test/0]).

run_test() ->
    % Start the gen_server
    {ok, Pid} = erlang_gen_server_f62bcbaa:start_link(),
    io:format("Server started with PID: ~p~n", [Pid]),
    
    % Store some values
    erlang_gen_server_f62bcbaa:store(key1, "value1"),
    erlang_gen_server_f62bcbaa:store(key2, 42),
    erlang_gen_server_f62bcbaa:store(key3, [1,2,3]),
    
    % Retrieve values
    {ok, Val1} = erlang_gen_server_f62bcbaa:retrieve(key1),
    io:format("Retrieved key1: ~p~n", [Val1]),
    
    {ok, Val2} = erlang_gen_server_f62bcbaa:retrieve(key2),
    io:format("Retrieved key2: ~p~n", [Val2]),
    
    % Try to retrieve a non-existent key
    Result = erlang_gen_server_f62bcbaa:retrieve(non_existent_key),
    io:format("Retrieving non-existent key: ~p~n", [Result]),
    
    % Delete a key
    erlang_gen_server_f62bcbaa:delete(key2),
    
    % Try to retrieve the deleted key
    Result2 = erlang_gen_server_f62bcbaa:retrieve(key2),
    io:format("Retrieving deleted key2: ~p~n", [Result2]),
    
    % Stop the server
    erlang_gen_server_f62bcbaa:stop(),
    io:format("Server stopped~n").