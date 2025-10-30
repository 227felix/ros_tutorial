#!/bin/sh

if [ -n "$DESTDIR" ] ; then
    case $DESTDIR in
        /*) # ok
            ;;
        *)
            /bin/echo "DESTDIR argument must be absolute... "
            /bin/echo "otherwise python's distutils will bork things."
            exit 1
    esac
fi

echo_and_run() { echo "+ $@" ; "$@" ; }

echo_and_run cd "/homeL/2grenzin/ros/src/upstream/robotiq/robotiq_3f_gripper_control"

# ensure that Python install destination exists
echo_and_run mkdir -p "$DESTDIR/homeL/2grenzin/ros/install/lib/python3/dist-packages"

# Note that PYTHONPATH is pulled from the environment to support installing
# into one location when some dependencies were installed in another
# location, #123.
echo_and_run /usr/bin/env \
    PYTHONPATH="/homeL/2grenzin/ros/install/lib/python3/dist-packages:/homeL/2grenzin/ros/build/lib/python3/dist-packages:$PYTHONPATH" \
    CATKIN_BINARY_DIR="/homeL/2grenzin/ros/build" \
    "/usr/bin/python3" \
    "/homeL/2grenzin/ros/src/upstream/robotiq/robotiq_3f_gripper_control/setup.py" \
     \
    build --build-base "/homeL/2grenzin/ros/build/upstream/robotiq/robotiq_3f_gripper_control" \
    install \
    --root="${DESTDIR-/}" \
    --install-layout=deb --prefix="/homeL/2grenzin/ros/install" --install-scripts="/homeL/2grenzin/ros/install/bin"
