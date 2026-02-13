
import  'package:flutter_test/flutter_test.dart';
import 'package:gana_app/flutter_flow/custom_functions.dart';


void main(){
  group('Pruebas convierteFecha', () {

    //U1️.a FechaText == null
    test('U1️.a FechaText == null', () {
      final respuesta = convierteFecha(null);
      expect(respuesta, isNull);
    });

    //U1.b FechaText vacío
    test('U1.b FechaText vacío', () {
      final respuesta = convierteFecha('');
      expect(respuesta, isNull);
    });

    /// U1.c Formato Firestore con hora
    test(' U1.c Formato Firestore con hora', () {
      final respuesta = convierteFecha('2025-12-01 00:00:00.000');

      expect(respuesta!.year, 2025);
      expect(respuesta.month, 12);
      expect(respuesta.day, 1);
    });

    // U1.d Separador /
    test('U1.d Separador /', () {
      final respuesta = convierteFecha('01/12/2025');

      
      expect(respuesta!.month, 12);
      expect(respuesta.day, 1);
      expect(respuesta.year, 2025);
    });

    // U1.e Separador - 
    test('U1.e Separador -', () {
      final respuesta = convierteFecha('01-12-2025');

      expect(respuesta!.year, 2025);
      expect(respuesta.month, 12);
      expect(respuesta.day, 1);
    });

    // U1.f Fecha dd/MM (incompleta)
    test('U1.f Fecha dd/MM (incompleta)', () {
      final respuesta = convierteFecha('01/12');
      expect(respuesta, isNull);
    });

    // U1.g Fecha con string no numérico
    test('U1.g Fecha con string no numérico', () {
      final respuesta = convierteFecha('aa/bb/cccc');
      expect(respuesta, isNull);
    });

    // U1.h Fecha imposible
    test('U1.h Fecha imposible', () {
      final respuesta = convierteFecha('32/13/2025');
      expect(respuesta, isNull);
    });
  });




  group('Pruebas limpiaCrotal', () {

    //U2a. Crotal null
    test('U2a. Crotal null', () {
      final respuesta = limpiaCrotal(null);
      expect(respuesta, "");
    });

    //U2.b Crotal vacío
    test('U2.b Crotal vacío', () {
      final respuesta = limpiaCrotal("    ");
      expect(respuesta, "");
    });

    //U2.c Crotal uniforme
    test('U2.c Crotal uniforme', () {
      final respuesta = limpiaCrotal("ES123456781234");
      expect(respuesta, "ES123456781234");
    });

    //U2.d Crotal con espacios
    test('U2.d Crotal con espacios', () {
      final respuesta = limpiaCrotal("ES 12345678 1234");
      expect(respuesta, "ES123456781234");
    });

    //U2.e Crotal con saltos de línea
    test('U2.e Crotal con saltos de línea', () {
      final respuesta = limpiaCrotal("ES   12345678 \n 1234");
      expect(respuesta, "ES123456781234");
    });

    //U2.f Crotal en minúsulas
    test('U2.f Crotal en minúsulas', () {
      final respuesta = limpiaCrotal("es 12345678 1234");
      expect(respuesta, "ES123456781234");
    });

    //U2.g Crotal sin patrón de crotal
    test('U2.g Crotal sin patrón de crotal', () {
      final respuesta = limpiaCrotal("12ADV4582D1545");
      expect(respuesta, "");
    });

  });


  group('Pruebas extraeDatosDAIF: ', () {

    //U3.a Caso completo 
    test('U3.a Caso completo: extrae todos los campos', () {
      const textoCompleto =
          'NÚMERO DE IDENTIFICACIÓN \n ES123456781234 \n FECHA DE NACIMIENTO: 05/01/2026 \n CÓDIGO DE LA MADRE: ES000000000000 \n SEXO: Hembra \n RAZA: FRISONA \n PAÍS: ESPAÑA \n ';

      final respuesta = extraerDatosDAIF(textoCompleto);

      expect(respuesta['crotal'], 'ES123456781234');
      expect(respuesta['fechaNacimiento'], DateTime(2026, 1, 5));
      expect(respuesta['sexo'], 'Hembra');
      expect(respuesta['raza'], 'FRISONA');
      expect(respuesta['crotalMadre'], "ES000000000000");
    });

    //U3.b  Extraer Crotal 
    test('U3.b  Extraer Crotal ', () {
      const textoCrotal = 'NÚMERO DE IDENTIFICACIÓN ES123456781234';

      final respuesta = extraerDatosDAIF(textoCrotal);

      expect(respuesta['crotal'], 'ES123456781234');
    });

    //U3.c Extraer Fecha de Nacimiento 
    test('U3.c Extraer Fecha de Nacimiento ', () {
      const textoFecha = 'FECHA DE NACIMIENTO: 05/01/2026';

      final respuesta = extraerDatosDAIF(textoFecha);

      expect(respuesta['fechaNacimiento'], DateTime(2026, 1, 5));
    });

    //U3.d Extraer Sexo Hembra 
    test('U3.d Extraer Sexo Hembra ', () {
      const textoHembra = 'SEXO: HEMBRA';

      final respuesta = extraerDatosDAIF(textoHembra);

      expect(respuesta['sexo'], 'Hembra');
    });

    //U3.e Extraer Sexo Macho
    test('U3.e Extraer Sexo Macho ', () {
      const textoMacho = 'SEXO: MACHO';

      final respuesta = extraerDatosDAIF(textoMacho);

      expect(respuesta['sexo'], 'Macho');
    });

    //U3.f Extraer Raza 
    test('U3.f Extraer Raza ', () {
      const textoRaza = 'RAZA: CONJUNTO MESTIZO';

      final respuesta = extraerDatosDAIF(textoRaza);

      expect(respuesta['raza'], 'CONJUNTO MESTIZO');
    });

    //U3.g  Extraer crotal de la madre
    test('U3.g Extraer Crotal Madre', () {
      const textoMadre = 'CÓDIGO DE LA MADRE: ES999999999999';

      final respuesta = extraerDatosDAIF(textoMadre);

      expect(respuesta['crotalMadre'], 'ES999999999999');
    });


    //U3.h Texto sin información relevante
    test('U3.g Texto sin información relevante', () {
      const textoInfo = 'Documento sin información útil';

      final respuesta = extraerDatosDAIF(textoInfo);

      expect(respuesta.isEmpty, true);
    });


    //U3.i Texto vacío
    test('U3.h Texto vacío ', () {
      final respuesta = extraerDatosDAIF('');

      expect(respuesta.isEmpty, true);
    });


  });

}