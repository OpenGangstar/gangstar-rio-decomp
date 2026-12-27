/* _ZN14ScriptCommands15SystemCloseMenuC2EP6Script
 * ScriptCommands::SystemCloseMenu::SystemCloseMenu(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 11009
 * Address: 0x00613920  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 11009
 * Status: analysis listing
 */

00613920 <_ZN14ScriptCommands15SystemCloseMenuC2EP6Script>:
  613920:	e59f2040 	ldr	r2, [pc, #64]	; 613968 <_ZN14ScriptCommands15SystemCloseMenuC2EP6Script+0x48>
  613924:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  613928:	e59fc03c 	ldr	ip, [pc, #60]	; 61396c <_ZN14ScriptCommands15SystemCloseMenuC2EP6Script+0x4c>
  61392c:	e59f403c 	ldr	r4, [pc, #60]	; 613970 <_ZN14ScriptCommands15SystemCloseMenuC2EP6Script+0x50>
  613930:	e08f2002 	add	r2, pc, r2
  613934:	e5801004 	str	r1, [r0, #4]
  613938:	e792c00c 	ldr	ip, [r2, ip]
  61393c:	e7924004 	ldr	r4, [r2, r4]
  613940:	e3a02000 	mov	r2, #0	; 0x0
  613944:	e580200c 	str	r2, [r0, #12]
  613948:	e28c2040 	add	r2, ip, #64	; 0x40
  61394c:	e284400c 	add	r4, r4, #12	; 0xc
  613950:	e28cc008 	add	ip, ip, #8	; 0x8
  613954:	e5804010 	str	r4, [r0, #16]
  613958:	e5802008 	str	r2, [r0, #8]
  61395c:	e580c000 	str	ip, [r0]
  613960:	e8bd0010 	pop	{r4}
  613964:	e12fff1e 	bx	lr
  613968:	00871b74 	.word	0x00871b74
  61396c:	00000df4 	.word	0x00000df4
  613970:	000041b8 	.word	0x000041b8
