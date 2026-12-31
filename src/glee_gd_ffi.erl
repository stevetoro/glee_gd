-module(glee_gd_ffi).

-export([render/1]).

%% Render through a monitor so a dead image process returns an error
%% instead of waiting forever for a reply.
render(Image) ->
    Ref = erlang:monitor(process, Image),
    Image ! {egd, self(), {render, png, opaque}},
    receive
        {egd, Image, Bin} when is_binary(Bin) ->
            erlang:demonitor(Ref, [flush]),
            {ok, Bin};
        {'DOWN', Ref, process, Image, _Reason} ->
            {error, destroyed}
    end.
