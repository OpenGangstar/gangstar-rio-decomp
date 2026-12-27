/* _ZN14ScriptCommands17ActorAllowCatchupC1EP6Script
 * ScriptCommands::ActorAllowCatchup::ActorAllowCatchup(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22444
 * Address: 0x005fd688  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 22444
 * Status: analysis listing
 */

005fd688 <_ZN14ScriptCommands17ActorAllowCatchupC1EP6Script>:
  5fd688:	e59f2040 	ldr	r2, [pc, #64]	; 5fd6d0 <_ZN14ScriptCommands17ActorAllowCatchupC1EP6Script+0x48>
  5fd68c:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  5fd690:	e59fc03c 	ldr	ip, [pc, #60]	; 5fd6d4 <_ZN14ScriptCommands17ActorAllowCatchupC1EP6Script+0x4c>
  5fd694:	e59f403c 	ldr	r4, [pc, #60]	; 5fd6d8 <_ZN14ScriptCommands17ActorAllowCatchupC1EP6Script+0x50>
  5fd698:	e08f2002 	add	r2, pc, r2
  5fd69c:	e5801004 	str	r1, [r0, #4]
  5fd6a0:	e792c00c 	ldr	ip, [r2, ip]
  5fd6a4:	e7924004 	ldr	r4, [r2, r4]
  5fd6a8:	e3a02000 	mov	r2, #0	; 0x0
  5fd6ac:	e580200c 	str	r2, [r0, #12]
  5fd6b0:	e28c2040 	add	r2, ip, #64	; 0x40
  5fd6b4:	e284400c 	add	r4, r4, #12	; 0xc
  5fd6b8:	e28cc008 	add	ip, ip, #8	; 0x8
  5fd6bc:	e5804010 	str	r4, [r0, #16]
  5fd6c0:	e5802008 	str	r2, [r0, #8]
  5fd6c4:	e580c000 	str	ip, [r0]
  5fd6c8:	e8bd0010 	pop	{r4}
  5fd6cc:	e12fff1e 	bx	lr
  5fd6d0:	00887e0c 	.word	0x00887e0c
  5fd6d4:	00001488 	.word	0x00001488
  5fd6d8:	000041b8 	.word	0x000041b8
