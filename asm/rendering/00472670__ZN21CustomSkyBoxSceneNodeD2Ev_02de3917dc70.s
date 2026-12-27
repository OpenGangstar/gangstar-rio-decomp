/* _ZN21CustomSkyBoxSceneNodeD2Ev
 * CustomSkyBoxSceneNode::~CustomSkyBoxSceneNode()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19685
 * Address: 0x00472670  Size: 0x2bc
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CustomSkyBoxSceneNode; source candidate from embedded path
 * Source file candidate: CustomSkyBoxSceneNode.cpp
 * Section: .text
 * Alias symbol indices: 19685
 * Status: analysis listing
 */

00472670 <_ZN21CustomSkyBoxSceneNodeD2Ev>:
  472670:	e92d4070 	push	{r4, r5, r6, lr}
  472674:	e5913000 	ldr	r3, [r1]
  472678:	e24dd008 	sub	sp, sp, #8	; 0x8
  47267c:	e1a05001 	mov	r5, r1
  472680:	e1a04000 	mov	r4, r0
  472684:	e5803000 	str	r3, [r0]
  472688:	e513301c 	ldr	r3, [r3, #-28]
  47268c:	e5912010 	ldr	r2, [r1, #16]
  472690:	e7802003 	str	r2, [r0, r3]
  472694:	e5903000 	ldr	r3, [r0]
  472698:	e5912014 	ldr	r2, [r1, #20]
  47269c:	e513300c 	ldr	r3, [r3, #-12]
  4726a0:	e7802003 	str	r2, [r0, r3]
  4726a4:	e5906110 	ldr	r6, [r0, #272]
  4726a8:	e3560000 	cmp	r6, #0	; 0x0
  4726ac:	0a000006 	beq	4726cc <_ZN21CustomSkyBoxSceneNodeD2Ev+0x5c>
  4726b0:	e5960000 	ldr	r0, [r6]
  4726b4:	e3500000 	cmp	r0, #0	; 0x0
  4726b8:	0a000001 	beq	4726c4 <_ZN21CustomSkyBoxSceneNodeD2Ev+0x54>
  4726bc:	e3a01000 	mov	r1, #0	; 0x0
  4726c0:	ebfc672e 	bl	38c380 <_Z10CustomFreePvi>
  4726c4:	e1a00006 	mov	r0, r6
  4726c8:	ebfc67e5 	bl	38c664 <_ZdlPv>
  4726cc:	e5946114 	ldr	r6, [r4, #276]
  4726d0:	e3a01000 	mov	r1, #0	; 0x0
  4726d4:	e5841110 	str	r1, [r4, #272]
  4726d8:	e1560001 	cmp	r6, r1
  4726dc:	0a000005 	beq	4726f8 <_ZN21CustomSkyBoxSceneNodeD2Ev+0x88>
  4726e0:	e5960000 	ldr	r0, [r6]
  4726e4:	e1500001 	cmp	r0, r1
  4726e8:	0a000000 	beq	4726f0 <_ZN21CustomSkyBoxSceneNodeD2Ev+0x80>
  4726ec:	ebfc6723 	bl	38c380 <_Z10CustomFreePvi>
  4726f0:	e1a00006 	mov	r0, r6
  4726f4:	ebfc67da 	bl	38c664 <_ZdlPv>
  4726f8:	e5946118 	ldr	r6, [r4, #280]
  4726fc:	e3a01000 	mov	r1, #0	; 0x0
  472700:	e5841114 	str	r1, [r4, #276]
  472704:	e1560001 	cmp	r6, r1
  472708:	0a000005 	beq	472724 <_ZN21CustomSkyBoxSceneNodeD2Ev+0xb4>
  47270c:	e5960000 	ldr	r0, [r6]
  472710:	e1500001 	cmp	r0, r1
  472714:	0a000000 	beq	47271c <_ZN21CustomSkyBoxSceneNodeD2Ev+0xac>
  472718:	ebfc6718 	bl	38c380 <_Z10CustomFreePvi>
  47271c:	e1a00006 	mov	r0, r6
  472720:	ebfc67cf 	bl	38c664 <_ZdlPv>
  472724:	e594611c 	ldr	r6, [r4, #284]
  472728:	e3a01000 	mov	r1, #0	; 0x0
  47272c:	e5841118 	str	r1, [r4, #280]
  472730:	e1560001 	cmp	r6, r1
  472734:	0a000005 	beq	472750 <_ZN21CustomSkyBoxSceneNodeD2Ev+0xe0>
  472738:	e5960000 	ldr	r0, [r6]
  47273c:	e1500001 	cmp	r0, r1
  472740:	0a000000 	beq	472748 <_ZN21CustomSkyBoxSceneNodeD2Ev+0xd8>
  472744:	ebfc670d 	bl	38c380 <_Z10CustomFreePvi>
  472748:	e1a00006 	mov	r0, r6
  47274c:	ebfc67c4 	bl	38c664 <_ZdlPv>
  472750:	e5946120 	ldr	r6, [r4, #288]
  472754:	e3a01000 	mov	r1, #0	; 0x0
  472758:	e584111c 	str	r1, [r4, #284]
  47275c:	e1560001 	cmp	r6, r1
  472760:	0a000005 	beq	47277c <_ZN21CustomSkyBoxSceneNodeD2Ev+0x10c>
  472764:	e5960000 	ldr	r0, [r6]
  472768:	e1500001 	cmp	r0, r1
  47276c:	0a000000 	beq	472774 <_ZN21CustomSkyBoxSceneNodeD2Ev+0x104>
  472770:	ebfc6702 	bl	38c380 <_Z10CustomFreePvi>
  472774:	e1a00006 	mov	r0, r6
  472778:	ebfc67b9 	bl	38c664 <_ZdlPv>
  47277c:	e5946124 	ldr	r6, [r4, #292]
  472780:	e3a01000 	mov	r1, #0	; 0x0
  472784:	e5841120 	str	r1, [r4, #288]
  472788:	e1560001 	cmp	r6, r1
  47278c:	0a000005 	beq	4727a8 <_ZN21CustomSkyBoxSceneNodeD2Ev+0x138>
  472790:	e5960000 	ldr	r0, [r6]
  472794:	e1500001 	cmp	r0, r1
  472798:	0a000000 	beq	4727a0 <_ZN21CustomSkyBoxSceneNodeD2Ev+0x130>
  47279c:	ebfc66f7 	bl	38c380 <_Z10CustomFreePvi>
  4727a0:	e1a00006 	mov	r0, r6
  4727a4:	ebfc67ae 	bl	38c664 <_ZdlPv>
  4727a8:	e5946128 	ldr	r6, [r4, #296]
  4727ac:	e3a01000 	mov	r1, #0	; 0x0
  4727b0:	e5841124 	str	r1, [r4, #292]
  4727b4:	e1560001 	cmp	r6, r1
  4727b8:	0a000005 	beq	4727d4 <_ZN21CustomSkyBoxSceneNodeD2Ev+0x164>
  4727bc:	e5960000 	ldr	r0, [r6]
  4727c0:	e1500001 	cmp	r0, r1
  4727c4:	0a000000 	beq	4727cc <_ZN21CustomSkyBoxSceneNodeD2Ev+0x15c>
  4727c8:	ebfc66ec 	bl	38c380 <_Z10CustomFreePvi>
  4727cc:	e1a00006 	mov	r0, r6
  4727d0:	ebfc67a3 	bl	38c664 <_ZdlPv>
  4727d4:	e594612c 	ldr	r6, [r4, #300]
  4727d8:	e3a01000 	mov	r1, #0	; 0x0
  4727dc:	e5841128 	str	r1, [r4, #296]
  4727e0:	e1560001 	cmp	r6, r1
  4727e4:	0a000005 	beq	472800 <_ZN21CustomSkyBoxSceneNodeD2Ev+0x190>
  4727e8:	e5960000 	ldr	r0, [r6]
  4727ec:	e1500001 	cmp	r0, r1
  4727f0:	0a000000 	beq	4727f8 <_ZN21CustomSkyBoxSceneNodeD2Ev+0x188>
  4727f4:	ebfc66e1 	bl	38c380 <_Z10CustomFreePvi>
  4727f8:	e1a00006 	mov	r0, r6
  4727fc:	ebfc6798 	bl	38c664 <_ZdlPv>
  472800:	e5943108 	ldr	r3, [r4, #264]
  472804:	e3a06000 	mov	r6, #0	; 0x0
  472808:	e584612c 	str	r6, [r4, #300]
  47280c:	e1530006 	cmp	r3, r6
  472810:	0a000006 	beq	472830 <_ZN21CustomSkyBoxSceneNodeD2Ev+0x1c0>
  472814:	e2830004 	add	r0, r3, #4	; 0x4
  472818:	e5933004 	ldr	r3, [r3, #4]
  47281c:	e1a0e00f 	mov	lr, pc
  472820:	e593f07c 	ldr	pc, [r3, #124]
  472824:	e1a01006 	mov	r1, r6
  472828:	e2840f42 	add	r0, r4, #264	; 0x108
  47282c:	eb00771d 	bl	4904a8 <_ZN5boost13intrusive_ptrI11MyBillboardEaSEPS1_>
  472830:	e594310c 	ldr	r3, [r4, #268]
  472834:	e3530000 	cmp	r3, #0	; 0x0
  472838:	0a000006 	beq	472858 <_ZN21CustomSkyBoxSceneNodeD2Ev+0x1e8>
  47283c:	e2830004 	add	r0, r3, #4	; 0x4
  472840:	e5933004 	ldr	r3, [r3, #4]
  472844:	e1a0e00f 	mov	lr, pc
  472848:	e593f07c 	ldr	pc, [r3, #124]
  47284c:	e2840f43 	add	r0, r4, #268	; 0x10c
  472850:	e3a01000 	mov	r1, #0	; 0x0
  472854:	eb007713 	bl	4904a8 <_ZN5boost13intrusive_ptrI11MyBillboardEaSEPS1_>
  472858:	e5940198 	ldr	r0, [r4, #408]
  47285c:	e28d1004 	add	r1, sp, #4	; 0x4
  472860:	e240000c 	sub	r0, r0, #12	; 0xc
  472864:	ebfe49fd 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  472868:	e5943184 	ldr	r3, [r4, #388]
  47286c:	e3530000 	cmp	r3, #0	; 0x0
  472870:	0a000003 	beq	472884 <_ZN21CustomSkyBoxSceneNodeD2Ev+0x214>
  472874:	e5932000 	ldr	r2, [r3]
  472878:	e512000c 	ldr	r0, [r2, #-12]
  47287c:	e0830000 	add	r0, r3, r0
  472880:	ebfc5b55 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  472884:	e5940174 	ldr	r0, [r4, #372]
  472888:	e3500000 	cmp	r0, #0	; 0x0
  47288c:	0a000000 	beq	472894 <_ZN21CustomSkyBoxSceneNodeD2Ev+0x224>
  472890:	ebfc6773 	bl	38c664 <_ZdlPv>
  472894:	e5940164 	ldr	r0, [r4, #356]
  472898:	e3500000 	cmp	r0, #0	; 0x0
  47289c:	0a000000 	beq	4728a4 <_ZN21CustomSkyBoxSceneNodeD2Ev+0x234>
  4728a0:	ebfeb11f 	bl	41ed24 <_ZN6glitch5video21intrusive_ptr_releaseEPKNS0_9CMaterialE>
  4728a4:	e5940160 	ldr	r0, [r4, #352]
  4728a8:	e3500000 	cmp	r0, #0	; 0x0
  4728ac:	0a000000 	beq	4728b4 <_ZN21CustomSkyBoxSceneNodeD2Ev+0x244>
  4728b0:	ebfeb11b 	bl	41ed24 <_ZN6glitch5video21intrusive_ptr_releaseEPKNS0_9CMaterialE>
  4728b4:	e594013c 	ldr	r0, [r4, #316]
  4728b8:	e3500000 	cmp	r0, #0	; 0x0
  4728bc:	0a000001 	beq	4728c8 <_ZN21CustomSkyBoxSceneNodeD2Ev+0x258>
  4728c0:	e3a01000 	mov	r1, #0	; 0x0
  4728c4:	ebfc66ad 	bl	38c380 <_Z10CustomFreePvi>
  4728c8:	e5940130 	ldr	r0, [r4, #304]
  4728cc:	e3500000 	cmp	r0, #0	; 0x0
  4728d0:	0a000001 	beq	4728dc <_ZN21CustomSkyBoxSceneNodeD2Ev+0x26c>
  4728d4:	e3a01000 	mov	r1, #0	; 0x0
  4728d8:	ebfc66a8 	bl	38c380 <_Z10CustomFreePvi>
  4728dc:	e594310c 	ldr	r3, [r4, #268]
  4728e0:	e3530000 	cmp	r3, #0	; 0x0
  4728e4:	0a000003 	beq	4728f8 <_ZN21CustomSkyBoxSceneNodeD2Ev+0x288>
  4728e8:	e5932000 	ldr	r2, [r3]
  4728ec:	e5120010 	ldr	r0, [r2, #-16]
  4728f0:	e0830000 	add	r0, r3, r0
  4728f4:	ebfc5b38 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4728f8:	e5943108 	ldr	r3, [r4, #264]
  4728fc:	e3530000 	cmp	r3, #0	; 0x0
  472900:	0a000003 	beq	472914 <_ZN21CustomSkyBoxSceneNodeD2Ev+0x2a4>
  472904:	e5932000 	ldr	r2, [r3]
  472908:	e5120010 	ldr	r0, [r2, #-16]
  47290c:	e0830000 	add	r0, r3, r0
  472910:	ebfc5b31 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  472914:	e2851004 	add	r1, r5, #4	; 0x4
  472918:	e1a00004 	mov	r0, r4
  47291c:	eb0892ba 	bl	69740c <_ZN6glitch5scene10ISceneNodeD2Ev>
  472920:	e1a00004 	mov	r0, r4
  472924:	e28dd008 	add	sp, sp, #8	; 0x8
  472928:	e8bd8070 	pop	{r4, r5, r6, pc}
