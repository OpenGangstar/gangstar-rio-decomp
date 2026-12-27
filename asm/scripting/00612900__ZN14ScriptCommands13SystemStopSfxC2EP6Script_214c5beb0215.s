/* _ZN14ScriptCommands13SystemStopSfxC2EP6Script
 * ScriptCommands::SystemStopSfx::SystemStopSfx(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17446
 * Address: 0x00612900  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 17446
 * Status: analysis listing
 */

00612900 <_ZN14ScriptCommands13SystemStopSfxC2EP6Script>:
  612900:	e59f2040 	ldr	r2, [pc, #64]	; 612948 <_ZN14ScriptCommands13SystemStopSfxC2EP6Script+0x48>
  612904:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  612908:	e59fc03c 	ldr	ip, [pc, #60]	; 61294c <_ZN14ScriptCommands13SystemStopSfxC2EP6Script+0x4c>
  61290c:	e59f403c 	ldr	r4, [pc, #60]	; 612950 <_ZN14ScriptCommands13SystemStopSfxC2EP6Script+0x50>
  612910:	e08f2002 	add	r2, pc, r2
  612914:	e5801004 	str	r1, [r0, #4]
  612918:	e792c00c 	ldr	ip, [r2, ip]
  61291c:	e7924004 	ldr	r4, [r2, r4]
  612920:	e3a02000 	mov	r2, #0	; 0x0
  612924:	e580200c 	str	r2, [r0, #12]
  612928:	e28c2040 	add	r2, ip, #64	; 0x40
  61292c:	e284400c 	add	r4, r4, #12	; 0xc
  612930:	e28cc008 	add	ip, ip, #8	; 0x8
  612934:	e5804010 	str	r4, [r0, #16]
  612938:	e5802008 	str	r2, [r0, #8]
  61293c:	e580c000 	str	ip, [r0]
  612940:	e8bd0010 	pop	{r4}
  612944:	e12fff1e 	bx	lr
  612948:	00872b94 	.word	0x00872b94
  61294c:	0000133c 	.word	0x0000133c
  612950:	000041b8 	.word	0x000041b8
