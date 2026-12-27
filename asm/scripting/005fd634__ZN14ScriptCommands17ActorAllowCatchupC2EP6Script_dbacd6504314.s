/* _ZN14ScriptCommands17ActorAllowCatchupC2EP6Script
 * ScriptCommands::ActorAllowCatchup::ActorAllowCatchup(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 1985
 * Address: 0x005fd634  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 1985
 * Status: analysis listing
 */

005fd634 <_ZN14ScriptCommands17ActorAllowCatchupC2EP6Script>:
  5fd634:	e59f2040 	ldr	r2, [pc, #64]	; 5fd67c <_ZN14ScriptCommands17ActorAllowCatchupC2EP6Script+0x48>
  5fd638:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  5fd63c:	e59fc03c 	ldr	ip, [pc, #60]	; 5fd680 <_ZN14ScriptCommands17ActorAllowCatchupC2EP6Script+0x4c>
  5fd640:	e59f403c 	ldr	r4, [pc, #60]	; 5fd684 <_ZN14ScriptCommands17ActorAllowCatchupC2EP6Script+0x50>
  5fd644:	e08f2002 	add	r2, pc, r2
  5fd648:	e5801004 	str	r1, [r0, #4]
  5fd64c:	e792c00c 	ldr	ip, [r2, ip]
  5fd650:	e7924004 	ldr	r4, [r2, r4]
  5fd654:	e3a02000 	mov	r2, #0	; 0x0
  5fd658:	e580200c 	str	r2, [r0, #12]
  5fd65c:	e28c2040 	add	r2, ip, #64	; 0x40
  5fd660:	e284400c 	add	r4, r4, #12	; 0xc
  5fd664:	e28cc008 	add	ip, ip, #8	; 0x8
  5fd668:	e5804010 	str	r4, [r0, #16]
  5fd66c:	e5802008 	str	r2, [r0, #8]
  5fd670:	e580c000 	str	ip, [r0]
  5fd674:	e8bd0010 	pop	{r4}
  5fd678:	e12fff1e 	bx	lr
  5fd67c:	00887e60 	.word	0x00887e60
  5fd680:	00001488 	.word	0x00001488
  5fd684:	000041b8 	.word	0x000041b8
