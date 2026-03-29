import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:my_app/main.dart' as app; // Garante que o nome 'my_app' coincide com o teu pubspec.yaml
import 'package:flutter/material.dart';

void main() {
  // Inicializa o driver de testes de integração
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  group('Acceptance Test - Identificação', () {
    testWidgets('Verificar se o nome do aluno é exibido corretamente', (tester) async {
      // 1. Arrancar a aplicação
      app.main();
      
      // 2. Aguardar que a UI renderize completamente
      await tester.pumpAndSettle();

      // 3. Verificação (A parte do "Everyone is hoping for")
      // Procuramos pelo texto exato que definiste no teu widget
      final Finder nameText = find.text('Hi! my name is António Sousa.');

      // 4. Assert: O teste passa se encontrar exatamente 1 widget com este texto
      expect(nameText, findsOneWidget);
      
      // Opcional: Verificar se o estilo (cor) está correto
      final textWidget = tester.widget<Text>(nameText);
      expect(textWidget.style?.color, Colors.deepPurple);
    });
  });
}