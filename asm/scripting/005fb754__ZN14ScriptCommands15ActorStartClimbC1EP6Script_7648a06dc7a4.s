/* _ZN14ScriptCommands15ActorStartClimbC1EP6Script
 * ScriptCommands::ActorStartClimb::ActorStartClimb(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 30910
 * Address: 0x005fb754  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 30910
 * Status: analysis listing
 */

005fb754 <_ZN14ScriptCommands15ActorStartClimbC1EP6Script>:
  5fb754:	e59f2040 	ldr	r2, [pc, #64]	; 5fb79c <_ZN14ScriptCommands15ActorStartClimbC1EP6Script+0x48>
  5fb758:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  5fb75c:	e59fc03c 	ldr	ip, [pc, #60]	; 5fb7a0 <_ZN14ScriptCommands15ActorStartClimbC1EP6Script+0x4c>
  5fb760:	e59f403c 	ldr	r4, [pc, #60]	; 5fb7a4 <_ZN14ScriptCommands15ActorStartClimbC1EP6Script+0x50>
  5fb764:	e08f2002 	add	r2, pc, r2
  5fb768:	e5801004 	str	r1, [r0, #4]
  5fb76c:	e792c00c 	ldr	ip, [r2, ip]
  5fb770:	e7924004 	ldr	r4, [r2, r4]
  5fb774:	e3a02000 	mov	r2, #0	; 0x0
  5fb778:	e580200c 	str	r2, [r0, #12]
  5fb77c:	e28c2040 	add	r2, ip, #64	; 0x40
  5fb780:	e284400c 	add	r4, r4, #12	; 0xc
  5fb784:	e28cc008 	add	ip, ip, #8	; 0x8
  5fb788:	e5804010 	str	r4, [r0, #16]
  5fb78c:	e5802008 	str	r2, [r0, #8]
  5fb790:	e580c000 	str	ip, [r0]
  5fb794:	e8bd0010 	pop	{r4}
  5fb798:	e12fff1e 	bx	lr
  5fb79c:	00889d40 	.word	0x00889d40
  5fb7a0:	0000106c 	.word	0x0000106c
  5fb7a4:	000041b8 	.word	0x000041b8
