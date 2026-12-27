/* _ZN14ScriptCommands14SystemPushMenuC1EP6Script
 * ScriptCommands::SystemPushMenu::SystemPushMenu(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32708
 * Address: 0x00612364  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 32708
 * Status: analysis listing
 */

00612364 <_ZN14ScriptCommands14SystemPushMenuC1EP6Script>:
  612364:	e59fc034 	ldr	ip, [pc, #52]	; 6123a0 <_ZN14ScriptCommands14SystemPushMenuC1EP6Script+0x3c>
  612368:	e59f2034 	ldr	r2, [pc, #52]	; 6123a4 <_ZN14ScriptCommands14SystemPushMenuC1EP6Script+0x40>
  61236c:	e08fc00c 	add	ip, pc, ip
  612370:	e5801004 	str	r1, [r0, #4]
  612374:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  612378:	e79c2002 	ldr	r2, [ip, r2]
  61237c:	e3a04000 	mov	r4, #0	; 0x0
  612380:	e5804010 	str	r4, [r0, #16]
  612384:	e2821040 	add	r1, r2, #64	; 0x40
  612388:	e580400c 	str	r4, [r0, #12]
  61238c:	e2822008 	add	r2, r2, #8	; 0x8
  612390:	e5801008 	str	r1, [r0, #8]
  612394:	e5802000 	str	r2, [r0]
  612398:	e8bd0010 	pop	{r4}
  61239c:	e12fff1e 	bx	lr
  6123a0:	00873138 	.word	0x00873138
  6123a4:	0000256c 	.word	0x0000256c
