/* _ZN14ScriptCommands32PlayerWaitForTargetInSniperSightC1EP6Script
 * ScriptCommands::PlayerWaitForTargetInSniperSight::PlayerWaitForTargetInSniperSight(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19974
 * Address: 0x0060bf38  Size: 0x58
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 19974
 * Status: analysis listing
 */

0060bf38 <_ZN14ScriptCommands32PlayerWaitForTargetInSniperSightC1EP6Script>:
  60bf38:	e59f2044 	ldr	r2, [pc, #68]	; 60bf84 <_ZN14ScriptCommands32PlayerWaitForTargetInSniperSightC1EP6Script+0x4c>
  60bf3c:	e92d0030 	push	{r4, r5}
  60bf40:	e59fc040 	ldr	ip, [pc, #64]	; 60bf88 <_ZN14ScriptCommands32PlayerWaitForTargetInSniperSightC1EP6Script+0x50>
  60bf44:	e59f4040 	ldr	r4, [pc, #64]	; 60bf8c <_ZN14ScriptCommands32PlayerWaitForTargetInSniperSightC1EP6Script+0x54>
  60bf48:	e08f2002 	add	r2, pc, r2
  60bf4c:	e3a05000 	mov	r5, #0	; 0x0
  60bf50:	e5801004 	str	r1, [r0, #4]
  60bf54:	e792c00c 	ldr	ip, [r2, ip]
  60bf58:	e7924004 	ldr	r4, [r2, r4]
  60bf5c:	e5c05010 	strb	r5, [r0, #16]
  60bf60:	e28c2040 	add	r2, ip, #64	; 0x40
  60bf64:	e284400c 	add	r4, r4, #12	; 0xc
  60bf68:	e28cc008 	add	ip, ip, #8	; 0x8
  60bf6c:	e5804014 	str	r4, [r0, #20]
  60bf70:	e5802008 	str	r2, [r0, #8]
  60bf74:	e580c000 	str	ip, [r0]
  60bf78:	e580500c 	str	r5, [r0, #12]
  60bf7c:	e8bd0030 	pop	{r4, r5}
  60bf80:	e12fff1e 	bx	lr
  60bf84:	0087955c 	.word	0x0087955c
  60bf88:	00001a58 	.word	0x00001a58
  60bf8c:	000041b8 	.word	0x000041b8
