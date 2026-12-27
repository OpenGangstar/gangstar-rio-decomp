/* _ZN14ScriptCommands12TutorialShowC1EP6Script
 * ScriptCommands::TutorialShow::TutorialShow(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16186
 * Address: 0x00615380  Size: 0x48
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 16186
 * Status: analysis listing
 */

00615380 <_ZN14ScriptCommands12TutorialShowC1EP6Script>:
  615380:	e59fc038 	ldr	ip, [pc, #56]	; 6153c0 <_ZN14ScriptCommands12TutorialShowC1EP6Script+0x40>
  615384:	e59f2038 	ldr	r2, [pc, #56]	; 6153c4 <_ZN14ScriptCommands12TutorialShowC1EP6Script+0x44>
  615388:	e08fc00c 	add	ip, pc, ip
  61538c:	e5801004 	str	r1, [r0, #4]
  615390:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  615394:	e79c2002 	ldr	r2, [ip, r2]
  615398:	e3a04000 	mov	r4, #0	; 0x0
  61539c:	e5804014 	str	r4, [r0, #20]
  6153a0:	e2821040 	add	r1, r2, #64	; 0x40
  6153a4:	e580400c 	str	r4, [r0, #12]
  6153a8:	e2822008 	add	r2, r2, #8	; 0x8
  6153ac:	e5801008 	str	r1, [r0, #8]
  6153b0:	e5804010 	str	r4, [r0, #16]
  6153b4:	e5802000 	str	r2, [r0]
  6153b8:	e8bd0010 	pop	{r4}
  6153bc:	e12fff1e 	bx	lr
  6153c0:	0087011c 	.word	0x0087011c
  6153c4:	00000c3c 	.word	0x00000c3c
