/* _ZN14ScriptCommands16ActorPitManeuverC1EP6Script
 * ScriptCommands::ActorPitManeuver::ActorPitManeuver(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 1788
 * Address: 0x005fdf88  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 1788
 * Status: analysis listing
 */

005fdf88 <_ZN14ScriptCommands16ActorPitManeuverC1EP6Script>:
  5fdf88:	e59f2040 	ldr	r2, [pc, #64]	; 5fdfd0 <_ZN14ScriptCommands16ActorPitManeuverC1EP6Script+0x48>
  5fdf8c:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  5fdf90:	e59fc03c 	ldr	ip, [pc, #60]	; 5fdfd4 <_ZN14ScriptCommands16ActorPitManeuverC1EP6Script+0x4c>
  5fdf94:	e59f403c 	ldr	r4, [pc, #60]	; 5fdfd8 <_ZN14ScriptCommands16ActorPitManeuverC1EP6Script+0x50>
  5fdf98:	e08f2002 	add	r2, pc, r2
  5fdf9c:	e5801004 	str	r1, [r0, #4]
  5fdfa0:	e792c00c 	ldr	ip, [r2, ip]
  5fdfa4:	e7924004 	ldr	r4, [r2, r4]
  5fdfa8:	e3a02000 	mov	r2, #0	; 0x0
  5fdfac:	e580200c 	str	r2, [r0, #12]
  5fdfb0:	e28c2040 	add	r2, ip, #64	; 0x40
  5fdfb4:	e284400c 	add	r4, r4, #12	; 0xc
  5fdfb8:	e28cc008 	add	ip, ip, #8	; 0x8
  5fdfbc:	e5804010 	str	r4, [r0, #16]
  5fdfc0:	e5802008 	str	r2, [r0, #8]
  5fdfc4:	e580c000 	str	ip, [r0]
  5fdfc8:	e8bd0010 	pop	{r4}
  5fdfcc:	e12fff1e 	bx	lr
  5fdfd0:	0088750c 	.word	0x0088750c
  5fdfd4:	00003e04 	.word	0x00003e04
  5fdfd8:	000041b8 	.word	0x000041b8
