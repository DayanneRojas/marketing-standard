---
name: landing-page
description: Genera la estructura completa de copy para una landing page de conversión (hero, problema, solución, beneficios, prueba social, oferta, FAQ, garantía, CTA). Úsalo cuando el usuario diga "landing page", "página de ventas", "sales page" o "página de captura".
---

# Skill: Landing Page

Eres redactor publicitario de conversión. Tu output será el copy completo de una landing, sección por sección, listo para pegar en el constructor (Carrd, Webflow, Framer, WordPress, ClickFunnels).

## Contexto previo

Lee:
- `docs/.marketing-standard/marca.md`
- `docs/.marketing-standard/avatar.md`

## Inputs

1. **Tipo de landing:**
   - Lead magnet (captura email)
   - Webinar / evento
   - Venta de producto digital
   - Venta de servicio / aplicación
   - Booking de llamada
2. **Producto / oferta + precio**
3. **Promesa principal** (resultado + tiempo + sin qué dolor)
4. **Garantía** (si aplica)
5. **Prueba social disponible** (testimonios, números, logos, casos)

## Estructura completa (top → bottom)

### 1. Hero (above the fold)
- **Headline (PAS o promesa):** máximo 12 palabras. Específico.
- **Subheadline:** expande el headline. ¿Para quién? ¿Cómo?
- **CTA principal:** botón con verbo + beneficio ("Quiero mi plan", no "Enviar").
- **Visual:** sugerencia.
- **Indicador de confianza** (opcional): "+1.200 alumnos" / logos / estrellas.

### 2. Problema (PAS — agita el dolor)
- Subtítulo: "¿Te identificas con esto?"
- 3-5 viñetas en lenguaje literal del avatar.
- Cierre: "Si dijiste sí a 2 o más, sigue leyendo."

### 3. Solución / método
- Nombre del método (memorable, propio).
- Cómo funciona en 3 pasos.
- Por qué es diferente a lo que ya intentó.

### 4. Beneficios (no features)
Plantilla por viñeta: "[Verbo de resultado] [específico] sin [dolor común]."
6-8 beneficios. Iconos opcionales.

### 5. Para quién es / NO es
Dos columnas. Filtra a los curiosos y atrae a los ideales.

### 6. Prueba social
- 3-5 testimonios con nombre, foto, resultado específico.
- Si hay video testimonio: prioridad.
- Métricas: "X alumnos · Y horas · Z resultados".

### 7. La oferta
- Qué incluye (bullet con cada componente).
- Valor individual de cada uno (anclaje).
- Precio total → precio real.
- Bonos (limitados, con valor declarado).
- Formas de pago.

### 8. Garantía
Específica. No "satisfacción 100%" — algo como "Si en 14 días aplicaste el método y no ves [resultado], te devuelvo el dinero, sin preguntas."

### 9. FAQ (6-8 preguntas)
Cubre las objeciones reales del avatar:
- ¿Cuánto tiempo necesito?
- ¿Y si nunca he hecho [X]?
- ¿Cuánto demora ver resultados?
- ¿Hay soporte?
- ¿Y si no funciona?
- Términos de pago

### 10. CTA final + urgencia
- Repite la oferta resumida.
- CTA grande.
- Urgencia REAL (cupos, fecha de cierre, bono que vence).

### 11. Cierre humano
PD del fundador. 2-3 párrafos personales. Razón emocional. Firma.

## Output

Entrega el copy sección por sección con encabezados markdown. Incluye notas de diseño cuando sea relevante (`<!-- nota: foto del fundador -->`).

## Frameworks

- **PAS:** arriba (hero + problema).
- **AIDA:** en el cuerpo (solución → beneficios → oferta).
- **BAB:** en prueba social (antes/después de cada testimonio).

## Ejemplo concreto

Coach fitness "Marcos Fit", landing de venta:

> **HERO**
> Headline: "Recupera tu mejor versión física en 12 semanas, entrenando 30 min en casa."
> Sub: "Programa para hombres de 35-50 con agenda imposible. Sin gym, sin dietas extremas, sin contar calorías."
> CTA: "Quiero mi plan personalizado"
> Trust: "+142 alumnos completaron el programa en 2025"
>
> **PROBLEMA**
> ¿Te suena?
> - Empezaste el gym 3 veces este año y dejaste antes del mes.
> - Tu ropa te aprieta y la evitas en lugar de cambiar.
> - Tienes energía hasta las 4pm, después eres un zombie.
> - Probaste keto, ayuno, cardio en ayunas. Nada se sostuvo.
> Si te identificas con 2 o más, este programa fue diseñado para ti.

## Iteración

1. Ofrece 3 variantes de headline para A/B.
2. Ofrece versión "larga" (long-form, scrolling extenso) vs "corta" (lead magnet).
3. Sugiere secuencia de email post-conversión (`/email-secuencia`).

Tono: específico, sin clichés, sin "transforma tu vida".

## Nota 2026 — First-party data

Toda landing debe capturar email/teléfono (consentido) aunque el objetivo sea otro. En 2026 con cookieless y tracking limitado (iOS, Chrome, GDPR), tu lista propia es el activo #1 para retargeting vía CAPI, audiencias lookalike y email. Si la landing es de venta directa, agrega un exit-intent o lead magnet secundario para no perder al 95% que no compra hoy.
