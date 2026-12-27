/* _ZN14ScriptCommands11TutorialPopC2EP6Script
 * ScriptCommands::TutorialPop::TutorialPop(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33225
 * Address: 0x0061521c  Size: 0x48
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 33225
 * Status: analysis listing
 */

0061521c <_ZN14ScriptCommands11TutorialPopC2EP6Script>:
  61521c:	e59fc038 	ldr	ip, [pc, #56]	; 61525c <_ZN14ScriptCommands11TutorialPopC2EP6Script+0x40>
  615220:	e59f2038 	ldr	r2, [pc, #56]	; 615260 <_ZN14ScriptCommands11TutorialPopC2EP6Script+0x44>
  615224:	e08fc00c 	add	ip, pc, ip
  615228:	e5801004 	str	r1, [r0, #4]
  61522c:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  615230:	e79c2002 	ldr	r2, [ip, r2]
  615234:	e3a04000 	mov	r4, #0	; 0x0
  615238:	e5804014 	str	r4, [r0, #20]
  61523c:	e2821040 	add	r1, r2, #64	; 0x40
  615240:	e580400c 	str	r4, [r0, #12]
  615244:	e2822008 	add	r2, r2, #8	; 0x8
  615248:	e5801008 	str	r1, [r0, #8]
  61524c:	e5804010 	str	r4, [r0, #16]
  615250:	e5802000 	str	r2, [r0]
  615254:	e8bd0010 	pop	{r4}
  615258:	e12fff1e 	bx	lr
  61525c:	00870280 	.word	0x00870280
  615260:	00000ebc 	.word	0x00000ebc
