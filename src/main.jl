function fail(message)
    println(stderr, "lab0: $message")
    exit(65)
end

if isempty(ARGS)
    fail("expected one source-file path")
end

path = ARGS[1]

try
    print(read(path, String))
catch error
    fail("cannot read '$path': $(sprint(showerror, error))")
end
