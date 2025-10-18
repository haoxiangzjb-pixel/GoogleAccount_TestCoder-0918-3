%% @doc Complete OTP Supervision Tree Example
%% This module demonstrates a complete OTP supervision tree with:
%% - Application behaviour
%% - Supervisor behaviour 
%% - Gen_server worker process

-module(otp_supervision_tree_dfe9638f3911b220).
-export([start/0, stop/1]).

%% @doc Starts the application
start() ->
    application:ensure_all_started(otp_supervision_tree_dfe9638f3911b220).

%% @doc Stops the application
stop(_State) ->
    application:stop(otp_supervision_tree_dfe9638f3911b220).


%% Application module
-module(otp_app_dfe9638f3911b220).
-behaviour(application).
-export([start/2, stop/1]).

start(_StartType, _StartArgs) ->
    otp_sup_dfe9638f3911b220:start_link().

stop(_State) ->
    ok.


%% Supervisor module
-module(otp_sup_dfe9638f3911b220).
-behaviour(supervisor).
-export([start_link/0]).
-export([init/1]).

start_link() ->
    supervisor:start_link({local, ?MODULE}, ?MODULE, []).

init([]) ->
    Worker = #{id => worker_dfe9638f3911b220,
               start => {worker_dfe9638f3911b220, start_link, []},
               restart => permanent,
               shutdown => 5000,
               type => worker,
               modules => [worker_dfe9638f3911b220]},
    Procs = [Worker],
    {ok, {{one_for_one, 1, 5}, Procs}}.


%% Worker module (gen_server)
-module(worker_dfe9638f3911b220).
-behaviour(gen_server).
-export([start_link/0]).
-export([init/1, handle_call/3, handle_cast/2, handle_info/2,
         terminate/2, code_change/3]).

-record(state, {data = []}).

start_link() ->
    gen_server:start_link({local, ?MODULE}, ?MODULE, [], []).

init([]) ->
    {ok, #state{}}.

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