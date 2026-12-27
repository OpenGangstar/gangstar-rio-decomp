/* _ZN14ScriptCommands16ActorPitManeuverC2EP6Script
 * ScriptCommands::ActorPitManeuver::ActorPitManeuver(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 11564
 * Address: 0x005fdf34  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 11564
 * Status: analysis listing
 */

005fdf34 <_ZN14ScriptCommands16ActorPitManeuverC2EP6Script>:
  5fdf34:	e59f2040 	ldr	r2, [pc, #64]	; 5fdf7c <_ZN14ScriptCommands16ActorPitManeuverC2EP6Script+0x48>
  5fdf38:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  5fdf3c:	e59fc03c 	ldr	ip, [pc, #60]	; 5fdf80 <_ZN14ScriptCommands16ActorPitManeuverC2EP6Script+0x4c>
  5fdf40:	e59f403c 	ldr	r4, [pc, #60]	; 5fdf84 <_ZN14ScriptCommands16ActorPitManeuverC2EP6Script+0x50>
  5fdf44:	e08f2002 	add	r2, pc, r2
  5fdf48:	e5801004 	str	r1, [r0, #4]
  5fdf4c:	e792c00c 	ldr	ip, [r2, ip]
  5fdf50:	e7924004 	ldr	r4, [r2, r4]
  5fdf54:	e3a02000 	mov	r2, #0	; 0x0
  5fdf58:	e580200c 	str	r2, [r0, #12]
  5fdf5c:	e28c2040 	add	r2, ip, #64	; 0x40
  5fdf60:	e284400c 	add	r4, r4, #12	; 0xc
  5fdf64:	e28cc008 	add	ip, ip, #8	; 0x8
  5fdf68:	e5804010 	str	r4, [r0, #16]
  5fdf6c:	e5802008 	str	r2, [r0, #8]
  5fdf70:	e580c000 	str	ip, [r0]
  5fdf74:	e8bd0010 	pop	{r4}
  5fdf78:	e12fff1e 	bx	lr
  5fdf7c:	00887560 	.word	0x00887560
  5fdf80:	00003e04 	.word	0x00003e04
  5fdf84:	000041b8 	.word	0x000041b8
