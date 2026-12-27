/* _ZN14ScriptCommands13ObjectPlaySFXC2EP6Script
 * ScriptCommands::ObjectPlaySFX::ObjectPlaySFX(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13886
 * Address: 0x0060b2a8  Size: 0x58
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 13886
 * Status: analysis listing
 */

0060b2a8 <_ZN14ScriptCommands13ObjectPlaySFXC2EP6Script>:
  60b2a8:	e59f2044 	ldr	r2, [pc, #68]	; 60b2f4 <_ZN14ScriptCommands13ObjectPlaySFXC2EP6Script+0x4c>
  60b2ac:	e92d0030 	push	{r4, r5}
  60b2b0:	e59fc040 	ldr	ip, [pc, #64]	; 60b2f8 <_ZN14ScriptCommands13ObjectPlaySFXC2EP6Script+0x50>
  60b2b4:	e59f4040 	ldr	r4, [pc, #64]	; 60b2fc <_ZN14ScriptCommands13ObjectPlaySFXC2EP6Script+0x54>
  60b2b8:	e08f2002 	add	r2, pc, r2
  60b2bc:	e3a05000 	mov	r5, #0	; 0x0
  60b2c0:	e5801004 	str	r1, [r0, #4]
  60b2c4:	e792c00c 	ldr	ip, [r2, ip]
  60b2c8:	e7924004 	ldr	r4, [r2, r4]
  60b2cc:	e5805010 	str	r5, [r0, #16]
  60b2d0:	e28c2040 	add	r2, ip, #64	; 0x40
  60b2d4:	e284400c 	add	r4, r4, #12	; 0xc
  60b2d8:	e28cc008 	add	ip, ip, #8	; 0x8
  60b2dc:	e5804014 	str	r4, [r0, #20]
  60b2e0:	e5802008 	str	r2, [r0, #8]
  60b2e4:	e580c000 	str	ip, [r0]
  60b2e8:	e580500c 	str	r5, [r0, #12]
  60b2ec:	e8bd0030 	pop	{r4, r5}
  60b2f0:	e12fff1e 	bx	lr
  60b2f4:	0087a1ec 	.word	0x0087a1ec
  60b2f8:	00000eac 	.word	0x00000eac
  60b2fc:	000041b8 	.word	0x000041b8
