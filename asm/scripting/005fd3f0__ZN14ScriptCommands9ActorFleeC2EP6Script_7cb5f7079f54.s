/* _ZN14ScriptCommands9ActorFleeC2EP6Script
 * ScriptCommands::ActorFlee::ActorFlee(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12370
 * Address: 0x005fd3f0  Size: 0x58
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 12370
 * Status: analysis listing
 */

005fd3f0 <_ZN14ScriptCommands9ActorFleeC2EP6Script>:
  5fd3f0:	e59f2044 	ldr	r2, [pc, #68]	; 5fd43c <_ZN14ScriptCommands9ActorFleeC2EP6Script+0x4c>
  5fd3f4:	e92d0030 	push	{r4, r5}
  5fd3f8:	e59fc040 	ldr	ip, [pc, #64]	; 5fd440 <_ZN14ScriptCommands9ActorFleeC2EP6Script+0x50>
  5fd3fc:	e59f4040 	ldr	r4, [pc, #64]	; 5fd444 <_ZN14ScriptCommands9ActorFleeC2EP6Script+0x54>
  5fd400:	e08f2002 	add	r2, pc, r2
  5fd404:	e3a05000 	mov	r5, #0	; 0x0
  5fd408:	e5801004 	str	r1, [r0, #4]
  5fd40c:	e792c00c 	ldr	ip, [r2, ip]
  5fd410:	e7924004 	ldr	r4, [r2, r4]
  5fd414:	e5c05010 	strb	r5, [r0, #16]
  5fd418:	e28c2040 	add	r2, ip, #64	; 0x40
  5fd41c:	e284400c 	add	r4, r4, #12	; 0xc
  5fd420:	e28cc008 	add	ip, ip, #8	; 0x8
  5fd424:	e5804014 	str	r4, [r0, #20]
  5fd428:	e5802008 	str	r2, [r0, #8]
  5fd42c:	e580c000 	str	ip, [r0]
  5fd430:	e580500c 	str	r5, [r0, #12]
  5fd434:	e8bd0030 	pop	{r4, r5}
  5fd438:	e12fff1e 	bx	lr
  5fd43c:	008880a4 	.word	0x008880a4
  5fd440:	00000678 	.word	0x00000678
  5fd444:	000041b8 	.word	0x000041b8
