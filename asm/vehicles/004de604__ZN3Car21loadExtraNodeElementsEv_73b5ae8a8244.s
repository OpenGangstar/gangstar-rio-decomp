/* _ZN3Car21loadExtraNodeElementsEv
 * Car::loadExtraNodeElements()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32282
 * Address: 0x004de604  Size: 0x408
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Car; source candidate from embedded path
 * Source file candidate: Car.cpp
 * Section: .text
 * Alias symbol indices: 32282
 * Status: analysis listing
 */

004de604 <_ZN3Car21loadExtraNodeElementsEv>:
  4de604:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  4de608:	e5901024 	ldr	r1, [r0, #36]
  4de60c:	e59fa380 	ldr	sl, [pc, #896]	; 4de994 <_ZN3Car21loadExtraNodeElementsEv+0x390>
  4de610:	e24dd02c 	sub	sp, sp, #44	; 0x2c
  4de614:	e3510000 	cmp	r1, #0	; 0x0
  4de618:	e1a04000 	mov	r4, r0
  4de61c:	e08fa00a 	add	sl, pc, sl
  4de620:	e59052e0 	ldr	r5, [r0, #736]
  4de624:	0a000094 	beq	4de87c <_ZN3Car21loadExtraNodeElementsEv+0x278>
  4de628:	e59f2368 	ldr	r2, [pc, #872]	; 4de998 <_ZN3Car21loadExtraNodeElementsEv+0x394>
  4de62c:	e28d0024 	add	r0, sp, #36	; 0x24
  4de630:	e08f2002 	add	r2, pc, r2
  4de634:	eb06e8e1 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  4de638:	e59d3024 	ldr	r3, [sp, #36]
  4de63c:	e5853000 	str	r3, [r5]
  4de640:	e59d3024 	ldr	r3, [sp, #36]
  4de644:	e3530000 	cmp	r3, #0	; 0x0
  4de648:	0a000003 	beq	4de65c <_ZN3Car21loadExtraNodeElementsEv+0x58>
  4de64c:	e5932000 	ldr	r2, [r3]
  4de650:	e512000c 	ldr	r0, [r2, #-12]
  4de654:	e0830000 	add	r0, r3, r0
  4de658:	ebfaabdf 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4de65c:	e5941024 	ldr	r1, [r4, #36]
  4de660:	e59452e0 	ldr	r5, [r4, #736]
  4de664:	e3510000 	cmp	r1, #0	; 0x0
  4de668:	0a00008d 	beq	4de8a4 <_ZN3Car21loadExtraNodeElementsEv+0x2a0>
  4de66c:	e59f2328 	ldr	r2, [pc, #808]	; 4de99c <_ZN3Car21loadExtraNodeElementsEv+0x398>
  4de670:	e28d0020 	add	r0, sp, #32	; 0x20
  4de674:	e08f2002 	add	r2, pc, r2
  4de678:	eb06e8d0 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  4de67c:	e59d3020 	ldr	r3, [sp, #32]
  4de680:	e5853050 	str	r3, [r5, #80]
  4de684:	e59d3020 	ldr	r3, [sp, #32]
  4de688:	e3530000 	cmp	r3, #0	; 0x0
  4de68c:	0a000003 	beq	4de6a0 <_ZN3Car21loadExtraNodeElementsEv+0x9c>
  4de690:	e5932000 	ldr	r2, [r3]
  4de694:	e512000c 	ldr	r0, [r2, #-12]
  4de698:	e0830000 	add	r0, r3, r0
  4de69c:	ebfaabce 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4de6a0:	e5941024 	ldr	r1, [r4, #36]
  4de6a4:	e59452e0 	ldr	r5, [r4, #736]
  4de6a8:	e3510000 	cmp	r1, #0	; 0x0
  4de6ac:	0a000086 	beq	4de8cc <_ZN3Car21loadExtraNodeElementsEv+0x2c8>
  4de6b0:	e59f22e8 	ldr	r2, [pc, #744]	; 4de9a0 <_ZN3Car21loadExtraNodeElementsEv+0x39c>
  4de6b4:	e28d001c 	add	r0, sp, #28	; 0x1c
  4de6b8:	e08f2002 	add	r2, pc, r2
  4de6bc:	eb06e8bf 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  4de6c0:	e59d301c 	ldr	r3, [sp, #28]
  4de6c4:	e58530a0 	str	r3, [r5, #160]
  4de6c8:	e59d301c 	ldr	r3, [sp, #28]
  4de6cc:	e3530000 	cmp	r3, #0	; 0x0
  4de6d0:	0a000003 	beq	4de6e4 <_ZN3Car21loadExtraNodeElementsEv+0xe0>
  4de6d4:	e5932000 	ldr	r2, [r3]
  4de6d8:	e512000c 	ldr	r0, [r2, #-12]
  4de6dc:	e0830000 	add	r0, r3, r0
  4de6e0:	ebfaabbd 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4de6e4:	e5941024 	ldr	r1, [r4, #36]
  4de6e8:	e59452e0 	ldr	r5, [r4, #736]
  4de6ec:	e3510000 	cmp	r1, #0	; 0x0
  4de6f0:	0a00007f 	beq	4de8f4 <_ZN3Car21loadExtraNodeElementsEv+0x2f0>
  4de6f4:	e59f22a8 	ldr	r2, [pc, #680]	; 4de9a4 <_ZN3Car21loadExtraNodeElementsEv+0x3a0>
  4de6f8:	e28d0018 	add	r0, sp, #24	; 0x18
  4de6fc:	e08f2002 	add	r2, pc, r2
  4de700:	eb06e8ae 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  4de704:	e59d3018 	ldr	r3, [sp, #24]
  4de708:	e58530f0 	str	r3, [r5, #240]
  4de70c:	e59d3018 	ldr	r3, [sp, #24]
  4de710:	e3530000 	cmp	r3, #0	; 0x0
  4de714:	0a000003 	beq	4de728 <_ZN3Car21loadExtraNodeElementsEv+0x124>
  4de718:	e5932000 	ldr	r2, [r3]
  4de71c:	e512000c 	ldr	r0, [r2, #-12]
  4de720:	e0830000 	add	r0, r3, r0
  4de724:	ebfaabac 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4de728:	e59f9278 	ldr	r9, [pc, #632]	; 4de9a8 <_ZN3Car21loadExtraNodeElementsEv+0x3a4>
  4de72c:	e79a3009 	ldr	r3, [sl, r9]
  4de730:	e5933000 	ldr	r3, [r3]
  4de734:	e3530000 	cmp	r3, #0	; 0x0
  4de738:	ba00001d 	blt	4de7b4 <_ZN3Car21loadExtraNodeElementsEv+0x1b0>
  4de73c:	e59432dc 	ldr	r3, [r4, #732]
  4de740:	e3530000 	cmp	r3, #0	; 0x0
  4de744:	da00001a 	ble	4de7b4 <_ZN3Car21loadExtraNodeElementsEv+0x1b0>
  4de748:	e3a05000 	mov	r5, #0	; 0x0
  4de74c:	e3a0b001 	mov	fp, #1	; 0x1
  4de750:	e1a07005 	mov	r7, r5
  4de754:	e1a06005 	mov	r6, r5
  4de758:	e59482e0 	ldr	r8, [r4, #736]
  4de75c:	ebfc1c21 	bl	3e57e8 <_ZN16SceneNodeManager11getInstanceEv>
  4de760:	e79a1009 	ldr	r1, [sl, r9]
  4de764:	e1a02006 	mov	r2, r6
  4de768:	e1a03006 	mov	r3, r6
  4de76c:	e88d0840 	stm	sp, {r6, fp}
  4de770:	e0888005 	add	r8, r8, r5
  4de774:	e5911000 	ldr	r1, [r1]
  4de778:	e2877001 	add	r7, r7, #1	; 0x1
  4de77c:	ebfc1f22 	bl	3e640c <_ZN16SceneNodeManager4grabEiP11LevelObjectiPPPvb>
  4de780:	e1a01006 	mov	r1, r6
  4de784:	e5880004 	str	r0, [r8, #4]
  4de788:	e59432e0 	ldr	r3, [r4, #736]
  4de78c:	e0833005 	add	r3, r3, r5
  4de790:	e2855050 	add	r5, r5, #80	; 0x50
  4de794:	e5933004 	ldr	r3, [r3, #4]
  4de798:	e1a00003 	mov	r0, r3
  4de79c:	e5933000 	ldr	r3, [r3]
  4de7a0:	e1a0e00f 	mov	lr, pc
  4de7a4:	e593f054 	ldr	pc, [r3, #84]
  4de7a8:	e59432dc 	ldr	r3, [r4, #732]
  4de7ac:	e1530007 	cmp	r3, r7
  4de7b0:	caffffe8 	bgt	4de758 <_ZN3Car21loadExtraNodeElementsEv+0x154>
  4de7b4:	e5941024 	ldr	r1, [r4, #36]
  4de7b8:	e3510000 	cmp	r1, #0	; 0x0
  4de7bc:	0a000056 	beq	4de91c <_ZN3Car21loadExtraNodeElementsEv+0x318>
  4de7c0:	e59f21e4 	ldr	r2, [pc, #484]	; 4de9ac <_ZN3Car21loadExtraNodeElementsEv+0x3a8>
  4de7c4:	e28d0014 	add	r0, sp, #20	; 0x14
  4de7c8:	e08f2002 	add	r2, pc, r2
  4de7cc:	eb06e87b 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  4de7d0:	e59d3014 	ldr	r3, [sp, #20]
  4de7d4:	e3530000 	cmp	r3, #0	; 0x0
  4de7d8:	e5843154 	str	r3, [r4, #340]
  4de7dc:	0a000003 	beq	4de7f0 <_ZN3Car21loadExtraNodeElementsEv+0x1ec>
  4de7e0:	e5932000 	ldr	r2, [r3]
  4de7e4:	e512000c 	ldr	r0, [r2, #-12]
  4de7e8:	e0830000 	add	r0, r3, r0
  4de7ec:	ebfaab7a 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4de7f0:	e5941024 	ldr	r1, [r4, #36]
  4de7f4:	e3510000 	cmp	r1, #0	; 0x0
  4de7f8:	0a000051 	beq	4de944 <_ZN3Car21loadExtraNodeElementsEv+0x340>
  4de7fc:	e59f21ac 	ldr	r2, [pc, #428]	; 4de9b0 <_ZN3Car21loadExtraNodeElementsEv+0x3ac>
  4de800:	e28d0010 	add	r0, sp, #16	; 0x10
  4de804:	e08f2002 	add	r2, pc, r2
  4de808:	eb06e86c 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  4de80c:	e59d3010 	ldr	r3, [sp, #16]
  4de810:	e3530000 	cmp	r3, #0	; 0x0
  4de814:	e58430dc 	str	r3, [r4, #220]
  4de818:	0a000003 	beq	4de82c <_ZN3Car21loadExtraNodeElementsEv+0x228>
  4de81c:	e5932000 	ldr	r2, [r3]
  4de820:	e512000c 	ldr	r0, [r2, #-12]
  4de824:	e0830000 	add	r0, r3, r0
  4de828:	ebfaab6b 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4de82c:	e5941024 	ldr	r1, [r4, #36]
  4de830:	e3510000 	cmp	r1, #0	; 0x0
  4de834:	0a00004c 	beq	4de96c <_ZN3Car21loadExtraNodeElementsEv+0x368>
  4de838:	e59f2174 	ldr	r2, [pc, #372]	; 4de9b4 <_ZN3Car21loadExtraNodeElementsEv+0x3b0>
  4de83c:	e28d000c 	add	r0, sp, #12	; 0xc
  4de840:	e08f2002 	add	r2, pc, r2
  4de844:	eb06e85d 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  4de848:	e59d300c 	ldr	r3, [sp, #12]
  4de84c:	e3530000 	cmp	r3, #0	; 0x0
  4de850:	e5843150 	str	r3, [r4, #336]
  4de854:	0a000003 	beq	4de868 <_ZN3Car21loadExtraNodeElementsEv+0x264>
  4de858:	e5932000 	ldr	r2, [r3]
  4de85c:	e512000c 	ldr	r0, [r2, #-12]
  4de860:	e0830000 	add	r0, r3, r0
  4de864:	ebfaab5c 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4de868:	e1a00004 	mov	r0, r4
  4de86c:	e3a01000 	mov	r1, #0	; 0x0
  4de870:	eb0516e4 	bl	624408 <_ZN7Vehicle14toggleInteriorEb>
  4de874:	e28dd02c 	add	sp, sp, #44	; 0x2c
  4de878:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  4de87c:	e59f0134 	ldr	r0, [pc, #308]	; 4de9b8 <_ZN3Car21loadExtraNodeElementsEv+0x3b4>
  4de880:	e3a010a6 	mov	r1, #166	; 0xa6
  4de884:	e59f2130 	ldr	r2, [pc, #304]	; 4de9bc <_ZN3Car21loadExtraNodeElementsEv+0x3b8>
  4de888:	e59f3130 	ldr	r3, [pc, #304]	; 4de9c0 <_ZN3Car21loadExtraNodeElementsEv+0x3bc>
  4de88c:	e08f0000 	add	r0, pc, r0
  4de890:	e08f2002 	add	r2, pc, r2
  4de894:	e08f3003 	add	r3, pc, r3
  4de898:	ebfa4ab8 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4de89c:	e5941024 	ldr	r1, [r4, #36]
  4de8a0:	eaffff60 	b	4de628 <_ZN3Car21loadExtraNodeElementsEv+0x24>
  4de8a4:	e59f0118 	ldr	r0, [pc, #280]	; 4de9c4 <_ZN3Car21loadExtraNodeElementsEv+0x3c0>
  4de8a8:	e3a010a6 	mov	r1, #166	; 0xa6
  4de8ac:	e59f2114 	ldr	r2, [pc, #276]	; 4de9c8 <_ZN3Car21loadExtraNodeElementsEv+0x3c4>
  4de8b0:	e59f3114 	ldr	r3, [pc, #276]	; 4de9cc <_ZN3Car21loadExtraNodeElementsEv+0x3c8>
  4de8b4:	e08f0000 	add	r0, pc, r0
  4de8b8:	e08f2002 	add	r2, pc, r2
  4de8bc:	e08f3003 	add	r3, pc, r3
  4de8c0:	ebfa4aae 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4de8c4:	e5941024 	ldr	r1, [r4, #36]
  4de8c8:	eaffff67 	b	4de66c <_ZN3Car21loadExtraNodeElementsEv+0x68>
  4de8cc:	e59f00fc 	ldr	r0, [pc, #252]	; 4de9d0 <_ZN3Car21loadExtraNodeElementsEv+0x3cc>
  4de8d0:	e3a010a6 	mov	r1, #166	; 0xa6
  4de8d4:	e59f20f8 	ldr	r2, [pc, #248]	; 4de9d4 <_ZN3Car21loadExtraNodeElementsEv+0x3d0>
  4de8d8:	e59f30f8 	ldr	r3, [pc, #248]	; 4de9d8 <_ZN3Car21loadExtraNodeElementsEv+0x3d4>
  4de8dc:	e08f0000 	add	r0, pc, r0
  4de8e0:	e08f2002 	add	r2, pc, r2
  4de8e4:	e08f3003 	add	r3, pc, r3
  4de8e8:	ebfa4aa4 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4de8ec:	e5941024 	ldr	r1, [r4, #36]
  4de8f0:	eaffff6e 	b	4de6b0 <_ZN3Car21loadExtraNodeElementsEv+0xac>
  4de8f4:	e59f00e0 	ldr	r0, [pc, #224]	; 4de9dc <_ZN3Car21loadExtraNodeElementsEv+0x3d8>
  4de8f8:	e3a010a6 	mov	r1, #166	; 0xa6
  4de8fc:	e59f20dc 	ldr	r2, [pc, #220]	; 4de9e0 <_ZN3Car21loadExtraNodeElementsEv+0x3dc>
  4de900:	e59f30dc 	ldr	r3, [pc, #220]	; 4de9e4 <_ZN3Car21loadExtraNodeElementsEv+0x3e0>
  4de904:	e08f0000 	add	r0, pc, r0
  4de908:	e08f2002 	add	r2, pc, r2
  4de90c:	e08f3003 	add	r3, pc, r3
  4de910:	ebfa4a9a 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4de914:	e5941024 	ldr	r1, [r4, #36]
  4de918:	eaffff75 	b	4de6f4 <_ZN3Car21loadExtraNodeElementsEv+0xf0>
  4de91c:	e59f00c4 	ldr	r0, [pc, #196]	; 4de9e8 <_ZN3Car21loadExtraNodeElementsEv+0x3e4>
  4de920:	e3a010a6 	mov	r1, #166	; 0xa6
  4de924:	e59f20c0 	ldr	r2, [pc, #192]	; 4de9ec <_ZN3Car21loadExtraNodeElementsEv+0x3e8>
  4de928:	e59f30c0 	ldr	r3, [pc, #192]	; 4de9f0 <_ZN3Car21loadExtraNodeElementsEv+0x3ec>
  4de92c:	e08f0000 	add	r0, pc, r0
  4de930:	e08f2002 	add	r2, pc, r2
  4de934:	e08f3003 	add	r3, pc, r3
  4de938:	ebfa4a90 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4de93c:	e5941024 	ldr	r1, [r4, #36]
  4de940:	eaffff9e 	b	4de7c0 <_ZN3Car21loadExtraNodeElementsEv+0x1bc>
  4de944:	e59f00a8 	ldr	r0, [pc, #168]	; 4de9f4 <_ZN3Car21loadExtraNodeElementsEv+0x3f0>
  4de948:	e3a010a6 	mov	r1, #166	; 0xa6
  4de94c:	e59f20a4 	ldr	r2, [pc, #164]	; 4de9f8 <_ZN3Car21loadExtraNodeElementsEv+0x3f4>
  4de950:	e59f30a4 	ldr	r3, [pc, #164]	; 4de9fc <_ZN3Car21loadExtraNodeElementsEv+0x3f8>
  4de954:	e08f0000 	add	r0, pc, r0
  4de958:	e08f2002 	add	r2, pc, r2
  4de95c:	e08f3003 	add	r3, pc, r3
  4de960:	ebfa4a86 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4de964:	e5941024 	ldr	r1, [r4, #36]
  4de968:	eaffffa3 	b	4de7fc <_ZN3Car21loadExtraNodeElementsEv+0x1f8>
  4de96c:	e59f008c 	ldr	r0, [pc, #140]	; 4dea00 <_ZN3Car21loadExtraNodeElementsEv+0x3fc>
  4de970:	e3a010a6 	mov	r1, #166	; 0xa6
  4de974:	e59f2088 	ldr	r2, [pc, #136]	; 4dea04 <_ZN3Car21loadExtraNodeElementsEv+0x400>
  4de978:	e59f3088 	ldr	r3, [pc, #136]	; 4dea08 <_ZN3Car21loadExtraNodeElementsEv+0x404>
  4de97c:	e08f0000 	add	r0, pc, r0
  4de980:	e08f2002 	add	r2, pc, r2
  4de984:	e08f3003 	add	r3, pc, r3
  4de988:	ebfa4a7c 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4de98c:	e5941024 	ldr	r1, [r4, #36]
  4de990:	eaffffa8 	b	4de838 <_ZN3Car21loadExtraNodeElementsEv+0x234>
  4de994:	009a6e88 	.word	0x009a6e88
  4de998:	00864dfc 	.word	0x00864dfc
  4de99c:	00864dd0 	.word	0x00864dd0
  4de9a0:	00864da4 	.word	0x00864da4
  4de9a4:	00864d78 	.word	0x00864d78
  4de9a8:	00002fcc 	.word	0x00002fcc
  4de9ac:	00864cc4 	.word	0x00864cc4
  4de9b0:	00865044 	.word	0x00865044
  4de9b4:	00864c6c 	.word	0x00864c6c
  4de9b8:	0084b508 	.word	0x0084b508
  4de9bc:	008661f0 	.word	0x008661f0
  4de9c0:	0084b53c 	.word	0x0084b53c
  4de9c4:	0084b4e0 	.word	0x0084b4e0
  4de9c8:	008661c8 	.word	0x008661c8
  4de9cc:	0084b514 	.word	0x0084b514
  4de9d0:	0084b4b8 	.word	0x0084b4b8
  4de9d4:	008661a0 	.word	0x008661a0
  4de9d8:	0084b4ec 	.word	0x0084b4ec
  4de9dc:	0084b490 	.word	0x0084b490
  4de9e0:	00866178 	.word	0x00866178
  4de9e4:	0084b4c4 	.word	0x0084b4c4
  4de9e8:	0084b468 	.word	0x0084b468
  4de9ec:	00866150 	.word	0x00866150
  4de9f0:	0084b49c 	.word	0x0084b49c
  4de9f4:	0084b440 	.word	0x0084b440
  4de9f8:	00866128 	.word	0x00866128
  4de9fc:	0084b474 	.word	0x0084b474
  4dea00:	0084b418 	.word	0x0084b418
  4dea04:	00866100 	.word	0x00866100
  4dea08:	0084b44c 	.word	0x0084b44c
