/* _ZN12PhysicTweaks10onSetValueERKSs
 * PhysicTweaks::onSetValue(std::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24714
 * Address: 0x003a55b8  Size: 0x1a8
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:PhysicTweaks
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 24714
 * Status: analysis listing
 */

003a55b8 <_ZN12PhysicTweaks10onSetValueERKSs>:
  3a55b8:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  3a55bc:	e1a07001 	mov	r7, r1
  3a55c0:	e1a08000 	mov	r8, r0
  3a55c4:	e1a00001 	mov	r0, r1
  3a55c8:	e59f1174 	ldr	r1, [pc, #372]	; 3a5744 <_ZN12PhysicTweaks10onSetValueERKSs+0x18c>
  3a55cc:	e59f5174 	ldr	r5, [pc, #372]	; 3a5748 <_ZN12PhysicTweaks10onSetValueERKSs+0x190>
  3a55d0:	e08f1001 	add	r1, pc, r1
  3a55d4:	eb23242b 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  3a55d8:	e08f5005 	add	r5, pc, r5
  3a55dc:	e3500000 	cmp	r0, #0	; 0x0
  3a55e0:	1a000019 	bne	3a564c <_ZN12PhysicTweaks10onSetValueERKSs+0x94>
  3a55e4:	e59f6160 	ldr	r6, [pc, #352]	; 3a574c <_ZN12PhysicTweaks10onSetValueERKSs+0x194>
  3a55e8:	e7953006 	ldr	r3, [r5, r6]
  3a55ec:	e8931004 	ldm	r3, {r2, ip}
  3a55f0:	e062300c 	rsb	r3, r2, ip
  3a55f4:	e1b03123 	lsrs	r3, r3, #2
  3a55f8:	0a000013 	beq	3a564c <_ZN12PhysicTweaks10onSetValueERKSs+0x94>
  3a55fc:	e1a04000 	mov	r4, r0
  3a5600:	e7923100 	ldr	r3, [r2, r0, lsl #2]
  3a5604:	e3a01001 	mov	r1, #1	; 0x1
  3a5608:	e593309c 	ldr	r3, [r3, #156]
  3a560c:	e2530000 	subs	r0, r3, #0	; 0x0
  3a5610:	0a000008 	beq	3a5638 <_ZN12PhysicTweaks10onSetValueERKSs+0x80>
  3a5614:	e59320f8 	ldr	r2, [r3, #248]
  3a5618:	e5933000 	ldr	r3, [r3]
  3a561c:	e2022018 	and	r2, r2, #24	; 0x18
  3a5620:	e3520018 	cmp	r2, #24	; 0x18
  3a5624:	03a01000 	moveq	r1, #0	; 0x0
  3a5628:	e1a0e00f 	mov	lr, pc
  3a562c:	e593f054 	ldr	pc, [r3, #84]
  3a5630:	e7953006 	ldr	r3, [r5, r6]
  3a5634:	e8931004 	ldm	r3, {r2, ip}
  3a5638:	e062300c 	rsb	r3, r2, ip
  3a563c:	e2844001 	add	r4, r4, #1	; 0x1
  3a5640:	e1a00004 	mov	r0, r4
  3a5644:	e1540143 	cmp	r4, r3, asr #2
  3a5648:	3affffec 	bcc	3a5600 <_ZN12PhysicTweaks10onSetValueERKSs+0x48>
  3a564c:	e59f10fc 	ldr	r1, [pc, #252]	; 3a5750 <_ZN12PhysicTweaks10onSetValueERKSs+0x198>
  3a5650:	e1a00007 	mov	r0, r7
  3a5654:	e08f1001 	add	r1, pc, r1
  3a5658:	eb23240a 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  3a565c:	e3500000 	cmp	r0, #0	; 0x0
  3a5660:	0a00001d 	beq	3a56dc <_ZN12PhysicTweaks10onSetValueERKSs+0x124>
  3a5664:	e59f10e8 	ldr	r1, [pc, #232]	; 3a5754 <_ZN12PhysicTweaks10onSetValueERKSs+0x19c>
  3a5668:	e1a00007 	mov	r0, r7
  3a566c:	e08f1001 	add	r1, pc, r1
  3a5670:	eb232404 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  3a5674:	e3500000 	cmp	r0, #0	; 0x0
  3a5678:	18bd81f0 	popne	{r4, r5, r6, r7, r8, pc}
  3a567c:	e59f30d4 	ldr	r3, [pc, #212]	; 3a5758 <_ZN12PhysicTweaks10onSetValueERKSs+0x1a0>
  3a5680:	e7953003 	ldr	r3, [r5, r3]
  3a5684:	e5933000 	ldr	r3, [r3]
  3a5688:	e1a00003 	mov	r0, r3
  3a568c:	e5933000 	ldr	r3, [r3]
  3a5690:	e1a0e00f 	mov	lr, pc
  3a5694:	e593f140 	ldr	pc, [r3, #320]
  3a5698:	e3500000 	cmp	r0, #0	; 0x0
  3a569c:	0a00000b 	beq	3a56d0 <_ZN12PhysicTweaks10onSetValueERKSs+0x118>
  3a56a0:	e59f20b4 	ldr	r2, [pc, #180]	; 3a575c <_ZN12PhysicTweaks10onSetValueERKSs+0x1a4>
  3a56a4:	e5903050 	ldr	r3, [r0, #80]
  3a56a8:	e7951002 	ldr	r1, [r5, r2]
  3a56ac:	e1a02303 	lsl	r2, r3, #6
  3a56b0:	e5911010 	ldr	r1, [r1, #16]
  3a56b4:	e0422183 	sub	r2, r2, r3, lsl #3
  3a56b8:	e0812002 	add	r2, r1, r2
  3a56bc:	e5922010 	ldr	r2, [r2, #16]
  3a56c0:	e3520005 	cmp	r2, #5	; 0x5
  3a56c4:	0a00001c 	beq	3a573c <_ZN12PhysicTweaks10onSetValueERKSs+0x184>
  3a56c8:	e3530005 	cmp	r3, #5	; 0x5
  3a56cc:	0a00001a 	beq	3a573c <_ZN12PhysicTweaks10onSetValueERKSs+0x184>
  3a56d0:	e1a00008 	mov	r0, r8
  3a56d4:	e8bd41f0 	pop	{r4, r5, r6, r7, r8, lr}
  3a56d8:	ea15a7d3 	b	90f62c <_ZN3glf8debugger9Tweakable10SendValuesEv>
  3a56dc:	e59f3074 	ldr	r3, [pc, #116]	; 3a5758 <_ZN12PhysicTweaks10onSetValueERKSs+0x1a0>
  3a56e0:	e7953003 	ldr	r3, [r5, r3]
  3a56e4:	e5933000 	ldr	r3, [r3]
  3a56e8:	e1a00003 	mov	r0, r3
  3a56ec:	e5933000 	ldr	r3, [r3]
  3a56f0:	e1a0e00f 	mov	lr, pc
  3a56f4:	e593f140 	ldr	pc, [r3, #320]
  3a56f8:	e2503000 	subs	r3, r0, #0	; 0x0
  3a56fc:	0a000009 	beq	3a5728 <_ZN12PhysicTweaks10onSetValueERKSs+0x170>
  3a5700:	e59f2054 	ldr	r2, [pc, #84]	; 3a575c <_ZN12PhysicTweaks10onSetValueERKSs+0x1a4>
  3a5704:	e5933050 	ldr	r3, [r3, #80]
  3a5708:	e7952002 	ldr	r2, [r5, r2]
  3a570c:	e1a01303 	lsl	r1, r3, #6
  3a5710:	e5922010 	ldr	r2, [r2, #16]
  3a5714:	e0413183 	sub	r3, r1, r3, lsl #3
  3a5718:	e0823003 	add	r3, r2, r3
  3a571c:	e5933010 	ldr	r3, [r3, #16]
  3a5720:	e3530004 	cmp	r3, #4	; 0x4
  3a5724:	0a000002 	beq	3a5734 <_ZN12PhysicTweaks10onSetValueERKSs+0x17c>
  3a5728:	e1a00008 	mov	r0, r8
  3a572c:	eb15a7be 	bl	90f62c <_ZN3glf8debugger9Tweakable10SendValuesEv>
  3a5730:	eaffffcb 	b	3a5664 <_ZN12PhysicTweaks10onSetValueERKSs+0xac>
  3a5734:	eb04e1b4 	bl	4dde0c <_ZN3Car22LoadPhysicsTweakParamsEv>
  3a5738:	eafffffa 	b	3a5728 <_ZN12PhysicTweaks10onSetValueERKSs+0x170>
  3a573c:	eb052f8a 	bl	4f156c <_ZN4Moto22LoadPhysicsTweakParamsEv>
  3a5740:	eaffffe2 	b	3a56d0 <_ZN12PhysicTweaks10onSetValueERKSs+0x118>
  3a5744:	00986b44 	.word	0x00986b44
  3a5748:	00adfecc 	.word	0x00adfecc
  3a574c:	00003348 	.word	0x00003348
  3a5750:	00986da8 	.word	0x00986da8
  3a5754:	00986e68 	.word	0x00986e68
  3a5758:	00003748 	.word	0x00003748
  3a575c:	00003600 	.word	0x00003600
