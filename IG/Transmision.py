import serial
import sys
import time
import os

# =========================
# Configuración serie
# =========================
SERIAL_PORT = "COM3"      # Ajusta según tu sistema
BAUDRATE = 9600

# =========================
# Funciones
# =========================

def calcular_checksum(registro_sin_checksum):
    suma = 0
    for i in range(0, len(registro_sin_checksum), 2):
        suma += int(registro_sin_checksum[i:i+2], 16)
    suma &= 0xFF
    return ((~suma + 1) & 0xFF)


def validar_registro(linea, num_linea):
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

    if tipo not in (0x00, 0x01, 0x02):
        raise ValueError(f"Línea {num_linea}: Tipo de registro inválido")

    checksum_calculado = calcular_checksum(contenido[:-2])

    if checksum_calculado != checksum_archivo:
        raise ValueError(
            f"Línea {num_linea}: Checksum incorrecto "
            f"(calc={checksum_calculado:02X}, arch={checksum_archivo:02X})"
        )

    return tipo, datos, direccion



def validar_archivo_completo(lineas):
    datos_validos = []
    eof_encontrado = False

    for num, linea in enumerate(lineas, start=1):
        linea = linea.strip()
        if not linea:
            continue

        tipo, datos, direccion = validar_registro(linea, num)  # <-- ahora también devolvemos dirección

        if tipo == 0x00:
            # Guardamos dirección + datos
            datos_validos.append(direccion + datos)

        elif tipo == 0x01:
            eof_encontrado = True
            break

    if not eof_encontrado:
        raise ValueError("No se encontró el registro EOF (:00000001FF)")

    return datos_validos



def enviar_datos_serie(lista_datos_hex, ser):
    for bloque in lista_datos_hex:
        #ser.write(b'00110000')  # prefijo opcional
        print()
        for i in range(0, len(bloque), 2):
            byte = int(bloque[i:i+2], 16)
            ser.write(byte.to_bytes(1, byteorder='big'))
            print(f"Enviado: {byte:02X} -> {byte:08b}")
            time.sleep(0.01)



# =========================
# Programa principal
# =========================

def main():
    nombre_archivo = input("Nombre del archivo: ").strip()

    if not os.path.isfile(nombre_archivo):
        print("Error: El archivo no existe")
        psys.exit(1)

    if not nombre_archivo.lower().endswith(".hex"):
        print("Advertencia: El archivo no tiene extensión .hex")

    try:
        with open(nombre_archivo, "r") as f:
            lineas = f.readlines()
    except Exception as e:
        print(f"Error al abrir el archivo: {e}")
        sys.exit(1)

    print("Validando archivo Intel HEX...\n")

    try:
        datos_hex = validar_archivo_completo(lineas)
    except ValueError as e:
        print(f"ERROR DE FORMATO: {e}")
        print("Transmisión cancelada.")
        sys.exit(1)

    print("Archivo válido según formato Intel HEX\n")

    try:
        ser = serial.Serial(SERIAL_PORT, BAUDRATE, timeout=1)
    except serial.SerialException:
        print("Error: No se pudo abrir el puerto serie")
        sys.exit(1)

    print("Puerto serie abierto. Iniciando transmisión...\n")

    enviar_datos_serie(datos_hex, ser)

    ser.close()
    print("\nTransmisión finalizada correctamente")


if __name__ == "__main__":
    main()