/* _ZN14ScriptCommands11ActorGetOutC1EP6Script
 * ScriptCommands::ActorGetOut::ActorGetOut(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 35518
 * Address: 0x005fc404  Size: 0x5c
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 35518
 * Status: analysis listing
 */

005fc404 <_ZN14ScriptCommands11ActorGetOutC1EP6Script>:
  5fc404:	e59f2048 	ldr	r2, [pc, #72]	; 5fc454 <_ZN14ScriptCommands11ActorGetOutC1EP6Script+0x50>
  5fc408:	e92d0030 	push	{r4, r5}
  5fc40c:	e59fc044 	ldr	ip, [pc, #68]	; 5fc458 <_ZN14ScriptCommands11ActorGetOutC1EP6Script+0x54>
  5fc410:	e59f5044 	ldr	r5, [pc, #68]	; 5fc45c <_ZN14ScriptCommands11ActorGetOutC1EP6Script+0x58>
  5fc414:	e08f2002 	add	r2, pc, r2
  5fc418:	e3a04000 	mov	r4, #0	; 0x0
  5fc41c:	e5801004 	str	r1, [r0, #4]
  5fc420:	e792c00c 	ldr	ip, [r2, ip]
  5fc424:	e7925005 	ldr	r5, [r2, r5]
  5fc428:	e5c04018 	strb	r4, [r0, #24]
  5fc42c:	e28c2040 	add	r2, ip, #64	; 0x40
  5fc430:	e285500c 	add	r5, r5, #12	; 0xc
  5fc434:	e28cc008 	add	ip, ip, #8	; 0x8
  5fc438:	e5805014 	str	r5, [r0, #20]
  5fc43c:	e5802008 	str	r2, [r0, #8]
  5fc440:	e580c000 	str	ip, [r0]
  5fc444:	e580400c 	str	r4, [r0, #12]
  5fc448:	e5804010 	str	r4, [r0, #16]
  5fc44c:	e8bd0030 	pop	{r4, r5}
  5fc450:	e12fff1e 	bx	lr
  5fc454:	00889090 	.word	0x00889090
  5fc458:	00001808 	.word	0x00001808
  5fc45c:	000041b8 	.word	0x000041b8
