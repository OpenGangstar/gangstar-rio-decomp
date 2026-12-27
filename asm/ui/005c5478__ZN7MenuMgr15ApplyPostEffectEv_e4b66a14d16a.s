/* _ZN7MenuMgr15ApplyPostEffectEv
 * MenuMgr::ApplyPostEffect()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24637
 * Address: 0x005c5478  Size: 0x3c0
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:MenuMgr
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 24637
 * Status: analysis listing
 */

005c5478 <_ZN7MenuMgr15ApplyPostEffectEv>:
  5c5478:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  5c547c:	e1a05000 	mov	r5, r0
  5c5480:	e5900084 	ldr	r0, [r0, #132]
  5c5484:	e24dd014 	sub	sp, sp, #20	; 0x14
  5c5488:	e59f634c 	ldr	r6, [pc, #844]	; 5c57dc <_ZN7MenuMgr15ApplyPostEffectEv+0x364>
  5c548c:	e3500000 	cmp	r0, #0	; 0x0
  5c5490:	e08f6006 	add	r6, pc, r6
  5c5494:	0a000080 	beq	5c569c <_ZN7MenuMgr15ApplyPostEffectEv+0x224>
  5c5498:	e59f3340 	ldr	r3, [pc, #832]	; 5c57e0 <_ZN7MenuMgr15ApplyPostEffectEv+0x368>
  5c549c:	e3a02000 	mov	r2, #0	; 0x0
  5c54a0:	e1d519b4 	ldrh	r1, [r5, #148]
  5c54a4:	e796c003 	ldr	ip, [r6, r3]
  5c54a8:	e59f3334 	ldr	r3, [pc, #820]	; 5c57e4 <_ZN7MenuMgr15ApplyPostEffectEv+0x36c>
  5c54ac:	e5dcc000 	ldrb	ip, [ip]
  5c54b0:	e7963003 	ldr	r3, [r6, r3]
  5c54b4:	e083310c 	add	r3, r3, ip, lsl #2
  5c54b8:	eb06f5e9 	bl	782c64 <_ZN6glitch5video6detail19IMaterialParametersINS0_9CMaterialENS_24ISharedMemoryBlockHeaderIS3_EEE12setParameterIN5boost13intrusive_ptrINS0_8ITextureEEEEENS8_9enable_ifINS1_36SIsValidSetMaterialParamaterOverloadIT_EEbE4typeEtjRKSE_>
  5c54bc:	ebf73041 	bl	3915c8 <_Z14GetVideoDriverv>
  5c54c0:	e2851080 	add	r1, r5, #128	; 0x80
  5c54c4:	e1a04000 	mov	r4, r0
  5c54c8:	e5903000 	ldr	r3, [r0]
  5c54cc:	e1a0e00f 	mov	lr, pc
  5c54d0:	e593f070 	ldr	pc, [r3, #112]
  5c54d4:	e1a00004 	mov	r0, r4
  5c54d8:	e5943000 	ldr	r3, [r4]
  5c54dc:	e3e01000 	mvn	r1, #0	; 0x0
  5c54e0:	e1a0e00f 	mov	lr, pc
  5c54e4:	e593f08c 	ldr	pc, [r3, #140]
  5c54e8:	e5957084 	ldr	r7, [r5, #132]
  5c54ec:	e3570000 	cmp	r7, #0	; 0x0
  5c54f0:	11a08007 	movne	r8, r7
  5c54f4:	0a000072 	beq	5c56c4 <_ZN7MenuMgr15ApplyPostEffectEv+0x24c>
  5c54f8:	e5980004 	ldr	r0, [r8, #4]
  5c54fc:	e3500000 	cmp	r0, #0	; 0x0
  5c5500:	0a000088 	beq	5c5728 <_ZN7MenuMgr15ApplyPostEffectEv+0x2b0>
  5c5504:	e59f12dc 	ldr	r1, [pc, #732]	; 5c57e8 <_ZN7MenuMgr15ApplyPostEffectEv+0x370>
  5c5508:	e2858084 	add	r8, r5, #132	; 0x84
  5c550c:	e08f1001 	add	r1, pc, r1
  5c5510:	eb0622ed 	bl	74e0cc <_ZNK6glitch5video17CMaterialRenderer14getTechniqueIDEPKc>
  5c5514:	e5c70008 	strb	r0, [r7, #8]
  5c5518:	e5950084 	ldr	r0, [r5, #132]
  5c551c:	e3500000 	cmp	r0, #0	; 0x0
  5c5520:	03a020ff 	moveq	r2, #255	; 0xff
  5c5524:	0a000001 	beq	5c5530 <_ZN7MenuMgr15ApplyPostEffectEv+0xb8>
  5c5528:	eb061941 	bl	74ba34 <_ZNK6glitch5video9CMaterial12getTechniqueEv>
  5c552c:	e1a02000 	mov	r2, r0
  5c5530:	e1a01008 	mov	r1, r8
  5c5534:	e3a03000 	mov	r3, #0	; 0x0
  5c5538:	e1a00004 	mov	r0, r4
  5c553c:	e59f82a8 	ldr	r8, [pc, #680]	; 5c57ec <_ZN7MenuMgr15ApplyPostEffectEv+0x374>
  5c5540:	eb06caaa 	bl	777ff0 <_ZN6glitch5video12IVideoDriver11setMaterialERKN5boost13intrusive_ptrINS0_9CMaterialEEEhPKNS3_INS0_19CVertexAttributeMapEEE>
  5c5544:	e5943000 	ldr	r3, [r4]
  5c5548:	e1a00004 	mov	r0, r4
  5c554c:	e1a0e00f 	mov	lr, pc
  5c5550:	e593f014 	ldr	pc, [r3, #20]
  5c5554:	e1a00004 	mov	r0, r4
  5c5558:	e3a01002 	mov	r1, #2	; 0x2
  5c555c:	e3a02000 	mov	r2, #0	; 0x0
  5c5560:	e5943000 	ldr	r3, [r4]
  5c5564:	e5947078 	ldr	r7, [r4, #120]
  5c5568:	e1a0e00f 	mov	lr, pc
  5c556c:	e593f084 	ldr	pc, [r3, #132]
  5c5570:	e594c000 	ldr	ip, [r4]
  5c5574:	e3a03000 	mov	r3, #0	; 0x0
  5c5578:	e7961008 	ldr	r1, [r6, r8]
  5c557c:	e7e070d7 	ubfx	r7, r7, #1, #1
  5c5580:	e58d3000 	str	r3, [sp]
  5c5584:	e1a00004 	mov	r0, r4
  5c5588:	e59f3260 	ldr	r3, [pc, #608]	; 5c57f0 <_ZN7MenuMgr15ApplyPostEffectEv+0x378>
  5c558c:	e1a02001 	mov	r2, r1
  5c5590:	e08f3003 	add	r3, pc, r3
  5c5594:	e1a0e00f 	mov	lr, pc
  5c5598:	e59cf034 	ldr	pc, [ip, #52]
  5c559c:	e1a02007 	mov	r2, r7
  5c55a0:	e1a00004 	mov	r0, r4
  5c55a4:	e3a01002 	mov	r1, #2	; 0x2
  5c55a8:	e5943000 	ldr	r3, [r4]
  5c55ac:	e1a0e00f 	mov	lr, pc
  5c55b0:	e593f084 	ldr	pc, [r3, #132]
  5c55b4:	e5943000 	ldr	r3, [r4]
  5c55b8:	e1a00004 	mov	r0, r4
  5c55bc:	e1a0e00f 	mov	lr, pc
  5c55c0:	e593f018 	ldr	pc, [r3, #24]
  5c55c4:	e5957084 	ldr	r7, [r5, #132]
  5c55c8:	e3570000 	cmp	r7, #0	; 0x0
  5c55cc:	11a0a007 	movne	sl, r7
  5c55d0:	0a00005e 	beq	5c5750 <_ZN7MenuMgr15ApplyPostEffectEv+0x2d8>
  5c55d4:	e59a0004 	ldr	r0, [sl, #4]
  5c55d8:	e3500000 	cmp	r0, #0	; 0x0
  5c55dc:	0a000074 	beq	5c57b4 <_ZN7MenuMgr15ApplyPostEffectEv+0x33c>
  5c55e0:	e59f120c 	ldr	r1, [pc, #524]	; 5c57f4 <_ZN7MenuMgr15ApplyPostEffectEv+0x37c>
  5c55e4:	e08f1001 	add	r1, pc, r1
  5c55e8:	eb0622b7 	bl	74e0cc <_ZNK6glitch5video17CMaterialRenderer14getTechniqueIDEPKc>
  5c55ec:	e5c70008 	strb	r0, [r7, #8]
  5c55f0:	e1a00004 	mov	r0, r4
  5c55f4:	e5943000 	ldr	r3, [r4]
  5c55f8:	e1a0e00f 	mov	lr, pc
  5c55fc:	e593f014 	ldr	pc, [r3, #20]
  5c5600:	e1a00004 	mov	r0, r4
  5c5604:	e3a01002 	mov	r1, #2	; 0x2
  5c5608:	e3a02000 	mov	r2, #0	; 0x0
  5c560c:	e5943000 	ldr	r3, [r4]
  5c5610:	e5945078 	ldr	r5, [r4, #120]
  5c5614:	e1a0e00f 	mov	lr, pc
  5c5618:	e593f084 	ldr	pc, [r3, #132]
  5c561c:	e594c000 	ldr	ip, [r4]
  5c5620:	e3a03000 	mov	r3, #0	; 0x0
  5c5624:	e7961008 	ldr	r1, [r6, r8]
  5c5628:	e1a00004 	mov	r0, r4
  5c562c:	e58d3000 	str	r3, [sp]
  5c5630:	e7e050d5 	ubfx	r5, r5, #1, #1
  5c5634:	e59f31bc 	ldr	r3, [pc, #444]	; 5c57f8 <_ZN7MenuMgr15ApplyPostEffectEv+0x380>
  5c5638:	e1a02001 	mov	r2, r1
  5c563c:	e08f3003 	add	r3, pc, r3
  5c5640:	e1a0e00f 	mov	lr, pc
  5c5644:	e59cf034 	ldr	pc, [ip, #52]
  5c5648:	e1a02005 	mov	r2, r5
  5c564c:	e3a01002 	mov	r1, #2	; 0x2
  5c5650:	e1a00004 	mov	r0, r4
  5c5654:	e5943000 	ldr	r3, [r4]
  5c5658:	e1a0e00f 	mov	lr, pc
  5c565c:	e593f084 	ldr	pc, [r3, #132]
  5c5660:	e5943000 	ldr	r3, [r4]
  5c5664:	e1a00004 	mov	r0, r4
  5c5668:	e1a0e00f 	mov	lr, pc
  5c566c:	e593f018 	ldr	pc, [r3, #24]
  5c5670:	e28d000c 	add	r0, sp, #12	; 0xc
  5c5674:	e1a01004 	mov	r1, r4
  5c5678:	e5943000 	ldr	r3, [r4]
  5c567c:	e1a0e00f 	mov	lr, pc
  5c5680:	e593f074 	ldr	pc, [r3, #116]
  5c5684:	e59d000c 	ldr	r0, [sp, #12]
  5c5688:	e3500000 	cmp	r0, #0	; 0x0
  5c568c:	0a000000 	beq	5c5694 <_ZN7MenuMgr15ApplyPostEffectEv+0x21c>
  5c5690:	ebf70fd1 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  5c5694:	e28dd014 	add	sp, sp, #20	; 0x14
  5c5698:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  5c569c:	e59f0158 	ldr	r0, [pc, #344]	; 5c57fc <_ZN7MenuMgr15ApplyPostEffectEv+0x384>
  5c56a0:	e3a010a6 	mov	r1, #166	; 0xa6
  5c56a4:	e59f2154 	ldr	r2, [pc, #340]	; 5c5800 <_ZN7MenuMgr15ApplyPostEffectEv+0x388>
  5c56a8:	e59f3154 	ldr	r3, [pc, #340]	; 5c5804 <_ZN7MenuMgr15ApplyPostEffectEv+0x38c>
  5c56ac:	e08f0000 	add	r0, pc, r0
  5c56b0:	e08f2002 	add	r2, pc, r2
  5c56b4:	e08f3003 	add	r3, pc, r3
  5c56b8:	ebf6af30 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  5c56bc:	e5950084 	ldr	r0, [r5, #132]
  5c56c0:	eaffff74 	b	5c5498 <_ZN7MenuMgr15ApplyPostEffectEv+0x20>
  5c56c4:	e59f713c 	ldr	r7, [pc, #316]	; 5c5808 <_ZN7MenuMgr15ApplyPostEffectEv+0x390>
  5c56c8:	e3a010a6 	mov	r1, #166	; 0xa6
  5c56cc:	e59fa138 	ldr	sl, [pc, #312]	; 5c580c <_ZN7MenuMgr15ApplyPostEffectEv+0x394>
  5c56d0:	e59f9138 	ldr	r9, [pc, #312]	; 5c5810 <_ZN7MenuMgr15ApplyPostEffectEv+0x398>
  5c56d4:	e08f7007 	add	r7, pc, r7
  5c56d8:	e08fa00a 	add	sl, pc, sl
  5c56dc:	e1a00007 	mov	r0, r7
  5c56e0:	e08f9009 	add	r9, pc, r9
  5c56e4:	e1a0200a 	mov	r2, sl
  5c56e8:	e1a03009 	mov	r3, r9
  5c56ec:	ebf6af23 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  5c56f0:	e5958084 	ldr	r8, [r5, #132]
  5c56f4:	e3580000 	cmp	r8, #0	; 0x0
  5c56f8:	11a07008 	movne	r7, r8
  5c56fc:	1affff7d 	bne	5c54f8 <_ZN7MenuMgr15ApplyPostEffectEv+0x80>
  5c5700:	e1a00007 	mov	r0, r7
  5c5704:	e1a0200a 	mov	r2, sl
  5c5708:	e1a03009 	mov	r3, r9
  5c570c:	e3a010a6 	mov	r1, #166	; 0xa6
  5c5710:	ebf6af1a 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  5c5714:	e1a07008 	mov	r7, r8
  5c5718:	e5958084 	ldr	r8, [r5, #132]
  5c571c:	e5980004 	ldr	r0, [r8, #4]
  5c5720:	e3500000 	cmp	r0, #0	; 0x0
  5c5724:	1affff76 	bne	5c5504 <_ZN7MenuMgr15ApplyPostEffectEv+0x8c>
  5c5728:	e59f00e4 	ldr	r0, [pc, #228]	; 5c5814 <_ZN7MenuMgr15ApplyPostEffectEv+0x39c>
  5c572c:	e3a010a6 	mov	r1, #166	; 0xa6
  5c5730:	e59f20e0 	ldr	r2, [pc, #224]	; 5c5818 <_ZN7MenuMgr15ApplyPostEffectEv+0x3a0>
  5c5734:	e59f30e0 	ldr	r3, [pc, #224]	; 5c581c <_ZN7MenuMgr15ApplyPostEffectEv+0x3a4>
  5c5738:	e08f0000 	add	r0, pc, r0
  5c573c:	e08f2002 	add	r2, pc, r2
  5c5740:	e08f3003 	add	r3, pc, r3
  5c5744:	ebf6af0d 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  5c5748:	e5980004 	ldr	r0, [r8, #4]
  5c574c:	eaffff6c 	b	5c5504 <_ZN7MenuMgr15ApplyPostEffectEv+0x8c>
  5c5750:	e59f70c8 	ldr	r7, [pc, #200]	; 5c5820 <_ZN7MenuMgr15ApplyPostEffectEv+0x3a8>
  5c5754:	e3a010a6 	mov	r1, #166	; 0xa6
  5c5758:	e59f90c4 	ldr	r9, [pc, #196]	; 5c5824 <_ZN7MenuMgr15ApplyPostEffectEv+0x3ac>
  5c575c:	e59fb0c4 	ldr	fp, [pc, #196]	; 5c5828 <_ZN7MenuMgr15ApplyPostEffectEv+0x3b0>
  5c5760:	e08f7007 	add	r7, pc, r7
  5c5764:	e08f9009 	add	r9, pc, r9
  5c5768:	e1a00007 	mov	r0, r7
  5c576c:	e08fb00b 	add	fp, pc, fp
  5c5770:	e1a02009 	mov	r2, r9
  5c5774:	e1a0300b 	mov	r3, fp
  5c5778:	ebf6af00 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  5c577c:	e595a084 	ldr	sl, [r5, #132]
  5c5780:	e35a0000 	cmp	sl, #0	; 0x0
  5c5784:	11a0700a 	movne	r7, sl
  5c5788:	1affff91 	bne	5c55d4 <_ZN7MenuMgr15ApplyPostEffectEv+0x15c>
  5c578c:	e1a00007 	mov	r0, r7
  5c5790:	e1a02009 	mov	r2, r9
  5c5794:	e1a0300b 	mov	r3, fp
  5c5798:	e3a010a6 	mov	r1, #166	; 0xa6
  5c579c:	ebf6aef7 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  5c57a0:	e1a0700a 	mov	r7, sl
  5c57a4:	e595a084 	ldr	sl, [r5, #132]
  5c57a8:	e59a0004 	ldr	r0, [sl, #4]
  5c57ac:	e3500000 	cmp	r0, #0	; 0x0
  5c57b0:	1affff8a 	bne	5c55e0 <_ZN7MenuMgr15ApplyPostEffectEv+0x168>
  5c57b4:	e59f0070 	ldr	r0, [pc, #112]	; 5c582c <_ZN7MenuMgr15ApplyPostEffectEv+0x3b4>
  5c57b8:	e3a010a6 	mov	r1, #166	; 0xa6
  5c57bc:	e59f206c 	ldr	r2, [pc, #108]	; 5c5830 <_ZN7MenuMgr15ApplyPostEffectEv+0x3b8>
  5c57c0:	e59f306c 	ldr	r3, [pc, #108]	; 5c5834 <_ZN7MenuMgr15ApplyPostEffectEv+0x3bc>
  5c57c4:	e08f0000 	add	r0, pc, r0
  5c57c8:	e08f2002 	add	r2, pc, r2
  5c57cc:	e08f3003 	add	r3, pc, r3
  5c57d0:	ebf6aeea 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  5c57d4:	e59a0004 	ldr	r0, [sl, #4]
  5c57d8:	eaffff80 	b	5c55e0 <_ZN7MenuMgr15ApplyPostEffectEv+0x168>
  5c57dc:	008c0014 	.word	0x008c0014
  5c57e0:	000021e4 	.word	0x000021e4
  5c57e4:	00000848 	.word	0x00000848
  5c57e8:	0077eb9c 	.word	0x0077eb9c
  5c57ec:	000043fc 	.word	0x000043fc
  5c57f0:	00a6b19c 	.word	0x00a6b19c
  5c57f4:	007893b8 	.word	0x007893b8
  5c57f8:	00a6b0f0 	.word	0x00a6b0f0
  5c57fc:	007646e8 	.word	0x007646e8
  5c5800:	0078c78c 	.word	0x0078c78c
  5c5804:	0076471c 	.word	0x0076471c
  5c5808:	007646c0 	.word	0x007646c0
  5c580c:	0078c764 	.word	0x0078c764
  5c5810:	007646f0 	.word	0x007646f0
  5c5814:	0076465c 	.word	0x0076465c
  5c5818:	0078c754 	.word	0x0078c754
  5c581c:	00764690 	.word	0x00764690
  5c5820:	00764634 	.word	0x00764634
  5c5824:	0078c6d8 	.word	0x0078c6d8
  5c5828:	00764664 	.word	0x00764664
  5c582c:	007645d0 	.word	0x007645d0
  5c5830:	0078c6c8 	.word	0x0078c6c8
  5c5834:	00764604 	.word	0x00764604
