/* _ZN14ScriptCommands7TimeSetC1EP6Script
 * ScriptCommands::TimeSet::TimeSet(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28232
 * Address: 0x00614718  Size: 0x48
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 28232
 * Status: analysis listing
 */

00614718 <_ZN14ScriptCommands7TimeSetC1EP6Script>:
  614718:	e59fc038 	ldr	ip, [pc, #56]	; 614758 <_ZN14ScriptCommands7TimeSetC1EP6Script+0x40>
  61471c:	e59f2038 	ldr	r2, [pc, #56]	; 61475c <_ZN14ScriptCommands7TimeSetC1EP6Script+0x44>
  614720:	e08fc00c 	add	ip, pc, ip
  614724:	e5801004 	str	r1, [r0, #4]
  614728:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  61472c:	e79c2002 	ldr	r2, [ip, r2]
  614730:	e3a04000 	mov	r4, #0	; 0x0
  614734:	e5804014 	str	r4, [r0, #20]
  614738:	e2821040 	add	r1, r2, #64	; 0x40
  61473c:	e580400c 	str	r4, [r0, #12]
  614740:	e2822008 	add	r2, r2, #8	; 0x8
  614744:	e5801008 	str	r1, [r0, #8]
  614748:	e5804010 	str	r4, [r0, #16]
  61474c:	e5802000 	str	r2, [r0]
  614750:	e8bd0010 	pop	{r4}
  614754:	e12fff1e 	bx	lr
  614758:	00870d84 	.word	0x00870d84
  61475c:	00001238 	.word	0x00001238
