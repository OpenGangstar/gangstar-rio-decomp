/* _ZN14ScriptCommands18VehicleEnableRadioC1EP6Script
 * ScriptCommands::VehicleEnableRadio::VehicleEnableRadio(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 653
 * Address: 0x00603708  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 653
 * Status: analysis listing
 */

00603708 <_ZN14ScriptCommands18VehicleEnableRadioC1EP6Script>:
  603708:	e59fc034 	ldr	ip, [pc, #52]	; 603744 <_ZN14ScriptCommands18VehicleEnableRadioC1EP6Script+0x3c>
  60370c:	e59f2034 	ldr	r2, [pc, #52]	; 603748 <_ZN14ScriptCommands18VehicleEnableRadioC1EP6Script+0x40>
  603710:	e08fc00c 	add	ip, pc, ip
  603714:	e5801004 	str	r1, [r0, #4]
  603718:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  60371c:	e79c2002 	ldr	r2, [ip, r2]
  603720:	e3a04000 	mov	r4, #0	; 0x0
  603724:	e5c04010 	strb	r4, [r0, #16]
  603728:	e2821040 	add	r1, r2, #64	; 0x40
  60372c:	e580400c 	str	r4, [r0, #12]
  603730:	e2822008 	add	r2, r2, #8	; 0x8
  603734:	e5801008 	str	r1, [r0, #8]
  603738:	e5802000 	str	r2, [r0]
  60373c:	e8bd0010 	pop	{r4}
  603740:	e12fff1e 	bx	lr
  603744:	00881d94 	.word	0x00881d94
  603748:	00003f34 	.word	0x00003f34
