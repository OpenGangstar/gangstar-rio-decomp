/* _ZN14ScriptCommands14SystemPushMenuC2EP6Script
 * ScriptCommands::SystemPushMenu::SystemPushMenu(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7351
 * Address: 0x00612320  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 7351
 * Status: analysis listing
 */

00612320 <_ZN14ScriptCommands14SystemPushMenuC2EP6Script>:
  612320:	e59fc034 	ldr	ip, [pc, #52]	; 61235c <_ZN14ScriptCommands14SystemPushMenuC2EP6Script+0x3c>
  612324:	e59f2034 	ldr	r2, [pc, #52]	; 612360 <_ZN14ScriptCommands14SystemPushMenuC2EP6Script+0x40>
  612328:	e08fc00c 	add	ip, pc, ip
  61232c:	e5801004 	str	r1, [r0, #4]
  612330:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  612334:	e79c2002 	ldr	r2, [ip, r2]
  612338:	e3a04000 	mov	r4, #0	; 0x0
  61233c:	e5804010 	str	r4, [r0, #16]
  612340:	e2821040 	add	r1, r2, #64	; 0x40
  612344:	e580400c 	str	r4, [r0, #12]
  612348:	e2822008 	add	r2, r2, #8	; 0x8
  61234c:	e5801008 	str	r1, [r0, #8]
  612350:	e5802000 	str	r2, [r0]
  612354:	e8bd0010 	pop	{r4}
  612358:	e12fff1e 	bx	lr
  61235c:	0087317c 	.word	0x0087317c
  612360:	0000256c 	.word	0x0000256c
