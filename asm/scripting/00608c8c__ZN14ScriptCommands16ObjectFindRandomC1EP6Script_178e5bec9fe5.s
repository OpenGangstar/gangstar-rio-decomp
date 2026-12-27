/* _ZN14ScriptCommands16ObjectFindRandomC1EP6Script
 * ScriptCommands::ObjectFindRandom::ObjectFindRandom(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17040
 * Address: 0x00608c8c  Size: 0x60
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 17040
 * Status: analysis listing
 */

00608c8c <_ZN14ScriptCommands16ObjectFindRandomC1EP6Script>:
  608c8c:	e59f204c 	ldr	r2, [pc, #76]	; 608ce0 <_ZN14ScriptCommands16ObjectFindRandomC1EP6Script+0x54>
  608c90:	e92d0030 	push	{r4, r5}
  608c94:	e59fc048 	ldr	ip, [pc, #72]	; 608ce4 <_ZN14ScriptCommands16ObjectFindRandomC1EP6Script+0x58>
  608c98:	e59f5048 	ldr	r5, [pc, #72]	; 608ce8 <_ZN14ScriptCommands16ObjectFindRandomC1EP6Script+0x5c>
  608c9c:	e08f2002 	add	r2, pc, r2
  608ca0:	e3a04000 	mov	r4, #0	; 0x0
  608ca4:	e5801004 	str	r1, [r0, #4]
  608ca8:	e792c00c 	ldr	ip, [r2, ip]
  608cac:	e7925005 	ldr	r5, [r2, r5]
  608cb0:	e580401c 	str	r4, [r0, #28]
  608cb4:	e28c2040 	add	r2, ip, #64	; 0x40
  608cb8:	e285500c 	add	r5, r5, #12	; 0xc
  608cbc:	e28cc008 	add	ip, ip, #8	; 0x8
  608cc0:	e5805018 	str	r5, [r0, #24]
  608cc4:	e5802008 	str	r2, [r0, #8]
  608cc8:	e580c000 	str	ip, [r0]
  608ccc:	e580400c 	str	r4, [r0, #12]
  608cd0:	e5804014 	str	r4, [r0, #20]
  608cd4:	e5805010 	str	r5, [r0, #16]
  608cd8:	e8bd0030 	pop	{r4, r5}
  608cdc:	e12fff1e 	bx	lr
  608ce0:	0087c808 	.word	0x0087c808
  608ce4:	0000126c 	.word	0x0000126c
  608ce8:	000041b8 	.word	0x000041b8
