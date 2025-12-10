set -e
if [[ -z $1 ]]; then
    echo "Provide the example to build (eg core/core_basic_window)"
    exit -1
fi

EXTRA_MAKE_ARGS=""
if [[ ! -z $2 ]]; then
    $EXTRA_MAKE_ARGS=$2
    echo "Extra make args provided:" $EXTRA_MAKE_ARGS
fi

EXAMPLE=$1

echo "Will build example:" $EXAMPLE
make $EXAMPLE PLATFORM=PLATFORM_DESKTOP RAYLIB_LIBTYPE=SHARED $EXTRA_MAKE_ARGS
