/* _ZN14ScriptCommands18ActorCanCombatMove6createEP6Script
 * ScriptCommands::ActorCanCombatMove::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2467
 * Address: 0x0060248c  Size: 0x74
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 2467
 * Status: analysis listing
 */

0060248c <_ZN14ScriptCommands18ActorCanCombatMove6createEP6Script>:
  60248c:	e59f105c 	ldr	r1, [pc, #92]	; 6024f0 <_ZN14ScriptCommands18ActorCanCombatMove6createEP6Script+0x64>
  602490:	e300295b 	movw	r2, #2395	; 0x95b
  602494:	e92d4070 	push	{r4, r5, r6, lr}
  602498:	e08f1001 	add	r1, pc, r1
  60249c:	e1a05000 	mov	r5, r0
  6024a0:	e3a03001 	mov	r3, #1	; 0x1
  6024a4:	e3a00018 	mov	r0, #24	; 0x18
  6024a8:	e59f4044 	ldr	r4, [pc, #68]	; 6024f4 <_ZN14ScriptCommands18ActorCanCombatMove6createEP6Script+0x68>
  6024ac:	ebf6277e 	bl	38c2ac <_Z11CustomAllocjPKcii>
  6024b0:	e59f1040 	ldr	r1, [pc, #64]	; 6024f8 <_ZN14ScriptCommands18ActorCanCombatMove6createEP6Script+0x6c>
  6024b4:	e59f2040 	ldr	r2, [pc, #64]	; 6024fc <_ZN14ScriptCommands18ActorCanCombatMove6createEP6Script+0x70>
  6024b8:	e08f4004 	add	r4, pc, r4
  6024bc:	e3a0c000 	mov	ip, #0	; 0x0
  6024c0:	e7941001 	ldr	r1, [r4, r1]
  6024c4:	e7942002 	ldr	r2, [r4, r2]
  6024c8:	e281100c 	add	r1, r1, #12	; 0xc
  6024cc:	e5805004 	str	r5, [r0, #4]
  6024d0:	e5801014 	str	r1, [r0, #20]
  6024d4:	e2821040 	add	r1, r2, #64	; 0x40
  6024d8:	e5c0c010 	strb	ip, [r0, #16]
  6024dc:	e2822008 	add	r2, r2, #8	; 0x8
  6024e0:	e5801008 	str	r1, [r0, #8]
  6024e4:	e5802000 	str	r2, [r0]
  6024e8:	e580c00c 	str	ip, [r0, #12]
  6024ec:	e8bd8070 	pop	{r4, r5, r6, pc}
  6024f0:	00750f4c 	.word	0x00750f4c
  6024f4:	00882fec 	.word	0x00882fec
  6024f8:	000041b8 	.word	0x000041b8
  6024fc:	00002e3c 	.word	0x00002e3c
