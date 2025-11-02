%% OTP Application Supervision Tree
%% Randomly named file containing complete OTP supervision structure

-module(s2xolbixa2).
-behaviour(application).

%% Application callbacks
-export([start/2, stop/1]).

%% API
-export([start_link/0]).

start(_StartType, _StartArgs) ->
    start_link().

start_link() ->
    s2xolbixa2_sup:start_link().

stop(_State) ->
    ok.