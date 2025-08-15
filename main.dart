import 'dart:io';
import 'dart:io'; //ingresar datos
import 'dart:math';

bool caracteres(String texto) {
  final RegExp regExp = RegExp(r'^[a-zA-ZáéíóúÁÉÍÓÚüÜñÑ\s]+$');
  return regExp.hasMatch(texto);
}

void main() {
  List<Map<String, dynamic>> Productos = [];

  while (true) {
    print("1 Agregar producto");
    print("2 listar los productos");
    print("3 Actualizar los productos");
    print("4 eliminar los productos");
    print("5 Salir");

    int? opcion;
    do {
      print("Escoja la opcion que quiere hacer");
      String? entrada = stdin.readLineSync();
      if (entrada == null || entrada.isEmpty) {
        print("no vacios");
        opcion = null;
      } else {
        opcion = int.tryParse(entrada);
      }
      if (opcion == null) {
        print("no caracteres");
      }
    } while (opcion == null);
    switch (opcion) {
      case 1:
        String? nombre;
        do {
          print("Ingrese el nombre del producto");
          nombre = stdin.readLineSync();
          if (nombre == null || nombre.isEmpty) {
            print("no vacios");
          } else if (!caracteres(nombre)) {
            print("no caracteres");
          }
        } while (nombre == null || nombre.isEmpty);

        double? precio;
        do {
          print("Ingrese el precio");
          String? entrada1 = stdin.readLineSync();
          if (entrada1 == null || entrada1.isEmpty) {
            print("no vacios");
            entrada1 = null;
          } else {
            precio = double.tryParse(entrada1);
          }
          if (entrada1 == null) {
            print("no caractereres");
          }
        } while (precio == null);

        double? cantidad;
        do {
          print("Ingrese la cantidad");
          String? entrada2 = stdin.readLineSync();
          if (entrada2 == null || entrada2.isEmpty) {
            print("no vacios");
            cantidad = null;
          } else {
            cantidad = double.tryParse(entrada2);
            if (cantidad == null) {
              print("no caracteres");
            }
          }
        } while (cantidad == null);

        Productos.add({
          "nombre": nombre,
          "precio": precio,
          "cantidad": cantidad,
        });
        break;

      case 2:
        for (int i = 0; i < Productos.length; ++i) {
          double indice = i + 1;
          var Producto = Productos[i];
          print(
            "$indice ${Producto['nombre']} - ${Producto['precio']} (${Producto['cantidad']})",
          );
        }
        break;
      case 3:
      case 3:
        // Listar productos
        for (int i = 0; i < Productos.length; i++) {
          print(
            "${i + 1}. ${Productos[i]['nombre']} - ${Productos[i]['precio']} (${Productos[i]['cantidad']})",
          );
        }

        // Selección del producto
        print("Número de producto que va a actualizar:");
        int? iActualizar = int.tryParse(stdin.readLineSync() ?? "");
        if (iActualizar == null ||
            iActualizar < 1 ||
            iActualizar > Productos.length) {
          print("Número no válido");
          break;
        }

        var productoActual = Productos[iActualizar - 1];

        print("Ingrese el nuevo nombre ( '${productoActual['nombre']}'):");
        String? nuevoNombre = stdin.readLineSync();
        if (nuevoNombre != null && nuevoNombre.isNotEmpty) {
          if (caracteres(nuevoNombre)) {
            productoActual['nombre'] = nuevoNombre;
          } else {
            print("Nombre inválido, se mantiene el anterior.");
          }
        }

        print("Ingrese el nuevo precio (${productoActual['precio']}):");
        String? entradaPrecio = stdin.readLineSync();
        if (entradaPrecio != null && entradaPrecio.isNotEmpty) {
          double? nuevoPrecio = double.tryParse(entradaPrecio);
          if (nuevoPrecio != null) {
            productoActual['precio'] = nuevoPrecio;
          } else {
            print("Precio inválido, se mantiene el anterior.");
          }
        }

        print("Ingrese la nueva cantidad ( ${productoActual['cantidad']}):");
        String? entradaCantidad = stdin.readLineSync();
        if (entradaCantidad != null && entradaCantidad.isNotEmpty) {
          double? nuevaCantidad = double.tryParse(entradaCantidad);
          if (nuevaCantidad != null) {
            productoActual['cantidad'] = nuevaCantidad;
          } else {
            print("Cantidad inválida, se mantiene la anterior.");
          }
        }

        print("Producto actualizado con éxito.");
        break;

      case 4:
        for (int i = 0; i < Productos.length; i++) {
          print(
            "${i + 1}. ${Productos[i]['nombre']} - ${Productos[i]['precio']} (${Productos[i]['cantidad']})",
          );
        }

        print("Que numero desea eliminar");
        int? productoEliminado = int.parse(stdin.readLineSync()!);

        Productos.removeAt(productoEliminado - 1);
        print("producto eliminado");
        break;
      case 5:
        print("Adiossss psssss");
        return;
    }
  }
}
