/* _ZN14ScriptCommands11ActorGetOutC2EP6Script
 * ScriptCommands::ActorGetOut::ActorGetOut(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12515
 * Address: 0x005fc3a8  Size: 0x5c
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 12515
 * Status: analysis listing
 */

005fc3a8 <_ZN14ScriptCommands11ActorGetOutC2EP6Script>:
  5fc3a8:	e59f2048 	ldr	r2, [pc, #72]	; 5fc3f8 <_ZN14ScriptCommands11ActorGetOutC2EP6Script+0x50>
  5fc3ac:	e92d0030 	push	{r4, r5}
  5fc3b0:	e59fc044 	ldr	ip, [pc, #68]	; 5fc3fc <_ZN14ScriptCommands11ActorGetOutC2EP6Script+0x54>
  5fc3b4:	e59f5044 	ldr	r5, [pc, #68]	; 5fc400 <_ZN14ScriptCommands11ActorGetOutC2EP6Script+0x58>
  5fc3b8:	e08f2002 	add	r2, pc, r2
  5fc3bc:	e3a04000 	mov	r4, #0	; 0x0
  5fc3c0:	e5801004 	str	r1, [r0, #4]
  5fc3c4:	e792c00c 	ldr	ip, [r2, ip]
  5fc3c8:	e7925005 	ldr	r5, [r2, r5]
  5fc3cc:	e5c04018 	strb	r4, [r0, #24]
  5fc3d0:	e28c2040 	add	r2, ip, #64	; 0x40
  5fc3d4:	e285500c 	add	r5, r5, #12	; 0xc
  5fc3d8:	e28cc008 	add	ip, ip, #8	; 0x8
  5fc3dc:	e5805014 	str	r5, [r0, #20]
  5fc3e0:	e5802008 	str	r2, [r0, #8]
  5fc3e4:	e580c000 	str	ip, [r0]
  5fc3e8:	e580400c 	str	r4, [r0, #12]
  5fc3ec:	e5804010 	str	r4, [r0, #16]
  5fc3f0:	e8bd0030 	pop	{r4, r5}
  5fc3f4:	e12fff1e 	bx	lr
  5fc3f8:	008890ec 	.word	0x008890ec
  5fc3fc:	00001808 	.word	0x00001808
  5fc400:	000041b8 	.word	0x000041b8
