/* _ZN14ScriptCommands17ActorBumpManeuverC1EP6Script
 * ScriptCommands::ActorBumpManeuver::ActorBumpManeuver(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16744
 * Address: 0x005fe200  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 16744
 * Status: analysis listing
 */

005fe200 <_ZN14ScriptCommands17ActorBumpManeuverC1EP6Script>:
  5fe200:	e59f2040 	ldr	r2, [pc, #64]	; 5fe248 <_ZN14ScriptCommands17ActorBumpManeuverC1EP6Script+0x48>
  5fe204:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  5fe208:	e59fc03c 	ldr	ip, [pc, #60]	; 5fe24c <_ZN14ScriptCommands17ActorBumpManeuverC1EP6Script+0x4c>
  5fe20c:	e59f403c 	ldr	r4, [pc, #60]	; 5fe250 <_ZN14ScriptCommands17ActorBumpManeuverC1EP6Script+0x50>
  5fe210:	e08f2002 	add	r2, pc, r2
  5fe214:	e5801004 	str	r1, [r0, #4]
  5fe218:	e792c00c 	ldr	ip, [r2, ip]
  5fe21c:	e7924004 	ldr	r4, [r2, r4]
  5fe220:	e3a02000 	mov	r2, #0	; 0x0
  5fe224:	e580200c 	str	r2, [r0, #12]
  5fe228:	e28c2040 	add	r2, ip, #64	; 0x40
  5fe22c:	e284400c 	add	r4, r4, #12	; 0xc
  5fe230:	e28cc008 	add	ip, ip, #8	; 0x8
  5fe234:	e5804010 	str	r4, [r0, #16]
  5fe238:	e5802008 	str	r2, [r0, #8]
  5fe23c:	e580c000 	str	ip, [r0]
  5fe240:	e8bd0010 	pop	{r4}
  5fe244:	e12fff1e 	bx	lr
  5fe248:	00887294 	.word	0x00887294
  5fe24c:	0000476c 	.word	0x0000476c
  5fe250:	000041b8 	.word	0x000041b8
