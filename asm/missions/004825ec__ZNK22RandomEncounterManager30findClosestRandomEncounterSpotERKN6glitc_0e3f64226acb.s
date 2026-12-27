/* _ZNK22RandomEncounterManager30findClosestRandomEncounterSpotERKN6glitch4core8vector3dIfEEi
 * RandomEncounterManager::findClosestRandomEncounterSpot(glitch::core::vector3d<float> const&, int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34165
 * Address: 0x004825ec  Size: 0x1c0
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:RandomEncounterManager; source candidate from embedded path
 * Source file candidate: RandomEncounterManager.cpp
 * Section: .text
 * Alias symbol indices: 34165
 * Status: analysis listing
 */

004825ec <_ZNK22RandomEncounterManager30findClosestRandomEncounterSpotERKN6glitch4core8vector3dIfEEi>:
  4825ec:	e92d45f0 	push	{r4, r5, r6, r7, r8, sl, lr}
  4825f0:	e59f5198 	ldr	r5, [pc, #408]	; 482790 <_ZNK22RandomEncounterManager30findClosestRandomEncounterSpotERKN6glitch4core8vector3dIfEEi+0x1a4>
  4825f4:	e59f6198 	ldr	r6, [pc, #408]	; 482794 <_ZNK22RandomEncounterManager30findClosestRandomEncounterSpotERKN6glitch4core8vector3dIfEEi+0x1a8>
  4825f8:	e1a04002 	mov	r4, r2
  4825fc:	e08f5005 	add	r5, pc, r5
  482600:	e24dd014 	sub	sp, sp, #20	; 0x14
  482604:	e3a03000 	mov	r3, #0	; 0x0
  482608:	e7952006 	ldr	r2, [r5, r6]
  48260c:	e58d3008 	str	r3, [sp, #8]
  482610:	e58d3000 	str	r3, [sp]
  482614:	e58d3004 	str	r3, [sp, #4]
  482618:	e5d23000 	ldrb	r3, [r2]
  48261c:	e3530000 	cmp	r3, #0	; 0x0
  482620:	1a000041 	bne	48272c <_ZNK22RandomEncounterManager30findClosestRandomEncounterSpotERKN6glitch4core8vector3dIfEEi+0x140>
  482624:	e59f316c 	ldr	r3, [pc, #364]	; 482798 <_ZNK22RandomEncounterManager30findClosestRandomEncounterSpotERKN6glitch4core8vector3dIfEEi+0x1ac>
  482628:	e3a01003 	mov	r1, #3	; 0x3
  48262c:	e7950003 	ldr	r0, [r5, r3]
  482630:	eb056daa 	bl	5ddce0 <_ZNK17GameObjectManager8GetFirstEi>
  482634:	e3500000 	cmp	r0, #0	; 0x0
  482638:	e1a03000 	mov	r3, r0
  48263c:	e58d000c 	str	r0, [sp, #12]
  482640:	0a00001b 	beq	4826b4 <_ZNK22RandomEncounterManager30findClosestRandomEncounterSpotERKN6glitch4core8vector3dIfEEi+0xc8>
  482644:	e59f7150 	ldr	r7, [pc, #336]	; 48279c <_ZNK22RandomEncounterManager30findClosestRandomEncounterSpotERKN6glitch4core8vector3dIfEEi+0x1b0>
  482648:	e1a0a00d 	mov	sl, sp
  48264c:	e28d800c 	add	r8, sp, #12	; 0xc
  482650:	e08f7007 	add	r7, pc, r7
  482654:	ea000003 	b	482668 <_ZNK22RandomEncounterManager30findClosestRandomEncounterSpotERKN6glitch4core8vector3dIfEEi+0x7c>
  482658:	e5933014 	ldr	r3, [r3, #20]
  48265c:	e3530000 	cmp	r3, #0	; 0x0
  482660:	e58d300c 	str	r3, [sp, #12]
  482664:	0a000012 	beq	4826b4 <_ZNK22RandomEncounterManager30findClosestRandomEncounterSpotERKN6glitch4core8vector3dIfEEi+0xc8>
  482668:	e593204c 	ldr	r2, [r3, #76]
  48266c:	e5922010 	ldr	r2, [r2, #16]
  482670:	e352001d 	cmp	r2, #29	; 0x1d
  482674:	1afffff7 	bne	482658 <_ZNK22RandomEncounterManager30findClosestRandomEncounterSpotERKN6glitch4core8vector3dIfEEi+0x6c>
  482678:	e7952006 	ldr	r2, [r5, r6]
  48267c:	e5d22000 	ldrb	r2, [r2]
  482680:	e3520000 	cmp	r2, #0	; 0x0
  482684:	1a000022 	bne	482714 <_ZNK22RandomEncounterManager30findClosestRandomEncounterSpotERKN6glitch4core8vector3dIfEEi+0x128>
  482688:	e5932050 	ldr	r2, [r3, #80]
  48268c:	e1540002 	cmp	r4, r2
  482690:	1afffff0 	bne	482658 <_ZNK22RandomEncounterManager30findClosestRandomEncounterSpotERKN6glitch4core8vector3dIfEEi+0x6c>
  482694:	e1a0000d 	mov	r0, sp
  482698:	e1a01008 	mov	r1, r8
  48269c:	eb002970 	bl	48cc64 <_ZNSt6vectorIP11LevelObject13GameAllocatorIS1_EE9push_backERKS1_>
  4826a0:	e59d300c 	ldr	r3, [sp, #12]
  4826a4:	e5933014 	ldr	r3, [r3, #20]
  4826a8:	e3530000 	cmp	r3, #0	; 0x0
  4826ac:	e58d300c 	str	r3, [sp, #12]
  4826b0:	1affffec 	bne	482668 <_ZNK22RandomEncounterManager30findClosestRandomEncounterSpotERKN6glitch4core8vector3dIfEEi+0x7c>
  4826b4:	e59d7000 	ldr	r7, [sp]
  4826b8:	e59d4004 	ldr	r4, [sp, #4]
  4826bc:	e0674004 	rsb	r4, r7, r4
  4826c0:	e1b03144 	asrs	r3, r4, #2
  4826c4:	0a000027 	beq	482768 <_ZNK22RandomEncounterManager30findClosestRandomEncounterSpotERKN6glitch4core8vector3dIfEEi+0x17c>
  4826c8:	ebfbbb86 	bl	3714e8 <_ZN3glf11GlobalsBaseD1Ev-0x60>
  4826cc:	e59d7000 	ldr	r7, [sp]
  4826d0:	e59d1004 	ldr	r1, [sp, #4]
  4826d4:	e0671001 	rsb	r1, r7, r1
  4826d8:	e1a01141 	asr	r1, r1, #2
  4826dc:	ebfbfb8d 	bl	381518 <__aeabi_uidivmod>
  4826e0:	e7953006 	ldr	r3, [r5, r6]
  4826e4:	e5d33000 	ldrb	r3, [r3]
  4826e8:	e3530000 	cmp	r3, #0	; 0x0
  4826ec:	e7974101 	ldr	r4, [r7, r1, lsl #2]
  4826f0:	1a000012 	bne	482740 <_ZNK22RandomEncounterManager30findClosestRandomEncounterSpotERKN6glitch4core8vector3dIfEEi+0x154>
  4826f4:	e3570000 	cmp	r7, #0	; 0x0
  4826f8:	0a000002 	beq	482708 <_ZNK22RandomEncounterManager30findClosestRandomEncounterSpotERKN6glitch4core8vector3dIfEEi+0x11c>
  4826fc:	e1a00007 	mov	r0, r7
  482700:	e3a01000 	mov	r1, #0	; 0x0
  482704:	ebfc271d 	bl	38c380 <_Z10CustomFreePvi>
  482708:	e1a00004 	mov	r0, r4
  48270c:	e28dd014 	add	sp, sp, #20	; 0x14
  482710:	e8bd85f0 	pop	{r4, r5, r6, r7, r8, sl, pc}
  482714:	e5932030 	ldr	r2, [r3, #48]
  482718:	e1a00007 	mov	r0, r7
  48271c:	e5931050 	ldr	r1, [r3, #80]
  482720:	eb1209f8 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  482724:	e59d300c 	ldr	r3, [sp, #12]
  482728:	eaffffd6 	b	482688 <_ZNK22RandomEncounterManager30findClosestRandomEncounterSpotERKN6glitch4core8vector3dIfEEi+0x9c>
  48272c:	e59f006c 	ldr	r0, [pc, #108]	; 4827a0 <_ZNK22RandomEncounterManager30findClosestRandomEncounterSpotERKN6glitch4core8vector3dIfEEi+0x1b4>
  482730:	e1a01004 	mov	r1, r4
  482734:	e08f0000 	add	r0, pc, r0
  482738:	eb1209f2 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  48273c:	eaffffb8 	b	482624 <_ZNK22RandomEncounterManager30findClosestRandomEncounterSpotERKN6glitch4core8vector3dIfEEi+0x38>
  482740:	e1a0000d 	mov	r0, sp
  482744:	eb0029ae 	bl	48ce04 <_ZNKSt6vectorIP11LevelObject13GameAllocatorIS1_EE4sizeEv>
  482748:	e5942050 	ldr	r2, [r4, #80]
  48274c:	e5943030 	ldr	r3, [r4, #48]
  482750:	e1a01000 	mov	r1, r0
  482754:	e59f0048 	ldr	r0, [pc, #72]	; 4827a4 <_ZNK22RandomEncounterManager30findClosestRandomEncounterSpotERKN6glitch4core8vector3dIfEEi+0x1b8>
  482758:	e08f0000 	add	r0, pc, r0
  48275c:	eb1209e9 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  482760:	e59d7000 	ldr	r7, [sp]
  482764:	eaffffe2 	b	4826f4 <_ZNK22RandomEncounterManager30findClosestRandomEncounterSpotERKN6glitch4core8vector3dIfEEi+0x108>
  482768:	e7952006 	ldr	r2, [r5, r6]
  48276c:	e5d24000 	ldrb	r4, [r2]
  482770:	e3540000 	cmp	r4, #0	; 0x0
  482774:	0affffde 	beq	4826f4 <_ZNK22RandomEncounterManager30findClosestRandomEncounterSpotERKN6glitch4core8vector3dIfEEi+0x108>
  482778:	e59f0028 	ldr	r0, [pc, #40]	; 4827a8 <_ZNK22RandomEncounterManager30findClosestRandomEncounterSpotERKN6glitch4core8vector3dIfEEi+0x1bc>
  48277c:	e1a04003 	mov	r4, r3
  482780:	e08f0000 	add	r0, pc, r0
  482784:	eb1209df 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  482788:	e59d7000 	ldr	r7, [sp]
  48278c:	eaffffd8 	b	4826f4 <_ZNK22RandomEncounterManager30findClosestRandomEncounterSpotERKN6glitch4core8vector3dIfEEi+0x108>
  482790:	00a02ea8 	.word	0x00a02ea8
  482794:	00000834 	.word	0x00000834
  482798:	00003600 	.word	0x00003600
  48279c:	008b65d4 	.word	0x008b65d4
  4827a0:	008b655c 	.word	0x008b655c
  4827a4:	008b6554 	.word	0x008b6554
  4827a8:	008b64c4 	.word	0x008b64c4
