/* _ZN14ScriptCommands18VehicleEnableRadioC2EP6Script
 * ScriptCommands::VehicleEnableRadio::VehicleEnableRadio(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32851
 * Address: 0x006036c4  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 32851
 * Status: analysis listing
 */

006036c4 <_ZN14ScriptCommands18VehicleEnableRadioC2EP6Script>:
  6036c4:	e59fc034 	ldr	ip, [pc, #52]	; 603700 <_ZN14ScriptCommands18VehicleEnableRadioC2EP6Script+0x3c>
  6036c8:	e59f2034 	ldr	r2, [pc, #52]	; 603704 <_ZN14ScriptCommands18VehicleEnableRadioC2EP6Script+0x40>
  6036cc:	e08fc00c 	add	ip, pc, ip
  6036d0:	e5801004 	str	r1, [r0, #4]
  6036d4:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  6036d8:	e79c2002 	ldr	r2, [ip, r2]
  6036dc:	e3a04000 	mov	r4, #0	; 0x0
  6036e0:	e5c04010 	strb	r4, [r0, #16]
  6036e4:	e2821040 	add	r1, r2, #64	; 0x40
  6036e8:	e580400c 	str	r4, [r0, #12]
  6036ec:	e2822008 	add	r2, r2, #8	; 0x8
  6036f0:	e5801008 	str	r1, [r0, #8]
  6036f4:	e5802000 	str	r2, [r0]
  6036f8:	e8bd0010 	pop	{r4}
  6036fc:	e12fff1e 	bx	lr
  603700:	00881dd8 	.word	0x00881dd8
  603704:	00003f34 	.word	0x00003f34
