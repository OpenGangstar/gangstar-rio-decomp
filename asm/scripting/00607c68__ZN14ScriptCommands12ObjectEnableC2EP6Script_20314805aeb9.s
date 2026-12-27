/* _ZN14ScriptCommands12ObjectEnableC2EP6Script
 * ScriptCommands::ObjectEnable::ObjectEnable(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10118
 * Address: 0x00607c68  Size: 0x64
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 10118
 * Status: analysis listing
 */

00607c68 <_ZN14ScriptCommands12ObjectEnableC2EP6Script>:
  607c68:	e59f2050 	ldr	r2, [pc, #80]	; 607cc0 <_ZN14ScriptCommands12ObjectEnableC2EP6Script+0x58>
  607c6c:	e92d0030 	push	{r4, r5}
  607c70:	e59fc04c 	ldr	ip, [pc, #76]	; 607cc4 <_ZN14ScriptCommands12ObjectEnableC2EP6Script+0x5c>
  607c74:	e59f504c 	ldr	r5, [pc, #76]	; 607cc8 <_ZN14ScriptCommands12ObjectEnableC2EP6Script+0x60>
  607c78:	e08f2002 	add	r2, pc, r2
  607c7c:	e3a04000 	mov	r4, #0	; 0x0
  607c80:	e5801004 	str	r1, [r0, #4]
  607c84:	e792c00c 	ldr	ip, [r2, ip]
  607c88:	e7925005 	ldr	r5, [r2, r5]
  607c8c:	e5c0401d 	strb	r4, [r0, #29]
  607c90:	e28c2040 	add	r2, ip, #64	; 0x40
  607c94:	e285500c 	add	r5, r5, #12	; 0xc
  607c98:	e28cc008 	add	ip, ip, #8	; 0x8
  607c9c:	e5805018 	str	r5, [r0, #24]
  607ca0:	e5802008 	str	r2, [r0, #8]
  607ca4:	e580c000 	str	ip, [r0]
  607ca8:	e580400c 	str	r4, [r0, #12]
  607cac:	e5c0401c 	strb	r4, [r0, #28]
  607cb0:	e5805010 	str	r5, [r0, #16]
  607cb4:	e5805014 	str	r5, [r0, #20]
  607cb8:	e8bd0030 	pop	{r4, r5}
  607cbc:	e12fff1e 	bx	lr
  607cc0:	0087d82c 	.word	0x0087d82c
  607cc4:	00002ac8 	.word	0x00002ac8
  607cc8:	000041b8 	.word	0x000041b8
