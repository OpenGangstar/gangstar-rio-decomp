/* _ZN14ScriptCommands17ObjectSetPropertyC2EP6Script
 * ScriptCommands::ObjectSetProperty::ObjectSetProperty(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23076
 * Address: 0x006099d0  Size: 0x5c
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 23076
 * Status: analysis listing
 */

006099d0 <_ZN14ScriptCommands17ObjectSetPropertyC2EP6Script>:
  6099d0:	e59f2048 	ldr	r2, [pc, #72]	; 609a20 <_ZN14ScriptCommands17ObjectSetPropertyC2EP6Script+0x50>
  6099d4:	e92d0030 	push	{r4, r5}
  6099d8:	e59fc044 	ldr	ip, [pc, #68]	; 609a24 <_ZN14ScriptCommands17ObjectSetPropertyC2EP6Script+0x54>
  6099dc:	e59f5044 	ldr	r5, [pc, #68]	; 609a28 <_ZN14ScriptCommands17ObjectSetPropertyC2EP6Script+0x58>
  6099e0:	e08f2002 	add	r2, pc, r2
  6099e4:	e3a04000 	mov	r4, #0	; 0x0
  6099e8:	e5801004 	str	r1, [r0, #4]
  6099ec:	e792c00c 	ldr	ip, [r2, ip]
  6099f0:	e7925005 	ldr	r5, [r2, r5]
  6099f4:	e5804018 	str	r4, [r0, #24]
  6099f8:	e28c2040 	add	r2, ip, #64	; 0x40
  6099fc:	e285500c 	add	r5, r5, #12	; 0xc
  609a00:	e28cc008 	add	ip, ip, #8	; 0x8
  609a04:	e5805014 	str	r5, [r0, #20]
  609a08:	e5802008 	str	r2, [r0, #8]
  609a0c:	e580c000 	str	ip, [r0]
  609a10:	e580400c 	str	r4, [r0, #12]
  609a14:	e5804010 	str	r4, [r0, #16]
  609a18:	e8bd0030 	pop	{r4, r5}
  609a1c:	e12fff1e 	bx	lr
  609a20:	0087bac4 	.word	0x0087bac4
  609a24:	0000354c 	.word	0x0000354c
  609a28:	000041b8 	.word	0x000041b8
