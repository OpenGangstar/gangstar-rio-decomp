/* _ZN14ScriptCommands14ActorSneakFromC2EP6Script
 * ScriptCommands::ActorSneakFrom::ActorSneakFrom(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28654
 * Address: 0x006022a8  Size: 0x5c
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 28654
 * Status: analysis listing
 */

006022a8 <_ZN14ScriptCommands14ActorSneakFromC2EP6Script>:
  6022a8:	e59f2048 	ldr	r2, [pc, #72]	; 6022f8 <_ZN14ScriptCommands14ActorSneakFromC2EP6Script+0x50>
  6022ac:	e92d0030 	push	{r4, r5}
  6022b0:	e59fc044 	ldr	ip, [pc, #68]	; 6022fc <_ZN14ScriptCommands14ActorSneakFromC2EP6Script+0x54>
  6022b4:	e59f5044 	ldr	r5, [pc, #68]	; 602300 <_ZN14ScriptCommands14ActorSneakFromC2EP6Script+0x58>
  6022b8:	e08f2002 	add	r2, pc, r2
  6022bc:	e3a04000 	mov	r4, #0	; 0x0
  6022c0:	e5801004 	str	r1, [r0, #4]
  6022c4:	e792c00c 	ldr	ip, [r2, ip]
  6022c8:	e7925005 	ldr	r5, [r2, r5]
  6022cc:	e5c04011 	strb	r4, [r0, #17]
  6022d0:	e28c2040 	add	r2, ip, #64	; 0x40
  6022d4:	e285500c 	add	r5, r5, #12	; 0xc
  6022d8:	e28cc008 	add	ip, ip, #8	; 0x8
  6022dc:	e5805014 	str	r5, [r0, #20]
  6022e0:	e5802008 	str	r2, [r0, #8]
  6022e4:	e580c000 	str	ip, [r0]
  6022e8:	e580400c 	str	r4, [r0, #12]
  6022ec:	e5c04010 	strb	r4, [r0, #16]
  6022f0:	e8bd0030 	pop	{r4, r5}
  6022f4:	e12fff1e 	bx	lr
  6022f8:	008831ec 	.word	0x008831ec
  6022fc:	00000bd4 	.word	0x00000bd4
  602300:	000041b8 	.word	0x000041b8
