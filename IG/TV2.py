import tkinter as tk
from tkinter import ttk, filedialog, scrolledtext
import serial
import serial.tools.list_ports
import threading
import time
import os

class SerialFPGAApp:
    def __init__(self, root):
        self.root = root
        self.root.title("Comunicación Serial con FPGA - Intel HEX")
        self.root.geometry("750x650")
        
        self.serial_port = None
        self.receiving = False
        self.sending = False
        
        # Buffer para acumular bytes hasta tener 3 (24 bits)
        self.byte_buffer = []
        
        self.setup_ui()
        self.refresh_ports()
        
    def setup_ui(self):
        # Frame para configuración serial
        config_frame = ttk.LabelFrame(self.root, text="Configuración Serial", padding=10)
        config_frame.pack(fill="x", padx=10, pady=5)
        
        # Combo box para puerto serial
        ttk.Label(config_frame, text="Puerto Serial:").grid(row=0, column=0, sticky="w")
        self.port_combo = ttk.Combobox(config_frame, width=15)
        self.port_combo.grid(row=0, column=1, padx=5)
        
        ttk.Button(config_frame, text="Refrescar", command=self.refresh_ports).grid(row=0, column=2, padx=5)
        ttk.Button(config_frame, text="Conectar", command=self.connect_serial).grid(row=0, column=3, padx=5)
        ttk.Button(config_frame, text="Desconectar", command=self.disconnect_serial).grid(row=0, column=4, padx=5)
        
        # Configuración de baud rate
        ttk.Label(config_frame, text="Baud Rate:").grid(row=1, column=0, sticky="w", pady=5)
        self.baud_combo = ttk.Combobox(config_frame, values=[1200,9600, 19200, 38400, 115200], width=15)
        self.baud_combo.set(1200)
        self.baud_combo.grid(row=1, column=1, pady=5)
        
        # Delay entre bytes
        ttk.Label(config_frame, text="Delay (ms):").grid(row=1, column=2, sticky="w", pady=5)
        self.delay_var = tk.StringVar(value="10")
        ttk.Entry(config_frame, textvariable=self.delay_var, width=8).grid(row=1, column=3, pady=5)
        
        # Checkbox para mostrar bytes enviados
        self.show_sent_var = tk.BooleanVar(value=True)
        ttk.Checkbutton(config_frame, text="Mostrar bytes enviados", variable=self.show_sent_var).grid(row=1, column=4, padx=5)
        
        # Checkbox para mostrar bytes recibidos en binario
        self.show_binary_var = tk.BooleanVar(value=True)
        ttk.Checkbutton(config_frame, text="Mostrar recibidos en binario", variable=self.show_binary_var).grid(row=1, column=5, padx=5)
        
        # Estado de conexión
        self.status_label = ttk.Label(config_frame, text="Desconectado", foreground="red")
        self.status_label.grid(row=1, column=6, padx=5)
        
        # Frame para selección de archivo
        file_frame = ttk.LabelFrame(self.root, text="Archivo Intel HEX", padding=10)
        file_frame.pack(fill="x", padx=10, pady=5)
        
        ttk.Label(file_frame, text="Archivo HEX:").grid(row=0, column=0, sticky="w")
        self.file_path = tk.StringVar()
        ttk.Entry(file_frame, textvariable=self.file_path, width=60).grid(row=0, column=1, padx=5)
        ttk.Button(file_frame, text="Buscar", command=self.select_file).grid(row=0, column=2)
        
        # Botón para enviar
        self.send_btn = ttk.Button(file_frame, text="Validar y Enviar Archivo", command=self.send_file, state="disabled")
        self.send_btn.grid(row=1, column=0, columnspan=3, pady=10)
        
        # Botón para cancelar
        self.cancel_btn = ttk.Button(file_frame, text="Cancelar Envío", command=self.cancel_send, state="disabled")
        self.cancel_btn.grid(row=1, column=3, columnspan=1, pady=10)
        
        # Barra de progreso
        self.progress = ttk.Progressbar(file_frame, length=500, mode='determinate')
        self.progress.grid(row=2, column=0, columnspan=4, pady=5)
        
        # Label para mostrar información del envío
        self.info_label = ttk.Label(file_frame, text="", foreground="blue")
        self.info_label.grid(row=3, column=0, columnspan=4, pady=5)
        
        # Frame para recepción
        receive_frame = ttk.LabelFrame(self.root, text="Consola de Comunicación", padding=10)
        receive_frame.pack(fill="both", expand=True, padx=10, pady=5)
        
        self.receive_text = scrolledtext.ScrolledText(receive_frame, height=20, width=85, font=("Courier", 9))
        self.receive_text.pack(fill="both", expand=True)
        
        # Botones de control de recepción
        btn_frame = ttk.Frame(receive_frame)
        btn_frame.pack(fill="x", pady=5)
        
        ttk.Button(btn_frame, text="Limpiar Consola", command=self.clear_receive).pack(side="left", padx=5)
        ttk.Button(btn_frame, text="Guardar Log", command=self.save_received).pack(side="left", padx=5)
        
    def refresh_ports(self):
        ports = serial.tools.list_ports.comports()
        port_list = [port.device for port in ports]
        self.port_combo['values'] = port_list
        if port_list:
            self.port_combo.set(port_list[0])
    
    def disconnect_serial(self):
        if self.serial_port and self.serial_port.is_open:
            self.serial_port.close()
        self.status_label.config(text="Desconectado", foreground="red")
        self.send_btn.config(state="disabled")
        self.receiving = False
    
    def connect_serial(self):
        try:
            if self.serial_port and self.serial_port.is_open:
                self.serial_port.close()
                
            port = self.port_combo.get()
            baud = int(self.baud_combo.get())
            
            self.serial_port = serial.Serial(port, baud, timeout=1)
            self.status_label.config(text=f"Conectado a {port} @ {baud} baudios", foreground="green")
            self.send_btn.config(state="normal")
            
            # Iniciar hilo de recepción
            self.receiving = True
            self.receive_thread = threading.Thread(target=self.receive_data, daemon=True)
            self.receive_thread.start()
            
            self.log_message(f"Puerto serie {port} abierto correctamente\n")
            
        except Exception as e:
            self.status_label.config(text=f"Error: {str(e)}", foreground="red")
            self.log_message(f"ERROR: {str(e)}\n")
    
    def calcular_checksum(self, registro_sin_checksum):
        """Calcula el checksum de un registro Intel HEX"""
        suma = 0
        for i in range(0, len(registro_sin_checksum), 2):
            suma += int(registro_sin_checksum[i:i+2], 16)
        suma &= 0xFF
        return ((~suma + 1) & 0xFF)
    
    def validar_registro(self, linea, num_linea):
        """Valida un registro Intel HEX individual"""
        if not linea.startswith(":"):
            raise ValueError(f"Línea {num_linea}: No inicia con ':'")
        
        contenido = linea[1:]
        
        if len(contenido) < 10:
            raise ValueError(f"Línea {num_linea}: Longitud mínima inválida")
        
        try:
            ll = int(contenido[0:2], 16)
            direccion = contenido[2:6]
            tipo = int(contenido[6:8], 16)
            datos = contenido[8:-2]
            checksum_archivo = int(contenido[-2:], 16)
        except ValueError:
            raise ValueError(f"Línea {num_linea}: Campos no hexadecimales")
        
        if len(datos) != ll * 2:
            raise ValueError(f"Línea {num_linea}: LL no coincide con datos")
        
        if tipo not in (0x00, 0x01):
            raise ValueError(f"Línea {num_linea}: Tipo de registro inválido (solo soporta 00 y 01)")
        
        checksum_calculado = self.calcular_checksum(contenido[:-2])
        
        if checksum_calculado != checksum_archivo:
            raise ValueError(
                f"Línea {num_linea}: Checksum incorrecto "
                f"(calc={checksum_calculado:02X}, arch={checksum_archivo:02X})"
            )
        
        return tipo, datos, direccion
    
    def validar_archivo_completo(self, lineas):
        """Valida todo el archivo Intel HEX y extrae los datos en orden"""
        datos_validos = []
        eof_encontrado = False
        total_bytes = 0
        
        for num, linea in enumerate(lineas, start=1):
            linea = linea.strip()
            if not linea:
                continue
            
            tipo, datos, direccion = self.validar_registro(linea, num)
            
            if tipo == 0x00:
                # IMPORTANTE: Concatenar dirección + datos (como en el código original)
                # dirección son 4 caracteres hex = 2 bytes
                datos_validos.append(direccion + datos)
                total_bytes += (len(direccion) + len(datos)) // 2  # 2 bytes de dirección + N bytes de datos
            elif tipo == 0x01:
                eof_encontrado = True
                break
        
        if not eof_encontrado:
            raise ValueError("No se encontró el registro EOF (:00000001FF)")
        
        return datos_validos, total_bytes
    
    def select_file(self):
        filename = filedialog.askopenfilename(
            title="Seleccionar archivo Intel HEX",
            filetypes=[("Archivos HEX", "*.hex"), ("Todos los archivos", "*.*")]
        )
        if filename:
            self.file_path.set(filename)
    
    def enviar_datos_serie(self, lista_datos_hex):
        """Envía los datos por serie, byte por byte (incluyendo la dirección)"""
        #delay_segundos = float(self.delay_var.get()) / 1000.0
        bytes_enviados = 0
        
        for bloque in lista_datos_hex:
            # bloque incluye dirección (4 chars) + datos (N chars)
            # Ejemplo: "000024080005"
            for i in range(0, len(bloque), 2):
                if not self.sending:
                    return False
                
                byte_val = int(bloque[i:i+2], 16)
                self.serial_port.write(byte_val.to_bytes(1, byteorder='big'))
                bytes_enviados += 1
                
                # Mostrar en la interfaz como en el código original
                if self.show_sent_var.get():
                    bin_str = format(byte_val, '08b')
                    self.log_message(f"Enviado: {byte_val:02X} -> {bin_str}")
                
                # Actualizar progreso
                self.progress['value'] = bytes_enviados
                self.root.update_idletasks()
                
                # Delay entre bytes (CRÍTICO para la FPGA)
                time.sleep(.050)
        
        return True
    
    def log_message(self, message):
        """Agrega un mensaje a la consola"""
        self.receive_text.insert(tk.END, message + "\n")
        self.receive_text.see(tk.END)
        self.root.update_idletasks()
    
    def send_file(self):
        if not self.serial_port or not self.serial_port.is_open:
            self.log_message("ERROR: Puerto serie no conectado")
            return
        
        filename = self.file_path.get()
        if not filename:
            self.log_message("ERROR: No se seleccionó ningún archivo")
            return
        
        if not os.path.isfile(filename):
            self.log_message(f"ERROR: El archivo {filename} no existe")
            return
        
        if not filename.lower().endswith(".hex"):
            self.log_message("ADVERTENCIA: El archivo no tiene extensión .hex")
        
        try:
            with open(filename, "r") as f:
                lineas = f.readlines()
        except Exception as e:
            self.log_message(f"ERROR al abrir el archivo: {e}")
            return
        
        self.log_message("\n" + "="*60)
        self.log_message("Validando archivo Intel HEX...")
        self.log_message("="*60)
        
        try:
            datos_hex, total_bytes = self.validar_archivo_completo(lineas)
        except ValueError as e:
            self.log_message(f"ERROR DE FORMATO: {e}")
            self.log_message("Transmisión cancelada.")
            return
        
        self.log_message(f"\nArchivo válido según formato Intel HEX")
        self.log_message(f"Total de bytes a enviar: {total_bytes}")
        self.log_message(f"Puerto serie: {self.port_combo.get()}")
        self.log_message(f"Baudrate: {self.baud_combo.get()}")
        self.log_message(f"Delay entre bytes: {self.delay_var.get()} ms")
        self.log_message("\nIniciando transmisión...\n")
        
        # Configurar barra de progreso
        self.progress['maximum'] = total_bytes
        self.progress['value'] = 0
        
        # Deshabilitar botones durante el envío
        self.send_btn.config(state="disabled")
        self.cancel_btn.config(state="normal")
        self.sending = True
        
        # Iniciar envío en un hilo separado
        send_thread = threading.Thread(target=self.do_send, args=(datos_hex,))
        send_thread.start()
    
    def cancel_send(self):
        """Cancela el envío en curso"""
        self.sending = False
        self.log_message("\n*** Cancelando envío... ***")
    
    def do_send(self, datos_hex):
        """Ejecuta el envío en un hilo separado"""
        try:
            exito = self.enviar_datos_serie(datos_hex)
            
            if exito:
                self.root.after(0, lambda: self.log_message("\n" + "="*60))
                self.root.after(0, lambda: self.log_message("Transmisión finalizada correctamente"))
                self.root.after(0, lambda: self.log_message("="*60 + "\n"))
                self.root.after(0, lambda: self.info_label.config(text="Envío completado", foreground="green"))
            else:
                self.root.after(0, lambda: self.log_message("\n*** Transmisión cancelada por el usuario ***"))
                self.root.after(0, lambda: self.info_label.config(text="Envío cancelado", foreground="orange"))
        except Exception as e:
            self.root.after(0, lambda: self.log_message(f"\nERROR durante la transmisión: {e}"))
            self.root.after(0, lambda: self.info_label.config(text=f"Error: {e}", foreground="red"))
        finally:
            self.sending = False
            self.root.after(0, lambda: self.send_btn.config(state="normal"))
            self.root.after(0, lambda: self.cancel_btn.config(state="disabled"))
            self.root.after(0, lambda: self.progress.config(value=0))
    
    def receive_data(self):
        """Hilo para recibir datos del puerto serie"""
        while self.receiving:
            try:
                if self.serial_port and self.serial_port.in_waiting > 0:
                    data = self.serial_port.read(self.serial_port.in_waiting)
                    # Mostrar en la interfaz (hilo principal)
                    self.root.after(0, self.display_received, data)
            except Exception as e:
                pass
            time.sleep(0.01)
    
    def invertir_bits(self, byte):
        """Invierte el orden de los bits de un byte"""
        resultado = 0
        for i in range(8):
            if (byte >> i) & 1:
                resultado |= (1 << (7 - i))
        return resultado

    def display_received(self, data):
        """Muestra los datos recibidos agrupados en paquetes de 24 bits (3 bytes)"""
        for byte in data:
            self.byte_buffer.append(byte)
            
            # Cuando tenemos 3 bytes (24 bits), procesamos el paquete
            if len(self.byte_buffer) == 3:
                # Obtener los 3 bytes
                byte0 = self.byte_buffer[0]  # Primer byte recibido
                byte1 = self.byte_buffer[1]  # Segundo byte
                byte2 = self.byte_buffer[2]  # Tercer byte
                
                # Versión normal (sin invertir bits)
                valor_normal = (byte0 << 16) | (byte1 << 8) | byte2
                bin_normal = format(valor_normal, '024b')
                hex_normal = format(valor_normal, '06X')
                
                # Versión con bits invertidos por byte
                byte0_inv = self.invertir_bits(byte0)
                byte1_inv = self.invertir_bits(byte1)
                byte2_inv = self.invertir_bits(byte2)
                valor_invertido = (byte0_inv << 16) | (byte1_inv << 8) | byte2_inv
                bin_invertido = format(valor_invertido, '024b')
                hex_invertido = format(valor_invertido, '06X')
                
                # Mostrar el paquete completo

                self.receive_text.insert(tk.END, f"[REC]: {bin_normal} -> 0x{hex_normal}\n")
                
                # Limpiar buffer
                self.byte_buffer = []
        
        self.receive_text.see(tk.END)
    
    def clear_receive(self):
        self.receive_text.delete(1.0, tk.END)
        self.byte_buffer = []  # También limpiar el buffer
    
    def save_received(self):
        filename = filedialog.asksaveasfilename(defaultextension=".txt")
        if filename:
            with open(filename, 'w', encoding='utf-8') as f:
                f.write(self.receive_text.get(1.0, tk.END))
    
    def on_closing(self):
        self.sending = False
        self.receiving = False
        if self.serial_port and self.serial_port.is_open:
            self.serial_port.close()
        self.root.destroy()

if __name__ == "__main__":
    root = tk.Tk()
    app = SerialFPGAApp(root)
    root.protocol("WM_DELETE_WINDOW", app.on_closing)
    root.mainloop()