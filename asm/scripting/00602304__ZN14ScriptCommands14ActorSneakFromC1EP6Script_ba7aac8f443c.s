/* _ZN14ScriptCommands14ActorSneakFromC1EP6Script
 * ScriptCommands::ActorSneakFrom::ActorSneakFrom(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23018
 * Address: 0x00602304  Size: 0x5c
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 23018
 * Status: analysis listing
 */

00602304 <_ZN14ScriptCommands14ActorSneakFromC1EP6Script>:
  602304:	e59f2048 	ldr	r2, [pc, #72]	; 602354 <_ZN14ScriptCommands14ActorSneakFromC1EP6Script+0x50>
  602308:	e92d0030 	push	{r4, r5}
  60230c:	e59fc044 	ldr	ip, [pc, #68]	; 602358 <_ZN14ScriptCommands14ActorSneakFromC1EP6Script+0x54>
  602310:	e59f5044 	ldr	r5, [pc, #68]	; 60235c <_ZN14ScriptCommands14ActorSneakFromC1EP6Script+0x58>
  602314:	e08f2002 	add	r2, pc, r2
  602318:	e3a04000 	mov	r4, #0	; 0x0
  60231c:	e5801004 	str	r1, [r0, #4]
  602320:	e792c00c 	ldr	ip, [r2, ip]
  602324:	e7925005 	ldr	r5, [r2, r5]
  602328:	e5c04011 	strb	r4, [r0, #17]
  60232c:	e28c2040 	add	r2, ip, #64	; 0x40
  602330:	e285500c 	add	r5, r5, #12	; 0xc
  602334:	e28cc008 	add	ip, ip, #8	; 0x8
  602338:	e5805014 	str	r5, [r0, #20]
  60233c:	e5802008 	str	r2, [r0, #8]
  602340:	e580c000 	str	ip, [r0]
  602344:	e580400c 	str	r4, [r0, #12]
  602348:	e5c04010 	strb	r4, [r0, #16]
  60234c:	e8bd0030 	pop	{r4, r5}
  602350:	e12fff1e 	bx	lr
  602354:	00883190 	.word	0x00883190
  602358:	00000bd4 	.word	0x00000bd4
  60235c:	000041b8 	.word	0x000041b8
