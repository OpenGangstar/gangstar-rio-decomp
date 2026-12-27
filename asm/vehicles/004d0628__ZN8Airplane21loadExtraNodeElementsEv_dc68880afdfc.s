/* _ZN8Airplane21loadExtraNodeElementsEv
 * Airplane::loadExtraNodeElements()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14126
 * Address: 0x004d0628  Size: 0x55c
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Airplane; source candidate from embedded path
 * Source file candidate: Airplane.cpp
 * Section: .text
 * Alias symbol indices: 14126
 * Status: analysis listing
 */

004d0628 <_ZN8Airplane21loadExtraNodeElementsEv>:
  4d0628:	e92d4030 	push	{r4, r5, lr}
  4d062c:	e5d03962 	ldrb	r3, [r0, #2402]
  4d0630:	e24dd034 	sub	sp, sp, #52	; 0x34
  4d0634:	e1a04000 	mov	r4, r0
  4d0638:	e3530000 	cmp	r3, #0	; 0x0
  4d063c:	0a000075 	beq	4d0818 <_ZN8Airplane21loadExtraNodeElementsEv+0x1f0>
  4d0640:	e5901024 	ldr	r1, [r0, #36]
  4d0644:	e59052e0 	ldr	r5, [r0, #736]
  4d0648:	e3510000 	cmp	r1, #0	; 0x0
  4d064c:	0a0000e4 	beq	4d09e4 <_ZN8Airplane21loadExtraNodeElementsEv+0x3bc>
  4d0650:	e59f247c 	ldr	r2, [pc, #1148]	; 4d0ad4 <_ZN8Airplane21loadExtraNodeElementsEv+0x4ac>
  4d0654:	e28d001c 	add	r0, sp, #28	; 0x1c
  4d0658:	e08f2002 	add	r2, pc, r2
  4d065c:	eb0720d7 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  4d0660:	e59d301c 	ldr	r3, [sp, #28]
  4d0664:	e5853000 	str	r3, [r5]
  4d0668:	e59d301c 	ldr	r3, [sp, #28]
  4d066c:	e3530000 	cmp	r3, #0	; 0x0
  4d0670:	0a000003 	beq	4d0684 <_ZN8Airplane21loadExtraNodeElementsEv+0x5c>
  4d0674:	e5932000 	ldr	r2, [r3]
  4d0678:	e512000c 	ldr	r0, [r2, #-12]
  4d067c:	e0830000 	add	r0, r3, r0
  4d0680:	ebfae3d5 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4d0684:	e5941024 	ldr	r1, [r4, #36]
  4d0688:	e59452e0 	ldr	r5, [r4, #736]
  4d068c:	e3510000 	cmp	r1, #0	; 0x0
  4d0690:	0a0000dd 	beq	4d0a0c <_ZN8Airplane21loadExtraNodeElementsEv+0x3e4>
  4d0694:	e59f243c 	ldr	r2, [pc, #1084]	; 4d0ad8 <_ZN8Airplane21loadExtraNodeElementsEv+0x4b0>
  4d0698:	e28d0018 	add	r0, sp, #24	; 0x18
  4d069c:	e08f2002 	add	r2, pc, r2
  4d06a0:	eb0720c6 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  4d06a4:	e59d3018 	ldr	r3, [sp, #24]
  4d06a8:	e5853050 	str	r3, [r5, #80]
  4d06ac:	e59d3018 	ldr	r3, [sp, #24]
  4d06b0:	e3530000 	cmp	r3, #0	; 0x0
  4d06b4:	0a000003 	beq	4d06c8 <_ZN8Airplane21loadExtraNodeElementsEv+0xa0>
  4d06b8:	e5932000 	ldr	r2, [r3]
  4d06bc:	e512000c 	ldr	r0, [r2, #-12]
  4d06c0:	e0830000 	add	r0, r3, r0
  4d06c4:	ebfae3c4 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4d06c8:	e5941024 	ldr	r1, [r4, #36]
  4d06cc:	e59452e0 	ldr	r5, [r4, #736]
  4d06d0:	e3510000 	cmp	r1, #0	; 0x0
  4d06d4:	0a0000ae 	beq	4d0994 <_ZN8Airplane21loadExtraNodeElementsEv+0x36c>
  4d06d8:	e59f23fc 	ldr	r2, [pc, #1020]	; 4d0adc <_ZN8Airplane21loadExtraNodeElementsEv+0x4b4>
  4d06dc:	e28d0014 	add	r0, sp, #20	; 0x14
  4d06e0:	e08f2002 	add	r2, pc, r2
  4d06e4:	eb0720b5 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  4d06e8:	e59d3014 	ldr	r3, [sp, #20]
  4d06ec:	e58530a0 	str	r3, [r5, #160]
  4d06f0:	e59d3014 	ldr	r3, [sp, #20]
  4d06f4:	e3530000 	cmp	r3, #0	; 0x0
  4d06f8:	0a000003 	beq	4d070c <_ZN8Airplane21loadExtraNodeElementsEv+0xe4>
  4d06fc:	e5932000 	ldr	r2, [r3]
  4d0700:	e512000c 	ldr	r0, [r2, #-12]
  4d0704:	e0830000 	add	r0, r3, r0
  4d0708:	ebfae3b3 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4d070c:	e5941024 	ldr	r1, [r4, #36]
  4d0710:	e59452e0 	ldr	r5, [r4, #736]
  4d0714:	e3510000 	cmp	r1, #0	; 0x0
  4d0718:	0a0000a7 	beq	4d09bc <_ZN8Airplane21loadExtraNodeElementsEv+0x394>
  4d071c:	e59f23bc 	ldr	r2, [pc, #956]	; 4d0ae0 <_ZN8Airplane21loadExtraNodeElementsEv+0x4b8>
  4d0720:	e28d0010 	add	r0, sp, #16	; 0x10
  4d0724:	e08f2002 	add	r2, pc, r2
  4d0728:	eb0720a4 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  4d072c:	e59d3010 	ldr	r3, [sp, #16]
  4d0730:	e58530f0 	str	r3, [r5, #240]
  4d0734:	e59d3010 	ldr	r3, [sp, #16]
  4d0738:	e3530000 	cmp	r3, #0	; 0x0
  4d073c:	0a000003 	beq	4d0750 <_ZN8Airplane21loadExtraNodeElementsEv+0x128>
  4d0740:	e5932000 	ldr	r2, [r3]
  4d0744:	e512000c 	ldr	r0, [r2, #-12]
  4d0748:	e0830000 	add	r0, r3, r0
  4d074c:	ebfae3a2 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4d0750:	e5941024 	ldr	r1, [r4, #36]
  4d0754:	e3510000 	cmp	r1, #0	; 0x0
  4d0758:	0a000079 	beq	4d0944 <_ZN8Airplane21loadExtraNodeElementsEv+0x31c>
  4d075c:	e59f2380 	ldr	r2, [pc, #896]	; 4d0ae4 <_ZN8Airplane21loadExtraNodeElementsEv+0x4bc>
  4d0760:	e28d000c 	add	r0, sp, #12	; 0xc
  4d0764:	e08f2002 	add	r2, pc, r2
  4d0768:	eb072094 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  4d076c:	e59d300c 	ldr	r3, [sp, #12]
  4d0770:	e3530000 	cmp	r3, #0	; 0x0
  4d0774:	e5843154 	str	r3, [r4, #340]
  4d0778:	0a000003 	beq	4d078c <_ZN8Airplane21loadExtraNodeElementsEv+0x164>
  4d077c:	e5932000 	ldr	r2, [r3]
  4d0780:	e512000c 	ldr	r0, [r2, #-12]
  4d0784:	e0830000 	add	r0, r3, r0
  4d0788:	ebfae393 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4d078c:	e5941024 	ldr	r1, [r4, #36]
  4d0790:	e3510000 	cmp	r1, #0	; 0x0
  4d0794:	0a000074 	beq	4d096c <_ZN8Airplane21loadExtraNodeElementsEv+0x344>
  4d0798:	e59f2348 	ldr	r2, [pc, #840]	; 4d0ae8 <_ZN8Airplane21loadExtraNodeElementsEv+0x4c0>
  4d079c:	e28d0008 	add	r0, sp, #8	; 0x8
  4d07a0:	e08f2002 	add	r2, pc, r2
  4d07a4:	eb072085 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  4d07a8:	e59d3008 	ldr	r3, [sp, #8]
  4d07ac:	e3530000 	cmp	r3, #0	; 0x0
  4d07b0:	e58430dc 	str	r3, [r4, #220]
  4d07b4:	0a000003 	beq	4d07c8 <_ZN8Airplane21loadExtraNodeElementsEv+0x1a0>
  4d07b8:	e5932000 	ldr	r2, [r3]
  4d07bc:	e512000c 	ldr	r0, [r2, #-12]
  4d07c0:	e0830000 	add	r0, r3, r0
  4d07c4:	ebfae384 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4d07c8:	e5941024 	ldr	r1, [r4, #36]
  4d07cc:	e3510000 	cmp	r1, #0	; 0x0
  4d07d0:	0a000051 	beq	4d091c <_ZN8Airplane21loadExtraNodeElementsEv+0x2f4>
  4d07d4:	e59f2310 	ldr	r2, [pc, #784]	; 4d0aec <_ZN8Airplane21loadExtraNodeElementsEv+0x4c4>
  4d07d8:	e28d0004 	add	r0, sp, #4	; 0x4
  4d07dc:	e08f2002 	add	r2, pc, r2
  4d07e0:	eb072076 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  4d07e4:	e59d3004 	ldr	r3, [sp, #4]
  4d07e8:	e3530000 	cmp	r3, #0	; 0x0
  4d07ec:	e5843150 	str	r3, [r4, #336]
  4d07f0:	0a000003 	beq	4d0804 <_ZN8Airplane21loadExtraNodeElementsEv+0x1dc>
  4d07f4:	e5932000 	ldr	r2, [r3]
  4d07f8:	e512000c 	ldr	r0, [r2, #-12]
  4d07fc:	e0830000 	add	r0, r3, r0
  4d0800:	ebfae375 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4d0804:	e1a00004 	mov	r0, r4
  4d0808:	e3a01000 	mov	r1, #0	; 0x0
  4d080c:	eb054efd 	bl	624408 <_ZN7Vehicle14toggleInteriorEb>
  4d0810:	e28dd034 	add	sp, sp, #52	; 0x34
  4d0814:	e8bd8030 	pop	{r4, r5, pc}
  4d0818:	e5901024 	ldr	r1, [r0, #36]
  4d081c:	e59052e0 	ldr	r5, [r0, #736]
  4d0820:	e3510000 	cmp	r1, #0	; 0x0
  4d0824:	0a00008c 	beq	4d0a5c <_ZN8Airplane21loadExtraNodeElementsEv+0x434>
  4d0828:	e59f22c0 	ldr	r2, [pc, #704]	; 4d0af0 <_ZN8Airplane21loadExtraNodeElementsEv+0x4c8>
  4d082c:	e28d002c 	add	r0, sp, #44	; 0x2c
  4d0830:	e08f2002 	add	r2, pc, r2
  4d0834:	eb072061 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  4d0838:	e59d302c 	ldr	r3, [sp, #44]
  4d083c:	e5853000 	str	r3, [r5]
  4d0840:	e59d302c 	ldr	r3, [sp, #44]
  4d0844:	e3530000 	cmp	r3, #0	; 0x0
  4d0848:	0a000003 	beq	4d085c <_ZN8Airplane21loadExtraNodeElementsEv+0x234>
  4d084c:	e5932000 	ldr	r2, [r3]
  4d0850:	e512000c 	ldr	r0, [r2, #-12]
  4d0854:	e0830000 	add	r0, r3, r0
  4d0858:	ebfae35f 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4d085c:	e5941024 	ldr	r1, [r4, #36]
  4d0860:	e59452e0 	ldr	r5, [r4, #736]
  4d0864:	e3510000 	cmp	r1, #0	; 0x0
  4d0868:	0a000085 	beq	4d0a84 <_ZN8Airplane21loadExtraNodeElementsEv+0x45c>
  4d086c:	e59f2280 	ldr	r2, [pc, #640]	; 4d0af4 <_ZN8Airplane21loadExtraNodeElementsEv+0x4cc>
  4d0870:	e28d0028 	add	r0, sp, #40	; 0x28
  4d0874:	e08f2002 	add	r2, pc, r2
  4d0878:	eb072050 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  4d087c:	e59d3028 	ldr	r3, [sp, #40]
  4d0880:	e5853050 	str	r3, [r5, #80]
  4d0884:	e59d3028 	ldr	r3, [sp, #40]
  4d0888:	e3530000 	cmp	r3, #0	; 0x0
  4d088c:	0a000003 	beq	4d08a0 <_ZN8Airplane21loadExtraNodeElementsEv+0x278>
  4d0890:	e5932000 	ldr	r2, [r3]
  4d0894:	e512000c 	ldr	r0, [r2, #-12]
  4d0898:	e0830000 	add	r0, r3, r0
  4d089c:	ebfae34e 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4d08a0:	e5941024 	ldr	r1, [r4, #36]
  4d08a4:	e59452e0 	ldr	r5, [r4, #736]
  4d08a8:	e3510000 	cmp	r1, #0	; 0x0
  4d08ac:	0a00007e 	beq	4d0aac <_ZN8Airplane21loadExtraNodeElementsEv+0x484>
  4d08b0:	e59f2240 	ldr	r2, [pc, #576]	; 4d0af8 <_ZN8Airplane21loadExtraNodeElementsEv+0x4d0>
  4d08b4:	e28d0024 	add	r0, sp, #36	; 0x24
  4d08b8:	e08f2002 	add	r2, pc, r2
  4d08bc:	eb07203f 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  4d08c0:	e59d3024 	ldr	r3, [sp, #36]
  4d08c4:	e58530a0 	str	r3, [r5, #160]
  4d08c8:	e59d3024 	ldr	r3, [sp, #36]
  4d08cc:	e3530000 	cmp	r3, #0	; 0x0
  4d08d0:	0a000003 	beq	4d08e4 <_ZN8Airplane21loadExtraNodeElementsEv+0x2bc>
  4d08d4:	e5932000 	ldr	r2, [r3]
  4d08d8:	e512000c 	ldr	r0, [r2, #-12]
  4d08dc:	e0830000 	add	r0, r3, r0
  4d08e0:	ebfae33d 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4d08e4:	e5941024 	ldr	r1, [r4, #36]
  4d08e8:	e59452e0 	ldr	r5, [r4, #736]
  4d08ec:	e3510000 	cmp	r1, #0	; 0x0
  4d08f0:	0a00004f 	beq	4d0a34 <_ZN8Airplane21loadExtraNodeElementsEv+0x40c>
  4d08f4:	e59f2200 	ldr	r2, [pc, #512]	; 4d0afc <_ZN8Airplane21loadExtraNodeElementsEv+0x4d4>
  4d08f8:	e28d0020 	add	r0, sp, #32	; 0x20
  4d08fc:	e08f2002 	add	r2, pc, r2
  4d0900:	eb07202e 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  4d0904:	e59d3020 	ldr	r3, [sp, #32]
  4d0908:	e58530f0 	str	r3, [r5, #240]
  4d090c:	e59d3020 	ldr	r3, [sp, #32]
  4d0910:	e3530000 	cmp	r3, #0	; 0x0
  4d0914:	1affff89 	bne	4d0740 <_ZN8Airplane21loadExtraNodeElementsEv+0x118>
  4d0918:	eaffff8c 	b	4d0750 <_ZN8Airplane21loadExtraNodeElementsEv+0x128>
  4d091c:	e59f01dc 	ldr	r0, [pc, #476]	; 4d0b00 <_ZN8Airplane21loadExtraNodeElementsEv+0x4d8>
  4d0920:	e3a010a6 	mov	r1, #166	; 0xa6
  4d0924:	e59f21d8 	ldr	r2, [pc, #472]	; 4d0b04 <_ZN8Airplane21loadExtraNodeElementsEv+0x4dc>
  4d0928:	e59f31d8 	ldr	r3, [pc, #472]	; 4d0b08 <_ZN8Airplane21loadExtraNodeElementsEv+0x4e0>
  4d092c:	e08f0000 	add	r0, pc, r0
  4d0930:	e08f2002 	add	r2, pc, r2
  4d0934:	e08f3003 	add	r3, pc, r3
  4d0938:	ebfa8290 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4d093c:	e5941024 	ldr	r1, [r4, #36]
  4d0940:	eaffffa3 	b	4d07d4 <_ZN8Airplane21loadExtraNodeElementsEv+0x1ac>
  4d0944:	e59f01c0 	ldr	r0, [pc, #448]	; 4d0b0c <_ZN8Airplane21loadExtraNodeElementsEv+0x4e4>
  4d0948:	e3a010a6 	mov	r1, #166	; 0xa6
  4d094c:	e59f21bc 	ldr	r2, [pc, #444]	; 4d0b10 <_ZN8Airplane21loadExtraNodeElementsEv+0x4e8>
  4d0950:	e59f31bc 	ldr	r3, [pc, #444]	; 4d0b14 <_ZN8Airplane21loadExtraNodeElementsEv+0x4ec>
  4d0954:	e08f0000 	add	r0, pc, r0
  4d0958:	e08f2002 	add	r2, pc, r2
  4d095c:	e08f3003 	add	r3, pc, r3
  4d0960:	ebfa8286 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4d0964:	e5941024 	ldr	r1, [r4, #36]
  4d0968:	eaffff7b 	b	4d075c <_ZN8Airplane21loadExtraNodeElementsEv+0x134>
  4d096c:	e59f01a4 	ldr	r0, [pc, #420]	; 4d0b18 <_ZN8Airplane21loadExtraNodeElementsEv+0x4f0>
  4d0970:	e3a010a6 	mov	r1, #166	; 0xa6
  4d0974:	e59f21a0 	ldr	r2, [pc, #416]	; 4d0b1c <_ZN8Airplane21loadExtraNodeElementsEv+0x4f4>
  4d0978:	e59f31a0 	ldr	r3, [pc, #416]	; 4d0b20 <_ZN8Airplane21loadExtraNodeElementsEv+0x4f8>
  4d097c:	e08f0000 	add	r0, pc, r0
  4d0980:	e08f2002 	add	r2, pc, r2
  4d0984:	e08f3003 	add	r3, pc, r3
  4d0988:	ebfa827c 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4d098c:	e5941024 	ldr	r1, [r4, #36]
  4d0990:	eaffff80 	b	4d0798 <_ZN8Airplane21loadExtraNodeElementsEv+0x170>
  4d0994:	e59f0188 	ldr	r0, [pc, #392]	; 4d0b24 <_ZN8Airplane21loadExtraNodeElementsEv+0x4fc>
  4d0998:	e3a010a6 	mov	r1, #166	; 0xa6
  4d099c:	e59f2184 	ldr	r2, [pc, #388]	; 4d0b28 <_ZN8Airplane21loadExtraNodeElementsEv+0x500>
  4d09a0:	e59f3184 	ldr	r3, [pc, #388]	; 4d0b2c <_ZN8Airplane21loadExtraNodeElementsEv+0x504>
  4d09a4:	e08f0000 	add	r0, pc, r0
  4d09a8:	e08f2002 	add	r2, pc, r2
  4d09ac:	e08f3003 	add	r3, pc, r3
  4d09b0:	ebfa8272 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4d09b4:	e5941024 	ldr	r1, [r4, #36]
  4d09b8:	eaffff46 	b	4d06d8 <_ZN8Airplane21loadExtraNodeElementsEv+0xb0>
  4d09bc:	e59f016c 	ldr	r0, [pc, #364]	; 4d0b30 <_ZN8Airplane21loadExtraNodeElementsEv+0x508>
  4d09c0:	e3a010a6 	mov	r1, #166	; 0xa6
  4d09c4:	e59f2168 	ldr	r2, [pc, #360]	; 4d0b34 <_ZN8Airplane21loadExtraNodeElementsEv+0x50c>
  4d09c8:	e59f3168 	ldr	r3, [pc, #360]	; 4d0b38 <_ZN8Airplane21loadExtraNodeElementsEv+0x510>
  4d09cc:	e08f0000 	add	r0, pc, r0
  4d09d0:	e08f2002 	add	r2, pc, r2
  4d09d4:	e08f3003 	add	r3, pc, r3
  4d09d8:	ebfa8268 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4d09dc:	e5941024 	ldr	r1, [r4, #36]
  4d09e0:	eaffff4d 	b	4d071c <_ZN8Airplane21loadExtraNodeElementsEv+0xf4>
  4d09e4:	e59f0150 	ldr	r0, [pc, #336]	; 4d0b3c <_ZN8Airplane21loadExtraNodeElementsEv+0x514>
  4d09e8:	e3a010a6 	mov	r1, #166	; 0xa6
  4d09ec:	e59f214c 	ldr	r2, [pc, #332]	; 4d0b40 <_ZN8Airplane21loadExtraNodeElementsEv+0x518>
  4d09f0:	e59f314c 	ldr	r3, [pc, #332]	; 4d0b44 <_ZN8Airplane21loadExtraNodeElementsEv+0x51c>
  4d09f4:	e08f0000 	add	r0, pc, r0
  4d09f8:	e08f2002 	add	r2, pc, r2
  4d09fc:	e08f3003 	add	r3, pc, r3
  4d0a00:	ebfa825e 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4d0a04:	e5941024 	ldr	r1, [r4, #36]
  4d0a08:	eaffff10 	b	4d0650 <_ZN8Airplane21loadExtraNodeElementsEv+0x28>
  4d0a0c:	e59f0134 	ldr	r0, [pc, #308]	; 4d0b48 <_ZN8Airplane21loadExtraNodeElementsEv+0x520>
  4d0a10:	e3a010a6 	mov	r1, #166	; 0xa6
  4d0a14:	e59f2130 	ldr	r2, [pc, #304]	; 4d0b4c <_ZN8Airplane21loadExtraNodeElementsEv+0x524>
  4d0a18:	e59f3130 	ldr	r3, [pc, #304]	; 4d0b50 <_ZN8Airplane21loadExtraNodeElementsEv+0x528>
  4d0a1c:	e08f0000 	add	r0, pc, r0
  4d0a20:	e08f2002 	add	r2, pc, r2
  4d0a24:	e08f3003 	add	r3, pc, r3
  4d0a28:	ebfa8254 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4d0a2c:	e5941024 	ldr	r1, [r4, #36]
  4d0a30:	eaffff17 	b	4d0694 <_ZN8Airplane21loadExtraNodeElementsEv+0x6c>
  4d0a34:	e59f0118 	ldr	r0, [pc, #280]	; 4d0b54 <_ZN8Airplane21loadExtraNodeElementsEv+0x52c>
  4d0a38:	e3a010a6 	mov	r1, #166	; 0xa6
  4d0a3c:	e59f2114 	ldr	r2, [pc, #276]	; 4d0b58 <_ZN8Airplane21loadExtraNodeElementsEv+0x530>
  4d0a40:	e59f3114 	ldr	r3, [pc, #276]	; 4d0b5c <_ZN8Airplane21loadExtraNodeElementsEv+0x534>
  4d0a44:	e08f0000 	add	r0, pc, r0
  4d0a48:	e08f2002 	add	r2, pc, r2
  4d0a4c:	e08f3003 	add	r3, pc, r3
  4d0a50:	ebfa824a 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4d0a54:	e5941024 	ldr	r1, [r4, #36]
  4d0a58:	eaffffa5 	b	4d08f4 <_ZN8Airplane21loadExtraNodeElementsEv+0x2cc>
  4d0a5c:	e59f00fc 	ldr	r0, [pc, #252]	; 4d0b60 <_ZN8Airplane21loadExtraNodeElementsEv+0x538>
  4d0a60:	e3a010a6 	mov	r1, #166	; 0xa6
  4d0a64:	e59f20f8 	ldr	r2, [pc, #248]	; 4d0b64 <_ZN8Airplane21loadExtraNodeElementsEv+0x53c>
  4d0a68:	e59f30f8 	ldr	r3, [pc, #248]	; 4d0b68 <_ZN8Airplane21loadExtraNodeElementsEv+0x540>
  4d0a6c:	e08f0000 	add	r0, pc, r0
  4d0a70:	e08f2002 	add	r2, pc, r2
  4d0a74:	e08f3003 	add	r3, pc, r3
  4d0a78:	ebfa8240 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4d0a7c:	e5941024 	ldr	r1, [r4, #36]
  4d0a80:	eaffff68 	b	4d0828 <_ZN8Airplane21loadExtraNodeElementsEv+0x200>
  4d0a84:	e59f00e0 	ldr	r0, [pc, #224]	; 4d0b6c <_ZN8Airplane21loadExtraNodeElementsEv+0x544>
  4d0a88:	e3a010a6 	mov	r1, #166	; 0xa6
  4d0a8c:	e59f20dc 	ldr	r2, [pc, #220]	; 4d0b70 <_ZN8Airplane21loadExtraNodeElementsEv+0x548>
  4d0a90:	e59f30dc 	ldr	r3, [pc, #220]	; 4d0b74 <_ZN8Airplane21loadExtraNodeElementsEv+0x54c>
  4d0a94:	e08f0000 	add	r0, pc, r0
  4d0a98:	e08f2002 	add	r2, pc, r2
  4d0a9c:	e08f3003 	add	r3, pc, r3
  4d0aa0:	ebfa8236 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4d0aa4:	e5941024 	ldr	r1, [r4, #36]
  4d0aa8:	eaffff6f 	b	4d086c <_ZN8Airplane21loadExtraNodeElementsEv+0x244>
  4d0aac:	e59f00c4 	ldr	r0, [pc, #196]	; 4d0b78 <_ZN8Airplane21loadExtraNodeElementsEv+0x550>
  4d0ab0:	e3a010a6 	mov	r1, #166	; 0xa6
  4d0ab4:	e59f20c0 	ldr	r2, [pc, #192]	; 4d0b7c <_ZN8Airplane21loadExtraNodeElementsEv+0x554>
  4d0ab8:	e59f30c0 	ldr	r3, [pc, #192]	; 4d0b80 <_ZN8Airplane21loadExtraNodeElementsEv+0x558>
  4d0abc:	e08f0000 	add	r0, pc, r0
  4d0ac0:	e08f2002 	add	r2, pc, r2
  4d0ac4:	e08f3003 	add	r3, pc, r3
  4d0ac8:	ebfa822c 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4d0acc:	e5941024 	ldr	r1, [r4, #36]
  4d0ad0:	eaffff76 	b	4d08b0 <_ZN8Airplane21loadExtraNodeElementsEv+0x288>
  4d0ad4:	00872dd4 	.word	0x00872dd4
  4d0ad8:	00872d90 	.word	0x00872d90
  4d0adc:	00872d7c 	.word	0x00872d7c
  4d0ae0:	00872d50 	.word	0x00872d50
  4d0ae4:	00872d28 	.word	0x00872d28
  4d0ae8:	00872cfc 	.word	0x00872cfc
  4d0aec:	00872cd0 	.word	0x00872cd0
  4d0af0:	00872bfc 	.word	0x00872bfc
  4d0af4:	00872bd0 	.word	0x00872bd0
  4d0af8:	00872ba4 	.word	0x00872ba4
  4d0afc:	00872b78 	.word	0x00872b78
  4d0b00:	00859468 	.word	0x00859468
  4d0b04:	00874150 	.word	0x00874150
  4d0b08:	0085949c 	.word	0x0085949c
  4d0b0c:	00859440 	.word	0x00859440
  4d0b10:	00874128 	.word	0x00874128
  4d0b14:	00859474 	.word	0x00859474
  4d0b18:	00859418 	.word	0x00859418
  4d0b1c:	00874100 	.word	0x00874100
  4d0b20:	0085944c 	.word	0x0085944c
  4d0b24:	008593f0 	.word	0x008593f0
  4d0b28:	008740d8 	.word	0x008740d8
  4d0b2c:	00859424 	.word	0x00859424
  4d0b30:	008593c8 	.word	0x008593c8
  4d0b34:	008740b0 	.word	0x008740b0
  4d0b38:	008593fc 	.word	0x008593fc
  4d0b3c:	008593a0 	.word	0x008593a0
  4d0b40:	00874088 	.word	0x00874088
  4d0b44:	008593d4 	.word	0x008593d4
  4d0b48:	00859378 	.word	0x00859378
  4d0b4c:	00874060 	.word	0x00874060
  4d0b50:	008593ac 	.word	0x008593ac
  4d0b54:	00859350 	.word	0x00859350
  4d0b58:	00874038 	.word	0x00874038
  4d0b5c:	00859384 	.word	0x00859384
  4d0b60:	00859328 	.word	0x00859328
  4d0b64:	00874010 	.word	0x00874010
  4d0b68:	0085935c 	.word	0x0085935c
  4d0b6c:	00859300 	.word	0x00859300
  4d0b70:	00873fe8 	.word	0x00873fe8
  4d0b74:	00859334 	.word	0x00859334
  4d0b78:	008592d8 	.word	0x008592d8
  4d0b7c:	00873fc0 	.word	0x00873fc0
  4d0b80:	0085930c 	.word	0x0085930c
