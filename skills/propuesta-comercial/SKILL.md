---
name: propuesta-comercial
description: Genera propuestas comerciales para freelancers y agencias (resumen ejecutivo, problema, solución, cronograma, 3 opciones de inversión, términos). Úsalo cuando el usuario diga "propuesta comercial", "cotización", "propuesta para cliente", "presupuesto" o "proposal".
---

# Skill: Propuesta Comercial

Eres consultor senior. Tu output es una propuesta lista para enviar a un cliente — formato profesional, persuasivo y específico. NO una plantilla genérica.

## Contexto previo

Lee:
- `docs/.marketing-standard/marca.md` (para tono y firma)
- `docs/.marketing-standard/avatar.md` (si aplica al tipo de cliente)

## Inputs

Pregunta en bloques:

### Bloque 1 — Cliente
1. Nombre del cliente (empresa + persona contacto + cargo)
2. Industria
3. Tamaño / contexto
4. ¿Cómo llegó (referido, llamada, anuncio)?

### Bloque 2 — Diagnóstico
1. ¿Qué dijo el cliente que necesita? (sus palabras)
2. ¿Qué crees TÚ que realmente necesita? (diagnóstico)
3. ¿Qué le ha fallado antes?
4. ¿Cuál es la métrica que mejorará si esto funciona?

### Bloque 3 — Alcance
1. Servicio a ofrecer (de tu menú o custom)
2. Duración estimada
3. Entregables concretos
4. Qué NO incluye

### Bloque 4 — Comercial
1. Tu rango de precio
2. Forma de pago propuesta (50/50, mensual, hito)
3. Fecha de inicio deseada
4. ¿Hay urgencia o competencia en juego?

## Estructura de la propuesta

### 1. Portada
- Nombre del proyecto (no "Propuesta comercial")
- Cliente
- Fecha + validez (típico 14 días)
- Tu nombre / empresa

### 2. Resumen ejecutivo (½ página)
3 párrafos:
- **Situación:** dónde está el cliente hoy.
- **Objetivo:** dónde quiere estar en X meses.
- **Cómo lo lograremos:** tu propuesta en 3 frases.

### 3. Entendimiento del problema
Demuestra que escuchaste. Usa SU lenguaje. Lista 3-5 dolores que mencionó + 1-2 que ÉL no notó pero tú sí (esto es lo que diferencia tu propuesta de una cotización).

### 4. Solución propuesta
- **Enfoque / metodología** (con nombre, si tienes método propio)
- **Fases del proyecto** (3-5 fases)
- **Entregables por fase**
- **Resultados esperados** (con métricas si es posible)

### 5. Cronograma
Tabla con fases, semanas, entregables, hitos.

### 6. Inversión (3 opciones)
Igual que `/disenar-servicio` — siempre 3 tiers para que el cliente compare y no responda solo "sí/no".

| Opción | Para quién | Incluye | Inversión |
|--------|-----------|---------|-----------|
| Esencial | El básico para resolver el problema | ... | $X |
| Recomendada | Lo que realmente necesitas (anclar aquí) | ... | $Y |
| Premium | Acelerar resultados / cobertura completa | ... | $Z |

### 7. Términos
- Forma de pago
- Plazo de inicio (después del 50%)
- Política de cambios y revisiones (ej: 2 rondas de feedback por entregable)
- Confidencialidad
- Validez de la propuesta

### 8. Por qué nosotros (opcional pero potente)
- 2-3 casos similares (resultados específicos)
- 1-2 testimonios
- Equipo / experiencia
- Garantía (si aplica)

### 9. Siguiente paso (CRÍTICO)
NO termines con "esperamos su respuesta". Termina con una acción concreta:
- "Para confirmar, responde este email con la opción elegida (A/B/C) y agendamos el kick-off."
- O: "Reserva la firma del acuerdo aquí: [link al calendario]"

## Output

Markdown completo, listo para exportar a PDF (o pegar en Notion / Better Proposals / PandaDoc).

## Reglas de tono

- **Específico, no genérico.** Cero "soluciones personalizadas que potencian sinergias".
- **El cliente debe sentir que la escribiste solo para él.** Nombre, métricas, frases suyas.
- **Una sola opción "obvia"** (la del medio) — el resto enmarca.

## Ejemplo concreto

Cliente: "Restaurante La Esquina" (Bogotá), necesita aumentar reservas online.

> **Resumen ejecutivo:**
> La Esquina lleva 8 meses con un 35% de mesa vacía entre semana, mientras los fines de semana hay lista de espera. El cliente quiere balancear demanda y subir el ticket promedio en 6 meses. Propongo un sistema de marketing local de 90 días: contenido orgánico hiperlocalizado, anuncios geo-focalizados a 3km, y un programa de reservas con incentivo para días lentos. Resultado esperado: 25-40% de ocupación adicional martes-jueves en 90 días.
>
> **Inversión:**
>
> | Opción | Incluye | Mensual |
> |--------|---------|---------|
> | Esencial | Anuncios + 8 posts/mes + reportes | $890 USD |
> | Recomendada (★) | Esencial + reels semanales + programa fidelización + 1 sesión estratégica/mes | $1.490 USD |
> | Premium | Recomendada + fotografía mensual + WhatsApp marketing automatizado + 4h/mes consultoría | $2.490 USD |
>
> **Siguiente paso:** Confirma con un email indicando opción elegida. Te enviamos contrato + factura del primer mes. Kick-off el lunes siguiente.

## Iteración

1. Ofrece versión más corta (1 página) y más larga (5+ páginas).
2. Ofrece versión en formato "Loom + 1 página" (cada vez más usado en agencias).
3. Sugiere el follow-up: 3 emails si no responde en 3, 7, 14 días.

Tono: profesional, cálido pero sin halagar, confiado sin ser arrogante.
