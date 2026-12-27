/* _ZN14ScriptCommands14ActorSpyTargetC1EP6Script
 * ScriptCommands::ActorSpyTarget::ActorSpyTarget(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 9359
 * Address: 0x005ff2dc  Size: 0x5c
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 9359
 * Status: analysis listing
 */

005ff2dc <_ZN14ScriptCommands14ActorSpyTargetC1EP6Script>:
  5ff2dc:	e59f2048 	ldr	r2, [pc, #72]	; 5ff32c <_ZN14ScriptCommands14ActorSpyTargetC1EP6Script+0x50>
  5ff2e0:	e92d0030 	push	{r4, r5}
  5ff2e4:	e59fc044 	ldr	ip, [pc, #68]	; 5ff330 <_ZN14ScriptCommands14ActorSpyTargetC1EP6Script+0x54>
  5ff2e8:	e59f5044 	ldr	r5, [pc, #68]	; 5ff334 <_ZN14ScriptCommands14ActorSpyTargetC1EP6Script+0x58>
  5ff2ec:	e08f2002 	add	r2, pc, r2
  5ff2f0:	e3a04000 	mov	r4, #0	; 0x0
  5ff2f4:	e5801004 	str	r1, [r0, #4]
  5ff2f8:	e792c00c 	ldr	ip, [r2, ip]
  5ff2fc:	e7925005 	ldr	r5, [r2, r5]
  5ff300:	e5804014 	str	r4, [r0, #20]
  5ff304:	e28c2040 	add	r2, ip, #64	; 0x40
  5ff308:	e285500c 	add	r5, r5, #12	; 0xc
  5ff30c:	e28cc008 	add	ip, ip, #8	; 0x8
  5ff310:	e5805018 	str	r5, [r0, #24]
  5ff314:	e5802008 	str	r2, [r0, #8]
  5ff318:	e580c000 	str	ip, [r0]
  5ff31c:	e580400c 	str	r4, [r0, #12]
  5ff320:	e5804010 	str	r4, [r0, #16]
  5ff324:	e8bd0030 	pop	{r4, r5}
  5ff328:	e12fff1e 	bx	lr
  5ff32c:	008861b8 	.word	0x008861b8
  5ff330:	00001fe0 	.word	0x00001fe0
  5ff334:	000041b8 	.word	0x000041b8
