/* _ZN14ScriptCommands13SystemStopSfxC1EP6Script
 * ScriptCommands::SystemStopSfx::SystemStopSfx(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 6038
 * Address: 0x00612954  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 6038
 * Status: analysis listing
 */

00612954 <_ZN14ScriptCommands13SystemStopSfxC1EP6Script>:
  612954:	e59f2040 	ldr	r2, [pc, #64]	; 61299c <_ZN14ScriptCommands13SystemStopSfxC1EP6Script+0x48>
  612958:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  61295c:	e59fc03c 	ldr	ip, [pc, #60]	; 6129a0 <_ZN14ScriptCommands13SystemStopSfxC1EP6Script+0x4c>
  612960:	e59f403c 	ldr	r4, [pc, #60]	; 6129a4 <_ZN14ScriptCommands13SystemStopSfxC1EP6Script+0x50>
  612964:	e08f2002 	add	r2, pc, r2
  612968:	e5801004 	str	r1, [r0, #4]
  61296c:	e792c00c 	ldr	ip, [r2, ip]
  612970:	e7924004 	ldr	r4, [r2, r4]
  612974:	e3a02000 	mov	r2, #0	; 0x0
  612978:	e580200c 	str	r2, [r0, #12]
  61297c:	e28c2040 	add	r2, ip, #64	; 0x40
  612980:	e284400c 	add	r4, r4, #12	; 0xc
  612984:	e28cc008 	add	ip, ip, #8	; 0x8
  612988:	e5804010 	str	r4, [r0, #16]
  61298c:	e5802008 	str	r2, [r0, #8]
  612990:	e580c000 	str	ip, [r0]
  612994:	e8bd0010 	pop	{r4}
  612998:	e12fff1e 	bx	lr
  61299c:	00872b40 	.word	0x00872b40
  6129a0:	0000133c 	.word	0x0000133c
  6129a4:	000041b8 	.word	0x000041b8
