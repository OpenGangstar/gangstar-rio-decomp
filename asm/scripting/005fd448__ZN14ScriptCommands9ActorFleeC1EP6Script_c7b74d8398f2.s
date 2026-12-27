/* _ZN14ScriptCommands9ActorFleeC1EP6Script
 * ScriptCommands::ActorFlee::ActorFlee(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32209
 * Address: 0x005fd448  Size: 0x58
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 32209
 * Status: analysis listing
 */

005fd448 <_ZN14ScriptCommands9ActorFleeC1EP6Script>:
  5fd448:	e59f2044 	ldr	r2, [pc, #68]	; 5fd494 <_ZN14ScriptCommands9ActorFleeC1EP6Script+0x4c>
  5fd44c:	e92d0030 	push	{r4, r5}
  5fd450:	e59fc040 	ldr	ip, [pc, #64]	; 5fd498 <_ZN14ScriptCommands9ActorFleeC1EP6Script+0x50>
  5fd454:	e59f4040 	ldr	r4, [pc, #64]	; 5fd49c <_ZN14ScriptCommands9ActorFleeC1EP6Script+0x54>
  5fd458:	e08f2002 	add	r2, pc, r2
  5fd45c:	e3a05000 	mov	r5, #0	; 0x0
  5fd460:	e5801004 	str	r1, [r0, #4]
  5fd464:	e792c00c 	ldr	ip, [r2, ip]
  5fd468:	e7924004 	ldr	r4, [r2, r4]
  5fd46c:	e5c05010 	strb	r5, [r0, #16]
  5fd470:	e28c2040 	add	r2, ip, #64	; 0x40
  5fd474:	e284400c 	add	r4, r4, #12	; 0xc
  5fd478:	e28cc008 	add	ip, ip, #8	; 0x8
  5fd47c:	e5804014 	str	r4, [r0, #20]
  5fd480:	e5802008 	str	r2, [r0, #8]
  5fd484:	e580c000 	str	ip, [r0]
  5fd488:	e580500c 	str	r5, [r0, #12]
  5fd48c:	e8bd0030 	pop	{r4, r5}
  5fd490:	e12fff1e 	bx	lr
  5fd494:	0088804c 	.word	0x0088804c
  5fd498:	00000678 	.word	0x00000678
  5fd49c:	000041b8 	.word	0x000041b8
