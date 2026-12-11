# Sincronía audiovisual — estructura del taller

21 slides. Portada (**Syncro AV para live performance**) y enseguida **¿Por qué? — Principios perceptivos y neurológicos**. No hay índice ni portadillas de parte: el deck corre seguido de principio a fin.

## Cómo abrirla

1. Doble clic en **`bajar-videos.command`** — baja los videos a `media/` con los nombres que la presentación espera. Necesita `yt-dlp` (`brew install yt-dlp`). Se corre una sola vez.
2. Doble clic en **`abrir-taller.command`** — levanta un servidor local y abre `http://localhost:8321`. Un clic inicial habilita el audio.

| Tecla | Acción |
|---|---|
| `→` `Enter` | siguiente slide |
| `←` | anterior |
| `espacio` | avanza; en un slide con video local, reproduce o pausa |
| `J` / `L` (o `Shift+←` / `Shift+→`) | retrocede / adelanta 10 s en el video del slide (`,` y `.` saltan ±5 s) |
| `N` | notas del presentador (guión y fuentes) |
| `O` | índice, clic para saltar |
| `F` | pantalla completa |

## Material

**El archivo local siempre le gana al embed.** Cada slot de video prueba primero el archivo en `media/`; sólo si no está, cae al reproductor de YouTube o archive.org. Con todo descargado, el taller no depende de internet ni de que YouTube deje incrustar el video. `media/LEEME.txt` tiene la lista completa de nombres.

| Slide | Material | Archivo |
|---|---|---|
| Síncresis | cómo se fabrican los sonidos (foley) | `media/v1-01-foley.mp4` |
| Efecto McGurk | audio de la demostración | `PADRINO.mp3` (o `bicicleta.mp3`) |

| Destino común | grupo en sincronía, video 1 | `AVANT.mov` |
| Destino común | grupo en sincronía, video 2 | `KOREA.mov` |
| Entrainment rítmico | Ronan (*Zalophus californianus*), UC Santa Cruz | `media/v1-06-ronan.mp4` |
| Masa crítica y arrastre | 32 metrónomos acoplados (Ikeguchi Lab) | `media/v1-06-entrainment.mp4` |
| MIT 40 Hz y Alzheimer | GENUS — estimulación sensorial a 40 Hz (MIT Picower) | `media/v1-06b-mit-genus.mp4` |
| Bar sheets | A Corny Concerto (1943), dominio público | `media/v2-01-looney.mp4` |
| Bar sheets | bar sheet de Chuck Jones | `media/p2-01-barsheet.jpg` |
| Video después de Predicción | tu archivo | `bronie.mov` |
| AKIRA / PRESCORING | tu archivo | `akira.mov` |
| Cita de O'Reilly | tu archivo | `oreily.mov` |

Cinco diagramas están dibujados en vector dentro de la presentación y no necesitan archivo: integración multisensorial, planta de sala del efecto de ventrílocuo, ventana de integración temporal, la curva de predicción y recompensa, y el de señales (Ableton→Resolume).

Queda un slot vacío: la captura de tu patch (`media/p3-01-patch.png`).

---

## Percepción

Los slides de principios quedaron con título grande, una frase y el material. Todo el desarrollo —mecanismo, evidencia, fuentes, matices— está en las notas del presentador (`N`).

1. **Syncro AV para live performance** — portada.
2. **¿Por qué?** — apertura.
3. **Integración multisensorial** — dos criterios: coincidencia temporal y espacial. El tercero (ponderación por confiabilidad) está en las notas.
4. **Síncresis** — Chion (1990), con el video de foley.
5. **Efecto de ventrílocuo** — una frase y el diagrama de sala.
6. **Efecto McGurk** — título grande, "lo que se ve modifica lo que se escucha", y la demostración en vivo:
   - `1` → la palabra **BICICLETA** a pantalla completa
   - `2` → la palabra **ALQUILER** a pantalla completa
   - `P` → reproduce `bicicleta.mp3` una vez, sin loop (funciona también con la palabra en pantalla)
   - `Esc` (o clic) → vuelve al slide
7. **Ventana de integración temporal** — una frase y el diagrama.
8. **Destino común** — una frase y los dos videos.
9. **Entrainment rítmico** — inducción al ritmo (*beat induction*, Patel 2008), alineamiento cortical (Nozaradan 2011, Norcia 2015), video de Ronan (Cook 2013) y advertencia de fotosensibilidad.
10. **Masa crítica y arrastre colectivo** — transición de fase en osciladores acoplados (Kuramoto / Strogatz, con los 32 metrónomos de Ikeguchi Lab) unida a la función evolutiva de *dejarse arrastrar* hacia una identidad colectiva (*trance de batalla*, Joseph Jordania 2011).
11. **MIT · Luz pulsada a 40 Hz y Alzheimer** — protocolo GENUS (Li-Huei Tsai, MIT Picower: luz y sonido a 40 Hz, ondas gamma y activación de microglía) y convergencia con fotobiomodulación de luz roja / láser NIR (660–810 nm) pulsada a 40 Hz (Hamblin, Harvard-MIT).
12. **Predicción sensorial y recompensa** — título grande y la curva: la expectativa sube hasta el punto previsto y cae rápido; el evento que no cae en el máximo no logra el efecto.
13. **Video** (`bronie.mov`) — con la frase sobre entropía y armonía en grande al lado. La síntesis de los ocho principios está en las notas de ese slide.

### Tres puntos a matizar en vivo (en las notas)

- El **McGurk** es específico del habla. Lo generalizable son las correspondencias intermodales.
- **20–30 ms** es umbral de detección, no la ventana de unión, que es más ancha, asimétrica y muy variable entre personas.
- El **alineamiento neuronal** está documentado; que induzca trance es interpretación, no resultado experimental.

---

## Animación

- **Bar sheets y click track** — Warner Bros., Chuck Jones y Carl Stalling. Con *A Corny Concerto* y el bar sheet de Jones.
- **AKIRA / PRESCORING** — sólo el título y el video. El desarrollo está en las notas.
- **Cita de O'Reilly** — la frase en grande, *Basic Animation Aesthetics* (David O'Reilly, 2009) y el video.

---

## Técnica

- Limitaciones del análisis de nivel.
- **Comparación RMS contra umbral**: A escala con el RMS cuadro a cuadro; B fija un tamaño nuevo en cada evento detectado y lo mantiene, sin interpolación, hasta el evento siguiente.
- **Envolventes y curvas de interpolación**: cinco curvas, ataque y liberación, y selector de qué parámetro afecta — escala, posición vertical o posición horizontal.
- Estructura en cuatro fases de un evento visual.
- **Señales**: título y diagrama. Ableton → MIDI/OSC → Resolume contra Ableton → audio → análisis → Resolume.

Se sacaron: la portadilla de parte, detección de eventos, asignación por instrumento, control continuo y gesto, síntesis general, lista de verificación, ejercicio, bibliografía y cierre.

---

## Pendientes

1. Correr `bajar-videos.command` y verificar que quedaron en `media/` el video de foley y A Corny Concerto (`v1-06-entrainment.mp4` ya quedó descargado en `media/`).
2. `PADRINO.mp3` ya quedó conectado a la tecla `P` del slide de McGurk (con fallback a `bicicleta.mp3`).
3. Captura del patch como `media/p3-01-patch.png`.
4. Verificar la salida de audio: el efecto de ventrílocuo necesita parlantes separados.
5. El deck termina en **Señales**. Si querés cerrar con algo, hay que agregarlo.
