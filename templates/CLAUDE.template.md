## Marketing-Standard

Este proyecto usa **Marketing-Standard Kit** (CRAFT + Ruflo + Hive Mind): un equipo de marketing dentro de Claude Code con skills, agentes y memoria persistente.

### Flujo CRAFT

Toda pieza de marketing pasa por 5 fases:

1. **Context** — Levantar contexto: avatar, marca, objetivo de la pieza
2. **Research** — Investigar: competencia, tendencias, insights del cliente
3. **Angle** — Definir el ángulo creativo: mensaje, hook, narrativa
4. **Forge** — Crear las piezas finales (copy, guion, diseño)
5. **Track** — Medir resultados y registrar aprendizajes

### Comandos rápidos

- `/marketing-standard:init` — Inicializa el proyecto, te guía a llenar marca y avatar
- `/marketing-standard:status` — Estado del proyecto, gates y próximo paso sugerido
- Skills: `/marca-base`, `/avatar-cliente`, `/post-instagram`, `/guion-reel`, `/guion-youtube`, `/copy-anuncio`, `/email-secuencia`, `/landing-page`, `/calendario-contenido`, `/auditoria-marca`, `/analisis-competencia`, `/disenar-servicio`, `/propuesta-comercial`

### Agentes

18 agentes especializados, organizados en 4 grupos:

- **Roles (5):** estratega-marca, redactor-publicitario, creador-contenido, gestor-comunidad, especialista-anuncios
- **CRAFT (5):** context, research, angle, forge, track
- **Hive Mind (3):** coordinador-consenso, arbitro-decisiones, sintetizador-conocimiento
- **Core (5):** planificador, investigador, redactor, brief-diseno, analista

Queen del swarm: `planificador`. Workers por defecto: estratega-marca, redactor-publicitario, creador-contenido, especialista-anuncios, redactor, investigador, analista.

### Memoria / Contexto

Estos archivos son la **fuente de verdad** que TODAS las skills y agentes leen antes de crear cualquier pieza:

- `docs/.marketing-standard/marca.md` — Nombre, propuesta, valores, tono, do's y don'ts
- `docs/.marketing-standard/avatar.md` — Cliente ideal: demografía, dolores, deseos, objeciones
- `docs/.marketing-standard/patterns.md` — Aprendizajes acumulados (lo que funciona y lo que no)
- `docs/.marketing-standard/calendario.md` — Plan de contenido del mes

Si modificas la marca o el avatar, todas las piezas siguientes se alinean automáticamente.

### Quality Gates

Configurados en `.claude/marketing-standard.json`. Gates: `warn` (avisa) o `block` (bloquea). Si no existe marca o avatar, el sistema te avisa antes de generar piezas.
