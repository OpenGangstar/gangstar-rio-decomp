/* _ZN14ScriptCommands11ActorGetOut4skipEv
 * ScriptCommands::ActorGetOut::skip()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32667
 * Address: 0x005fc558  Size: 0xd4
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 32667
 * Status: analysis listing
 */

005fc558 <_ZN14ScriptCommands11ActorGetOut4skipEv>:
  5fc558:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  5fc55c:	e2801014 	add	r1, r0, #20	; 0x14
  5fc560:	e1a05000 	mov	r5, r0
  5fc564:	e5900004 	ldr	r0, [r0, #4]
  5fc568:	ebfa1943 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  5fc56c:	e5903884 	ldr	r3, [r0, #2180]
  5fc570:	e1a04000 	mov	r4, r0
  5fc574:	e3530000 	cmp	r3, #0	; 0x0
  5fc578:	08bd87f0 	popeq	{r4, r5, r6, r7, r8, r9, sl, pc}
  5fc57c:	e30038b8 	movw	r3, #2232	; 0x8b8
  5fc580:	e3a06c01 	mov	r6, #256	; 0x100
  5fc584:	e3a07000 	mov	r7, #0	; 0x0
  5fc588:	e18080d3 	ldrd	r8, [r0, r3]
  5fc58c:	e0082006 	and	r2, r8, r6
  5fc590:	e0093007 	and	r3, r9, r7
  5fc594:	e3520c01 	cmp	r2, #256	; 0x100
  5fc598:	18bd87f0 	popne	{r4, r5, r6, r7, r8, r9, sl, pc}
  5fc59c:	e3530000 	cmp	r3, #0	; 0x0
  5fc5a0:	18bd87f0 	popne	{r4, r5, r6, r7, r8, r9, sl, pc}
  5fc5a4:	e5903000 	ldr	r3, [r0]
  5fc5a8:	e1a0e00f 	mov	lr, pc
  5fc5ac:	e593f140 	ldr	pc, [r3, #320]
  5fc5b0:	e5943000 	ldr	r3, [r4]
  5fc5b4:	e5947708 	ldr	r7, [r4, #1800]
  5fc5b8:	e1a06000 	mov	r6, r0
  5fc5bc:	e1a00004 	mov	r0, r4
  5fc5c0:	e1a0e00f 	mov	lr, pc
  5fc5c4:	e593f140 	ldr	pc, [r3, #320]
  5fc5c8:	e5953010 	ldr	r3, [r5, #16]
  5fc5cc:	e3530000 	cmp	r3, #0	; 0x0
  5fc5d0:	ba000002 	blt	5fc5e0 <_ZN14ScriptCommands11ActorGetOut4skipEv+0x88>
  5fc5d4:	e59027d4 	ldr	r2, [r0, #2004]
  5fc5d8:	e1530002 	cmp	r3, r2
  5fc5dc:	ba00000d 	blt	5fc618 <_ZN14ScriptCommands11ActorGetOut4skipEv+0xc0>
  5fc5e0:	e3e02000 	mvn	r2, #0	; 0x0
  5fc5e4:	e1a01007 	mov	r1, r7
  5fc5e8:	e1a00006 	mov	r0, r6
  5fc5ec:	e3a03001 	mov	r3, #1	; 0x1
  5fc5f0:	eb00a074 	bl	6247c8 <_ZN7Vehicle9swapSeatsEiib>
  5fc5f4:	e1a00004 	mov	r0, r4
  5fc5f8:	e5951010 	ldr	r1, [r5, #16]
  5fc5fc:	e3a02000 	mov	r2, #0	; 0x0
  5fc600:	ebfe5bd0 	bl	593548 <_ZN9Character22setAssignedVehicleDoorEiP7Vehicle>
  5fc604:	e1a00004 	mov	r0, r4
  5fc608:	e5943000 	ldr	r3, [r4]
  5fc60c:	e1a0e00f 	mov	lr, pc
  5fc610:	e593f1e0 	ldr	pc, [r3, #480]
  5fc614:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  5fc618:	e59027e8 	ldr	r2, [r0, #2024]
  5fc61c:	e3a0102c 	mov	r1, #44	; 0x2c
  5fc620:	e0232391 	mla	r3, r1, r3, r2
  5fc624:	e5932014 	ldr	r2, [r3, #20]
  5fc628:	eaffffed 	b	5fc5e4 <_ZN14ScriptCommands11ActorGetOut4skipEv+0x8c>
