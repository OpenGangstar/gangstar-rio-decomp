/* _ZN14ScriptCommands15ActorStartClimbC2EP6Script
 * ScriptCommands::ActorStartClimb::ActorStartClimb(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18846
 * Address: 0x005fb700  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 18846
 * Status: analysis listing
 */

005fb700 <_ZN14ScriptCommands15ActorStartClimbC2EP6Script>:
  5fb700:	e59f2040 	ldr	r2, [pc, #64]	; 5fb748 <_ZN14ScriptCommands15ActorStartClimbC2EP6Script+0x48>
  5fb704:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  5fb708:	e59fc03c 	ldr	ip, [pc, #60]	; 5fb74c <_ZN14ScriptCommands15ActorStartClimbC2EP6Script+0x4c>
  5fb70c:	e59f403c 	ldr	r4, [pc, #60]	; 5fb750 <_ZN14ScriptCommands15ActorStartClimbC2EP6Script+0x50>
  5fb710:	e08f2002 	add	r2, pc, r2
  5fb714:	e5801004 	str	r1, [r0, #4]
  5fb718:	e792c00c 	ldr	ip, [r2, ip]
  5fb71c:	e7924004 	ldr	r4, [r2, r4]
  5fb720:	e3a02000 	mov	r2, #0	; 0x0
  5fb724:	e580200c 	str	r2, [r0, #12]
  5fb728:	e28c2040 	add	r2, ip, #64	; 0x40
  5fb72c:	e284400c 	add	r4, r4, #12	; 0xc
  5fb730:	e28cc008 	add	ip, ip, #8	; 0x8
  5fb734:	e5804010 	str	r4, [r0, #16]
  5fb738:	e5802008 	str	r2, [r0, #8]
  5fb73c:	e580c000 	str	ip, [r0]
  5fb740:	e8bd0010 	pop	{r4}
  5fb744:	e12fff1e 	bx	lr
  5fb748:	00889d94 	.word	0x00889d94
  5fb74c:	0000106c 	.word	0x0000106c
  5fb750:	000041b8 	.word	0x000041b8
