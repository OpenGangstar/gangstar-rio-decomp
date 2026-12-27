/* _ZN14ScriptCommands11ActorGetOut5setupEv
 * ScriptCommands::ActorGetOut::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 743
 * Address: 0x005fc460  Size: 0xf8
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 743
 * Status: analysis listing
 */

005fc460 <_ZN14ScriptCommands11ActorGetOut5setupEv>:
  5fc460:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  5fc464:	e2801014 	add	r1, r0, #20	; 0x14
  5fc468:	e1a05000 	mov	r5, r0
  5fc46c:	e5900004 	ldr	r0, [r0, #4]
  5fc470:	ebfa1981 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  5fc474:	e5903884 	ldr	r3, [r0, #2180]
  5fc478:	e1a04000 	mov	r4, r0
  5fc47c:	e3530000 	cmp	r3, #0	; 0x0
  5fc480:	08bd87f0 	popeq	{r4, r5, r6, r7, r8, r9, sl, pc}
  5fc484:	e30038b8 	movw	r3, #2232	; 0x8b8
  5fc488:	e3a06c01 	mov	r6, #256	; 0x100
  5fc48c:	e3a07000 	mov	r7, #0	; 0x0
  5fc490:	e18080d3 	ldrd	r8, [r0, r3]
  5fc494:	e0082006 	and	r2, r8, r6
  5fc498:	e0093007 	and	r3, r9, r7
  5fc49c:	e3520c01 	cmp	r2, #256	; 0x100
  5fc4a0:	18bd87f0 	popne	{r4, r5, r6, r7, r8, r9, sl, pc}
  5fc4a4:	e3530000 	cmp	r3, #0	; 0x0
  5fc4a8:	18bd87f0 	popne	{r4, r5, r6, r7, r8, r9, sl, pc}
  5fc4ac:	e5903000 	ldr	r3, [r0]
  5fc4b0:	e1a0e00f 	mov	lr, pc
  5fc4b4:	e593f140 	ldr	pc, [r3, #320]
  5fc4b8:	e5943000 	ldr	r3, [r4]
  5fc4bc:	e5947708 	ldr	r7, [r4, #1800]
  5fc4c0:	e1a06000 	mov	r6, r0
  5fc4c4:	e1a00004 	mov	r0, r4
  5fc4c8:	e1a0e00f 	mov	lr, pc
  5fc4cc:	e593f140 	ldr	pc, [r3, #320]
  5fc4d0:	e5953010 	ldr	r3, [r5, #16]
  5fc4d4:	e3530000 	cmp	r3, #0	; 0x0
  5fc4d8:	ba000002 	blt	5fc4e8 <_ZN14ScriptCommands11ActorGetOut5setupEv+0x88>
  5fc4dc:	e59027d4 	ldr	r2, [r0, #2004]
  5fc4e0:	e1530002 	cmp	r3, r2
  5fc4e4:	ba000011 	blt	5fc530 <_ZN14ScriptCommands11ActorGetOut5setupEv+0xd0>
  5fc4e8:	e3e02000 	mvn	r2, #0	; 0x0
  5fc4ec:	e1a01007 	mov	r1, r7
  5fc4f0:	e1a00006 	mov	r0, r6
  5fc4f4:	e3a03001 	mov	r3, #1	; 0x1
  5fc4f8:	eb00a0b2 	bl	6247c8 <_ZN7Vehicle9swapSeatsEiib>
  5fc4fc:	e3a02000 	mov	r2, #0	; 0x0
  5fc500:	e1a00004 	mov	r0, r4
  5fc504:	e5951010 	ldr	r1, [r5, #16]
  5fc508:	ebfe5c0e 	bl	593548 <_ZN9Character22setAssignedVehicleDoorEiP7Vehicle>
  5fc50c:	e5d52018 	ldrb	r2, [r5, #24]
  5fc510:	e3520000 	cmp	r2, #0	; 0x0
  5fc514:	1a00000a 	bne	5fc544 <_ZN14ScriptCommands11ActorGetOut5setupEv+0xe4>
  5fc518:	e1a00004 	mov	r0, r4
  5fc51c:	e5943000 	ldr	r3, [r4]
  5fc520:	e3a01001 	mov	r1, #1	; 0x1
  5fc524:	e1a0e00f 	mov	lr, pc
  5fc528:	e593f1e8 	ldr	pc, [r3, #488]
  5fc52c:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  5fc530:	e59027e8 	ldr	r2, [r0, #2024]
  5fc534:	e3a0102c 	mov	r1, #44	; 0x2c
  5fc538:	e0232391 	mla	r3, r1, r3, r2
  5fc53c:	e5932014 	ldr	r2, [r3, #20]
  5fc540:	eaffffe9 	b	5fc4ec <_ZN14ScriptCommands11ActorGetOut5setupEv+0x8c>
  5fc544:	e1a00004 	mov	r0, r4
  5fc548:	e5943000 	ldr	r3, [r4]
  5fc54c:	e1a0e00f 	mov	lr, pc
  5fc550:	e593f1e0 	ldr	pc, [r3, #480]
  5fc554:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
