/* _ZN14ScriptCommands16ObjectFindRandomC2EP6Script
 * ScriptCommands::ObjectFindRandom::ObjectFindRandom(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17241
 * Address: 0x00608c2c  Size: 0x60
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 17241
 * Status: analysis listing
 */

00608c2c <_ZN14ScriptCommands16ObjectFindRandomC2EP6Script>:
  608c2c:	e59f204c 	ldr	r2, [pc, #76]	; 608c80 <_ZN14ScriptCommands16ObjectFindRandomC2EP6Script+0x54>
  608c30:	e92d0030 	push	{r4, r5}
  608c34:	e59fc048 	ldr	ip, [pc, #72]	; 608c84 <_ZN14ScriptCommands16ObjectFindRandomC2EP6Script+0x58>
  608c38:	e59f5048 	ldr	r5, [pc, #72]	; 608c88 <_ZN14ScriptCommands16ObjectFindRandomC2EP6Script+0x5c>
  608c3c:	e08f2002 	add	r2, pc, r2
  608c40:	e3a04000 	mov	r4, #0	; 0x0
  608c44:	e5801004 	str	r1, [r0, #4]
  608c48:	e792c00c 	ldr	ip, [r2, ip]
  608c4c:	e7925005 	ldr	r5, [r2, r5]
  608c50:	e580401c 	str	r4, [r0, #28]
  608c54:	e28c2040 	add	r2, ip, #64	; 0x40
  608c58:	e285500c 	add	r5, r5, #12	; 0xc
  608c5c:	e28cc008 	add	ip, ip, #8	; 0x8
  608c60:	e5805018 	str	r5, [r0, #24]
  608c64:	e5802008 	str	r2, [r0, #8]
  608c68:	e580c000 	str	ip, [r0]
  608c6c:	e580400c 	str	r4, [r0, #12]
  608c70:	e5804014 	str	r4, [r0, #20]
  608c74:	e5805010 	str	r5, [r0, #16]
  608c78:	e8bd0030 	pop	{r4, r5}
  608c7c:	e12fff1e 	bx	lr
  608c80:	0087c868 	.word	0x0087c868
  608c84:	0000126c 	.word	0x0000126c
  608c88:	000041b8 	.word	0x000041b8
