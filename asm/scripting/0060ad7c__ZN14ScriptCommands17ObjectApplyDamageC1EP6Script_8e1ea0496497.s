/* _ZN14ScriptCommands17ObjectApplyDamageC1EP6Script
 * ScriptCommands::ObjectApplyDamage::ObjectApplyDamage(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 21777
 * Address: 0x0060ad7c  Size: 0x5c
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 21777
 * Status: analysis listing
 */

0060ad7c <_ZN14ScriptCommands17ObjectApplyDamageC1EP6Script>:
  60ad7c:	e59f2048 	ldr	r2, [pc, #72]	; 60adcc <_ZN14ScriptCommands17ObjectApplyDamageC1EP6Script+0x50>
  60ad80:	e92d0030 	push	{r4, r5}
  60ad84:	e59fc044 	ldr	ip, [pc, #68]	; 60add0 <_ZN14ScriptCommands17ObjectApplyDamageC1EP6Script+0x54>
  60ad88:	e59f5044 	ldr	r5, [pc, #68]	; 60add4 <_ZN14ScriptCommands17ObjectApplyDamageC1EP6Script+0x58>
  60ad8c:	e08f2002 	add	r2, pc, r2
  60ad90:	e3a04000 	mov	r4, #0	; 0x0
  60ad94:	e5801004 	str	r1, [r0, #4]
  60ad98:	e792c00c 	ldr	ip, [r2, ip]
  60ad9c:	e7925005 	ldr	r5, [r2, r5]
  60ada0:	e5804014 	str	r4, [r0, #20]
  60ada4:	e28c2040 	add	r2, ip, #64	; 0x40
  60ada8:	e285500c 	add	r5, r5, #12	; 0xc
  60adac:	e28cc008 	add	ip, ip, #8	; 0x8
  60adb0:	e5805018 	str	r5, [r0, #24]
  60adb4:	e5802008 	str	r2, [r0, #8]
  60adb8:	e580c000 	str	ip, [r0]
  60adbc:	e580400c 	str	r4, [r0, #12]
  60adc0:	e5804010 	str	r4, [r0, #16]
  60adc4:	e8bd0030 	pop	{r4, r5}
  60adc8:	e12fff1e 	bx	lr
  60adcc:	0087a718 	.word	0x0087a718
  60add0:	00002b10 	.word	0x00002b10
  60add4:	000041b8 	.word	0x000041b8
