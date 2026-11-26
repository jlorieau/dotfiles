# NMRPipe environment (https://www.ibbr.umd.edu/nmrpipe/), loaded only if
# NMRPipe is installed in one of these folders
for nmrpipe_loc in /opt/NMRPipe "${HOME}/NMRPipe"; do
    [[ -d ${nmrpipe_loc} ]] || continue
    if [[ "${OSTYPE}" = darwin* ]]; then
        nmrbintype=mac11_64
    else
        nmrbintype=linux9
    fi
    export NMR_IO_TIMEOUT=0
    export NMR_IO_SELECT=0
    export NMR_CHECKARGS=ALL
    export NMR_FSCHECK=NO
    export NMRBASE=$nmrpipe_loc
    export NMRBINTYPE=${nmrbintype}
    export NMRTXT=${nmrpipe_loc}/nmrtxt
    export NMRBIN=${nmrpipe_loc}/nmrbin.${nmrbintype}
    export TCLPATH=${nmrpipe_loc}/com
    export TALOS_DIR=${nmrpipe_loc}/talos
    export TALOSP_DIR=${nmrpipe_loc}/talosplus
    export TALOSN_DIR=${nmrpipe_loc}/talosn
    export SPARTAP_DIR=${nmrpipe_loc}/spartaplus
    export PROMEGA_DIR=${nmrpipe_loc}/promega
    export NMR_TCLTK8=TRUE
    export TCL_LIBRARY=${nmrpipe_loc}/nmrtcl/tcl8.4
    export TK_LIBRARY=${nmrpipe_loc}/nmrtcl/tk8.4
    export BLT_LIBRARY=${nmrpipe_loc}/nmrtcl/blt2.4
    export NMRPIPE_TCL_LIB=${nmrpipe_loc}/nmrtcl/tcl8.4
    export NMRPIPE_TK_LIB=${nmrpipe_loc}/nmrtcl/tk8.4
    export NMRPIPE_BLT_LIB=${nmrpipe_loc}/nmrtcl/blt2.4
    export LD_LIBRARY_PATH=/opt/X11/lib/flat_namespace:${nmrpipe_loc}/nmrbin.${nmrbintype}/lib:${LD_LIBRARY_PATH}
    path+=(${nmrpipe_loc}/nmrbin.${nmrbintype} ${nmrpipe_loc}/com ${nmrpipe_loc}/nmrtxt ${nmrpipe_loc}/nmrtcl ${nmrpipe_loc}/dynamo/tcl ${nmrpipe_loc}/dynamic/com)
    break
done
unset nmrpipe_loc nmrbintype
