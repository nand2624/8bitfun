import sys
import struct
import datetime
import serial.tools.list_ports
from PyQt5.QtWidgets import (QApplication, QMainWindow, QWidget, QVBoxLayout, 
                             QHBoxLayout, QFormLayout, QLabel, QLineEdit, QComboBox, 
                             QSpinBox, QPushButton, QTextEdit, QMessageBox, 
                             QGroupBox, QTabWidget)
from PyQt5.QtCore import Qt, QThread, pyqtSignal
import serial

# ---------------------------------------------------------
# SERIAL SENDER THREAD (Non-blocking background worker)
# ---------------------------------------------------------
class SerialSenderWorker(QThread):
    data_sent = pyqtSignal(str, bytes)  # Emits success msg + raw bytes for TX log
    error_occurred = pyqtSignal(str)

    def __init__(self, port, baudrate, packet_bytes):
        super().__init__()
        self.port = port
        self.baudrate = baudrate
        self.packet = packet_bytes

    def run(self):
        try:
            with serial.Serial(self.port, self.baudrate, timeout=1) as ser:
                ser.write(self.packet)
                ser.flush()
                self.data_sent.emit(f"✅ Packet sent to {self.port}", self.packet)
        except serial.SerialException as e:
            self.error_occurred.emit(f"Serial Error: {e}")
        except Exception as e:
            self.error_occurred.emit(f"Unexpected Error: {e}")

# ---------------------------------------------------------
# SERIAL READER THREAD (Background listener)
# ---------------------------------------------------------
class SerialReaderThread(QThread):
    data_ready = pyqtSignal(bytes)
    
    def __init__(self, port, baudrate):
        super().__init__()
        self.port = port
        self.baudrate = baudrate
        self.ser_obj = None
        self._running = False

    def run(self):
        self._running = True
        try:
            self.ser_obj = serial.Serial(self.port, self.baudrate, timeout=0)
        except Exception:
            return 

        while self._running:
            if self.ser_obj and self.ser_obj.is_open and self.ser_obj.in_waiting > 0:
                data = self.ser_obj.read(self.ser_obj.in_waiting)
                if data:
                    self.data_ready.emit(data)
            QThread.msleep(1)
        
        if self.ser_obj and self.ser_obj.is_open:
            self.ser_obj.close()

    def stop(self):
        self._running = False
        self.wait(500)

# ---------------------------------------------------------
# MAIN GUI WINDOW
# ---------------------------------------------------------
class StepperControllerGUI(QMainWindow):
    def __init__(self):
        super().__init__()
        self.setWindowTitle("Stepper Control & Serial Monitor")
        self.resize(600, 500)
        
        self.sender_worker = None
        self.reader_thread = None
        
        # Pre-initialize UI components
        self.label_length = QLabel("-")
        self.line_edit_checksum = QLineEdit()
        self.line_edit_checksum.setReadOnly(True)
        self.text_log_in = QTextEdit()
        self.text_log_out = QTextEdit()
        
        self._setup_ui()
        self._load_serial_ports()
        
        # Connect all signals properly
        self.btn_refresh.clicked.connect(self._load_serial_ports)
        self.combo_direction.currentIndexChanged.connect(self._update_packet_fields)
        self.spin_steps.valueChanged.connect(self._update_packet_fields)
        self.spin_velocity.valueChanged.connect(self._update_packet_fields)
        
        self._update_packet_fields() # Initial UI populate

    def _setup_ui(self):
        central = QWidget()
        self.setCentralWidget(central)
        main_vbox = QVBoxLayout(central)
        main_vbox.setSpacing(10)
        
        # 1. Serial Configuration Group
        grp_serial = QGroupBox("Serial Configuration")
        serial_layout = QFormLayout(grp_serial)
        
        port_hbox = QHBoxLayout()
        self.combo_port = QComboBox()
        self.combo_baud = QComboBox()
        self.combo_baud.addItems(["9600", "19200", "38400", "57600", "115200", "230400"])
        self.btn_refresh = QPushButton("🔄 Refresh")
        self.btn_refresh.setFixedWidth(90)
        
        port_hbox.addWidget(self.combo_port, 1)
        port_hbox.addWidget(self.btn_refresh)
        
        serial_layout.addRow("Port:", port_hbox)
        serial_layout.addRow("Baud Rate:", self.combo_baud)
        main_vbox.addWidget(grp_serial)
        
        # 2. Packet Parameters Group
        grp_packet = QGroupBox("Packet Parameters")
        packet_layout = QFormLayout(grp_packet)
        
        self.combo_direction = QComboBox()
        self.combo_direction.addItems(["0", "1"])
        self.spin_steps = QSpinBox()
        self.spin_steps.setRange(0, 65535)
        self.spin_steps.lineEdit().setMaxLength(5)
        self.spin_velocity = QSpinBox()
        self.spin_velocity.setRange(0, 65535)
        self.spin_velocity.lineEdit().setMaxLength(5)
        
        packet_layout.addRow("Direction (0/1):", self.combo_direction)
        packet_layout.addRow("Steps (uint16_t):", self.spin_steps)
        packet_layout.addRow("Velocity (uint16_t):", self.spin_velocity)
        packet_layout.addRow("Calculated Length:", self.label_length)
        packet_layout.addRow("Checksum (Hex):", self.line_edit_checksum)
        
        main_vbox.addWidget(grp_packet)
        
        # 3. Send Button
        self.btn_send = QPushButton("📤 Send Packet")
        self.btn_send.setFixedSize(200, 40)
        self.btn_send.clicked.connect(self._send_packet)
        main_vbox.addWidget(self.btn_send, alignment=Qt.AlignHCenter)
        
        # 4. Serial Monitor Group (FIXED: Listener controls added back)
        grp_monitor = QGroupBox("Serial Monitor")
        monitor_vbox = QVBoxLayout(grp_monitor)
        
        # <-- Listener Controls Restored Here -->
        listener_hbox = QHBoxLayout()
        self.btn_start_listen = QPushButton("▶ Start Listen")
        self.btn_stop_listen = QPushButton("⏹ Stop Listen")
        self.btn_stop_listen.setEnabled(False)
        
        self.btn_start_listen.clicked.connect(self._start_listener)
        self.btn_stop_listen.clicked.connect(self._stop_listener)
        
        listener_hbox.addWidget(self.btn_start_listen)
        listener_hbox.addWidget(self.btn_stop_listen)
        monitor_vbox.addLayout(listener_hbox, 0) # Add before tabs
        
        # Tabs for In/Out messages
        tab_widget = QTabWidget()
        
        tab_in = QWidget()
        in_layout = QVBoxLayout(tab_in)
        self.text_log_in.setReadOnly(True)
        self.text_log_in.setFontFamily("Courier New")
        btn_clear_in = QPushButton("🗑 Clear In")
        btn_clear_in.clicked.connect(lambda: self.text_log_in.clear())
        in_layout.addWidget(btn_clear_in)
        in_layout.addWidget(self.text_log_in, 1)
        
        tab_out = QWidget()
        out_layout = QVBoxLayout(tab_out)
        self.text_log_out.setReadOnly(True)
        self.text_log_out.setFontFamily("Courier New")
        btn_clear_out = QPushButton("🗑 Clear Out")
        btn_clear_out.clicked.connect(lambda: self.text_log_out.clear())
        out_layout.addWidget(btn_clear_out)
        out_layout.addWidget(self.text_log_out, 1)
        
        tab_widget.addTab(tab_in, "📥 Incoming")
        tab_widget.addTab(tab_out, "📤 Outgoing")
        monitor_vbox.addWidget(tab_widget, 1) # Tabs get remaining space
        
        main_vbox.addWidget(grp_monitor)
        
        # 5. Status Bar
        self.label_status = QLabel("Ready")
        self.label_status.setStyleSheet("color: gray; padding: 5px; border-top: 1px solid #ccc; font-size: 12px;")
        main_vbox.addWidget(self.label_status)

    def _load_serial_ports(self):
        ports = serial.tools.list_ports.comports()
        self.combo_port.clear()
        if not ports:
            self.combo_port.addItem("⚠ No ports found")
        else:
            for p in ports:
                desc = p.description if p.description else "Unknown"
                self.combo_port.addItem(f"{p.device} - {desc}")

    def _calculate_checksum(self, data_bytes):
        xor_sum = 0
        for b in data_bytes:
            xor_sum ^= b
        return xor_sum & 0xFF

    def _update_packet_fields(self):
        direction = int(self.combo_direction.currentText())
        steps = self.spin_steps.value()
        velocity = self.spin_velocity.value()
        
        payload = struct.pack('<BHH', direction, steps, velocity)
        pkt_length = len(payload) + 2
        
        chk_bytes = [direction, (steps >> 8) & 0xFF, steps & 0xFF,
                     (velocity >> 8) & 0xFF, velocity & 0xFF]
        checksum = self._calculate_checksum(chk_bytes)
        
        self.label_length.setText(str(pkt_length))
        self.line_edit_checksum.setText(f"0x{checksum:02X}")

    def _send_packet(self):
        if not self.combo_port.currentText() or "⚠ No ports found" in self.combo_port.currentText():
            QMessageBox.warning(self, "Warning", "Please select a valid serial port.")
            return
            
        port_name = self.combo_port.currentText().split(" - ")[0]
        baud_rate = int(self.combo_baud.currentText())
        direction = int(self.combo_direction.currentText())
        steps = self.spin_steps.value()
        velocity = self.spin_velocity.value()
        
        payload = struct.pack('<BHH', direction, steps, velocity)
        pkt_length = len(payload) + 2
        chk_text = self.line_edit_checksum.text().replace("0x", "").strip()
        
        if not chk_text:
            QMessageBox.critical(self, "Error", "Checksum calculation failed.")
            return
            
        checksum_val = int(chk_text, 16)
        packet = struct.pack('<BBHHB', pkt_length, direction, steps, velocity, checksum_val)
        
        self.btn_send.setEnabled(False)
        self.label_status.setText("📤 Sending...")
        
        if self.sender_worker and self.sender_worker.isRunning():
            self.sender_worker.terminate()
            
        self.sender_worker = SerialSenderWorker(port_name, baud_rate, packet)
        self.sender_worker.data_sent.connect(self._on_data_sent)
        self.sender_worker.error_occurred.connect(self._on_error)
        self.sender_worker.start()

    def _start_listener(self):
        if not self.combo_port.currentText():
            QMessageBox.warning(self, "Warning", "Select a port first.")
            return
        port_name = self.combo_port.currentText().split(" - ")[0]
        baud_rate = int(self.combo_baud.currentText())
        
        self.reader_thread = SerialReaderThread(port_name, baud_rate)
        self.reader_thread.data_ready.connect(self._on_incoming_data)
        self.reader_thread.start()
        
        self.btn_start_listen.setEnabled(False)
        self.btn_stop_listen.setEnabled(True)
        self.label_status.setText("👂 Listening for data...")

    def _stop_listener(self):
        if self.reader_thread:
            self.reader_thread.stop()
        self.btn_start_listen.setEnabled(True)
        self.btn_stop_listen.setEnabled(False)
        self.label_status.setText("✅ Listener stopped.")

    def _on_incoming_data(self, data: bytes):
        if not data: return
        hex_str = " ".join(f"{b:02X}" for b in data)
        ts = datetime.datetime.now().strftime("%H:%M:%S.%f")[:-3]
        self.text_log_in.append(f"[{ts}] RX > {hex_str}")
        self._auto_scroll(self.text_log_in)

    def _on_data_sent(self, msg, pkt_bytes):
        hex_str = " ".join(f"{b:02X}" for b in pkt_bytes)
        ts = datetime.datetime.now().strftime("%H:%M:%S.%f")[:-3]
        self.text_log_out.append(f"[{ts}] TX > {hex_str}")
        self._auto_scroll(self.text_log_out)
        self.label_status.setText(msg)
        self.btn_send.setEnabled(True)
        
    def _on_error(self, msg):
        self.label_status.setText(f"❌ {msg}")
        self.btn_send.setEnabled(True)
        QMessageBox.critical(self, "Serial Error", f"Failed to send packet:\n{msg}")

    def _auto_scroll(self, text_edit):
        bar = text_edit.verticalScrollBar()
        bar.setValue(bar.maximum())

    def closeEvent(self, event):
        if self.sender_worker and self.sender_worker.isRunning():
            self.sender_worker.terminate()
        if self.reader_thread and self.reader_thread.isRunning():
            self.reader_thread.stop()
        event.accept()

if __name__ == "__main__":
    from PyQt5.QtCore import QLoggingCategory
    QLoggingCategory.setFilterRules("qt.qpa.wayland.warning=false")
    
    app = QApplication(sys.argv)
    window = StepperControllerGUI()
    window.show()
    sys.exit(app.exec_())
