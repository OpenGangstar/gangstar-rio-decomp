/* _ZN14ScriptCommands13ObjectCatchUpC2EP6Script
 * ScriptCommands::ObjectCatchUp::ObjectCatchUp(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 11572
 * Address: 0x00607868  Size: 0x64
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 11572
 * Status: analysis listing
 */

00607868 <_ZN14ScriptCommands13ObjectCatchUpC2EP6Script>:
  607868:	e59f2050 	ldr	r2, [pc, #80]	; 6078c0 <_ZN14ScriptCommands13ObjectCatchUpC2EP6Script+0x58>
  60786c:	e3a0c000 	mov	ip, #0	; 0x0
  607870:	e92d0030 	push	{r4, r5}
  607874:	e59f5048 	ldr	r5, [pc, #72]	; 6078c4 <_ZN14ScriptCommands13ObjectCatchUpC2EP6Script+0x5c>
  607878:	e59f4048 	ldr	r4, [pc, #72]	; 6078c8 <_ZN14ScriptCommands13ObjectCatchUpC2EP6Script+0x60>
  60787c:	e08f2002 	add	r2, pc, r2
  607880:	e5801004 	str	r1, [r0, #4]
  607884:	e7925005 	ldr	r5, [r2, r5]
  607888:	e7924004 	ldr	r4, [r2, r4]
  60788c:	e285500c 	add	r5, r5, #12	; 0xc
  607890:	e580c018 	str	ip, [r0, #24]
  607894:	e2842040 	add	r2, r4, #64	; 0x40
  607898:	e5805020 	str	r5, [r0, #32]
  60789c:	e2844008 	add	r4, r4, #8	; 0x8
  6078a0:	e5802008 	str	r2, [r0, #8]
  6078a4:	e5804000 	str	r4, [r0]
  6078a8:	e580c00c 	str	ip, [r0, #12]
  6078ac:	e580c010 	str	ip, [r0, #16]
  6078b0:	e580c014 	str	ip, [r0, #20]
  6078b4:	e580501c 	str	r5, [r0, #28]
  6078b8:	e8bd0030 	pop	{r4, r5}
  6078bc:	e12fff1e 	bx	lr
  6078c0:	0087dc28 	.word	0x0087dc28
  6078c4:	000041b8 	.word	0x000041b8
  6078c8:	0000171c 	.word	0x0000171c
