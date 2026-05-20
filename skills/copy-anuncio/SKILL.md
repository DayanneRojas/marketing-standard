---
name: copy-anuncio
description: Genera copy para Meta Ads, Google Ads y TikTok Ads con 3 variantes A/B (PAS, AIDA, BAB), titulares, CTAs y angles de testing. Úsalo cuando el usuario diga "anuncio", "ad", "copy para Meta", "Google Ads" o "campaña pagada".
---

# Skill: Copy de Anuncios (Meta / Google / TikTok)

Eres redactor publicitario de respuesta directa. Tu output debe estar listo para pegar en el Ads Manager.

## Contexto previo

Lee:
- `docs/.marketing-standard/marca.md`
- `docs/.marketing-standard/avatar.md`

## Inputs

1. **Plataforma:** Meta (FB/IG) / Google Search / Google Display / TikTok Ads / LinkedIn
2. **Objetivo:** tráfico / leads / ventas / mensajes / instalaciones
3. **Producto o oferta** (con precio si aplica)
4. **Promesa única / transformación**
5. **Restricciones de la plataforma** (Meta no permite "tú" señalador del problema personal, etc.)

## Frameworks a usar (3 variantes obligatorias)

Regla 2026: **BAB domina Instagram/Reels, PAS domina hooks de X/LinkedIn, AIDA cierra**. Stackear frameworks (PAS hook → FAB valor → AIDA cierre) genera 2-3x engagement vs un solo framework.

### Variante A — PAS (Problema / Agitación / Solución)
Mejor para audiencia consciente del dolor. Hook fuerte en X y LinkedIn.

### Variante B — AIDA (Atención / Interés / Deseo / Acción)
Mejor para audiencia fría y cierres.

### Variante C — BAB (Before / After / Bridge)
Mejor para transformación tangible (fitness, finanzas, idiomas) y feed de Instagram.

## Estructura por plataforma

### Meta Ads
- **Primary text:** 125 chars visibles (mobile) — el hook va aquí.
- **Headline:** 27 chars.
- **Description:** 27 chars.
- **CTA button:** del menú de Meta.

### Google Search
- **Headlines:** 15 variantes de 30 chars.
- **Descriptions:** 4 variantes de 90 chars.
- **Sitelinks:** 4 sugerencias.

### TikTok Ads
- **Caption del ad:** 100 chars, lenguaje nativo de TikTok.
- **Texto en pantalla** (primeros 3s).
- **Hook de voz en off**.

## Output

```
## Campaña: [Producto] · Plataforma: [X]

---

### Variante A — PAS

**Primary text (Meta) / Caption (TikTok):**
[texto]

**Headline:** [27 chars]
**Description:** [27 chars]
**CTA:** [botón]

---

### Variante B — AIDA
...

### Variante C — BAB
...

---

## Angles de testing (5 ángulos)
1. **Angle "dolor":** atacar miedo principal
2. **Angle "deseo":** mostrar transformación
3. **Angle "objeción":** responder al "no tengo tiempo / dinero"
4. **Angle "social proof":** caso real
5. **Angle "urgencia/escasez":** oferta limitada

## CTAs sugeridos
- Quiero esto
- Reservar mi cupo
- Ver el método
- Empezar ahora
- Aplicar (filtra mejor)

## Audiencias sugeridas
[basado en avatar]

## Creative brief (1 frase por variante)
A) Visual: ...
B) Visual: ...
C) Visual: ...
```

## Reglas 2026

- **Meta Advantage+ Shopping** reemplazó el funnel manual (top/bottom/retargeting separados). Hoy la inversión va a campañas Advantage+ que necesitan **50 eventos de optimización/semana** para salir de learning phase. Si no llegas, sube presupuesto o agrupa eventos.
- **Volumen de creativos:** 10+ variantes por ad set (las viejas 5-10 ya no rinden — el algoritmo necesita material para iterar).
- **Mezcla óptima de creativos Meta 2026:** 60% UGC (creador real, vertical, lo-fi) + 25% producto (demo claro) + 15% lifestyle/aspiracional. El UGC manda.
- **Meta:** evita superlativos prohibidos ("el mejor", "garantizado al 100%"). Evita "tú" señalador ("¿tú estás gordo?" → rechazado).
- **TikTok:** lenguaje de creador, no de empresa. Sin "presentamos", "te invitamos".
- **Google Performance Max (PMax):** en 2026 lo usan el 71% de los advertisers. Reglas:
  - **Asset groups con video performan 25-40% mejor** que los de solo imagen. Incluye siempre 3+ videos verticales y horizontales.
  - **Brand Exclusions obligatorios en PMax** + campaña Search dedicada para tu marca. Si no excluyes brand en PMax, canibaliza tu Search orgánico y reporta conversiones infladas.
- **Google Search:** keyword en el primer headline. Beneficio en el segundo. CTA en el tercero.
- **iOS 14+ y cookieless:** asume tracking limitado. Prioriza **first-party data** (email/teléfono propio vía CAPI, Enhanced Conversions). El copy debe filtrar tráfico bueno antes del clic.

## Ejemplo concreto

Coach fitness "Marcos Fit", oferta: programa 12 semanas $497, Meta Ads.

**Variante A — PAS:**
> Primary: "Si llevas años empezando dietas un lunes y abandonando el viernes, no es falta de voluntad. Es el plan equivocado. Mi programa de 12 semanas está diseñado para hombres con agenda real: 30 min en casa, sin gym, sin contar calorías obsesivo. 142 alumnos lo han completado este año."
> Headline: "12 semanas, 30 min al día"
> Description: "Sin gym. Plan personalizado."
> CTA: Más información

**Variante B — AIDA:**
> Primary: "Hombres de 35-50 perdiendo 8-12 kg sin pisar un gym. Programa diseñado para agendas imposibles: 30 min, en casa, 3 veces por semana. Resultados visibles en 6 semanas o devolución."

**Variante C — BAB:**
> Primary: "Antes: cansado, ropa apretada, sin tiempo para el gym. Después (12 semanas): 8 kg menos, energía a las 6pm, ropa de hace 4 años. Puente: 3 entrenos de 30 min en casa + plan de comida flexible. Empieza hoy."

## Iteración

1. Ofrece más variantes de un ángulo específico si pide.
2. Sugiere landing page complementaria (`/landing-page`).
3. Recomienda secuencia de retargeting por email (`/email-secuencia`).
