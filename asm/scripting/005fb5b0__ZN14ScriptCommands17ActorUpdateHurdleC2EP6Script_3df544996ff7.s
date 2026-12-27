/* _ZN14ScriptCommands17ActorUpdateHurdleC2EP6Script
 * ScriptCommands::ActorUpdateHurdle::ActorUpdateHurdle(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 27423
 * Address: 0x005fb5b0  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 27423
 * Status: analysis listing
 */

005fb5b0 <_ZN14ScriptCommands17ActorUpdateHurdleC2EP6Script>:
  5fb5b0:	e59f2040 	ldr	r2, [pc, #64]	; 5fb5f8 <_ZN14ScriptCommands17ActorUpdateHurdleC2EP6Script+0x48>
  5fb5b4:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  5fb5b8:	e59fc03c 	ldr	ip, [pc, #60]	; 5fb5fc <_ZN14ScriptCommands17ActorUpdateHurdleC2EP6Script+0x4c>
  5fb5bc:	e59f403c 	ldr	r4, [pc, #60]	; 5fb600 <_ZN14ScriptCommands17ActorUpdateHurdleC2EP6Script+0x50>
  5fb5c0:	e08f2002 	add	r2, pc, r2
  5fb5c4:	e5801004 	str	r1, [r0, #4]
  5fb5c8:	e792c00c 	ldr	ip, [r2, ip]
  5fb5cc:	e7924004 	ldr	r4, [r2, r4]
  5fb5d0:	e3a02000 	mov	r2, #0	; 0x0
  5fb5d4:	e580200c 	str	r2, [r0, #12]
  5fb5d8:	e28c2040 	add	r2, ip, #64	; 0x40
  5fb5dc:	e284400c 	add	r4, r4, #12	; 0xc
  5fb5e0:	e28cc008 	add	ip, ip, #8	; 0x8
  5fb5e4:	e5804010 	str	r4, [r0, #16]
  5fb5e8:	e5802008 	str	r2, [r0, #8]
  5fb5ec:	e580c000 	str	ip, [r0]
  5fb5f0:	e8bd0010 	pop	{r4}
  5fb5f4:	e12fff1e 	bx	lr
  5fb5f8:	00889ee4 	.word	0x00889ee4
  5fb5fc:	00002764 	.word	0x00002764
  5fb600:	000041b8 	.word	0x000041b8
