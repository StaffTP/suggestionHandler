Citizen.CreateThread(function()
    local chatSuggestions = {
        { command = "/jail", description = "Place the specified person in jail. Usage: /jail [id] [amount of time in seconds] [reason]",
          parameters = { { name = "id", help = "Players server ID" }, { name = "time", help = "Time to jail for" }, { name = "reason", help = "Reason for jailing" } } },
        { command = "/hospital", description = "Admit a patient to the closest hospital. Usage: /hospital [id] [time] [reason]",
          parameters = { { name = "id", help = "Players server ID" }, { name = "time", help = "Time to hospitalize for" }, { name = "reason", help = "Reason for hospitalization" } } },
        { command = "/me", description = "Usage: /me [message]",
          parameters = { { name = "message", help = "The message you want to send" } } },
        { command = "/gme", description = "Global /me",
          parameters = { { name = "message", help = "The message you want to send" } } }
    }

    for _, suggestion in ipairs(chatSuggestions) do
        TriggerEvent("chat:addSuggestion", suggestion.command, suggestion.description, suggestion.parameters)
    end
end)