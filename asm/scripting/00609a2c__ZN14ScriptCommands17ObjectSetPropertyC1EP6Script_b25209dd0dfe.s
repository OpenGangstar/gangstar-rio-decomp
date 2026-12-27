/* _ZN14ScriptCommands17ObjectSetPropertyC1EP6Script
 * ScriptCommands::ObjectSetProperty::ObjectSetProperty(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25772
 * Address: 0x00609a2c  Size: 0x5c
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 25772
 * Status: analysis listing
 */

00609a2c <_ZN14ScriptCommands17ObjectSetPropertyC1EP6Script>:
  609a2c:	e59f2048 	ldr	r2, [pc, #72]	; 609a7c <_ZN14ScriptCommands17ObjectSetPropertyC1EP6Script+0x50>
  609a30:	e92d0030 	push	{r4, r5}
  609a34:	e59fc044 	ldr	ip, [pc, #68]	; 609a80 <_ZN14ScriptCommands17ObjectSetPropertyC1EP6Script+0x54>
  609a38:	e59f5044 	ldr	r5, [pc, #68]	; 609a84 <_ZN14ScriptCommands17ObjectSetPropertyC1EP6Script+0x58>
  609a3c:	e08f2002 	add	r2, pc, r2
  609a40:	e3a04000 	mov	r4, #0	; 0x0
  609a44:	e5801004 	str	r1, [r0, #4]
  609a48:	e792c00c 	ldr	ip, [r2, ip]
  609a4c:	e7925005 	ldr	r5, [r2, r5]
  609a50:	e5804018 	str	r4, [r0, #24]
  609a54:	e28c2040 	add	r2, ip, #64	; 0x40
  609a58:	e285500c 	add	r5, r5, #12	; 0xc
  609a5c:	e28cc008 	add	ip, ip, #8	; 0x8
  609a60:	e5805014 	str	r5, [r0, #20]
  609a64:	e5802008 	str	r2, [r0, #8]
  609a68:	e580c000 	str	ip, [r0]
  609a6c:	e580400c 	str	r4, [r0, #12]
  609a70:	e5804010 	str	r4, [r0, #16]
  609a74:	e8bd0030 	pop	{r4, r5}
  609a78:	e12fff1e 	bx	lr
  609a7c:	0087ba68 	.word	0x0087ba68
  609a80:	0000354c 	.word	0x0000354c
  609a84:	000041b8 	.word	0x000041b8
