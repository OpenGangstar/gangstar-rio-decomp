/* _ZN14ScriptCommands13ObjectDisableC1EP6Script
 * ScriptCommands::ObjectDisable::ObjectDisable(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 31365
 * Address: 0x00607b0c  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 31365
 * Status: analysis listing
 */

00607b0c <_ZN14ScriptCommands13ObjectDisableC1EP6Script>:
  607b0c:	e59f2040 	ldr	r2, [pc, #64]	; 607b54 <_ZN14ScriptCommands13ObjectDisableC1EP6Script+0x48>
  607b10:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  607b14:	e59fc03c 	ldr	ip, [pc, #60]	; 607b58 <_ZN14ScriptCommands13ObjectDisableC1EP6Script+0x4c>
  607b18:	e59f403c 	ldr	r4, [pc, #60]	; 607b5c <_ZN14ScriptCommands13ObjectDisableC1EP6Script+0x50>
  607b1c:	e08f2002 	add	r2, pc, r2
  607b20:	e5801004 	str	r1, [r0, #4]
  607b24:	e792c00c 	ldr	ip, [r2, ip]
  607b28:	e7924004 	ldr	r4, [r2, r4]
  607b2c:	e3a02000 	mov	r2, #0	; 0x0
  607b30:	e580200c 	str	r2, [r0, #12]
  607b34:	e28c2040 	add	r2, ip, #64	; 0x40
  607b38:	e284400c 	add	r4, r4, #12	; 0xc
  607b3c:	e28cc008 	add	ip, ip, #8	; 0x8
  607b40:	e5804010 	str	r4, [r0, #16]
  607b44:	e5802008 	str	r2, [r0, #8]
  607b48:	e580c000 	str	ip, [r0]
  607b4c:	e8bd0010 	pop	{r4}
  607b50:	e12fff1e 	bx	lr
  607b54:	0087d988 	.word	0x0087d988
  607b58:	00003ecc 	.word	0x00003ecc
  607b5c:	000041b8 	.word	0x000041b8
