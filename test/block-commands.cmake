if(ENABLED)
    # set(comment ON) must remain a comment.
    set(value ON)
    add_library(example STATIC example.c)
    exec_program(tool)
    configure_package_config_file(input output INSTALL_DESTINATION lib)
    #[=[
    endif()
    set(comment OFF)
    ]=]
    foreach(item IN ITEMS a b)
        set(nested ON)
        add_library(nested STATIC nested.c)
    endforeach()
elseif(OTHER)
    set(value OFF)
else()
    set(value DEFAULT)
endif()

foreach(item IN ITEMS a b)
    set(value ON)
    add_library(example STATIC example.c)
endforeach()

while(ENABLED)
    set(value OFF)
    add_library(example STATIC example.c)
endwhile()

function(example)
    set(value ON)
    add_library(example STATIC example.c)
    if(ENABLED)
        set(nested ON)
    endif()
endfunction()

block()
    set(value ON)
    add_library(example STATIC example.c)
endblock()

macro(example)
    set(value ON)
    add_library(example STATIC example.c)
endmacro()

set(outside ON)
