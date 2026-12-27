/* _ZN14ScriptCommands17ActorArrestTargetC2EP6Script
 * ScriptCommands::ActorArrestTarget::ActorArrestTarget(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22006
 * Address: 0x005ff580  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 22006
 * Status: analysis listing
 */

005ff580 <_ZN14ScriptCommands17ActorArrestTargetC2EP6Script>:
  5ff580:	e59f2040 	ldr	r2, [pc, #64]	; 5ff5c8 <_ZN14ScriptCommands17ActorArrestTargetC2EP6Script+0x48>
  5ff584:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  5ff588:	e59fc03c 	ldr	ip, [pc, #60]	; 5ff5cc <_ZN14ScriptCommands17ActorArrestTargetC2EP6Script+0x4c>
  5ff58c:	e59f403c 	ldr	r4, [pc, #60]	; 5ff5d0 <_ZN14ScriptCommands17ActorArrestTargetC2EP6Script+0x50>
  5ff590:	e08f2002 	add	r2, pc, r2
  5ff594:	e5801004 	str	r1, [r0, #4]
  5ff598:	e792c00c 	ldr	ip, [r2, ip]
  5ff59c:	e7924004 	ldr	r4, [r2, r4]
  5ff5a0:	e3a02000 	mov	r2, #0	; 0x0
  5ff5a4:	e580200c 	str	r2, [r0, #12]
  5ff5a8:	e28c2040 	add	r2, ip, #64	; 0x40
  5ff5ac:	e284400c 	add	r4, r4, #12	; 0xc
  5ff5b0:	e28cc008 	add	ip, ip, #8	; 0x8
  5ff5b4:	e5804010 	str	r4, [r0, #16]
  5ff5b8:	e5802008 	str	r2, [r0, #8]
  5ff5bc:	e580c000 	str	ip, [r0]
  5ff5c0:	e8bd0010 	pop	{r4}
  5ff5c4:	e12fff1e 	bx	lr
  5ff5c8:	00885f14 	.word	0x00885f14
  5ff5cc:	00001030 	.word	0x00001030
  5ff5d0:	000041b8 	.word	0x000041b8
