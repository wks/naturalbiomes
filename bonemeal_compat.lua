-- We cannot let naturalbiomes depend on bonemeal because it will create a dependency cycle:
--   naturalbiomes -> bonemeal -> everness -> x_farming -> naturalbiomes
-- Instead we let bonemeal declare a one-way dependency on naturalbiomes.
-- But naturalbiomes prepares all the callbacks for bonemeal to call.

local bonemeal_callbacks = {}

function naturalbiomes.register_on_bonemeal_loaded(callback)
    table.insert(bonemeal_callbacks, callback)
end

function naturalbiomes.on_bonemeal_loaded()
    for _, callback in ipairs(bonemeal_callbacks) do
        callback()
    end
end
