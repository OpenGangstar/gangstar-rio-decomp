/* _ZN14ScriptCommands13ActorCanFight6createEP6Script
 * ScriptCommands::ActorCanFight::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 6758
 * Address: 0x006023dc  Size: 0x78
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 6758
 * Status: analysis listing
 */

006023dc <_ZN14ScriptCommands13ActorCanFight6createEP6Script>:
  6023dc:	e59f1060 	ldr	r1, [pc, #96]	; 602444 <_ZN14ScriptCommands13ActorCanFight6createEP6Script+0x68>
  6023e0:	e3002952 	movw	r2, #2386	; 0x952
  6023e4:	e92d4070 	push	{r4, r5, r6, lr}
  6023e8:	e08f1001 	add	r1, pc, r1
  6023ec:	e1a05000 	mov	r5, r0
  6023f0:	e3a03001 	mov	r3, #1	; 0x1
  6023f4:	e3a00018 	mov	r0, #24	; 0x18
  6023f8:	e59f4048 	ldr	r4, [pc, #72]	; 602448 <_ZN14ScriptCommands13ActorCanFight6createEP6Script+0x6c>
  6023fc:	ebf627aa 	bl	38c2ac <_Z11CustomAllocjPKcii>
  602400:	e59fc044 	ldr	ip, [pc, #68]	; 60244c <_ZN14ScriptCommands13ActorCanFight6createEP6Script+0x70>
  602404:	e59f2044 	ldr	r2, [pc, #68]	; 602450 <_ZN14ScriptCommands13ActorCanFight6createEP6Script+0x74>
  602408:	e08f4004 	add	r4, pc, r4
  60240c:	e3a01000 	mov	r1, #0	; 0x0
  602410:	e794c00c 	ldr	ip, [r4, ip]
  602414:	e7942002 	ldr	r2, [r4, r2]
  602418:	e28cc00c 	add	ip, ip, #12	; 0xc
  60241c:	e5805004 	str	r5, [r0, #4]
  602420:	e580c014 	str	ip, [r0, #20]
  602424:	e282c040 	add	ip, r2, #64	; 0x40
  602428:	e5c01011 	strb	r1, [r0, #17]
  60242c:	e2822008 	add	r2, r2, #8	; 0x8
  602430:	e580c008 	str	ip, [r0, #8]
  602434:	e5802000 	str	r2, [r0]
  602438:	e580100c 	str	r1, [r0, #12]
  60243c:	e5c01010 	strb	r1, [r0, #16]
  602440:	e8bd8070 	pop	{r4, r5, r6, pc}
  602444:	00750ffc 	.word	0x00750ffc
  602448:	0088309c 	.word	0x0088309c
  60244c:	000041b8 	.word	0x000041b8
  602450:	00004018 	.word	0x00004018
