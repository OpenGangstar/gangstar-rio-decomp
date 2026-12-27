/* _ZN14ScriptCommands12TutorialShowC2EP6Script
 * ScriptCommands::TutorialShow::TutorialShow(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 3633
 * Address: 0x00615338  Size: 0x48
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 3633
 * Status: analysis listing
 */

00615338 <_ZN14ScriptCommands12TutorialShowC2EP6Script>:
  615338:	e59fc038 	ldr	ip, [pc, #56]	; 615378 <_ZN14ScriptCommands12TutorialShowC2EP6Script+0x40>
  61533c:	e59f2038 	ldr	r2, [pc, #56]	; 61537c <_ZN14ScriptCommands12TutorialShowC2EP6Script+0x44>
  615340:	e08fc00c 	add	ip, pc, ip
  615344:	e5801004 	str	r1, [r0, #4]
  615348:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  61534c:	e79c2002 	ldr	r2, [ip, r2]
  615350:	e3a04000 	mov	r4, #0	; 0x0
  615354:	e5804014 	str	r4, [r0, #20]
  615358:	e2821040 	add	r1, r2, #64	; 0x40
  61535c:	e580400c 	str	r4, [r0, #12]
  615360:	e2822008 	add	r2, r2, #8	; 0x8
  615364:	e5801008 	str	r1, [r0, #8]
  615368:	e5804010 	str	r4, [r0, #16]
  61536c:	e5802000 	str	r2, [r0]
  615370:	e8bd0010 	pop	{r4}
  615374:	e12fff1e 	bx	lr
  615378:	00870164 	.word	0x00870164
  61537c:	00000c3c 	.word	0x00000c3c
