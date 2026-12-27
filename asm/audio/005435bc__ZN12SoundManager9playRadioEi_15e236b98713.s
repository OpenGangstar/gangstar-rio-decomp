/* _ZN12SoundManager9playRadioEi
 * SoundManager::playRadio(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34348
 * Address: 0x005435bc  Size: 0xec
 * Instruction mode: ARM
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:SoundManager; source candidate from embedded path
 * Source file candidate: SoundManager.cpp
 * Section: .text
 * Alias symbol indices: 34348
 * Status: analysis listing
 */

005435bc <_ZN12SoundManager9playRadioEi>:
  5435bc:	e92d4070 	push	{r4, r5, r6, lr}
  5435c0:	e24dd030 	sub	sp, sp, #48	; 0x30
  5435c4:	e1a04000 	mov	r4, r0
  5435c8:	e1a05001 	mov	r5, r1
  5435cc:	ebfffc41 	bl	5426d8 <_ZN12SoundManager11isSuspendedEv>
  5435d0:	e3500000 	cmp	r0, #0	; 0x0
  5435d4:	1a000029 	bne	543680 <_ZN12SoundManager9playRadioEi+0xc4>
  5435d8:	e59460c4 	ldr	r6, [r4, #196]
  5435dc:	e3160001 	tst	r6, #1	; 0x1
  5435e0:	1a000026 	bne	543680 <_ZN12SoundManager9playRadioEi+0xc4>
  5435e4:	e3160010 	tst	r6, #16	; 0x10
  5435e8:	1a000024 	bne	543680 <_ZN12SoundManager9playRadioEi+0xc4>
  5435ec:	e2166020 	ands	r6, r6, #32	; 0x20
  5435f0:	1a000024 	bne	543688 <_ZN12SoundManager9playRadioEi+0xcc>
  5435f4:	e1a00004 	mov	r0, r4
  5435f8:	eb0000ac 	bl	5438b0 <_ZN12SoundManager23resetRadioListeningTimeEv>
  5435fc:	e3750001 	cmn	r5, #1	; 0x1
  543600:	0a00000c 	beq	543638 <_ZN12SoundManager9playRadioEi+0x7c>
  543604:	e3550000 	cmp	r5, #0	; 0x0
  543608:	e5943124 	ldr	r3, [r4, #292]
  54360c:	a1a02005 	movge	r2, r5
  543610:	b1a02006 	movlt	r2, r6
  543614:	e5845134 	str	r5, [r4, #308]
  543618:	b5846134 	strlt	r6, [r4, #308]
  54361c:	e1530002 	cmp	r3, r2
  543620:	d2433001 	suble	r3, r3, #1	; 0x1
  543624:	d5843134 	strle	r3, [r4, #308]
  543628:	ebf91d32 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  54362c:	e1a01005 	mov	r1, r5
  543630:	e59000a4 	ldr	r0, [r0, #164]
  543634:	ebfbcf99 	bl	4374a0 <_ZN5Radio10setStationEi>
  543638:	e28400ec 	add	r0, r4, #236	; 0xec
  54363c:	e28d5008 	add	r5, sp, #8	; 0x8
  543640:	ebffef14 	bl	53f298 <_ZN22RadioStationController14getNextTrackIdEv>
  543644:	e3a03000 	mov	r3, #0	; 0x0
  543648:	e1a01004 	mov	r1, r4
  54364c:	eddf7a14 	flds	s15, [pc, #80]
  543650:	edcd7a00 	fsts	s15, [sp]
  543654:	e1a02000 	mov	r2, r0
  543658:	e1a00005 	mov	r0, r5
  54365c:	eb002bd2 	bl	54e5ac <_ZNSt6vectorIP12DebugProfile13GameAllocatorIS1_EED1Ev+0x210>
  543660:	e1a01005 	mov	r1, r5
  543664:	e2840098 	add	r0, r4, #152	; 0x98
  543668:	eb0f54c5 	bl	918984 <_ZN3vox13EmitterHandleaSERKS0_>
  54366c:	e1a00005 	mov	r0, r5
  543670:	eb0f5460 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  543674:	e59430c4 	ldr	r3, [r4, #196]
  543678:	e3833001 	orr	r3, r3, #1	; 0x1
  54367c:	e58430c4 	str	r3, [r4, #196]
  543680:	e28dd030 	add	sp, sp, #48	; 0x30
  543684:	e8bd8070 	pop	{r4, r5, r6, pc}
  543688:	e1a00004 	mov	r0, r4
  54368c:	eb0000ef 	bl	543a50 <_ZN12SoundManager8iPodPlayEv>
  543690:	e59430c4 	ldr	r3, [r4, #196]
  543694:	e3c33c01 	bic	r3, r3, #256	; 0x100
  543698:	e3833001 	orr	r3, r3, #1	; 0x1
  54369c:	e58430c4 	str	r3, [r4, #196]
  5436a0:	eafffff6 	b	543680 <_ZN12SoundManager9playRadioEi+0xc4>
  5436a4:	3e4ccccd 	.word	0x3e4ccccd
