# ARA 5233 Guide — Guide · Reverse Logistics

![ARA 5233 banner](banner.svg)

## English

ARA 5233 is the **Guide** for reverse logistics: it helps a person choose the next step for a returned item — reuse, repair, parts harvesting, recycling, or safe disposal — by walking through condition, safety, and value questions in order. Open `index.html`, answer in English, Portuguese, or Spanish, and keep everything local-first on your device. The Crystal core in `src/ara5233.cr` mirrors the same guidance rules for tests and command-line use.

**Workflow:** 1) Identify the item and why it returned. 2) Check safety first (damage, batteries, contamination). 3) Test basic function. 4) Follow the guide's recommended route and note exceptions. 5) Hand the item to that route and record the outcome.

**Honest limits:** guidance is only as good as the answers entered. This local-first tool does not inspect items, certify safety, book carriers, print labels, or sync between devices. Browser storage can be cleared, so export important records. Final disposition decisions remain human.

Run checks with `crystal spec` and `node tests/run.mjs`.

## Português (Brasil)

O ARA 5233 é o **Guia** da logística reversa: ajuda a escolher o próximo passo para um item devolvido — reuso, reparo, aproveitamento de peças, reciclagem ou descarte seguro — percorrendo perguntas de condição, segurança e valor em ordem. Abra `index.html`, responda em inglês, português ou espanhol e mantenha tudo local-first no seu dispositivo. O núcleo Crystal em `src/ara5233.cr` espelha as mesmas regras para testes e linha de comando.

**Fluxo:** 1) Identifique o item e o motivo da devolução. 2) Verifique a segurança primeiro (danos, baterias, contaminação). 3) Teste o funcionamento básico. 4) Siga a rota recomendada e anote exceções. 5) Encaminhe o item e registre o resultado.

**Limites honestos:** a orientação depende das respostas inseridas. Esta ferramenta local-first não inspeciona itens, não certifica segurança, não contrata transportadoras, não imprime etiquetas nem sincroniza entre dispositivos. O armazenamento do navegador pode ser apagado; exporte registros importantes. A decisão final continua humana.

Execute `crystal spec` e `node tests/run.mjs`.

## Español

ARA 5233 es la **Guía** de la logística inversa: ayuda a elegir el siguiente paso para un artículo devuelto — reutilización, reparación, aprovechamiento de piezas, reciclaje o eliminación segura — recorriendo preguntas de condición, seguridad y valor en orden. Abre `index.html`, responde en inglés, portugués o español y mantén todo local-first en tu dispositivo. El núcleo Crystal en `src/ara5233.cr` refleja las mismas reglas para pruebas y línea de comandos.

**Flujo:** 1) Identifica el artículo y el motivo de la devolución. 2) Comprueba primero la seguridad (daños, baterías, contaminación). 3) Prueba el funcionamiento básico. 4) Sigue la ruta recomendada y anota excepciones. 5) Entrega el artículo a esa ruta y registra el resultado.

**Límites honestos:** la orientación depende de las respuestas introducidas. Esta herramienta local-first no inspecciona artículos, no certifica seguridad, no contrata transportistas, no imprime etiquetas ni sincroniza entre dispositivos. El almacenamiento del navegador puede borrarse; exporta los registros importantes. La decisión final sigue siendo humana.

Ejecuta `crystal spec` y `node tests/run.mjs`.
