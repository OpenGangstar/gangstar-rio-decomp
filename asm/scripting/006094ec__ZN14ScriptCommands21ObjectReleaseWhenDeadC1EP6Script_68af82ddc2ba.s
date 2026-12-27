/* _ZN14ScriptCommands21ObjectReleaseWhenDeadC1EP6Script
 * ScriptCommands::ObjectReleaseWhenDead::ObjectReleaseWhenDead(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18906
 * Address: 0x006094ec  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 18906
 * Status: analysis listing
 */

006094ec <_ZN14ScriptCommands21ObjectReleaseWhenDeadC1EP6Script>:
  6094ec:	e59f2040 	ldr	r2, [pc, #64]	; 609534 <_ZN14ScriptCommands21ObjectReleaseWhenDeadC1EP6Script+0x48>
  6094f0:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  6094f4:	e59fc03c 	ldr	ip, [pc, #60]	; 609538 <_ZN14ScriptCommands21ObjectReleaseWhenDeadC1EP6Script+0x4c>
  6094f8:	e59f403c 	ldr	r4, [pc, #60]	; 60953c <_ZN14ScriptCommands21ObjectReleaseWhenDeadC1EP6Script+0x50>
  6094fc:	e08f2002 	add	r2, pc, r2
  609500:	e5801004 	str	r1, [r0, #4]
  609504:	e792c00c 	ldr	ip, [r2, ip]
  609508:	e7924004 	ldr	r4, [r2, r4]
  60950c:	e3a02000 	mov	r2, #0	; 0x0
  609510:	e580200c 	str	r2, [r0, #12]
  609514:	e28c2040 	add	r2, ip, #64	; 0x40
  609518:	e284400c 	add	r4, r4, #12	; 0xc
  60951c:	e28cc008 	add	ip, ip, #8	; 0x8
  609520:	e5804010 	str	r4, [r0, #16]
  609524:	e5802008 	str	r2, [r0, #8]
  609528:	e580c000 	str	ip, [r0]
  60952c:	e8bd0010 	pop	{r4}
  609530:	e12fff1e 	bx	lr
  609534:	0087bfa8 	.word	0x0087bfa8
  609538:	000047a0 	.word	0x000047a0
  60953c:	000041b8 	.word	0x000041b8
