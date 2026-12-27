/* _ZN14ScriptCommands20ObjectSetInteractionC1EP6Script
 * ScriptCommands::ObjectSetInteraction::ObjectSetInteraction(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 6158
 * Address: 0x0060987c  Size: 0x68
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 6158
 * Status: analysis listing
 */

0060987c <_ZN14ScriptCommands20ObjectSetInteractionC1EP6Script>:
  60987c:	e59fc054 	ldr	ip, [pc, #84]	; 6098d8 <_ZN14ScriptCommands20ObjectSetInteractionC1EP6Script+0x5c>
  609880:	e3a02000 	mov	r2, #0	; 0x0
  609884:	e92d0030 	push	{r4, r5}
  609888:	e59f504c 	ldr	r5, [pc, #76]	; 6098dc <_ZN14ScriptCommands20ObjectSetInteractionC1EP6Script+0x60>
  60988c:	e59f404c 	ldr	r4, [pc, #76]	; 6098e0 <_ZN14ScriptCommands20ObjectSetInteractionC1EP6Script+0x64>
  609890:	e08fc00c 	add	ip, pc, ip
  609894:	e5801004 	str	r1, [r0, #4]
  609898:	e79c5005 	ldr	r5, [ip, r5]
  60989c:	e79c4004 	ldr	r4, [ip, r4]
  6098a0:	e285500c 	add	r5, r5, #12	; 0xc
  6098a4:	e5802024 	str	r2, [r0, #36]
  6098a8:	e2841040 	add	r1, r4, #64	; 0x40
  6098ac:	e5805020 	str	r5, [r0, #32]
  6098b0:	e2844008 	add	r4, r4, #8	; 0x8
  6098b4:	e5801008 	str	r1, [r0, #8]
  6098b8:	e5804000 	str	r4, [r0]
  6098bc:	e580200c 	str	r2, [r0, #12]
  6098c0:	e5802010 	str	r2, [r0, #16]
  6098c4:	e5802014 	str	r2, [r0, #20]
  6098c8:	e5802018 	str	r2, [r0, #24]
  6098cc:	e580201c 	str	r2, [r0, #28]
  6098d0:	e8bd0030 	pop	{r4, r5}
  6098d4:	e12fff1e 	bx	lr
  6098d8:	0087bc14 	.word	0x0087bc14
  6098dc:	000041b8 	.word	0x000041b8
  6098e0:	00004378 	.word	0x00004378
