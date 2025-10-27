%% OTP Application with Supervisor Tree
%% This module demonstrates a complete OTP application structure with a supervisor and child processes

-module(otp_supervisor_eNxeSw).
-behaviour(supervisor).

%% API
-export([start_link/0, init/1]).

%% Helper macro for declaring children of supervisor
-define(CHILD(I, Type), {I, {I, start_link, []}, permanent, 5000, Type, [I]}).

%% ===================================================================
%% API functions
%% ===================================================================

start_link() ->
    supervisor:start_link({local, ?MODULE}, ?MODULE, []).

%% ===================================================================
%% Supervisor callbacks
%% ===================================================================

init([]) ->
    % Define child specifications for the supervisor
    ChildSpecs = [
        % Example worker process - replace with actual child processes as needed
        ?CHILD(example_worker, worker),
        % Example gen_server process
        ?CHILD(example_server, worker)
    ],
    
    % Define the supervision strategy
    SupFlags = #{
        strategy => one_for_one,
        intensity => 1000,
        period => 3600
    },

    {ok, {SupFlags, ChildSpecs}}.

%% Example worker module that would be supervised
-module(example_worker).
-behaviour(gen_server).

%% API
-export([start_link/0]).

%% Gen Server callbacks
-export([init/1, handle_call/3, handle_cast/2, handle_info/2, terminate/2, code_change/3]).

start_link() ->
    gen_server:start_link(?MODULE, [], []).

init([]) ->
    {ok, #{counter => 0}}.

handle_call(_Request, _From, State) ->
    {reply, ok, State}.

handle_cast(_Msg, State) ->
    {noreply, State}.

handle_info(_Info, State) ->
    {noreply, State}.

terminate(_Reason, _State) ->
    ok.

code_change(_OldVsn, State, _Extra) ->
    {ok, State}.

%% Example server module that would be supervised
-module(example_server).
-behaviour(gen_server).

%% API
-export([start_link/0]).

%% Gen Server callbacks
-export([init/1, handle_call/3, handle_cast/2, handle_info/2, terminate/2, code_change/3]).

start_link() ->
    gen_server:start_link(?MODULE, [], []).

init([]) ->
    {ok, #{data => []}}.

handle_call(_Request, _From, State) ->
    {reply, ok, State}.

handle_cast(_Msg, State) ->
    {noreply, State}.

handle_info(_Info, State) ->
    {noreply, State}.

terminate(_Reason, _State) ->
    ok.

code_change(_OldVsn, State, _Extra) ->
    {ok, State}.