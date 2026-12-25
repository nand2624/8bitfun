import serial
import time
import sys

# ==============================================================
# --- CONFIGURATION PARAMETERS ---
# NOTE: You MUST change these values to match your setup.
# ==============================================================

# 1. Serial Port Settings
SERIAL_PORT = '/dev/ttyACM0'  # Example: 'COM3' for Windows, '/dev/ttyUSB0' for Linux/Mac
BAUD_RATE = 9600      # Standard baud rate for your device

# 2. Sending Parameters
START_N = 1           # Start number for the sequence
STOP_N = 10          # Stop number for the sequence (inclusive)
DIRECTION = "CC"      # Starting direction: Must be "CC" or "CW"
DELAY = 1          # Delay in seconds between sends

# Alternate Mode: if True, the direction flips (CC <-> CW) after every
# full sequence pass. Only has a visible effect when the sequence repeats
# (LOOP_MAX != 1), since with a single pass there's nothing to alternate into.
ALTERNATE_DIRECTION = True

# 3. Loop Mode Selection (Choose ONE mode below and comment out the others)
# LOOP_MAX meaning:
#   1   -> run the start..stop sequence exactly once
#   N   -> run the start..stop sequence N times in a row
#  -1   -> run the start..stop sequence forever (Ctrl+C to stop)

# --- MODE 1: Run Only Once ---
# LOOP_MAX = 1
# LOOP_MODE_DESCRIPTION = "Running sequence exactly once."

# --- MODE 2: Infinite Loop ---
LOOP_MAX = -1
LOOP_MODE_DESCRIPTION = "Running indefinitely (Press Ctrl+C to stop)."

# --- MODE 3: User Defined Count ---
# LOOP_MAX = 55         # Number of times to repeat the sequence
# LOOP_MODE_DESCRIPTION = "Running sequence exactly 55 times."


# ==============================================================
# --- MAIN FUNCTIONALITY ---
# ==============================================================

def setup_serial_connection(port, baud):
    """Initializes and returns the serial connection object."""
    try:
        ser = serial.Serial(port, baud, timeout=1)
        print(f"✅ Connected successfully to {port} at {baud} bps.")
        time.sleep(2)  # Give the connection time to initialize
        return ser
    except serial.SerialException as e:
        print(f"❌ ERROR: Could not open serial port {port}.")
        print(f"   Details: {e}")
        print("   Please check if the port is correct and not already in use.")
        sys.exit(1)


def run_sequence(ser, start_n, stop_n, direction, delay, loop_max, mode_desc, alternate=False):
    """
    Executes the main loop, sending the start..stop sequence over serial,
    repeating it loop_max times (or forever if loop_max == -1).

    If alternate is True, the direction flips between "CC" and "CW" after
    every full pass (e.g. pass 1 = CC, pass 2 = CW, pass 3 = CC, ...).
    """

    pass_count = 0  # how many full start..stop passes we've completed
    current_direction = direction

    print("\n" + "=" * 50)
    print(f"STARTING SEQUENCE: {mode_desc}")
    print(f"Range: {start_n} to {stop_n} | Direction: {direction} | Delay: {delay}s")
    if alternate:
        print("Alternate Mode: ON (direction flips after every full pass)")
    print("=" * 50 + "\n")

    try:
        while True:
            # One full pass through the start..stop range
            for n in range(start_n, stop_n + 1):
                message = f"{n},{current_direction}"

                # Serial communication typically requires bytes and often a newline character
                data_to_send = (message + '\n').encode('utf-8')

                ser.write(data_to_send)
                print(f"[SENT] Step {n}: {message}")

                time.sleep(delay)

            pass_count += 1

            # Loop termination condition (checked after each full pass)
            if loop_max != -1 and pass_count >= loop_max:
                break
            # if loop_max == -1, loop forever until Ctrl+C

            # Flip direction for the next pass, if alternate mode is enabled
            if alternate:
                current_direction = "CW" if current_direction == "CC" else "CC"
                print(f"\n🔄 Alternating direction -> {current_direction}\n")

    except KeyboardInterrupt:
        print("\n\n🛑 Signal received (Ctrl+C). Stopping sequence manually.")

    finally:
        ser.close()
        print("\n✅ Serial connection closed.")


if __name__ == "__main__":
    serial_connection = setup_serial_connection(SERIAL_PORT, BAUD_RATE)

    run_sequence(
        ser=serial_connection,
        start_n=START_N,
        stop_n=STOP_N,
        direction=DIRECTION,
        delay=DELAY,
        loop_max=LOOP_MAX,
        mode_desc=LOOP_MODE_DESCRIPTION,
        alternate=ALTERNATE_DIRECTION
    )
