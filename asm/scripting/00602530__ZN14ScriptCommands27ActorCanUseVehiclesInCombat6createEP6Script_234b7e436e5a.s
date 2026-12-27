/* _ZN14ScriptCommands27ActorCanUseVehiclesInCombat6createEP6Script
 * ScriptCommands::ActorCanUseVehiclesInCombat::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16578
 * Address: 0x00602530  Size: 0x74
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 16578
 * Status: analysis listing
 */

00602530 <_ZN14ScriptCommands27ActorCanUseVehiclesInCombat6createEP6Script>:
  602530:	e59f105c 	ldr	r1, [pc, #92]	; 602594 <_ZN14ScriptCommands27ActorCanUseVehiclesInCombat6createEP6Script+0x64>
  602534:	e3002963 	movw	r2, #2403	; 0x963
  602538:	e92d4070 	push	{r4, r5, r6, lr}
  60253c:	e08f1001 	add	r1, pc, r1
  602540:	e1a05000 	mov	r5, r0
  602544:	e3a03001 	mov	r3, #1	; 0x1
  602548:	e3a00018 	mov	r0, #24	; 0x18
  60254c:	e59f4044 	ldr	r4, [pc, #68]	; 602598 <_ZN14ScriptCommands27ActorCanUseVehiclesInCombat6createEP6Script+0x68>
  602550:	ebf62755 	bl	38c2ac <_Z11CustomAllocjPKcii>
  602554:	e59f1040 	ldr	r1, [pc, #64]	; 60259c <_ZN14ScriptCommands27ActorCanUseVehiclesInCombat6createEP6Script+0x6c>
  602558:	e59f2040 	ldr	r2, [pc, #64]	; 6025a0 <_ZN14ScriptCommands27ActorCanUseVehiclesInCombat6createEP6Script+0x70>
  60255c:	e08f4004 	add	r4, pc, r4
  602560:	e3a0c000 	mov	ip, #0	; 0x0
  602564:	e7941001 	ldr	r1, [r4, r1]
  602568:	e7942002 	ldr	r2, [r4, r2]
  60256c:	e281100c 	add	r1, r1, #12	; 0xc
  602570:	e5805004 	str	r5, [r0, #4]
  602574:	e5801014 	str	r1, [r0, #20]
  602578:	e2821040 	add	r1, r2, #64	; 0x40
  60257c:	e5c0c010 	strb	ip, [r0, #16]
  602580:	e2822008 	add	r2, r2, #8	; 0x8
  602584:	e5801008 	str	r1, [r0, #8]
  602588:	e5802000 	str	r2, [r0]
  60258c:	e580c00c 	str	ip, [r0, #12]
  602590:	e8bd8070 	pop	{r4, r5, r6, pc}
  602594:	00750ea8 	.word	0x00750ea8
  602598:	00882f48 	.word	0x00882f48
  60259c:	000041b8 	.word	0x000041b8
  6025a0:	0000257c 	.word	0x0000257c
