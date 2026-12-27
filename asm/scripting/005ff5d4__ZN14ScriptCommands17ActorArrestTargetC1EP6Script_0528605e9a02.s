/* _ZN14ScriptCommands17ActorArrestTargetC1EP6Script
 * ScriptCommands::ActorArrestTarget::ActorArrestTarget(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5477
 * Address: 0x005ff5d4  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 5477
 * Status: analysis listing
 */

005ff5d4 <_ZN14ScriptCommands17ActorArrestTargetC1EP6Script>:
  5ff5d4:	e59f2040 	ldr	r2, [pc, #64]	; 5ff61c <_ZN14ScriptCommands17ActorArrestTargetC1EP6Script+0x48>
  5ff5d8:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  5ff5dc:	e59fc03c 	ldr	ip, [pc, #60]	; 5ff620 <_ZN14ScriptCommands17ActorArrestTargetC1EP6Script+0x4c>
  5ff5e0:	e59f403c 	ldr	r4, [pc, #60]	; 5ff624 <_ZN14ScriptCommands17ActorArrestTargetC1EP6Script+0x50>
  5ff5e4:	e08f2002 	add	r2, pc, r2
  5ff5e8:	e5801004 	str	r1, [r0, #4]
  5ff5ec:	e792c00c 	ldr	ip, [r2, ip]
  5ff5f0:	e7924004 	ldr	r4, [r2, r4]
  5ff5f4:	e3a02000 	mov	r2, #0	; 0x0
  5ff5f8:	e580200c 	str	r2, [r0, #12]
  5ff5fc:	e28c2040 	add	r2, ip, #64	; 0x40
  5ff600:	e284400c 	add	r4, r4, #12	; 0xc
  5ff604:	e28cc008 	add	ip, ip, #8	; 0x8
  5ff608:	e5804010 	str	r4, [r0, #16]
  5ff60c:	e5802008 	str	r2, [r0, #8]
  5ff610:	e580c000 	str	ip, [r0]
  5ff614:	e8bd0010 	pop	{r4}
  5ff618:	e12fff1e 	bx	lr
  5ff61c:	00885ec0 	.word	0x00885ec0
  5ff620:	00001030 	.word	0x00001030
  5ff624:	000041b8 	.word	0x000041b8
