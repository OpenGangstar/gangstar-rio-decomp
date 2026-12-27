/* _ZN14ScriptCommands32PlayerWaitForTargetInSniperSightC2EP6Script
 * ScriptCommands::PlayerWaitForTargetInSniperSight::PlayerWaitForTargetInSniperSight(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29335
 * Address: 0x0060bee0  Size: 0x58
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 29335
 * Status: analysis listing
 */

0060bee0 <_ZN14ScriptCommands32PlayerWaitForTargetInSniperSightC2EP6Script>:
  60bee0:	e59f2044 	ldr	r2, [pc, #68]	; 60bf2c <_ZN14ScriptCommands32PlayerWaitForTargetInSniperSightC2EP6Script+0x4c>
  60bee4:	e92d0030 	push	{r4, r5}
  60bee8:	e59fc040 	ldr	ip, [pc, #64]	; 60bf30 <_ZN14ScriptCommands32PlayerWaitForTargetInSniperSightC2EP6Script+0x50>
  60beec:	e59f4040 	ldr	r4, [pc, #64]	; 60bf34 <_ZN14ScriptCommands32PlayerWaitForTargetInSniperSightC2EP6Script+0x54>
  60bef0:	e08f2002 	add	r2, pc, r2
  60bef4:	e3a05000 	mov	r5, #0	; 0x0
  60bef8:	e5801004 	str	r1, [r0, #4]
  60befc:	e792c00c 	ldr	ip, [r2, ip]
  60bf00:	e7924004 	ldr	r4, [r2, r4]
  60bf04:	e5c05010 	strb	r5, [r0, #16]
  60bf08:	e28c2040 	add	r2, ip, #64	; 0x40
  60bf0c:	e284400c 	add	r4, r4, #12	; 0xc
  60bf10:	e28cc008 	add	ip, ip, #8	; 0x8
  60bf14:	e5804014 	str	r4, [r0, #20]
  60bf18:	e5802008 	str	r2, [r0, #8]
  60bf1c:	e580c000 	str	ip, [r0]
  60bf20:	e580500c 	str	r5, [r0, #12]
  60bf24:	e8bd0030 	pop	{r4, r5}
  60bf28:	e12fff1e 	bx	lr
  60bf2c:	008795b4 	.word	0x008795b4
  60bf30:	00001a58 	.word	0x00001a58
  60bf34:	000041b8 	.word	0x000041b8
