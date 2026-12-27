/* _ZN14ScriptCommands14ActorSpyTargetC2EP6Script
 * ScriptCommands::ActorSpyTarget::ActorSpyTarget(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22310
 * Address: 0x005ff280  Size: 0x5c
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 22310
 * Status: analysis listing
 */

005ff280 <_ZN14ScriptCommands14ActorSpyTargetC2EP6Script>:
  5ff280:	e59f2048 	ldr	r2, [pc, #72]	; 5ff2d0 <_ZN14ScriptCommands14ActorSpyTargetC2EP6Script+0x50>
  5ff284:	e92d0030 	push	{r4, r5}
  5ff288:	e59fc044 	ldr	ip, [pc, #68]	; 5ff2d4 <_ZN14ScriptCommands14ActorSpyTargetC2EP6Script+0x54>
  5ff28c:	e59f5044 	ldr	r5, [pc, #68]	; 5ff2d8 <_ZN14ScriptCommands14ActorSpyTargetC2EP6Script+0x58>
  5ff290:	e08f2002 	add	r2, pc, r2
  5ff294:	e3a04000 	mov	r4, #0	; 0x0
  5ff298:	e5801004 	str	r1, [r0, #4]
  5ff29c:	e792c00c 	ldr	ip, [r2, ip]
  5ff2a0:	e7925005 	ldr	r5, [r2, r5]
  5ff2a4:	e5804014 	str	r4, [r0, #20]
  5ff2a8:	e28c2040 	add	r2, ip, #64	; 0x40
  5ff2ac:	e285500c 	add	r5, r5, #12	; 0xc
  5ff2b0:	e28cc008 	add	ip, ip, #8	; 0x8
  5ff2b4:	e5805018 	str	r5, [r0, #24]
  5ff2b8:	e5802008 	str	r2, [r0, #8]
  5ff2bc:	e580c000 	str	ip, [r0]
  5ff2c0:	e580400c 	str	r4, [r0, #12]
  5ff2c4:	e5804010 	str	r4, [r0, #16]
  5ff2c8:	e8bd0030 	pop	{r4, r5}
  5ff2cc:	e12fff1e 	bx	lr
  5ff2d0:	00886214 	.word	0x00886214
  5ff2d4:	00001fe0 	.word	0x00001fe0
  5ff2d8:	000041b8 	.word	0x000041b8
