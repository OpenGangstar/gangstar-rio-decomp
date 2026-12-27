/* _ZN14ScriptCommands11TutorialPopC1EP6Script
 * ScriptCommands::TutorialPop::TutorialPop(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 15367
 * Address: 0x00615264  Size: 0x48
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 15367
 * Status: analysis listing
 */

00615264 <_ZN14ScriptCommands11TutorialPopC1EP6Script>:
  615264:	e59fc038 	ldr	ip, [pc, #56]	; 6152a4 <_ZN14ScriptCommands11TutorialPopC1EP6Script+0x40>
  615268:	e59f2038 	ldr	r2, [pc, #56]	; 6152a8 <_ZN14ScriptCommands11TutorialPopC1EP6Script+0x44>
  61526c:	e08fc00c 	add	ip, pc, ip
  615270:	e5801004 	str	r1, [r0, #4]
  615274:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  615278:	e79c2002 	ldr	r2, [ip, r2]
  61527c:	e3a04000 	mov	r4, #0	; 0x0
  615280:	e5804014 	str	r4, [r0, #20]
  615284:	e2821040 	add	r1, r2, #64	; 0x40
  615288:	e580400c 	str	r4, [r0, #12]
  61528c:	e2822008 	add	r2, r2, #8	; 0x8
  615290:	e5801008 	str	r1, [r0, #8]
  615294:	e5804010 	str	r4, [r0, #16]
  615298:	e5802000 	str	r2, [r0]
  61529c:	e8bd0010 	pop	{r4}
  6152a0:	e12fff1e 	bx	lr
  6152a4:	00870238 	.word	0x00870238
  6152a8:	00000ebc 	.word	0x00000ebc
