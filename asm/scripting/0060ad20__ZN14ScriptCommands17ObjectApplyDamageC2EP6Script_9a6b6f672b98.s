/* _ZN14ScriptCommands17ObjectApplyDamageC2EP6Script
 * ScriptCommands::ObjectApplyDamage::ObjectApplyDamage(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29651
 * Address: 0x0060ad20  Size: 0x5c
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 29651
 * Status: analysis listing
 */

0060ad20 <_ZN14ScriptCommands17ObjectApplyDamageC2EP6Script>:
  60ad20:	e59f2048 	ldr	r2, [pc, #72]	; 60ad70 <_ZN14ScriptCommands17ObjectApplyDamageC2EP6Script+0x50>
  60ad24:	e92d0030 	push	{r4, r5}
  60ad28:	e59fc044 	ldr	ip, [pc, #68]	; 60ad74 <_ZN14ScriptCommands17ObjectApplyDamageC2EP6Script+0x54>
  60ad2c:	e59f5044 	ldr	r5, [pc, #68]	; 60ad78 <_ZN14ScriptCommands17ObjectApplyDamageC2EP6Script+0x58>
  60ad30:	e08f2002 	add	r2, pc, r2
  60ad34:	e3a04000 	mov	r4, #0	; 0x0
  60ad38:	e5801004 	str	r1, [r0, #4]
  60ad3c:	e792c00c 	ldr	ip, [r2, ip]
  60ad40:	e7925005 	ldr	r5, [r2, r5]
  60ad44:	e5804014 	str	r4, [r0, #20]
  60ad48:	e28c2040 	add	r2, ip, #64	; 0x40
  60ad4c:	e285500c 	add	r5, r5, #12	; 0xc
  60ad50:	e28cc008 	add	ip, ip, #8	; 0x8
  60ad54:	e5805018 	str	r5, [r0, #24]
  60ad58:	e5802008 	str	r2, [r0, #8]
  60ad5c:	e580c000 	str	ip, [r0]
  60ad60:	e580400c 	str	r4, [r0, #12]
  60ad64:	e5804010 	str	r4, [r0, #16]
  60ad68:	e8bd0030 	pop	{r4, r5}
  60ad6c:	e12fff1e 	bx	lr
  60ad70:	0087a774 	.word	0x0087a774
  60ad74:	00002b10 	.word	0x00002b10
  60ad78:	000041b8 	.word	0x000041b8
