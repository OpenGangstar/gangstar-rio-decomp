/* _ZN14ScriptCommands20ObjectSetInteractionC2EP6Script
 * ScriptCommands::ObjectSetInteraction::ObjectSetInteraction(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12651
 * Address: 0x00609814  Size: 0x68
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 12651
 * Status: analysis listing
 */

00609814 <_ZN14ScriptCommands20ObjectSetInteractionC2EP6Script>:
  609814:	e59fc054 	ldr	ip, [pc, #84]	; 609870 <_ZN14ScriptCommands20ObjectSetInteractionC2EP6Script+0x5c>
  609818:	e3a02000 	mov	r2, #0	; 0x0
  60981c:	e92d0030 	push	{r4, r5}
  609820:	e59f504c 	ldr	r5, [pc, #76]	; 609874 <_ZN14ScriptCommands20ObjectSetInteractionC2EP6Script+0x60>
  609824:	e59f404c 	ldr	r4, [pc, #76]	; 609878 <_ZN14ScriptCommands20ObjectSetInteractionC2EP6Script+0x64>
  609828:	e08fc00c 	add	ip, pc, ip
  60982c:	e5801004 	str	r1, [r0, #4]
  609830:	e79c5005 	ldr	r5, [ip, r5]
  609834:	e79c4004 	ldr	r4, [ip, r4]
  609838:	e285500c 	add	r5, r5, #12	; 0xc
  60983c:	e5802024 	str	r2, [r0, #36]
  609840:	e2841040 	add	r1, r4, #64	; 0x40
  609844:	e5805020 	str	r5, [r0, #32]
  609848:	e2844008 	add	r4, r4, #8	; 0x8
  60984c:	e5801008 	str	r1, [r0, #8]
  609850:	e5804000 	str	r4, [r0]
  609854:	e580200c 	str	r2, [r0, #12]
  609858:	e5802010 	str	r2, [r0, #16]
  60985c:	e5802014 	str	r2, [r0, #20]
  609860:	e5802018 	str	r2, [r0, #24]
  609864:	e580201c 	str	r2, [r0, #28]
  609868:	e8bd0030 	pop	{r4, r5}
  60986c:	e12fff1e 	bx	lr
  609870:	0087bc7c 	.word	0x0087bc7c
  609874:	000041b8 	.word	0x000041b8
  609878:	00004378 	.word	0x00004378
