#!/bin/bash

# Mouse Square Pattern Script
# Moves mouse in a square pattern every 30 seconds
# Press Ctrl+C to stop

# Configuration
SQUARE_SIZE=100    # Size of the square (pixels)
STEPS=20           # Number of steps per side (more = smoother)
MOVE_SPEED=0.05    # Delay between each step (seconds)
WAIT_TIME=30       # Wait time between squares (seconds)

echo "Starting mouse square pattern script..."
echo "Square size: ${SQUARE_SIZE}px"
echo "Movement steps: ${STEPS} per side"
echo "Step delay: ${MOVE_SPEED}s"
echo "Interval: ${WAIT_TIME} seconds"
echo "Press Ctrl+C to stop"
echo ""

# Function to move mouse in square pattern
move_square() {
    # Get current mouse position
    eval $(xdotool getmouselocation --shell)
    start_x=$X
    start_y=$Y
    
    echo "$(date '+%H:%M:%S') - Moving mouse in square pattern from ($start_x, $start_y)"
    
    # Calculate step size for smooth movement
    step_size=$((SQUARE_SIZE / STEPS))
    
    # Move right (smooth)
    for ((i=1; i<=STEPS; i++)); do
        xdotool mousemove_relative $step_size 0
        sleep $MOVE_SPEED
    done
    
    # Move down (smooth)
    for ((i=1; i<=STEPS; i++)); do
        xdotool mousemove_relative 0 $step_size
        sleep $MOVE_SPEED
    done
    
    # Move left (smooth)
    for ((i=1; i<=STEPS; i++)); do
        xdotool mousemove_relative -- -$step_size 0
        sleep $MOVE_SPEED
    done
    
    # Move up (smooth - back to start)
    for ((i=1; i<=STEPS; i++)); do
        xdotool mousemove_relative -- 0 -$step_size
        sleep $MOVE_SPEED
    done
    
    echo "Square completed. Next movement in ${WAIT_TIME} seconds..."
}

# Function to handle Ctrl+C gracefully
cleanup() {
    echo ""
    echo "Script stopped by user."
    exit 0
}

# Set up signal handler for Ctrl+C
trap cleanup SIGINT

# Main loop
while true; do
    move_square
    sleep $WAIT_TIME
done