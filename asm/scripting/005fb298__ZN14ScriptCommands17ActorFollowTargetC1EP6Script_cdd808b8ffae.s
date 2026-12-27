/* _ZN14ScriptCommands17ActorFollowTargetC1EP6Script
 * ScriptCommands::ActorFollowTarget::ActorFollowTarget(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12823
 * Address: 0x005fb298  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 12823
 * Status: analysis listing
 */

005fb298 <_ZN14ScriptCommands17ActorFollowTargetC1EP6Script>:
  5fb298:	e59f2040 	ldr	r2, [pc, #64]	; 5fb2e0 <_ZN14ScriptCommands17ActorFollowTargetC1EP6Script+0x48>
  5fb29c:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  5fb2a0:	e59fc03c 	ldr	ip, [pc, #60]	; 5fb2e4 <_ZN14ScriptCommands17ActorFollowTargetC1EP6Script+0x4c>
  5fb2a4:	e59f403c 	ldr	r4, [pc, #60]	; 5fb2e8 <_ZN14ScriptCommands17ActorFollowTargetC1EP6Script+0x50>
  5fb2a8:	e08f2002 	add	r2, pc, r2
  5fb2ac:	e5801004 	str	r1, [r0, #4]
  5fb2b0:	e792c00c 	ldr	ip, [r2, ip]
  5fb2b4:	e7924004 	ldr	r4, [r2, r4]
  5fb2b8:	e3a02000 	mov	r2, #0	; 0x0
  5fb2bc:	e580200c 	str	r2, [r0, #12]
  5fb2c0:	e28c2040 	add	r2, ip, #64	; 0x40
  5fb2c4:	e284400c 	add	r4, r4, #12	; 0xc
  5fb2c8:	e28cc008 	add	ip, ip, #8	; 0x8
  5fb2cc:	e5804010 	str	r4, [r0, #16]
  5fb2d0:	e5802008 	str	r2, [r0, #8]
  5fb2d4:	e580c000 	str	ip, [r0]
  5fb2d8:	e8bd0010 	pop	{r4}
  5fb2dc:	e12fff1e 	bx	lr
  5fb2e0:	0088a1fc 	.word	0x0088a1fc
  5fb2e4:	00004998 	.word	0x00004998
  5fb2e8:	000041b8 	.word	0x000041b8
