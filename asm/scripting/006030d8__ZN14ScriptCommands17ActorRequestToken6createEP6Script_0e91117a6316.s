/* _ZN14ScriptCommands17ActorRequestToken6createEP6Script
 * ScriptCommands::ActorRequestToken::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 9495
 * Address: 0x006030d8  Size: 0x5c
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 9495
 * Status: analysis listing
 */

006030d8 <_ZN14ScriptCommands17ActorRequestToken6createEP6Script>:
  6030d8:	e59f1048 	ldr	r1, [pc, #72]	; 603128 <_ZN14ScriptCommands17ActorRequestToken6createEP6Script+0x50>
  6030dc:	e3002a43 	movw	r2, #2627	; 0xa43
  6030e0:	e92d4070 	push	{r4, r5, r6, lr}
  6030e4:	e08f1001 	add	r1, pc, r1
  6030e8:	e1a05000 	mov	r5, r0
  6030ec:	e3a03001 	mov	r3, #1	; 0x1
  6030f0:	e3a00010 	mov	r0, #16	; 0x10
  6030f4:	e59f4030 	ldr	r4, [pc, #48]	; 60312c <_ZN14ScriptCommands17ActorRequestToken6createEP6Script+0x54>
  6030f8:	ebf6246b 	bl	38c2ac <_Z11CustomAllocjPKcii>
  6030fc:	e59f202c 	ldr	r2, [pc, #44]	; 603130 <_ZN14ScriptCommands17ActorRequestToken6createEP6Script+0x58>
  603100:	e08f4004 	add	r4, pc, r4
  603104:	e3a01000 	mov	r1, #0	; 0x0
  603108:	e7942002 	ldr	r2, [r4, r2]
  60310c:	e580100c 	str	r1, [r0, #12]
  603110:	e2821040 	add	r1, r2, #64	; 0x40
  603114:	e5805004 	str	r5, [r0, #4]
  603118:	e2822008 	add	r2, r2, #8	; 0x8
  60311c:	e5801008 	str	r1, [r0, #8]
  603120:	e5802000 	str	r2, [r0]
  603124:	e8bd8070 	pop	{r4, r5, r6, pc}
  603128:	00750300 	.word	0x00750300
  60312c:	008823a4 	.word	0x008823a4
  603130:	00002e38 	.word	0x00002e38
