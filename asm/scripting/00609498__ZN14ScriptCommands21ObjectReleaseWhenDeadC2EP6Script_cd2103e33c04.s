/* _ZN14ScriptCommands21ObjectReleaseWhenDeadC2EP6Script
 * ScriptCommands::ObjectReleaseWhenDead::ObjectReleaseWhenDead(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34623
 * Address: 0x00609498  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 34623
 * Status: analysis listing
 */

00609498 <_ZN14ScriptCommands21ObjectReleaseWhenDeadC2EP6Script>:
  609498:	e59f2040 	ldr	r2, [pc, #64]	; 6094e0 <_ZN14ScriptCommands21ObjectReleaseWhenDeadC2EP6Script+0x48>
  60949c:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  6094a0:	e59fc03c 	ldr	ip, [pc, #60]	; 6094e4 <_ZN14ScriptCommands21ObjectReleaseWhenDeadC2EP6Script+0x4c>
  6094a4:	e59f403c 	ldr	r4, [pc, #60]	; 6094e8 <_ZN14ScriptCommands21ObjectReleaseWhenDeadC2EP6Script+0x50>
  6094a8:	e08f2002 	add	r2, pc, r2
  6094ac:	e5801004 	str	r1, [r0, #4]
  6094b0:	e792c00c 	ldr	ip, [r2, ip]
  6094b4:	e7924004 	ldr	r4, [r2, r4]
  6094b8:	e3a02000 	mov	r2, #0	; 0x0
  6094bc:	e580200c 	str	r2, [r0, #12]
  6094c0:	e28c2040 	add	r2, ip, #64	; 0x40
  6094c4:	e284400c 	add	r4, r4, #12	; 0xc
  6094c8:	e28cc008 	add	ip, ip, #8	; 0x8
  6094cc:	e5804010 	str	r4, [r0, #16]
  6094d0:	e5802008 	str	r2, [r0, #8]
  6094d4:	e580c000 	str	ip, [r0]
  6094d8:	e8bd0010 	pop	{r4}
  6094dc:	e12fff1e 	bx	lr
  6094e0:	0087bffc 	.word	0x0087bffc
  6094e4:	000047a0 	.word	0x000047a0
  6094e8:	000041b8 	.word	0x000041b8
