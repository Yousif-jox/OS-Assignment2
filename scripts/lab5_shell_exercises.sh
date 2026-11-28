#!/usr/bin/env bash
# Lab 5 - Exercises 2, 3 and 4: start a process in the background,
# find it with ps, stop it with kill, then pause and resume it.

set -u

echo "=== Exercise 2: start a process in the background ==="
sleep 300 &
BGPID=$!
echo "started: sleep 300 &   (PID $BGPID)"

echo
echo "=== Exercise 2: list background jobs ==="
jobs -l 2>/dev/null || jobs

echo
echo "=== Exercise 3: find the PID with ps aux | grep sleep ==="
ps aux | grep -w sleep | grep -v grep

echo
echo "=== Exercise 4: pause the process with kill -STOP ==="
kill -STOP "$BGPID"
sleep 1
ps aux | grep -w sleep | grep -v grep

echo
echo "=== Exercise 4: resume the process with kill -CONT ==="
kill -CONT "$BGPID"
sleep 1
ps aux | grep -w sleep | grep -v grep

echo
echo "=== Exercise 3: stop the process with kill (SIGTERM) ==="
kill "$BGPID"
wait "$BGPID" 2>/dev/null
if ps -p "$BGPID" > /dev/null 2>&1; then
    echo "process $BGPID is still running"
else
    echo "process $BGPID is no longer running (verified with ps)"
fi