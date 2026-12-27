/* _ZN14ScriptCommands13ObjectCatchUpC1EP6Script
 * ScriptCommands::ObjectCatchUp::ObjectCatchUp(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18687
 * Address: 0x006078cc  Size: 0x64
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 18687
 * Status: analysis listing
 */

006078cc <_ZN14ScriptCommands13ObjectCatchUpC1EP6Script>:
  6078cc:	e59f2050 	ldr	r2, [pc, #80]	; 607924 <_ZN14ScriptCommands13ObjectCatchUpC1EP6Script+0x58>
  6078d0:	e3a0c000 	mov	ip, #0	; 0x0
  6078d4:	e92d0030 	push	{r4, r5}
  6078d8:	e59f5048 	ldr	r5, [pc, #72]	; 607928 <_ZN14ScriptCommands13ObjectCatchUpC1EP6Script+0x5c>
  6078dc:	e59f4048 	ldr	r4, [pc, #72]	; 60792c <_ZN14ScriptCommands13ObjectCatchUpC1EP6Script+0x60>
  6078e0:	e08f2002 	add	r2, pc, r2
  6078e4:	e5801004 	str	r1, [r0, #4]
  6078e8:	e7925005 	ldr	r5, [r2, r5]
  6078ec:	e7924004 	ldr	r4, [r2, r4]
  6078f0:	e285500c 	add	r5, r5, #12	; 0xc
  6078f4:	e580c018 	str	ip, [r0, #24]
  6078f8:	e2842040 	add	r2, r4, #64	; 0x40
  6078fc:	e5805020 	str	r5, [r0, #32]
  607900:	e2844008 	add	r4, r4, #8	; 0x8
  607904:	e5802008 	str	r2, [r0, #8]
  607908:	e5804000 	str	r4, [r0]
  60790c:	e580c00c 	str	ip, [r0, #12]
  607910:	e580c010 	str	ip, [r0, #16]
  607914:	e580c014 	str	ip, [r0, #20]
  607918:	e580501c 	str	r5, [r0, #28]
  60791c:	e8bd0030 	pop	{r4, r5}
  607920:	e12fff1e 	bx	lr
  607924:	0087dbc4 	.word	0x0087dbc4
  607928:	000041b8 	.word	0x000041b8
  60792c:	0000171c 	.word	0x0000171c
