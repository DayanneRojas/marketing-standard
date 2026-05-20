# Marketing-Standard Kit

> Tu equipo de marketing dentro de Claude Code. Skills + agentes + memoria persistente.

## ¿Qué es?

Marketing-Standard es un kit para **emprendedores, freelancers y agencias** que convierte Claude Code en un equipo de marketing completo: estratega de marca, redactor publicitario, creador de contenido, gestor de comunidad y especialista en anuncios, trabajando con tu contexto, tu marca y tu avatar.

En vez de pedirle a una IA genérica "escríbeme un post", aquí abres `/post-instagram` y el sistema ya sabe quién es tu marca, a quién le hablas, qué tono usas, y qué hooks te han funcionado antes.

## Instalación rápida

### Mac / Linux

```bash
curl -fsSL https://raw.githubusercontent.com/DayanneRojas/marketing-standard/main/install.sh | bash
```

O en un directorio específico:

```bash
curl -fsSL https://raw.githubusercontent.com/DayanneRojas/marketing-standard/main/install.sh | bash -s -- --target /ruta/a/tu/proyecto
```

### Windows

**Opción A — PowerShell (recomendado):**

```powershell
irm https://raw.githubusercontent.com/DayanneRojas/marketing-standard/main/install.ps1 | iex
```

En un directorio específico (descarga primero el script para poder pasar argumentos):

```powershell
iwr https://raw.githubusercontent.com/DayanneRojas/marketing-standard/main/install.ps1 -OutFile install.ps1
.\install.ps1 -Target C:\ruta\a\tu\proyecto
```

**Opción B — Git Bash:**

1. Instala [Git for Windows](https://git-scm.com/download/win) (incluye Git Bash y `bash.exe`).
2. Abre Git Bash y ejecuta el mismo `curl | bash` que en Mac/Linux.

> En ambas opciones necesitas **Node.js 20+** y **Git for Windows** instalados. El instalador PowerShell usa internamente `bash.exe` (que viene con Git for Windows) para correr el setup, así que el requisito es el mismo.

## Prerrequisitos

- Node.js 20+
- Claude Code CLI
- Git (en Windows: Git for Windows, que incluye Git Bash)

## Qué incluye

- **13 skills de marketing** listas para usar
- **18 agentes** especializados (estratega, redactor, creador, comunidad, anuncios, etc.)
- **Metodología CRAFT** (Context → Research → Angle → Forge → Track)
- **Memoria persistente** con Ruflo (aprende de tus campañas pasadas)
- **Hooks de calidad** que verifican que tu marca y avatar existan antes de crear

## Skills incluidas

- `avatar-cliente` — Define tu cliente ideal paso a paso
- `marca-base` — Documenta nombre, valores, tono, do's y don'ts
- `post-instagram` — Genera posts (carrusel o estático) con hook + cuerpo + CTA
- `guion-reel` — Guion para Reels/TikTok con gancho en los primeros 3 segundos
- `guion-youtube` — Guion largo con intro, desarrollo, retención y cierre
- `copy-anuncio` — Copy para anuncios pagos (Meta, Google, TikTok Ads)
- `email-secuencia` — Secuencias de email (bienvenida, lanzamiento, nurturing)
- `landing-page` — Estructura y copy de landing page de conversión
- `calendario-contenido` — Plan mensual de contenido por pilares
- `auditoria-marca` — Diagnóstico de comunicación actual y oportunidades
- `analisis-competencia` — Mapeo de competidores y posicionamiento
- `disenar-servicio` — Estructurar oferta, paquetes y precios
- `propuesta-comercial` — Propuesta comercial lista para enviar

## Flujo CRAFT

Cada pieza de marketing pasa (explícita o implícitamente) por 5 fases:

1. **Context** — Levantar contexto: avatar, marca, objetivo de la pieza
2. **Research** — Investigar: competencia, tendencias, insights del cliente
3. **Angle** — Definir el ángulo creativo: mensaje, hook, narrativa
4. **Forge** — Crear las piezas finales (copy, guion, diseño)
5. **Track** — Medir resultados y registrar aprendizajes para próximas piezas

## Primer uso (5 minutos)

1. Instala el kit en tu proyecto (ver "Instalación rápida")
2. Abre Claude Code en esa carpeta
3. Ejecuta `/marketing-standard:init`
4. Llena `docs/.marketing-standard/marca.md` (o pídele a la skill `marca-base` que te guíe)
5. Llena `docs/.marketing-standard/avatar.md` (o usa `avatar-cliente`)
6. Empieza a crear: `/post-instagram`, `/guion-reel`, `/copy-anuncio`...

## Comandos rápidos

- `/marketing-standard:init` — Setup inicial del proyecto
- `/marketing-standard:status` — Ver estado del proyecto y siguiente paso
- `/marca-base`, `/avatar-cliente`, `/post-instagram`, `/guion-reel`, `/copy-anuncio`, `/email-secuencia`, `/landing-page`, `/calendario-contenido`, `/auditoria-marca`, `/analisis-competencia`, `/disenar-servicio`, `/propuesta-comercial`, `/guion-youtube`

## Upgrade

Mac / Linux:

```bash
curl -fsSL https://raw.githubusercontent.com/DayanneRojas/marketing-standard/main/install.sh | bash -s -- --upgrade
```

Windows (PowerShell):

```powershell
iwr https://raw.githubusercontent.com/DayanneRojas/marketing-standard/main/install.ps1 -OutFile install.ps1
.\install.ps1 -Upgrade
```

Preserva tus archivos modificados (marca, avatar, calendario) y actualiza solo lo gestionado por el kit.

## Estructura del proyecto

```
.mcp.json                              # Ruflo MCP server
.claude/
  settings.json                        # Hooks de calidad
  marketing-standard.json              # Config de gates
  agents/{roles,craft,hive,core}/      # 18 agentes
  skills/                              # 13 skills de marketing
  helpers/                             # Hook handlers
  commands/marketing-standard/         # /init, /status
docs/.marketing-standard/
  marca.md                             # Fuente de verdad de marca
  avatar.md                            # Cliente ideal
  patterns.md                          # Aprendizajes acumulados
  calendario.md                        # Plan de contenido del mes
```
