-module(erlang_gen_server_f62bcbaa).
-behaviour(gen_server).

%% API
-export([start_link/0, store/2, retrieve/1, delete/1, stop/0]).

%% gen_server callbacks
-export([init/1, handle_call/3, handle_cast/2, handle_info/2, terminate/2, code_change/3]).

-define(SERVER, ?MODULE).

-record(state, {data = #{}}).

%%%===================================================================
%%% API
%%%===================================================================

start_link() ->
    gen_server:start_link({local, ?SERVER}, ?MODULE, [], []).

store(Key, Value) ->
    gen_server:call(?SERVER, {store, Key, Value}).

retrieve(Key) ->
    gen_server:call(?SERVER, {retrieve, Key}).

delete(Key) ->
    gen_server:call(?SERVER, {delete, Key}).

stop() ->
    gen_server:call(?SERVER, stop).

%%%===================================================================
%%% gen_server callbacks
%%%===================================================================

init([]) ->
    io:format("Key-Value Store Server started~n", []),
    {ok, #state{}}.

handle_call({store, Key, Value}, _From, State = #state{data = Data}) ->
    NewData = Data#{Key => Value},
    {reply, ok, State#state{data = NewData}};

handle_call({retrieve, Key}, _From, State = #state{data = Data}) ->
    case maps:find(Key, Data) of
        {ok, Value} ->
            {reply, {ok, Value}, State};
        error ->
            {reply, {error, not_found}, State}
    end;

handle_call({delete, Key}, _From, State = #state{data = Data}) ->
    NewData = maps:remove(Key, Data),
    {reply, ok, State#state{data = NewData}};

handle_call(stop, _From, State) ->
    {stop, normal, ok, State};

handle_call(_Request, _From, State) ->
    {reply, {error, unknown_call}, State}.

handle_cast(_Msg, State) ->
    {noreply, State}.

handle_info(_Info, State) ->
    {noreply, State}.

terminate(_Reason, _State) ->
    io:format("Key-Value Store Server stopped~n", []),
    ok.

code_change(_OldVsn, State, _Extra) ->
    {ok, State}.