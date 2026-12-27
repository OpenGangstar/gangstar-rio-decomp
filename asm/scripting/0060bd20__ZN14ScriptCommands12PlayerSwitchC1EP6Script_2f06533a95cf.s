/* _ZN14ScriptCommands12PlayerSwitchC1EP6Script
 * ScriptCommands::PlayerSwitch::PlayerSwitch(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34248
 * Address: 0x0060bd20  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 34248
 * Status: analysis listing
 */

0060bd20 <_ZN14ScriptCommands12PlayerSwitchC1EP6Script>:
  60bd20:	e59f2040 	ldr	r2, [pc, #64]	; 60bd68 <_ZN14ScriptCommands12PlayerSwitchC1EP6Script+0x48>
  60bd24:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  60bd28:	e59fc03c 	ldr	ip, [pc, #60]	; 60bd6c <_ZN14ScriptCommands12PlayerSwitchC1EP6Script+0x4c>
  60bd2c:	e59f403c 	ldr	r4, [pc, #60]	; 60bd70 <_ZN14ScriptCommands12PlayerSwitchC1EP6Script+0x50>
  60bd30:	e08f2002 	add	r2, pc, r2
  60bd34:	e5801004 	str	r1, [r0, #4]
  60bd38:	e792c00c 	ldr	ip, [r2, ip]
  60bd3c:	e7924004 	ldr	r4, [r2, r4]
  60bd40:	e3a02000 	mov	r2, #0	; 0x0
  60bd44:	e580200c 	str	r2, [r0, #12]
  60bd48:	e28c2040 	add	r2, ip, #64	; 0x40
  60bd4c:	e284400c 	add	r4, r4, #12	; 0xc
  60bd50:	e28cc008 	add	ip, ip, #8	; 0x8
  60bd54:	e5804010 	str	r4, [r0, #16]
  60bd58:	e5802008 	str	r2, [r0, #8]
  60bd5c:	e580c000 	str	ip, [r0]
  60bd60:	e8bd0010 	pop	{r4}
  60bd64:	e12fff1e 	bx	lr
  60bd68:	00879774 	.word	0x00879774
  60bd6c:	000036ac 	.word	0x000036ac
  60bd70:	000041b8 	.word	0x000041b8
