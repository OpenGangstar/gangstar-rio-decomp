/* _Z15GetLodSceneNodeN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEPKci
 * GetLodSceneNode(boost::intrusive_ptr<glitch::scene::ISceneNode>, char const*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23068
 * Address: 0x0061d760  Size: 0x22c
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:GetLodSceneNode
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 23068
 * Status: analysis listing
 */

0061d760 <_Z15GetLodSceneNodeN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEPKci>:
  61d760:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  61d764:	e59f41e8 	ldr	r4, [pc, #488]	; 61d954 <_Z15GetLodSceneNodeN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEPKci+0x1f4>
  61d768:	e59f61e8 	ldr	r6, [pc, #488]	; 61d958 <_Z15GetLodSceneNodeN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEPKci+0x1f8>
  61d76c:	e24dde11 	sub	sp, sp, #272	; 0x110
  61d770:	e08f4004 	add	r4, pc, r4
  61d774:	e5909000 	ldr	r9, [r0]
  61d778:	e1a05000 	mov	r5, r0
  61d77c:	e1a0a001 	mov	sl, r1
  61d780:	e7943006 	ldr	r3, [r4, r6]
  61d784:	e3590000 	cmp	r9, #0	; 0x0
  61d788:	e1a08002 	mov	r8, r2
  61d78c:	e5933000 	ldr	r3, [r3]
  61d790:	e58d310c 	str	r3, [sp, #268]
  61d794:	0a000019 	beq	61d800 <_Z15GetLodSceneNodeN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEPKci+0xa0>
  61d798:	e3520000 	cmp	r2, #0	; 0x0
  61d79c:	ba000028 	blt	61d844 <_Z15GetLodSceneNodeN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEPKci+0xe4>
  61d7a0:	e1a02001 	mov	r2, r1
  61d7a4:	e59f11b0 	ldr	r1, [pc, #432]	; 61d95c <_Z15GetLodSceneNodeN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEPKci+0x1fc>
  61d7a8:	e28d700c 	add	r7, sp, #12	; 0xc
  61d7ac:	e1a03008 	mov	r3, r8
  61d7b0:	e08f1001 	add	r1, pc, r1
  61d7b4:	e1a00007 	mov	r0, r7
  61d7b8:	ebf54e93 	bl	37120c <sprintf@plt>
  61d7bc:	e5951000 	ldr	r1, [r5]
  61d7c0:	e3510000 	cmp	r1, #0	; 0x0
  61d7c4:	0a000043 	beq	61d8d8 <_Z15GetLodSceneNodeN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEPKci+0x178>
  61d7c8:	e28d0004 	add	r0, sp, #4	; 0x4
  61d7cc:	e1a02007 	mov	r2, r7
  61d7d0:	eb01ec7a 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  61d7d4:	e59d9004 	ldr	r9, [sp, #4]
  61d7d8:	e3590000 	cmp	r9, #0	; 0x0
  61d7dc:	0a00002c 	beq	61d894 <_Z15GetLodSceneNodeN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEPKci+0x134>
  61d7e0:	e5993000 	ldr	r3, [r9]
  61d7e4:	e3a01001 	mov	r1, #1	; 0x1
  61d7e8:	e513700c 	ldr	r7, [r3, #-12]
  61d7ec:	e0895007 	add	r5, r9, r7
  61d7f0:	e2850004 	add	r0, r5, #4	; 0x4
  61d7f4:	ebf5a51f 	bl	386c78 <__aeabi_uwrite8+0x648>
  61d7f8:	e3500000 	cmp	r0, #0	; 0x0
  61d7fc:	0a000007 	beq	61d820 <_Z15GetLodSceneNodeN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEPKci+0xc0>
  61d800:	e7943006 	ldr	r3, [r4, r6]
  61d804:	e1a00009 	mov	r0, r9
  61d808:	e59d210c 	ldr	r2, [sp, #268]
  61d80c:	e5933000 	ldr	r3, [r3]
  61d810:	e1520003 	cmp	r2, r3
  61d814:	1a00004d 	bne	61d950 <_Z15GetLodSceneNodeN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEPKci+0x1f0>
  61d818:	e28dde11 	add	sp, sp, #272	; 0x110
  61d81c:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  61d820:	e1a00005 	mov	r0, r5
  61d824:	e7993007 	ldr	r3, [r9, r7]
  61d828:	e1a0e00f 	mov	lr, pc
  61d82c:	e593f008 	ldr	pc, [r3, #8]
  61d830:	e7993007 	ldr	r3, [r9, r7]
  61d834:	e1a00005 	mov	r0, r5
  61d838:	e1a0e00f 	mov	lr, pc
  61d83c:	e593f004 	ldr	pc, [r3, #4]
  61d840:	eaffffee 	b	61d800 <_Z15GetLodSceneNodeN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEPKci+0xa0>
  61d844:	e1a02001 	mov	r2, r1
  61d848:	e59f1110 	ldr	r1, [pc, #272]	; 61d960 <_Z15GetLodSceneNodeN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEPKci+0x200>
  61d84c:	e28d700c 	add	r7, sp, #12	; 0xc
  61d850:	e08f1001 	add	r1, pc, r1
  61d854:	e1a00007 	mov	r0, r7
  61d858:	ebf54e6b 	bl	37120c <sprintf@plt>
  61d85c:	e5951000 	ldr	r1, [r5]
  61d860:	e3510000 	cmp	r1, #0	; 0x0
  61d864:	0a000025 	beq	61d900 <_Z15GetLodSceneNodeN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEPKci+0x1a0>
  61d868:	e1a02007 	mov	r2, r7
  61d86c:	e28d0008 	add	r0, sp, #8	; 0x8
  61d870:	eb01ec52 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  61d874:	e59d9008 	ldr	r9, [sp, #8]
  61d878:	e3590000 	cmp	r9, #0	; 0x0
  61d87c:	0affffdf 	beq	61d800 <_Z15GetLodSceneNodeN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEPKci+0xa0>
  61d880:	e5993000 	ldr	r3, [r9]
  61d884:	e513000c 	ldr	r0, [r3, #-12]
  61d888:	e0890000 	add	r0, r9, r0
  61d88c:	ebf5af52 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  61d890:	eaffffda 	b	61d800 <_Z15GetLodSceneNodeN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEPKci+0xa0>
  61d894:	e59f10c8 	ldr	r1, [pc, #200]	; 61d964 <_Z15GetLodSceneNodeN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEPKci+0x204>
  61d898:	e1a0200a 	mov	r2, sl
  61d89c:	e1a03008 	mov	r3, r8
  61d8a0:	e1a00007 	mov	r0, r7
  61d8a4:	e08f1001 	add	r1, pc, r1
  61d8a8:	ebf54e57 	bl	37120c <sprintf@plt>
  61d8ac:	e5951000 	ldr	r1, [r5]
  61d8b0:	e3510000 	cmp	r1, #0	; 0x0
  61d8b4:	0a00001b 	beq	61d928 <_Z15GetLodSceneNodeN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEPKci+0x1c8>
  61d8b8:	e1a0000d 	mov	r0, sp
  61d8bc:	e1a02007 	mov	r2, r7
  61d8c0:	eb01ec3e 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  61d8c4:	e1a0000d 	mov	r0, sp
  61d8c8:	e1a0500d 	mov	r5, sp
  61d8cc:	e59d9000 	ldr	r9, [sp]
  61d8d0:	ebf75cfa 	bl	3f4cc0 <_ZN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEED1Ev>
  61d8d4:	eaffffc9 	b	61d800 <_Z15GetLodSceneNodeN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEPKci+0xa0>
  61d8d8:	e59f0088 	ldr	r0, [pc, #136]	; 61d968 <_Z15GetLodSceneNodeN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEPKci+0x208>
  61d8dc:	e3a010a6 	mov	r1, #166	; 0xa6
  61d8e0:	e59f2084 	ldr	r2, [pc, #132]	; 61d96c <_Z15GetLodSceneNodeN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEPKci+0x20c>
  61d8e4:	e59f3084 	ldr	r3, [pc, #132]	; 61d970 <_Z15GetLodSceneNodeN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEPKci+0x210>
  61d8e8:	e08f0000 	add	r0, pc, r0
  61d8ec:	e08f2002 	add	r2, pc, r2
  61d8f0:	e08f3003 	add	r3, pc, r3
  61d8f4:	ebf54ea1 	bl	371380 <__assert2@plt>
  61d8f8:	e5951000 	ldr	r1, [r5]
  61d8fc:	eaffffb1 	b	61d7c8 <_Z15GetLodSceneNodeN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEPKci+0x68>
  61d900:	e59f006c 	ldr	r0, [pc, #108]	; 61d974 <_Z15GetLodSceneNodeN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEPKci+0x214>
  61d904:	e3a010a6 	mov	r1, #166	; 0xa6
  61d908:	e59f2068 	ldr	r2, [pc, #104]	; 61d978 <_Z15GetLodSceneNodeN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEPKci+0x218>
  61d90c:	e59f3068 	ldr	r3, [pc, #104]	; 61d97c <_Z15GetLodSceneNodeN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEPKci+0x21c>
  61d910:	e08f0000 	add	r0, pc, r0
  61d914:	e08f2002 	add	r2, pc, r2
  61d918:	e08f3003 	add	r3, pc, r3
  61d91c:	ebf54e97 	bl	371380 <__assert2@plt>
  61d920:	e5951000 	ldr	r1, [r5]
  61d924:	eaffffcf 	b	61d868 <_Z15GetLodSceneNodeN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEPKci+0x108>
  61d928:	e59f0050 	ldr	r0, [pc, #80]	; 61d980 <_Z15GetLodSceneNodeN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEPKci+0x220>
  61d92c:	e3a010a6 	mov	r1, #166	; 0xa6
  61d930:	e59f204c 	ldr	r2, [pc, #76]	; 61d984 <_Z15GetLodSceneNodeN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEPKci+0x224>
  61d934:	e59f304c 	ldr	r3, [pc, #76]	; 61d988 <_Z15GetLodSceneNodeN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEPKci+0x228>
  61d938:	e08f0000 	add	r0, pc, r0
  61d93c:	e08f2002 	add	r2, pc, r2
  61d940:	e08f3003 	add	r3, pc, r3
  61d944:	ebf54e8d 	bl	371380 <__assert2@plt>
  61d948:	e5951000 	ldr	r1, [r5]
  61d94c:	eaffffd9 	b	61d8b8 <_Z15GetLodSceneNodeN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEEPKci+0x158>
  61d950:	ebf54c35 	bl	370a2c <__stack_chk_fail@plt>
  61d954:	00867d34 	.word	0x00867d34
  61d958:	00004038 	.word	0x00004038
  61d95c:	00737b68 	.word	0x00737b68
  61d960:	00737ac0 	.word	0x00737ac0
  61d964:	00737a80 	.word	0x00737a80
  61d968:	0070c4ac 	.word	0x0070c4ac
  61d96c:	007383e4 	.word	0x007383e4
  61d970:	0070c4e0 	.word	0x0070c4e0
  61d974:	0070c484 	.word	0x0070c484
  61d978:	007383bc 	.word	0x007383bc
  61d97c:	0070c4b8 	.word	0x0070c4b8
  61d980:	0070c45c 	.word	0x0070c45c
  61d984:	00738394 	.word	0x00738394
  61d988:	0070c490 	.word	0x0070c490
