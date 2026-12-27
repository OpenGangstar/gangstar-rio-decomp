/* _ZN14ScriptCommands16ActorStartHurdleC1EP6Script
 * ScriptCommands::ActorStartHurdle::ActorStartHurdle(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7577
 * Address: 0x005fb4c0  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 7577
 * Status: analysis listing
 */

005fb4c0 <_ZN14ScriptCommands16ActorStartHurdleC1EP6Script>:
  5fb4c0:	e59f2040 	ldr	r2, [pc, #64]	; 5fb508 <_ZN14ScriptCommands16ActorStartHurdleC1EP6Script+0x48>
  5fb4c4:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  5fb4c8:	e59fc03c 	ldr	ip, [pc, #60]	; 5fb50c <_ZN14ScriptCommands16ActorStartHurdleC1EP6Script+0x4c>
  5fb4cc:	e59f403c 	ldr	r4, [pc, #60]	; 5fb510 <_ZN14ScriptCommands16ActorStartHurdleC1EP6Script+0x50>
  5fb4d0:	e08f2002 	add	r2, pc, r2
  5fb4d4:	e5801004 	str	r1, [r0, #4]
  5fb4d8:	e792c00c 	ldr	ip, [r2, ip]
  5fb4dc:	e7924004 	ldr	r4, [r2, r4]
  5fb4e0:	e3a02000 	mov	r2, #0	; 0x0
  5fb4e4:	e580200c 	str	r2, [r0, #12]
  5fb4e8:	e28c2040 	add	r2, ip, #64	; 0x40
  5fb4ec:	e284400c 	add	r4, r4, #12	; 0xc
  5fb4f0:	e28cc008 	add	ip, ip, #8	; 0x8
  5fb4f4:	e5804010 	str	r4, [r0, #16]
  5fb4f8:	e5802008 	str	r2, [r0, #8]
  5fb4fc:	e580c000 	str	ip, [r0]
  5fb500:	e8bd0010 	pop	{r4}
  5fb504:	e12fff1e 	bx	lr
  5fb508:	00889fd4 	.word	0x00889fd4
  5fb50c:	00004a44 	.word	0x00004a44
  5fb510:	000041b8 	.word	0x000041b8
