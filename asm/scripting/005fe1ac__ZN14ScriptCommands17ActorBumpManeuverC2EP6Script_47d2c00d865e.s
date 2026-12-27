/* _ZN14ScriptCommands17ActorBumpManeuverC2EP6Script
 * ScriptCommands::ActorBumpManeuver::ActorBumpManeuver(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34775
 * Address: 0x005fe1ac  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 34775
 * Status: analysis listing
 */

005fe1ac <_ZN14ScriptCommands17ActorBumpManeuverC2EP6Script>:
  5fe1ac:	e59f2040 	ldr	r2, [pc, #64]	; 5fe1f4 <_ZN14ScriptCommands17ActorBumpManeuverC2EP6Script+0x48>
  5fe1b0:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  5fe1b4:	e59fc03c 	ldr	ip, [pc, #60]	; 5fe1f8 <_ZN14ScriptCommands17ActorBumpManeuverC2EP6Script+0x4c>
  5fe1b8:	e59f403c 	ldr	r4, [pc, #60]	; 5fe1fc <_ZN14ScriptCommands17ActorBumpManeuverC2EP6Script+0x50>
  5fe1bc:	e08f2002 	add	r2, pc, r2
  5fe1c0:	e5801004 	str	r1, [r0, #4]
  5fe1c4:	e792c00c 	ldr	ip, [r2, ip]
  5fe1c8:	e7924004 	ldr	r4, [r2, r4]
  5fe1cc:	e3a02000 	mov	r2, #0	; 0x0
  5fe1d0:	e580200c 	str	r2, [r0, #12]
  5fe1d4:	e28c2040 	add	r2, ip, #64	; 0x40
  5fe1d8:	e284400c 	add	r4, r4, #12	; 0xc
  5fe1dc:	e28cc008 	add	ip, ip, #8	; 0x8
  5fe1e0:	e5804010 	str	r4, [r0, #16]
  5fe1e4:	e5802008 	str	r2, [r0, #8]
  5fe1e8:	e580c000 	str	ip, [r0]
  5fe1ec:	e8bd0010 	pop	{r4}
  5fe1f0:	e12fff1e 	bx	lr
  5fe1f4:	008872e8 	.word	0x008872e8
  5fe1f8:	0000476c 	.word	0x0000476c
  5fe1fc:	000041b8 	.word	0x000041b8
