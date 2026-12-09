
export type Terminal = setmetatable<{
    size: vector
},{
    __index: {
        draw: (self: Terminal, callback: () -> ()) -> ()
    }
}>


return nil