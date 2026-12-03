import serial, time

PORT = "COM10"      # change to your BL616 UART port
BAUD = 115200      # must match the IP's Baudrate Value

ser = serial.Serial(PORT, BAUD, bytesize=8, parity="N", stopbits=1, timeout=0.5)
time.sleep(0.2)
ser.reset_input_buffer()

def send(frame: bytes):
    print("sending:", frame)
    ser.write(frame)
    ser.flush()
    time.sleep(0.3)
    resp = ser.read(ser.in_waiting or 1)
    if resp:
        print("  got back:", resp)

send(b"W 00 00000015\r")       # CR
send(b"W 00 0000002A\n")       # LF
send(b"W 01 00000015\r\n")     # CR+LF, different address

ser.close()