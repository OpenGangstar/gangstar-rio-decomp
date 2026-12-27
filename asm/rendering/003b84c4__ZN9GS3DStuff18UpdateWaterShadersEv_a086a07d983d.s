/* _ZN9GS3DStuff18UpdateWaterShadersEv
 * GS3DStuff::UpdateWaterShaders()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 11581
 * Address: 0x003b84c4  Size: 0xafc
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:GS3DStuff; source candidate from embedded path
 * Source file candidate: GS3DStuff.cpp
 * Section: .text
 * Alias symbol indices: 11581
 * Status: analysis listing
 */

003b84c4 <_ZN9GS3DStuff18UpdateWaterShadersEv>:
  3b84c4:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  3b84c8:	e59f49a8 	ldr	r4, [pc, #2472]	; 3b8e78 <_ZN9GS3DStuff18UpdateWaterShadersEv+0x9b4>
  3b84cc:	e59f29a8 	ldr	r2, [pc, #2472]	; 3b8e7c <_ZN9GS3DStuff18UpdateWaterShadersEv+0x9b8>
  3b84d0:	e3a03000 	mov	r3, #0	; 0x0
  3b84d4:	e08f4004 	add	r4, pc, r4
  3b84d8:	e24dd05c 	sub	sp, sp, #92	; 0x5c
  3b84dc:	e7945002 	ldr	r5, [r4, r2]
  3b84e0:	e58d3050 	str	r3, [sp, #80]
  3b84e4:	e58d3048 	str	r3, [sp, #72]
  3b84e8:	e5950000 	ldr	r0, [r5]
  3b84ec:	e58d304c 	str	r3, [sp, #76]
  3b84f0:	e1500003 	cmp	r0, r3
  3b84f4:	0a000255 	beq	3b8e50 <_ZN9GS3DStuff18UpdateWaterShadersEv+0x98c>
  3b84f8:	e28d3048 	add	r3, sp, #72	; 0x48
  3b84fc:	e3061164 	movw	r1, #24932	; 0x6164
  3b8500:	e1a02003 	mov	r2, r3
  3b8504:	e3461d65 	movt	r1, #28005	; 0x6d65
  3b8508:	e58d3030 	str	r3, [sp, #48]
  3b850c:	eb0b8147 	bl	698a30 <_ZN6glitch5scene10ISceneNode21getSceneNodesFromTypeENS0_17E_SCENE_NODE_TYPEERSt6vectorIN5boost13intrusive_ptrIS1_EENS_4core10SAllocatorIS6_LNS_6memory13E_MEMORY_HINTE0EEEE>
  3b8510:	e59d6048 	ldr	r6, [sp, #72]
  3b8514:	e59d304c 	ldr	r3, [sp, #76]
  3b8518:	e0663003 	rsb	r3, r6, r3
  3b851c:	e1b03123 	lsrs	r3, r3, #2
  3b8520:	0a000246 	beq	3b8e40 <_ZN9GS3DStuff18UpdateWaterShadersEv+0x97c>
  3b8524:	e59f3954 	ldr	r3, [pc, #2388]	; 3b8e80 <_ZN9GS3DStuff18UpdateWaterShadersEv+0x9bc>
  3b8528:	e28dc054 	add	ip, sp, #84	; 0x54
  3b852c:	e58dc004 	str	ip, [sp, #4]
  3b8530:	e3a08000 	mov	r8, #0	; 0x0
  3b8534:	e08f3003 	add	r3, pc, r3
  3b8538:	e58d3034 	str	r3, [sp, #52]
  3b853c:	e59f3940 	ldr	r3, [pc, #2368]	; 3b8e84 <_ZN9GS3DStuff18UpdateWaterShadersEv+0x9c0>
  3b8540:	e59fc940 	ldr	ip, [pc, #2368]	; 3b8e88 <_ZN9GS3DStuff18UpdateWaterShadersEv+0x9c4>
  3b8544:	e08f3003 	add	r3, pc, r3
  3b8548:	e58d3038 	str	r3, [sp, #56]
  3b854c:	e59f3938 	ldr	r3, [pc, #2360]	; 3b8e8c <_ZN9GS3DStuff18UpdateWaterShadersEv+0x9c8>
  3b8550:	e58dc018 	str	ip, [sp, #24]
  3b8554:	e08f3003 	add	r3, pc, r3
  3b8558:	e58d303c 	str	r3, [sp, #60]
  3b855c:	e59f392c 	ldr	r3, [pc, #2348]	; 3b8e90 <_ZN9GS3DStuff18UpdateWaterShadersEv+0x9cc>
  3b8560:	e59fc92c 	ldr	ip, [pc, #2348]	; 3b8e94 <_ZN9GS3DStuff18UpdateWaterShadersEv+0x9d0>
  3b8564:	e59f592c 	ldr	r5, [pc, #2348]	; 3b8e98 <_ZN9GS3DStuff18UpdateWaterShadersEv+0x9d4>
  3b8568:	e58d3010 	str	r3, [sp, #16]
  3b856c:	e59f3928 	ldr	r3, [pc, #2344]	; 3b8e9c <_ZN9GS3DStuff18UpdateWaterShadersEv+0x9d8>
  3b8570:	e58dc014 	str	ip, [sp, #20]
  3b8574:	e08f3003 	add	r3, pc, r3
  3b8578:	e58d3040 	str	r3, [sp, #64]
  3b857c:	e59f391c 	ldr	r3, [pc, #2332]	; 3b8ea0 <_ZN9GS3DStuff18UpdateWaterShadersEv+0x9dc>
  3b8580:	e59fc91c 	ldr	ip, [pc, #2332]	; 3b8ea4 <_ZN9GS3DStuff18UpdateWaterShadersEv+0x9e0>
  3b8584:	e58d3008 	str	r3, [sp, #8]
  3b8588:	e59f3918 	ldr	r3, [pc, #2328]	; 3b8ea8 <_ZN9GS3DStuff18UpdateWaterShadersEv+0x9e4>
  3b858c:	e58dc020 	str	ip, [sp, #32]
  3b8590:	e59fc914 	ldr	ip, [pc, #2324]	; 3b8eac <_ZN9GS3DStuff18UpdateWaterShadersEv+0x9e8>
  3b8594:	e58d301c 	str	r3, [sp, #28]
  3b8598:	e59f3910 	ldr	r3, [pc, #2320]	; 3b8eb0 <_ZN9GS3DStuff18UpdateWaterShadersEv+0x9ec>
  3b859c:	e58dc00c 	str	ip, [sp, #12]
  3b85a0:	e59fc90c 	ldr	ip, [pc, #2316]	; 3b8eb4 <_ZN9GS3DStuff18UpdateWaterShadersEv+0x9f0>
  3b85a4:	e58d3024 	str	r3, [sp, #36]
  3b85a8:	e59f3908 	ldr	r3, [pc, #2312]	; 3b8eb8 <_ZN9GS3DStuff18UpdateWaterShadersEv+0x9f4>
  3b85ac:	e58dc02c 	str	ip, [sp, #44]
  3b85b0:	e58d3028 	str	r3, [sp, #40]
  3b85b4:	e59f3900 	ldr	r3, [pc, #2304]	; 3b8ebc <_ZN9GS3DStuff18UpdateWaterShadersEv+0x9f8>
  3b85b8:	e58d3044 	str	r3, [sp, #68]
  3b85bc:	ea0000a9 	b	3b8868 <_ZN9GS3DStuff18UpdateWaterShadersEv+0x3a4>
  3b85c0:	e59f38f8 	ldr	r3, [pc, #2296]	; 3b8ec0 <_ZN9GS3DStuff18UpdateWaterShadersEv+0x9fc>
  3b85c4:	e1a00007 	mov	r0, r7
  3b85c8:	e3a02000 	mov	r2, #0	; 0x0
  3b85cc:	e7943003 	ldr	r3, [r4, r3]
  3b85d0:	eb0f28be 	bl	7828d0 <_ZN6glitch5video6detail19IMaterialParametersINS0_9CMaterialENS_24ISharedMemoryBlockHeaderIS3_EEE12setParameterIfEEN5boost9enable_ifINS1_36SIsValidSetMaterialParamaterOverloadIT_EEbE4typeEtjRKSB_>
  3b85d4:	e59d6054 	ldr	r6, [sp, #84]
  3b85d8:	e3560000 	cmp	r6, #0	; 0x0
  3b85dc:	11a07006 	movne	r7, r6
  3b85e0:	0a0000ca 	beq	3b8910 <_ZN9GS3DStuff18UpdateWaterShadersEv+0x44c>
  3b85e4:	e5960004 	ldr	r0, [r6, #4]
  3b85e8:	e3500000 	cmp	r0, #0	; 0x0
  3b85ec:	0a0000df 	beq	3b8970 <_ZN9GS3DStuff18UpdateWaterShadersEv+0x4ac>
  3b85f0:	e59dc018 	ldr	ip, [sp, #24]
  3b85f4:	e3a02000 	mov	r2, #0	; 0x0
  3b85f8:	e08f100c 	add	r1, pc, ip
  3b85fc:	eb0e5814 	bl	74e654 <_ZNK6glitch5video17CMaterialRenderer14getParameterIDEPKct>
  3b8600:	e7943005 	ldr	r3, [r4, r5]
  3b8604:	e5933000 	ldr	r3, [r3]
  3b8608:	e5d3310a 	ldrb	r3, [r3, #266]
  3b860c:	e3530000 	cmp	r3, #0	; 0x0
  3b8610:	e1a01000 	mov	r1, r0
  3b8614:	1a000135 	bne	3b8af0 <_ZN9GS3DStuff18UpdateWaterShadersEv+0x62c>
  3b8618:	e59f38a4 	ldr	r3, [pc, #2212]	; 3b8ec4 <_ZN9GS3DStuff18UpdateWaterShadersEv+0xa00>
  3b861c:	e1a00007 	mov	r0, r7
  3b8620:	e3a02000 	mov	r2, #0	; 0x0
  3b8624:	e7943003 	ldr	r3, [r4, r3]
  3b8628:	eb0f28a8 	bl	7828d0 <_ZN6glitch5video6detail19IMaterialParametersINS0_9CMaterialENS_24ISharedMemoryBlockHeaderIS3_EEE12setParameterIfEEN5boost9enable_ifINS1_36SIsValidSetMaterialParamaterOverloadIT_EEbE4typeEtjRKSB_>
  3b862c:	e59d6054 	ldr	r6, [sp, #84]
  3b8630:	e3560000 	cmp	r6, #0	; 0x0
  3b8634:	11a07006 	movne	r7, r6
  3b8638:	0a000135 	beq	3b8b14 <_ZN9GS3DStuff18UpdateWaterShadersEv+0x650>
  3b863c:	e5960004 	ldr	r0, [r6, #4]
  3b8640:	e3500000 	cmp	r0, #0	; 0x0
  3b8644:	0a00014a 	beq	3b8b74 <_ZN9GS3DStuff18UpdateWaterShadersEv+0x6b0>
  3b8648:	e59d3008 	ldr	r3, [sp, #8]
  3b864c:	e3a02000 	mov	r2, #0	; 0x0
  3b8650:	e08f1003 	add	r1, pc, r3
  3b8654:	eb0e57fe 	bl	74e654 <_ZNK6glitch5video17CMaterialRenderer14getParameterIDEPKct>
  3b8658:	e7943005 	ldr	r3, [r4, r5]
  3b865c:	e5933000 	ldr	r3, [r3]
  3b8660:	e5d3310a 	ldrb	r3, [r3, #266]
  3b8664:	e3530000 	cmp	r3, #0	; 0x0
  3b8668:	e1a01000 	mov	r1, r0
  3b866c:	1a0000f4 	bne	3b8a44 <_ZN9GS3DStuff18UpdateWaterShadersEv+0x580>
  3b8670:	e59f3850 	ldr	r3, [pc, #2128]	; 3b8ec8 <_ZN9GS3DStuff18UpdateWaterShadersEv+0xa04>
  3b8674:	e1a00007 	mov	r0, r7
  3b8678:	e3a02000 	mov	r2, #0	; 0x0
  3b867c:	e7943003 	ldr	r3, [r4, r3]
  3b8680:	eb0f2892 	bl	7828d0 <_ZN6glitch5video6detail19IMaterialParametersINS0_9CMaterialENS_24ISharedMemoryBlockHeaderIS3_EEE12setParameterIfEEN5boost9enable_ifINS1_36SIsValidSetMaterialParamaterOverloadIT_EEbE4typeEtjRKSB_>
  3b8684:	e59d6054 	ldr	r6, [sp, #84]
  3b8688:	e3560000 	cmp	r6, #0	; 0x0
  3b868c:	11a07006 	movne	r7, r6
  3b8690:	0a0000f4 	beq	3b8a68 <_ZN9GS3DStuff18UpdateWaterShadersEv+0x5a4>
  3b8694:	e5960004 	ldr	r0, [r6, #4]
  3b8698:	e3500000 	cmp	r0, #0	; 0x0
  3b869c:	0a000109 	beq	3b8ac8 <_ZN9GS3DStuff18UpdateWaterShadersEv+0x604>
  3b86a0:	e59dc014 	ldr	ip, [sp, #20]
  3b86a4:	e3a02000 	mov	r2, #0	; 0x0
  3b86a8:	e08f100c 	add	r1, pc, ip
  3b86ac:	eb0e57e8 	bl	74e654 <_ZNK6glitch5video17CMaterialRenderer14getParameterIDEPKct>
  3b86b0:	e7943005 	ldr	r3, [r4, r5]
  3b86b4:	e5933000 	ldr	r3, [r3]
  3b86b8:	e5d3310a 	ldrb	r3, [r3, #266]
  3b86bc:	e3530000 	cmp	r3, #0	; 0x0
  3b86c0:	e1a01000 	mov	r1, r0
  3b86c4:	1a0000b3 	bne	3b8998 <_ZN9GS3DStuff18UpdateWaterShadersEv+0x4d4>
  3b86c8:	e59f37fc 	ldr	r3, [pc, #2044]	; 3b8ecc <_ZN9GS3DStuff18UpdateWaterShadersEv+0xa08>
  3b86cc:	e1a00007 	mov	r0, r7
  3b86d0:	e3a02000 	mov	r2, #0	; 0x0
  3b86d4:	e7943003 	ldr	r3, [r4, r3]
  3b86d8:	eb0f287c 	bl	7828d0 <_ZN6glitch5video6detail19IMaterialParametersINS0_9CMaterialENS_24ISharedMemoryBlockHeaderIS3_EEE12setParameterIfEEN5boost9enable_ifINS1_36SIsValidSetMaterialParamaterOverloadIT_EEbE4typeEtjRKSB_>
  3b86dc:	e59d6054 	ldr	r6, [sp, #84]
  3b86e0:	e3560000 	cmp	r6, #0	; 0x0
  3b86e4:	11a07006 	movne	r7, r6
  3b86e8:	0a0000b3 	beq	3b89bc <_ZN9GS3DStuff18UpdateWaterShadersEv+0x4f8>
  3b86ec:	e5960004 	ldr	r0, [r6, #4]
  3b86f0:	e3500000 	cmp	r0, #0	; 0x0
  3b86f4:	0a0000c8 	beq	3b8a1c <_ZN9GS3DStuff18UpdateWaterShadersEv+0x558>
  3b86f8:	e59d301c 	ldr	r3, [sp, #28]
  3b86fc:	e3a02000 	mov	r2, #0	; 0x0
  3b8700:	e08f1003 	add	r1, pc, r3
  3b8704:	eb0e57d2 	bl	74e654 <_ZNK6glitch5video17CMaterialRenderer14getParameterIDEPKct>
  3b8708:	e7943005 	ldr	r3, [r4, r5]
  3b870c:	e5933000 	ldr	r3, [r3]
  3b8710:	e5d3310a 	ldrb	r3, [r3, #266]
  3b8714:	e3530000 	cmp	r3, #0	; 0x0
  3b8718:	e1a01000 	mov	r1, r0
  3b871c:	1a000149 	bne	3b8c48 <_ZN9GS3DStuff18UpdateWaterShadersEv+0x784>
  3b8720:	e59f37a8 	ldr	r3, [pc, #1960]	; 3b8ed0 <_ZN9GS3DStuff18UpdateWaterShadersEv+0xa0c>
  3b8724:	e1a00007 	mov	r0, r7
  3b8728:	e3a02000 	mov	r2, #0	; 0x0
  3b872c:	e7943003 	ldr	r3, [r4, r3]
  3b8730:	eb0f2866 	bl	7828d0 <_ZN6glitch5video6detail19IMaterialParametersINS0_9CMaterialENS_24ISharedMemoryBlockHeaderIS3_EEE12setParameterIfEEN5boost9enable_ifINS1_36SIsValidSetMaterialParamaterOverloadIT_EEbE4typeEtjRKSB_>
  3b8734:	e59d6054 	ldr	r6, [sp, #84]
  3b8738:	e3560000 	cmp	r6, #0	; 0x0
  3b873c:	11a07006 	movne	r7, r6
  3b8740:	0a000149 	beq	3b8c6c <_ZN9GS3DStuff18UpdateWaterShadersEv+0x7a8>
  3b8744:	e5960004 	ldr	r0, [r6, #4]
  3b8748:	e3500000 	cmp	r0, #0	; 0x0
  3b874c:	0a00015e 	beq	3b8ccc <_ZN9GS3DStuff18UpdateWaterShadersEv+0x808>
  3b8750:	e59dc020 	ldr	ip, [sp, #32]
  3b8754:	e3a02000 	mov	r2, #0	; 0x0
  3b8758:	e08f100c 	add	r1, pc, ip
  3b875c:	eb0e57bc 	bl	74e654 <_ZNK6glitch5video17CMaterialRenderer14getParameterIDEPKct>
  3b8760:	e7943005 	ldr	r3, [r4, r5]
  3b8764:	e5933000 	ldr	r3, [r3]
  3b8768:	e5d3310a 	ldrb	r3, [r3, #266]
  3b876c:	e3530000 	cmp	r3, #0	; 0x0
  3b8770:	e1a01000 	mov	r1, r0
  3b8774:	1a000108 	bne	3b8b9c <_ZN9GS3DStuff18UpdateWaterShadersEv+0x6d8>
  3b8778:	e59f3754 	ldr	r3, [pc, #1876]	; 3b8ed4 <_ZN9GS3DStuff18UpdateWaterShadersEv+0xa10>
  3b877c:	e1a00007 	mov	r0, r7
  3b8780:	e3a02000 	mov	r2, #0	; 0x0
  3b8784:	e7943003 	ldr	r3, [r4, r3]
  3b8788:	eb0f2850 	bl	7828d0 <_ZN6glitch5video6detail19IMaterialParametersINS0_9CMaterialENS_24ISharedMemoryBlockHeaderIS3_EEE12setParameterIfEEN5boost9enable_ifINS1_36SIsValidSetMaterialParamaterOverloadIT_EEbE4typeEtjRKSB_>
  3b878c:	e59d6054 	ldr	r6, [sp, #84]
  3b8790:	e3560000 	cmp	r6, #0	; 0x0
  3b8794:	11a07006 	movne	r7, r6
  3b8798:	0a000108 	beq	3b8bc0 <_ZN9GS3DStuff18UpdateWaterShadersEv+0x6fc>
  3b879c:	e5960004 	ldr	r0, [r6, #4]
  3b87a0:	e3500000 	cmp	r0, #0	; 0x0
  3b87a4:	0a00011d 	beq	3b8c20 <_ZN9GS3DStuff18UpdateWaterShadersEv+0x75c>
  3b87a8:	e59d3024 	ldr	r3, [sp, #36]
  3b87ac:	e3a02000 	mov	r2, #0	; 0x0
  3b87b0:	e08f1003 	add	r1, pc, r3
  3b87b4:	eb0e57a6 	bl	74e654 <_ZNK6glitch5video17CMaterialRenderer14getParameterIDEPKct>
  3b87b8:	e59dc00c 	ldr	ip, [sp, #12]
  3b87bc:	e3a02000 	mov	r2, #0	; 0x0
  3b87c0:	e794300c 	ldr	r3, [r4, ip]
  3b87c4:	e1a01000 	mov	r1, r0
  3b87c8:	e1a00007 	mov	r0, r7
  3b87cc:	eb0f283f 	bl	7828d0 <_ZN6glitch5video6detail19IMaterialParametersINS0_9CMaterialENS_24ISharedMemoryBlockHeaderIS3_EEE12setParameterIfEEN5boost9enable_ifINS1_36SIsValidSetMaterialParamaterOverloadIT_EEbE4typeEtjRKSB_>
  3b87d0:	e59d6054 	ldr	r6, [sp, #84]
  3b87d4:	e3560000 	cmp	r6, #0	; 0x0
  3b87d8:	11a07006 	movne	r7, r6
  3b87dc:	0a000181 	beq	3b8de8 <_ZN9GS3DStuff18UpdateWaterShadersEv+0x924>
  3b87e0:	e5960004 	ldr	r0, [r6, #4]
  3b87e4:	e3500000 	cmp	r0, #0	; 0x0
  3b87e8:	0a000144 	beq	3b8d00 <_ZN9GS3DStuff18UpdateWaterShadersEv+0x83c>
  3b87ec:	e59d3028 	ldr	r3, [sp, #40]
  3b87f0:	e3a02000 	mov	r2, #0	; 0x0
  3b87f4:	e08f1003 	add	r1, pc, r3
  3b87f8:	eb0e5795 	bl	74e654 <_ZNK6glitch5video17CMaterialRenderer14getParameterIDEPKct>
  3b87fc:	e59dc02c 	ldr	ip, [sp, #44]
  3b8800:	e3a02000 	mov	r2, #0	; 0x0
  3b8804:	e794300c 	ldr	r3, [r4, ip]
  3b8808:	e1a01000 	mov	r1, r0
  3b880c:	e1a00007 	mov	r0, r7
  3b8810:	eb0f282e 	bl	7828d0 <_ZN6glitch5video6detail19IMaterialParametersINS0_9CMaterialENS_24ISharedMemoryBlockHeaderIS3_EEE12setParameterIfEEN5boost9enable_ifINS1_36SIsValidSetMaterialParamaterOverloadIT_EEbE4typeEtjRKSB_>
  3b8814:	e59d6054 	ldr	r6, [sp, #84]
  3b8818:	e3560000 	cmp	r6, #0	; 0x0
  3b881c:	0a00000b 	beq	3b8850 <_ZN9GS3DStuff18UpdateWaterShadersEv+0x38c>
  3b8820:	e5963000 	ldr	r3, [r6]
  3b8824:	e3530002 	cmp	r3, #2	; 0x2
  3b8828:	0a000131 	beq	3b8cf4 <_ZN9GS3DStuff18UpdateWaterShadersEv+0x830>
  3b882c:	e1a00006 	mov	r0, r6
  3b8830:	e3a01001 	mov	r1, #1	; 0x1
  3b8834:	ebff390f 	bl	386c78 <__aeabi_uwrite8+0x648>
  3b8838:	e3500000 	cmp	r0, #0	; 0x0
  3b883c:	1a000003 	bne	3b8850 <_ZN9GS3DStuff18UpdateWaterShadersEv+0x38c>
  3b8840:	e1a00006 	mov	r0, r6
  3b8844:	eb0e4ade 	bl	74b3c4 <_ZN6glitch5video9CMaterialD1Ev>
  3b8848:	e1a00006 	mov	r0, r6
  3b884c:	ebff4f84 	bl	38c664 <_ZdlPv>
  3b8850:	e59d6048 	ldr	r6, [sp, #72]
  3b8854:	e2888001 	add	r8, r8, #1	; 0x1
  3b8858:	e59d304c 	ldr	r3, [sp, #76]
  3b885c:	e0663003 	rsb	r3, r6, r3
  3b8860:	e1580143 	cmp	r8, r3, asr #2
  3b8864:	2a000175 	bcs	3b8e40 <_ZN9GS3DStuff18UpdateWaterShadersEv+0x97c>
  3b8868:	e7963108 	ldr	r3, [r6, r8, lsl #2]
  3b886c:	e3530000 	cmp	r3, #0	; 0x0
  3b8870:	0a000155 	beq	3b8dcc <_ZN9GS3DStuff18UpdateWaterShadersEv+0x908>
  3b8874:	e1a01003 	mov	r1, r3
  3b8878:	e59d0004 	ldr	r0, [sp, #4]
  3b887c:	e5933000 	ldr	r3, [r3]
  3b8880:	e3a02000 	mov	r2, #0	; 0x0
  3b8884:	e1a0e00f 	mov	lr, pc
  3b8888:	e593f08c 	ldr	pc, [r3, #140]
  3b888c:	e59d3054 	ldr	r3, [sp, #84]
  3b8890:	e3530000 	cmp	r3, #0	; 0x0
  3b8894:	0a000143 	beq	3b8da8 <_ZN9GS3DStuff18UpdateWaterShadersEv+0x8e4>
  3b8898:	e7942005 	ldr	r2, [r4, r5]
  3b889c:	e5922000 	ldr	r2, [r2]
  3b88a0:	e5d2210a 	ldrb	r2, [r2, #266]
  3b88a4:	e5c32008 	strb	r2, [r3, #8]
  3b88a8:	e59d6054 	ldr	r6, [sp, #84]
  3b88ac:	e3560000 	cmp	r6, #0	; 0x0
  3b88b0:	11a07006 	movne	r7, r6
  3b88b4:	0a000125 	beq	3b8d50 <_ZN9GS3DStuff18UpdateWaterShadersEv+0x88c>
  3b88b8:	e5960004 	ldr	r0, [r6, #4]
  3b88bc:	e3500000 	cmp	r0, #0	; 0x0
  3b88c0:	0a000118 	beq	3b8d28 <_ZN9GS3DStuff18UpdateWaterShadersEv+0x864>
  3b88c4:	e59d3010 	ldr	r3, [sp, #16]
  3b88c8:	e3a02000 	mov	r2, #0	; 0x0
  3b88cc:	e08f1003 	add	r1, pc, r3
  3b88d0:	eb0e575f 	bl	74e654 <_ZNK6glitch5video17CMaterialRenderer14getParameterIDEPKct>
  3b88d4:	e7943005 	ldr	r3, [r4, r5]
  3b88d8:	e5933000 	ldr	r3, [r3]
  3b88dc:	e5d3310a 	ldrb	r3, [r3, #266]
  3b88e0:	e3530000 	cmp	r3, #0	; 0x0
  3b88e4:	e1a01000 	mov	r1, r0
  3b88e8:	0affff34 	beq	3b85c0 <_ZN9GS3DStuff18UpdateWaterShadersEv+0xfc>
  3b88ec:	e59f35e4 	ldr	r3, [pc, #1508]	; 3b8ed8 <_ZN9GS3DStuff18UpdateWaterShadersEv+0xa14>
  3b88f0:	e1a00007 	mov	r0, r7
  3b88f4:	e3a02000 	mov	r2, #0	; 0x0
  3b88f8:	e7943003 	ldr	r3, [r4, r3]
  3b88fc:	eb0f27f3 	bl	7828d0 <_ZN6glitch5video6detail19IMaterialParametersINS0_9CMaterialENS_24ISharedMemoryBlockHeaderIS3_EEE12setParameterIfEEN5boost9enable_ifINS1_36SIsValidSetMaterialParamaterOverloadIT_EEbE4typeEtjRKSB_>
  3b8900:	e59d6054 	ldr	r6, [sp, #84]
  3b8904:	e3560000 	cmp	r6, #0	; 0x0
  3b8908:	11a07006 	movne	r7, r6
  3b890c:	1affff34 	bne	3b85e4 <_ZN9GS3DStuff18UpdateWaterShadersEv+0x120>
  3b8910:	e59fa5c4 	ldr	sl, [pc, #1476]	; 3b8edc <_ZN9GS3DStuff18UpdateWaterShadersEv+0xa18>
  3b8914:	e3a010a6 	mov	r1, #166	; 0xa6
  3b8918:	e59f95c0 	ldr	r9, [pc, #1472]	; 3b8ee0 <_ZN9GS3DStuff18UpdateWaterShadersEv+0xa1c>
  3b891c:	e59fb5c0 	ldr	fp, [pc, #1472]	; 3b8ee4 <_ZN9GS3DStuff18UpdateWaterShadersEv+0xa20>
  3b8920:	e08fa00a 	add	sl, pc, sl
  3b8924:	e08f9009 	add	r9, pc, r9
  3b8928:	e1a0000a 	mov	r0, sl
  3b892c:	e08fb00b 	add	fp, pc, fp
  3b8930:	e1a02009 	mov	r2, r9
  3b8934:	e1a0300b 	mov	r3, fp
  3b8938:	ebfee290 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3b893c:	e59d6054 	ldr	r6, [sp, #84]
  3b8940:	e3560000 	cmp	r6, #0	; 0x0
  3b8944:	e1a07006 	mov	r7, r6
  3b8948:	1affff25 	bne	3b85e4 <_ZN9GS3DStuff18UpdateWaterShadersEv+0x120>
  3b894c:	e1a0000a 	mov	r0, sl
  3b8950:	e1a02009 	mov	r2, r9
  3b8954:	e1a0300b 	mov	r3, fp
  3b8958:	e3a010a6 	mov	r1, #166	; 0xa6
  3b895c:	ebfee287 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3b8960:	e59d6054 	ldr	r6, [sp, #84]
  3b8964:	e5960004 	ldr	r0, [r6, #4]
  3b8968:	e3500000 	cmp	r0, #0	; 0x0
  3b896c:	1affff1f 	bne	3b85f0 <_ZN9GS3DStuff18UpdateWaterShadersEv+0x12c>
  3b8970:	e59f0570 	ldr	r0, [pc, #1392]	; 3b8ee8 <_ZN9GS3DStuff18UpdateWaterShadersEv+0xa24>
  3b8974:	e3a010a6 	mov	r1, #166	; 0xa6
  3b8978:	e59f256c 	ldr	r2, [pc, #1388]	; 3b8eec <_ZN9GS3DStuff18UpdateWaterShadersEv+0xa28>
  3b897c:	e59f356c 	ldr	r3, [pc, #1388]	; 3b8ef0 <_ZN9GS3DStuff18UpdateWaterShadersEv+0xa2c>
  3b8980:	e08f0000 	add	r0, pc, r0
  3b8984:	e08f2002 	add	r2, pc, r2
  3b8988:	e08f3003 	add	r3, pc, r3
  3b898c:	ebfee27b 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3b8990:	e5960004 	ldr	r0, [r6, #4]
  3b8994:	eaffff15 	b	3b85f0 <_ZN9GS3DStuff18UpdateWaterShadersEv+0x12c>
  3b8998:	e59f3554 	ldr	r3, [pc, #1364]	; 3b8ef4 <_ZN9GS3DStuff18UpdateWaterShadersEv+0xa30>
  3b899c:	e1a00007 	mov	r0, r7
  3b89a0:	e3a02000 	mov	r2, #0	; 0x0
  3b89a4:	e7943003 	ldr	r3, [r4, r3]
  3b89a8:	eb0f27c8 	bl	7828d0 <_ZN6glitch5video6detail19IMaterialParametersINS0_9CMaterialENS_24ISharedMemoryBlockHeaderIS3_EEE12setParameterIfEEN5boost9enable_ifINS1_36SIsValidSetMaterialParamaterOverloadIT_EEbE4typeEtjRKSB_>
  3b89ac:	e59d6054 	ldr	r6, [sp, #84]
  3b89b0:	e3560000 	cmp	r6, #0	; 0x0
  3b89b4:	11a07006 	movne	r7, r6
  3b89b8:	1affff4b 	bne	3b86ec <_ZN9GS3DStuff18UpdateWaterShadersEv+0x228>
  3b89bc:	e59fa534 	ldr	sl, [pc, #1332]	; 3b8ef8 <_ZN9GS3DStuff18UpdateWaterShadersEv+0xa34>
  3b89c0:	e3a010a6 	mov	r1, #166	; 0xa6
  3b89c4:	e59f9530 	ldr	r9, [pc, #1328]	; 3b8efc <_ZN9GS3DStuff18UpdateWaterShadersEv+0xa38>
  3b89c8:	e59fb530 	ldr	fp, [pc, #1328]	; 3b8f00 <_ZN9GS3DStuff18UpdateWaterShadersEv+0xa3c>
  3b89cc:	e08fa00a 	add	sl, pc, sl
  3b89d0:	e08f9009 	add	r9, pc, r9
  3b89d4:	e1a0000a 	mov	r0, sl
  3b89d8:	e08fb00b 	add	fp, pc, fp
  3b89dc:	e1a02009 	mov	r2, r9
  3b89e0:	e1a0300b 	mov	r3, fp
  3b89e4:	ebfee265 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3b89e8:	e59d6054 	ldr	r6, [sp, #84]
  3b89ec:	e3560000 	cmp	r6, #0	; 0x0
  3b89f0:	e1a07006 	mov	r7, r6
  3b89f4:	1affff3c 	bne	3b86ec <_ZN9GS3DStuff18UpdateWaterShadersEv+0x228>
  3b89f8:	e1a0000a 	mov	r0, sl
  3b89fc:	e1a02009 	mov	r2, r9
  3b8a00:	e1a0300b 	mov	r3, fp
  3b8a04:	e3a010a6 	mov	r1, #166	; 0xa6
  3b8a08:	ebfee25c 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3b8a0c:	e59d6054 	ldr	r6, [sp, #84]
  3b8a10:	e5960004 	ldr	r0, [r6, #4]
  3b8a14:	e3500000 	cmp	r0, #0	; 0x0
  3b8a18:	1affff36 	bne	3b86f8 <_ZN9GS3DStuff18UpdateWaterShadersEv+0x234>
  3b8a1c:	e59f04e0 	ldr	r0, [pc, #1248]	; 3b8f04 <_ZN9GS3DStuff18UpdateWaterShadersEv+0xa40>
  3b8a20:	e3a010a6 	mov	r1, #166	; 0xa6
  3b8a24:	e59f24dc 	ldr	r2, [pc, #1244]	; 3b8f08 <_ZN9GS3DStuff18UpdateWaterShadersEv+0xa44>
  3b8a28:	e59f34dc 	ldr	r3, [pc, #1244]	; 3b8f0c <_ZN9GS3DStuff18UpdateWaterShadersEv+0xa48>
  3b8a2c:	e08f0000 	add	r0, pc, r0
  3b8a30:	e08f2002 	add	r2, pc, r2
  3b8a34:	e08f3003 	add	r3, pc, r3
  3b8a38:	ebfee250 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3b8a3c:	e5960004 	ldr	r0, [r6, #4]
  3b8a40:	eaffff2c 	b	3b86f8 <_ZN9GS3DStuff18UpdateWaterShadersEv+0x234>
  3b8a44:	e59f34c4 	ldr	r3, [pc, #1220]	; 3b8f10 <_ZN9GS3DStuff18UpdateWaterShadersEv+0xa4c>
  3b8a48:	e1a00007 	mov	r0, r7
  3b8a4c:	e3a02000 	mov	r2, #0	; 0x0
  3b8a50:	e7943003 	ldr	r3, [r4, r3]
  3b8a54:	eb0f279d 	bl	7828d0 <_ZN6glitch5video6detail19IMaterialParametersINS0_9CMaterialENS_24ISharedMemoryBlockHeaderIS3_EEE12setParameterIfEEN5boost9enable_ifINS1_36SIsValidSetMaterialParamaterOverloadIT_EEbE4typeEtjRKSB_>
  3b8a58:	e59d6054 	ldr	r6, [sp, #84]
  3b8a5c:	e3560000 	cmp	r6, #0	; 0x0
  3b8a60:	11a07006 	movne	r7, r6
  3b8a64:	1affff0a 	bne	3b8694 <_ZN9GS3DStuff18UpdateWaterShadersEv+0x1d0>
  3b8a68:	e59fa4a4 	ldr	sl, [pc, #1188]	; 3b8f14 <_ZN9GS3DStuff18UpdateWaterShadersEv+0xa50>
  3b8a6c:	e3a010a6 	mov	r1, #166	; 0xa6
  3b8a70:	e59f94a0 	ldr	r9, [pc, #1184]	; 3b8f18 <_ZN9GS3DStuff18UpdateWaterShadersEv+0xa54>
  3b8a74:	e59fb4a0 	ldr	fp, [pc, #1184]	; 3b8f1c <_ZN9GS3DStuff18UpdateWaterShadersEv+0xa58>
  3b8a78:	e08fa00a 	add	sl, pc, sl
  3b8a7c:	e08f9009 	add	r9, pc, r9
  3b8a80:	e1a0000a 	mov	r0, sl
  3b8a84:	e08fb00b 	add	fp, pc, fp
  3b8a88:	e1a02009 	mov	r2, r9
  3b8a8c:	e1a0300b 	mov	r3, fp
  3b8a90:	ebfee23a 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3b8a94:	e59d6054 	ldr	r6, [sp, #84]
  3b8a98:	e3560000 	cmp	r6, #0	; 0x0
  3b8a9c:	e1a07006 	mov	r7, r6
  3b8aa0:	1afffefb 	bne	3b8694 <_ZN9GS3DStuff18UpdateWaterShadersEv+0x1d0>
  3b8aa4:	e1a0000a 	mov	r0, sl
  3b8aa8:	e1a02009 	mov	r2, r9
  3b8aac:	e1a0300b 	mov	r3, fp
  3b8ab0:	e3a010a6 	mov	r1, #166	; 0xa6
  3b8ab4:	ebfee231 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3b8ab8:	e59d6054 	ldr	r6, [sp, #84]
  3b8abc:	e5960004 	ldr	r0, [r6, #4]
  3b8ac0:	e3500000 	cmp	r0, #0	; 0x0
  3b8ac4:	1afffef5 	bne	3b86a0 <_ZN9GS3DStuff18UpdateWaterShadersEv+0x1dc>
  3b8ac8:	e59f0450 	ldr	r0, [pc, #1104]	; 3b8f20 <_ZN9GS3DStuff18UpdateWaterShadersEv+0xa5c>
  3b8acc:	e3a010a6 	mov	r1, #166	; 0xa6
  3b8ad0:	e59f244c 	ldr	r2, [pc, #1100]	; 3b8f24 <_ZN9GS3DStuff18UpdateWaterShadersEv+0xa60>
  3b8ad4:	e59f344c 	ldr	r3, [pc, #1100]	; 3b8f28 <_ZN9GS3DStuff18UpdateWaterShadersEv+0xa64>
  3b8ad8:	e08f0000 	add	r0, pc, r0
  3b8adc:	e08f2002 	add	r2, pc, r2
  3b8ae0:	e08f3003 	add	r3, pc, r3
  3b8ae4:	ebfee225 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3b8ae8:	e5960004 	ldr	r0, [r6, #4]
  3b8aec:	eafffeeb 	b	3b86a0 <_ZN9GS3DStuff18UpdateWaterShadersEv+0x1dc>
  3b8af0:	e59f3434 	ldr	r3, [pc, #1076]	; 3b8f2c <_ZN9GS3DStuff18UpdateWaterShadersEv+0xa68>
  3b8af4:	e1a00007 	mov	r0, r7
  3b8af8:	e3a02000 	mov	r2, #0	; 0x0
  3b8afc:	e7943003 	ldr	r3, [r4, r3]
  3b8b00:	eb0f2772 	bl	7828d0 <_ZN6glitch5video6detail19IMaterialParametersINS0_9CMaterialENS_24ISharedMemoryBlockHeaderIS3_EEE12setParameterIfEEN5boost9enable_ifINS1_36SIsValidSetMaterialParamaterOverloadIT_EEbE4typeEtjRKSB_>
  3b8b04:	e59d6054 	ldr	r6, [sp, #84]
  3b8b08:	e3560000 	cmp	r6, #0	; 0x0
  3b8b0c:	11a07006 	movne	r7, r6
  3b8b10:	1afffec9 	bne	3b863c <_ZN9GS3DStuff18UpdateWaterShadersEv+0x178>
  3b8b14:	e59fa414 	ldr	sl, [pc, #1044]	; 3b8f30 <_ZN9GS3DStuff18UpdateWaterShadersEv+0xa6c>
  3b8b18:	e3a010a6 	mov	r1, #166	; 0xa6
  3b8b1c:	e59f9410 	ldr	r9, [pc, #1040]	; 3b8f34 <_ZN9GS3DStuff18UpdateWaterShadersEv+0xa70>
  3b8b20:	e59fb410 	ldr	fp, [pc, #1040]	; 3b8f38 <_ZN9GS3DStuff18UpdateWaterShadersEv+0xa74>
  3b8b24:	e08fa00a 	add	sl, pc, sl
  3b8b28:	e08f9009 	add	r9, pc, r9
  3b8b2c:	e1a0000a 	mov	r0, sl
  3b8b30:	e08fb00b 	add	fp, pc, fp
  3b8b34:	e1a02009 	mov	r2, r9
  3b8b38:	e1a0300b 	mov	r3, fp
  3b8b3c:	ebfee20f 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3b8b40:	e59d6054 	ldr	r6, [sp, #84]
  3b8b44:	e3560000 	cmp	r6, #0	; 0x0
  3b8b48:	e1a07006 	mov	r7, r6
  3b8b4c:	1afffeba 	bne	3b863c <_ZN9GS3DStuff18UpdateWaterShadersEv+0x178>
  3b8b50:	e1a0000a 	mov	r0, sl
  3b8b54:	e1a02009 	mov	r2, r9
  3b8b58:	e1a0300b 	mov	r3, fp
  3b8b5c:	e3a010a6 	mov	r1, #166	; 0xa6
  3b8b60:	ebfee206 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3b8b64:	e59d6054 	ldr	r6, [sp, #84]
  3b8b68:	e5960004 	ldr	r0, [r6, #4]
  3b8b6c:	e3500000 	cmp	r0, #0	; 0x0
  3b8b70:	1afffeb4 	bne	3b8648 <_ZN9GS3DStuff18UpdateWaterShadersEv+0x184>
  3b8b74:	e59f03c0 	ldr	r0, [pc, #960]	; 3b8f3c <_ZN9GS3DStuff18UpdateWaterShadersEv+0xa78>
  3b8b78:	e3a010a6 	mov	r1, #166	; 0xa6
  3b8b7c:	e59f23bc 	ldr	r2, [pc, #956]	; 3b8f40 <_ZN9GS3DStuff18UpdateWaterShadersEv+0xa7c>
  3b8b80:	e59f33bc 	ldr	r3, [pc, #956]	; 3b8f44 <_ZN9GS3DStuff18UpdateWaterShadersEv+0xa80>
  3b8b84:	e08f0000 	add	r0, pc, r0
  3b8b88:	e08f2002 	add	r2, pc, r2
  3b8b8c:	e08f3003 	add	r3, pc, r3
  3b8b90:	ebfee1fa 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3b8b94:	e5960004 	ldr	r0, [r6, #4]
  3b8b98:	eafffeaa 	b	3b8648 <_ZN9GS3DStuff18UpdateWaterShadersEv+0x184>
  3b8b9c:	e59f33a4 	ldr	r3, [pc, #932]	; 3b8f48 <_ZN9GS3DStuff18UpdateWaterShadersEv+0xa84>
  3b8ba0:	e1a00007 	mov	r0, r7
  3b8ba4:	e3a02000 	mov	r2, #0	; 0x0
  3b8ba8:	e7943003 	ldr	r3, [r4, r3]
  3b8bac:	eb0f2747 	bl	7828d0 <_ZN6glitch5video6detail19IMaterialParametersINS0_9CMaterialENS_24ISharedMemoryBlockHeaderIS3_EEE12setParameterIfEEN5boost9enable_ifINS1_36SIsValidSetMaterialParamaterOverloadIT_EEbE4typeEtjRKSB_>
  3b8bb0:	e59d6054 	ldr	r6, [sp, #84]
  3b8bb4:	e3560000 	cmp	r6, #0	; 0x0
  3b8bb8:	11a07006 	movne	r7, r6
  3b8bbc:	1afffef6 	bne	3b879c <_ZN9GS3DStuff18UpdateWaterShadersEv+0x2d8>
  3b8bc0:	e59fa384 	ldr	sl, [pc, #900]	; 3b8f4c <_ZN9GS3DStuff18UpdateWaterShadersEv+0xa88>
  3b8bc4:	e3a010a6 	mov	r1, #166	; 0xa6
  3b8bc8:	e59f9380 	ldr	r9, [pc, #896]	; 3b8f50 <_ZN9GS3DStuff18UpdateWaterShadersEv+0xa8c>
  3b8bcc:	e59fb380 	ldr	fp, [pc, #896]	; 3b8f54 <_ZN9GS3DStuff18UpdateWaterShadersEv+0xa90>
  3b8bd0:	e08fa00a 	add	sl, pc, sl
  3b8bd4:	e08f9009 	add	r9, pc, r9
  3b8bd8:	e1a0000a 	mov	r0, sl
  3b8bdc:	e08fb00b 	add	fp, pc, fp
  3b8be0:	e1a02009 	mov	r2, r9
  3b8be4:	e1a0300b 	mov	r3, fp
  3b8be8:	ebfee1e4 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3b8bec:	e59d6054 	ldr	r6, [sp, #84]
  3b8bf0:	e3560000 	cmp	r6, #0	; 0x0
  3b8bf4:	e1a07006 	mov	r7, r6
  3b8bf8:	1afffee7 	bne	3b879c <_ZN9GS3DStuff18UpdateWaterShadersEv+0x2d8>
  3b8bfc:	e1a0000a 	mov	r0, sl
  3b8c00:	e1a02009 	mov	r2, r9
  3b8c04:	e1a0300b 	mov	r3, fp
  3b8c08:	e3a010a6 	mov	r1, #166	; 0xa6
  3b8c0c:	ebfee1db 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3b8c10:	e59d6054 	ldr	r6, [sp, #84]
  3b8c14:	e5960004 	ldr	r0, [r6, #4]
  3b8c18:	e3500000 	cmp	r0, #0	; 0x0
  3b8c1c:	1afffee1 	bne	3b87a8 <_ZN9GS3DStuff18UpdateWaterShadersEv+0x2e4>
  3b8c20:	e59f0330 	ldr	r0, [pc, #816]	; 3b8f58 <_ZN9GS3DStuff18UpdateWaterShadersEv+0xa94>
  3b8c24:	e3a010a6 	mov	r1, #166	; 0xa6
  3b8c28:	e59f232c 	ldr	r2, [pc, #812]	; 3b8f5c <_ZN9GS3DStuff18UpdateWaterShadersEv+0xa98>
  3b8c2c:	e59f332c 	ldr	r3, [pc, #812]	; 3b8f60 <_ZN9GS3DStuff18UpdateWaterShadersEv+0xa9c>
  3b8c30:	e08f0000 	add	r0, pc, r0
  3b8c34:	e08f2002 	add	r2, pc, r2
  3b8c38:	e08f3003 	add	r3, pc, r3
  3b8c3c:	ebfee1cf 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3b8c40:	e5960004 	ldr	r0, [r6, #4]
  3b8c44:	eafffed7 	b	3b87a8 <_ZN9GS3DStuff18UpdateWaterShadersEv+0x2e4>
  3b8c48:	e59f3314 	ldr	r3, [pc, #788]	; 3b8f64 <_ZN9GS3DStuff18UpdateWaterShadersEv+0xaa0>
  3b8c4c:	e1a00007 	mov	r0, r7
  3b8c50:	e3a02000 	mov	r2, #0	; 0x0
  3b8c54:	e7943003 	ldr	r3, [r4, r3]
  3b8c58:	eb0f271c 	bl	7828d0 <_ZN6glitch5video6detail19IMaterialParametersINS0_9CMaterialENS_24ISharedMemoryBlockHeaderIS3_EEE12setParameterIfEEN5boost9enable_ifINS1_36SIsValidSetMaterialParamaterOverloadIT_EEbE4typeEtjRKSB_>
  3b8c5c:	e59d6054 	ldr	r6, [sp, #84]
  3b8c60:	e3560000 	cmp	r6, #0	; 0x0
  3b8c64:	11a07006 	movne	r7, r6
  3b8c68:	1afffeb5 	bne	3b8744 <_ZN9GS3DStuff18UpdateWaterShadersEv+0x280>
  3b8c6c:	e59fa2f4 	ldr	sl, [pc, #756]	; 3b8f68 <_ZN9GS3DStuff18UpdateWaterShadersEv+0xaa4>
  3b8c70:	e3a010a6 	mov	r1, #166	; 0xa6
  3b8c74:	e59f92f0 	ldr	r9, [pc, #752]	; 3b8f6c <_ZN9GS3DStuff18UpdateWaterShadersEv+0xaa8>
  3b8c78:	e59fb2f0 	ldr	fp, [pc, #752]	; 3b8f70 <_ZN9GS3DStuff18UpdateWaterShadersEv+0xaac>
  3b8c7c:	e08fa00a 	add	sl, pc, sl
  3b8c80:	e08f9009 	add	r9, pc, r9
  3b8c84:	e1a0000a 	mov	r0, sl
  3b8c88:	e08fb00b 	add	fp, pc, fp
  3b8c8c:	e1a02009 	mov	r2, r9
  3b8c90:	e1a0300b 	mov	r3, fp
  3b8c94:	ebfee1b9 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3b8c98:	e59d6054 	ldr	r6, [sp, #84]
  3b8c9c:	e3560000 	cmp	r6, #0	; 0x0
  3b8ca0:	e1a07006 	mov	r7, r6
  3b8ca4:	1afffea6 	bne	3b8744 <_ZN9GS3DStuff18UpdateWaterShadersEv+0x280>
  3b8ca8:	e1a0000a 	mov	r0, sl
  3b8cac:	e1a02009 	mov	r2, r9
  3b8cb0:	e1a0300b 	mov	r3, fp
  3b8cb4:	e3a010a6 	mov	r1, #166	; 0xa6
  3b8cb8:	ebfee1b0 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3b8cbc:	e59d6054 	ldr	r6, [sp, #84]
  3b8cc0:	e5960004 	ldr	r0, [r6, #4]
  3b8cc4:	e3500000 	cmp	r0, #0	; 0x0
  3b8cc8:	1afffea0 	bne	3b8750 <_ZN9GS3DStuff18UpdateWaterShadersEv+0x28c>
  3b8ccc:	e59f02a0 	ldr	r0, [pc, #672]	; 3b8f74 <_ZN9GS3DStuff18UpdateWaterShadersEv+0xab0>
  3b8cd0:	e3a010a6 	mov	r1, #166	; 0xa6
  3b8cd4:	e59f229c 	ldr	r2, [pc, #668]	; 3b8f78 <_ZN9GS3DStuff18UpdateWaterShadersEv+0xab4>
  3b8cd8:	e59f329c 	ldr	r3, [pc, #668]	; 3b8f7c <_ZN9GS3DStuff18UpdateWaterShadersEv+0xab8>
  3b8cdc:	e08f0000 	add	r0, pc, r0
  3b8ce0:	e08f2002 	add	r2, pc, r2
  3b8ce4:	e08f3003 	add	r3, pc, r3
  3b8ce8:	ebfee1a4 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3b8cec:	e5960004 	ldr	r0, [r6, #4]
  3b8cf0:	eafffe96 	b	3b8750 <_ZN9GS3DStuff18UpdateWaterShadersEv+0x28c>
  3b8cf4:	e1a00006 	mov	r0, r6
  3b8cf8:	eb0e503c 	bl	74cdf0 <_ZNK6glitch5video9CMaterial23removeFromRootSceneNodeEv>
  3b8cfc:	eafffeca 	b	3b882c <_ZN9GS3DStuff18UpdateWaterShadersEv+0x368>
  3b8d00:	e59f0278 	ldr	r0, [pc, #632]	; 3b8f80 <_ZN9GS3DStuff18UpdateWaterShadersEv+0xabc>
  3b8d04:	e3a010a6 	mov	r1, #166	; 0xa6
  3b8d08:	e59f2274 	ldr	r2, [pc, #628]	; 3b8f84 <_ZN9GS3DStuff18UpdateWaterShadersEv+0xac0>
  3b8d0c:	e59f3274 	ldr	r3, [pc, #628]	; 3b8f88 <_ZN9GS3DStuff18UpdateWaterShadersEv+0xac4>
  3b8d10:	e08f0000 	add	r0, pc, r0
  3b8d14:	e08f2002 	add	r2, pc, r2
  3b8d18:	e08f3003 	add	r3, pc, r3
  3b8d1c:	ebfee197 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3b8d20:	e5960004 	ldr	r0, [r6, #4]
  3b8d24:	eafffeb0 	b	3b87ec <_ZN9GS3DStuff18UpdateWaterShadersEv+0x328>
  3b8d28:	e59f025c 	ldr	r0, [pc, #604]	; 3b8f8c <_ZN9GS3DStuff18UpdateWaterShadersEv+0xac8>
  3b8d2c:	e3a010a6 	mov	r1, #166	; 0xa6
  3b8d30:	e59f2258 	ldr	r2, [pc, #600]	; 3b8f90 <_ZN9GS3DStuff18UpdateWaterShadersEv+0xacc>
  3b8d34:	e59f3258 	ldr	r3, [pc, #600]	; 3b8f94 <_ZN9GS3DStuff18UpdateWaterShadersEv+0xad0>
  3b8d38:	e08f0000 	add	r0, pc, r0
  3b8d3c:	e08f2002 	add	r2, pc, r2
  3b8d40:	e08f3003 	add	r3, pc, r3
  3b8d44:	ebfee18d 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3b8d48:	e5960004 	ldr	r0, [r6, #4]
  3b8d4c:	eafffedc 	b	3b88c4 <_ZN9GS3DStuff18UpdateWaterShadersEv+0x400>
  3b8d50:	e59fa240 	ldr	sl, [pc, #576]	; 3b8f98 <_ZN9GS3DStuff18UpdateWaterShadersEv+0xad4>
  3b8d54:	e3a010a6 	mov	r1, #166	; 0xa6
  3b8d58:	e59f923c 	ldr	r9, [pc, #572]	; 3b8f9c <_ZN9GS3DStuff18UpdateWaterShadersEv+0xad8>
  3b8d5c:	e59fb23c 	ldr	fp, [pc, #572]	; 3b8fa0 <_ZN9GS3DStuff18UpdateWaterShadersEv+0xadc>
  3b8d60:	e08fa00a 	add	sl, pc, sl
  3b8d64:	e08f9009 	add	r9, pc, r9
  3b8d68:	e1a0000a 	mov	r0, sl
  3b8d6c:	e08fb00b 	add	fp, pc, fp
  3b8d70:	e1a02009 	mov	r2, r9
  3b8d74:	e1a0300b 	mov	r3, fp
  3b8d78:	ebfee180 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3b8d7c:	e59d6054 	ldr	r6, [sp, #84]
  3b8d80:	e3560000 	cmp	r6, #0	; 0x0
  3b8d84:	e1a07006 	mov	r7, r6
  3b8d88:	1afffeca 	bne	3b88b8 <_ZN9GS3DStuff18UpdateWaterShadersEv+0x3f4>
  3b8d8c:	e1a0000a 	mov	r0, sl
  3b8d90:	e1a02009 	mov	r2, r9
  3b8d94:	e1a0300b 	mov	r3, fp
  3b8d98:	e3a010a6 	mov	r1, #166	; 0xa6
  3b8d9c:	ebfee177 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3b8da0:	e59d6054 	ldr	r6, [sp, #84]
  3b8da4:	eafffec3 	b	3b88b8 <_ZN9GS3DStuff18UpdateWaterShadersEv+0x3f4>
  3b8da8:	e59dc044 	ldr	ip, [sp, #68]
  3b8dac:	e3a010a6 	mov	r1, #166	; 0xa6
  3b8db0:	e59f31ec 	ldr	r3, [pc, #492]	; 3b8fa4 <_ZN9GS3DStuff18UpdateWaterShadersEv+0xae0>
  3b8db4:	e59d0040 	ldr	r0, [sp, #64]
  3b8db8:	e08f200c 	add	r2, pc, ip
  3b8dbc:	e08f3003 	add	r3, pc, r3
  3b8dc0:	ebfee16e 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3b8dc4:	e59d3054 	ldr	r3, [sp, #84]
  3b8dc8:	eafffeb2 	b	3b8898 <_ZN9GS3DStuff18UpdateWaterShadersEv+0x3d4>
  3b8dcc:	e59d303c 	ldr	r3, [sp, #60]
  3b8dd0:	e3a010a6 	mov	r1, #166	; 0xa6
  3b8dd4:	e59d0034 	ldr	r0, [sp, #52]
  3b8dd8:	e59d2038 	ldr	r2, [sp, #56]
  3b8ddc:	ebfee167 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3b8de0:	e7963108 	ldr	r3, [r6, r8, lsl #2]
  3b8de4:	eafffea2 	b	3b8874 <_ZN9GS3DStuff18UpdateWaterShadersEv+0x3b0>
  3b8de8:	e59fa1b8 	ldr	sl, [pc, #440]	; 3b8fa8 <_ZN9GS3DStuff18UpdateWaterShadersEv+0xae4>
  3b8dec:	e3a010a6 	mov	r1, #166	; 0xa6
  3b8df0:	e59f91b4 	ldr	r9, [pc, #436]	; 3b8fac <_ZN9GS3DStuff18UpdateWaterShadersEv+0xae8>
  3b8df4:	e59fb1b4 	ldr	fp, [pc, #436]	; 3b8fb0 <_ZN9GS3DStuff18UpdateWaterShadersEv+0xaec>
  3b8df8:	e08fa00a 	add	sl, pc, sl
  3b8dfc:	e08f9009 	add	r9, pc, r9
  3b8e00:	e1a0000a 	mov	r0, sl
  3b8e04:	e08fb00b 	add	fp, pc, fp
  3b8e08:	e1a02009 	mov	r2, r9
  3b8e0c:	e1a0300b 	mov	r3, fp
  3b8e10:	ebfee15a 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3b8e14:	e59d6054 	ldr	r6, [sp, #84]
  3b8e18:	e3560000 	cmp	r6, #0	; 0x0
  3b8e1c:	e1a07006 	mov	r7, r6
  3b8e20:	1afffe6e 	bne	3b87e0 <_ZN9GS3DStuff18UpdateWaterShadersEv+0x31c>
  3b8e24:	e1a0000a 	mov	r0, sl
  3b8e28:	e1a02009 	mov	r2, r9
  3b8e2c:	e1a0300b 	mov	r3, fp
  3b8e30:	e3a010a6 	mov	r1, #166	; 0xa6
  3b8e34:	ebfee151 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3b8e38:	e59d6054 	ldr	r6, [sp, #84]
  3b8e3c:	eafffe67 	b	3b87e0 <_ZN9GS3DStuff18UpdateWaterShadersEv+0x31c>
  3b8e40:	e59d0030 	ldr	r0, [sp, #48]
  3b8e44:	eb00f5f7 	bl	3f6628 <_ZNSt6vectorIN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEENS2_4core10SAllocatorIS5_LNS2_6memory13E_MEMORY_HINTE0EEEED1Ev>
  3b8e48:	e28dd05c 	add	sp, sp, #92	; 0x5c
  3b8e4c:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  3b8e50:	e59f015c 	ldr	r0, [pc, #348]	; 3b8fb4 <_ZN9GS3DStuff18UpdateWaterShadersEv+0xaf0>
  3b8e54:	e3a010a6 	mov	r1, #166	; 0xa6
  3b8e58:	e59f2158 	ldr	r2, [pc, #344]	; 3b8fb8 <_ZN9GS3DStuff18UpdateWaterShadersEv+0xaf4>
  3b8e5c:	e59f3158 	ldr	r3, [pc, #344]	; 3b8fbc <_ZN9GS3DStuff18UpdateWaterShadersEv+0xaf8>
  3b8e60:	e08f0000 	add	r0, pc, r0
  3b8e64:	e08f2002 	add	r2, pc, r2
  3b8e68:	e08f3003 	add	r3, pc, r3
  3b8e6c:	ebfee143 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3b8e70:	e5950000 	ldr	r0, [r5]
  3b8e74:	eafffd9f 	b	3b84f8 <_ZN9GS3DStuff18UpdateWaterShadersEv+0x34>
  3b8e78:	00accfd0 	.word	0x00accfd0
  3b8e7c:	0000479c 	.word	0x0000479c
  3b8e80:	00971860 	.word	0x00971860
  3b8e84:	009768bc 	.word	0x009768bc
  3b8e88:	00974c44 	.word	0x00974c44
  3b8e8c:	0097187c 	.word	0x0097187c
  3b8e90:	00974964 	.word	0x00974964
  3b8e94:	00974bb4 	.word	0x00974bb4
  3b8e98:	000019f8 	.word	0x000019f8
  3b8e9c:	00971820 	.word	0x00971820
  3b8ea0:	00974bf8 	.word	0x00974bf8
  3b8ea4:	00974b1c 	.word	0x00974b1c
  3b8ea8:	00974b68 	.word	0x00974b68
  3b8eac:	00003740 	.word	0x00003740
  3b8eb0:	00974ad8 	.word	0x00974ad8
  3b8eb4:	000038d0 	.word	0x000038d0
  3b8eb8:	00974aa8 	.word	0x00974aa8
  3b8ebc:	00976770 	.word	0x00976770
  3b8ec0:	00004ab0 	.word	0x00004ab0
  3b8ec4:	00003bb4 	.word	0x00003bb4
  3b8ec8:	00002a24 	.word	0x00002a24
  3b8ecc:	00002690 	.word	0x00002690
  3b8ed0:	00003aa8 	.word	0x00003aa8
  3b8ed4:	000024a4 	.word	0x000024a4
  3b8ed8:	00000d90 	.word	0x00000d90
  3b8edc:	00971474 	.word	0x00971474
  3b8ee0:	00976c04 	.word	0x00976c04
  3b8ee4:	009714a4 	.word	0x009714a4
  3b8ee8:	00971414 	.word	0x00971414
  3b8eec:	00976bf8 	.word	0x00976bf8
  3b8ef0:	00971448 	.word	0x00971448
  3b8ef4:	00001b08 	.word	0x00001b08
  3b8ef8:	009713c8 	.word	0x009713c8
  3b8efc:	00976b58 	.word	0x00976b58
  3b8f00:	009713f8 	.word	0x009713f8
  3b8f04:	00971368 	.word	0x00971368
  3b8f08:	00976b4c 	.word	0x00976b4c
  3b8f0c:	0097139c 	.word	0x0097139c
  3b8f10:	00004614 	.word	0x00004614
  3b8f14:	0097131c 	.word	0x0097131c
  3b8f18:	00976aac 	.word	0x00976aac
  3b8f1c:	0097134c 	.word	0x0097134c
  3b8f20:	009712bc 	.word	0x009712bc
  3b8f24:	00976aa0 	.word	0x00976aa0
  3b8f28:	009712f0 	.word	0x009712f0
  3b8f2c:	000034c0 	.word	0x000034c0
  3b8f30:	00971270 	.word	0x00971270
  3b8f34:	00976a00 	.word	0x00976a00
  3b8f38:	009712a0 	.word	0x009712a0
  3b8f3c:	00971210 	.word	0x00971210
  3b8f40:	009769f4 	.word	0x009769f4
  3b8f44:	00971244 	.word	0x00971244
  3b8f48:	00002e24 	.word	0x00002e24
  3b8f4c:	009711c4 	.word	0x009711c4
  3b8f50:	00976954 	.word	0x00976954
  3b8f54:	009711f4 	.word	0x009711f4
  3b8f58:	00971164 	.word	0x00971164
  3b8f5c:	00976948 	.word	0x00976948
  3b8f60:	00971198 	.word	0x00971198
  3b8f64:	00002c84 	.word	0x00002c84
  3b8f68:	00971118 	.word	0x00971118
  3b8f6c:	009768a8 	.word	0x009768a8
  3b8f70:	00971148 	.word	0x00971148
  3b8f74:	009710b8 	.word	0x009710b8
  3b8f78:	0097689c 	.word	0x0097689c
  3b8f7c:	009710ec 	.word	0x009710ec
  3b8f80:	00971084 	.word	0x00971084
  3b8f84:	00976868 	.word	0x00976868
  3b8f88:	009710b8 	.word	0x009710b8
  3b8f8c:	0097105c 	.word	0x0097105c
  3b8f90:	00976840 	.word	0x00976840
  3b8f94:	00971090 	.word	0x00971090
  3b8f98:	00971034 	.word	0x00971034
  3b8f9c:	009767c4 	.word	0x009767c4
  3b8fa0:	00971064 	.word	0x00971064
  3b8fa4:	00971014 	.word	0x00971014
  3b8fa8:	00970f9c 	.word	0x00970f9c
  3b8fac:	0097672c 	.word	0x0097672c
  3b8fb0:	00970fcc 	.word	0x00970fcc
  3b8fb4:	00970f34 	.word	0x00970f34
  3b8fb8:	00975f9c 	.word	0x00975f9c
  3b8fbc:	00970f68 	.word	0x00970f68
