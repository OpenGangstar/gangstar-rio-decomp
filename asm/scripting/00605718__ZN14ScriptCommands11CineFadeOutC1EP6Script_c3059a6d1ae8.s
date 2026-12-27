/* _ZN14ScriptCommands11CineFadeOutC1EP6Script
 * ScriptCommands::CineFadeOut::CineFadeOut(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 30571
 * Address: 0x00605718  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 30571
 * Status: analysis listing
 */

00605718 <_ZN14ScriptCommands11CineFadeOutC1EP6Script>:
  605718:	e59fc034 	ldr	ip, [pc, #52]	; 605754 <_ZN14ScriptCommands11CineFadeOutC1EP6Script+0x3c>
  60571c:	e59f2034 	ldr	r2, [pc, #52]	; 605758 <_ZN14ScriptCommands11CineFadeOutC1EP6Script+0x40>
  605720:	e08fc00c 	add	ip, pc, ip
  605724:	e5801004 	str	r1, [r0, #4]
  605728:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  60572c:	e79c2002 	ldr	r2, [ip, r2]
  605730:	e3a04000 	mov	r4, #0	; 0x0
  605734:	e5804010 	str	r4, [r0, #16]
  605738:	e2821040 	add	r1, r2, #64	; 0x40
  60573c:	e580400c 	str	r4, [r0, #12]
  605740:	e2822008 	add	r2, r2, #8	; 0x8
  605744:	e5801008 	str	r1, [r0, #8]
  605748:	e5802000 	str	r2, [r0]
  60574c:	e8bd0010 	pop	{r4}
  605750:	e12fff1e 	bx	lr
  605754:	0087fd84 	.word	0x0087fd84
  605758:	00004060 	.word	0x00004060
