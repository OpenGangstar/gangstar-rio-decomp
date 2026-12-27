/* _ZN14ScriptCommands27ObjectFindClosestCheckpointC1EP6Script
 * ScriptCommands::ObjectFindClosestCheckpoint::ObjectFindClosestCheckpoint(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26339
 * Address: 0x00608850  Size: 0x5c
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 26339
 * Status: analysis listing
 */

00608850 <_ZN14ScriptCommands27ObjectFindClosestCheckpointC1EP6Script>:
  608850:	e59f2048 	ldr	r2, [pc, #72]	; 6088a0 <_ZN14ScriptCommands27ObjectFindClosestCheckpointC1EP6Script+0x50>
  608854:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  608858:	e59fc044 	ldr	ip, [pc, #68]	; 6088a4 <_ZN14ScriptCommands27ObjectFindClosestCheckpointC1EP6Script+0x54>
  60885c:	e59f4044 	ldr	r4, [pc, #68]	; 6088a8 <_ZN14ScriptCommands27ObjectFindClosestCheckpointC1EP6Script+0x58>
  608860:	e08f2002 	add	r2, pc, r2
  608864:	e5801004 	str	r1, [r0, #4]
  608868:	e792c00c 	ldr	ip, [r2, ip]
  60886c:	e7924004 	ldr	r4, [r2, r4]
  608870:	e3a02000 	mov	r2, #0	; 0x0
  608874:	e580200c 	str	r2, [r0, #12]
  608878:	e28c2040 	add	r2, ip, #64	; 0x40
  60887c:	e284400c 	add	r4, r4, #12	; 0xc
  608880:	e28cc008 	add	ip, ip, #8	; 0x8
  608884:	e5804018 	str	r4, [r0, #24]
  608888:	e5802008 	str	r2, [r0, #8]
  60888c:	e580c000 	str	ip, [r0]
  608890:	e5804010 	str	r4, [r0, #16]
  608894:	e5804014 	str	r4, [r0, #20]
  608898:	e8bd0010 	pop	{r4}
  60889c:	e12fff1e 	bx	lr
  6088a0:	0087cc44 	.word	0x0087cc44
  6088a4:	00003d48 	.word	0x00003d48
  6088a8:	000041b8 	.word	0x000041b8
