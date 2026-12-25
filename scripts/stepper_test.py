#!/usr/bin/env python3
"""
Stress-test script for CH552 stepper motor controller over USB CDC.

Sends commands in the form "<delay>,<dir>\n" where delay ranges from 10 to 100
and dir alternates between CW and CC. Useful for reproducing intermittent
freezes by hammering the device with rapid commands and watching for gaps
in the response/ack timing or for the device simply going silent.

Usage:
    python3 stepper_test.py [port] [--delay-min N] [--delay-max N] [--interval S] [--read]

Examples:
    python3 stepper_test.py /dev/ttyACM0
    python3 stepper_test.py /dev/ttyACM0 --interval 0.5
    python3 stepper_test.py /dev/ttyACM0 --delay-min 10 --delay-max 50 --read
"""

import sys
import time
import argparse

try:
    import serial
except ImportError:
    print("This script requires pyserial. Install it with:")
    print("    pip install pyserial --break-system-packages")
    sys.exit(1)


def main():
    parser = argparse.ArgumentParser(description="Stress-test CH552 stepper over USB CDC")
    parser.add_argument("port", nargs="?", default="/dev/ttyACM0",
                         help="Serial port (default: /dev/ttyACM0)")
    parser.add_argument("--baud", type=int, default=115200,
                         help="Baud rate (ignored by device, kept for completeness)")
    parser.add_argument("--delay-min", type=int, default=10,
                         help="Minimum delay value to send (default: 10)")
    parser.add_argument("--delay-max", type=int, default=100,
                         help="Maximum delay value to send (default: 100)")
    parser.add_argument("--step", type=int, default=1,
                         help="Step size between delay values (default: 1)")
    parser.add_argument("--interval", type=float, default=0.3,
                         help="Seconds to wait between commands (default: 0.3)")
    parser.add_argument("--read", action="store_true",
                         help="Also read and print any response from the device")
    parser.add_argument("--read-timeout", type=float, default=0.2,
                         help="Timeout in seconds when reading a response (default: 0.2)")
    parser.add_argument("--loop", action="store_true",
                         help="Keep looping the delay range forever instead of running once")
    parser.add_argument("--watchdog", type=float, default=2.0,
                         help="If no response/ack seen within this many seconds after --read, "
                              "flag the command as STUCK (default: 2.0, only used with --read)")

    args = parser.parse_args()

    try:
        ser = serial.Serial(args.port, args.baud, timeout=args.read_timeout)
    except serial.SerialException as e:
        print(f"Failed to open {args.port}: {e}")
        sys.exit(1)

    print(f"Opened {args.port}")
    print(f"Sending delay={args.delay_min}..{args.delay_max} step={args.step} "
          f"interval={args.interval}s read={args.read}")
    print("Press Ctrl+C to stop.\n")

    direction_cycle = ["CW", "CC"]
    dir_index = 0
    cmd_count = 0
    stuck_count = 0

    # give the OS a moment after opening the port (DTR/RTS toggling, driver settle)
    time.sleep(0.3)
    ser.reset_input_buffer()

    try:
        while True:
            delays = range(args.delay_min, args.delay_max + 1, args.step)
            for d in delays:
                direction = direction_cycle[dir_index % 2]
                dir_index += 1

                cmd = f"{d},{direction}\n"
                t_send = time.time()
                ser.write(cmd.encode("ascii"))
                cmd_count += 1

                status = ""
                if args.read:
                    response = ser.read(64)
                    elapsed = time.time() - t_send
                    if response:
                        status = f"  -> got {len(response)} bytes in {elapsed*1000:.1f}ms: {response!r}"
                    else:
                        status = f"  -> NO RESPONSE within {args.read_timeout*1000:.0f}ms"
                        if elapsed >= args.watchdog:
                            status += "   *** STUCK? ***"
                            stuck_count += 1

                print(f"[{cmd_count:5d}] sent {cmd.strip():<10}{status}")

                time.sleep(args.interval)

            if not args.loop:
                break

    except KeyboardInterrupt:
        print("\nStopped by user.")

    print(f"\nTotal commands sent: {cmd_count}")
    if args.read:
        print(f"Flagged as stuck (no response within watchdog): {stuck_count}")

    ser.close()


if __name__ == "__main__":
    main()
