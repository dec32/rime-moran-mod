-- Used with Weasel app_options/<lowercase app.exe>/passthrough: true.
-- Must be the FIRST processor in every enabled schema that needs protection.
-- Reject means return this event to the client; noop lets normal Rime handling continue.
return function(_, env)
  if env.engine.context:get_option("passthrough") then
    return 0 -- kRejected
  end
  return 2 -- kNoop
end
