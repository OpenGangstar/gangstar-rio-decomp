/* _ZN14ScriptCommands15SystemCloseMenuC1EP6Script
 * ScriptCommands::SystemCloseMenu::SystemCloseMenu(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23316
 * Address: 0x00613974  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 23316
 * Status: analysis listing
 */

00613974 <_ZN14ScriptCommands15SystemCloseMenuC1EP6Script>:
  613974:	e59f2040 	ldr	r2, [pc, #64]	; 6139bc <_ZN14ScriptCommands15SystemCloseMenuC1EP6Script+0x48>
  613978:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  61397c:	e59fc03c 	ldr	ip, [pc, #60]	; 6139c0 <_ZN14ScriptCommands15SystemCloseMenuC1EP6Script+0x4c>
  613980:	e59f403c 	ldr	r4, [pc, #60]	; 6139c4 <_ZN14ScriptCommands15SystemCloseMenuC1EP6Script+0x50>
  613984:	e08f2002 	add	r2, pc, r2
  613988:	e5801004 	str	r1, [r0, #4]
  61398c:	e792c00c 	ldr	ip, [r2, ip]
  613990:	e7924004 	ldr	r4, [r2, r4]
  613994:	e3a02000 	mov	r2, #0	; 0x0
  613998:	e580200c 	str	r2, [r0, #12]
  61399c:	e28c2040 	add	r2, ip, #64	; 0x40
  6139a0:	e284400c 	add	r4, r4, #12	; 0xc
  6139a4:	e28cc008 	add	ip, ip, #8	; 0x8
  6139a8:	e5804010 	str	r4, [r0, #16]
  6139ac:	e5802008 	str	r2, [r0, #8]
  6139b0:	e580c000 	str	ip, [r0]
  6139b4:	e8bd0010 	pop	{r4}
  6139b8:	e12fff1e 	bx	lr
  6139bc:	00871b20 	.word	0x00871b20
  6139c0:	00000df4 	.word	0x00000df4
  6139c4:	000041b8 	.word	0x000041b8
