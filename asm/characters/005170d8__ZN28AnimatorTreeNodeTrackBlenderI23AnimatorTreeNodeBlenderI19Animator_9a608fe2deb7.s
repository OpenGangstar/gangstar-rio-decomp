/* _ZN28AnimatorTreeNodeTrackBlenderI23AnimatorTreeNodeBlenderI19AnimatorTreeNodeSetS1_ES0_IS2_S1_EED0Ev
 * AnimatorTreeNodeTrackBlender<AnimatorTreeNodeBlender<AnimatorTreeNodeSet, AnimatorTreeNodeSet>, AnimatorTreeNodeBlender<AnimatorTreeNodeBlender<AnimatorTreeNodeSet, AnimatorTreeNodeSet>, AnimatorTreeNodeSet> >::~AnimatorTreeNodeTrackBlender()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 21778
 * Address: 0x005170d8  Size: 0x110
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:AnimatorTreeNodeTrackBlender
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 21778
 * Status: analysis listing
 */

005170d8 <_ZN28AnimatorTreeNodeTrackBlenderI23AnimatorTreeNodeBlenderI19AnimatorTreeNodeSetS1_ES0_IS2_S1_EED0Ev>:
  5170d8:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  5170dc:	e59f50e8 	ldr	r5, [pc, #232]	; 5171cc <_ZN28AnimatorTreeNodeTrackBlenderI23AnimatorTreeNodeBlenderI19AnimatorTreeNodeSetS1_ES0_IS2_S1_EED0Ev+0xf4>
  5170e0:	e59f10e8 	ldr	r1, [pc, #232]	; 5171d0 <_ZN28AnimatorTreeNodeTrackBlenderI23AnimatorTreeNodeBlenderI19AnimatorTreeNodeSetS1_ES0_IS2_S1_EED0Ev+0xf8>
  5170e4:	e1a06000 	mov	r6, r0
  5170e8:	e08f5005 	add	r5, pc, r5
  5170ec:	e59f20e0 	ldr	r2, [pc, #224]	; 5171d4 <_ZN28AnimatorTreeNodeTrackBlenderI23AnimatorTreeNodeBlenderI19AnimatorTreeNodeSetS1_ES0_IS2_S1_EED0Ev+0xfc>
  5170f0:	e59f30e0 	ldr	r3, [pc, #224]	; 5171d8 <_ZN28AnimatorTreeNodeTrackBlenderI23AnimatorTreeNodeBlenderI19AnimatorTreeNodeSetS1_ES0_IS2_S1_EED0Ev+0x100>
  5170f4:	e1a04000 	mov	r4, r0
  5170f8:	e7951001 	ldr	r1, [r5, r1]
  5170fc:	e7952002 	ldr	r2, [r5, r2]
  517100:	e2811008 	add	r1, r1, #8	; 0x8
  517104:	e4861020 	str	r1, [r6], #32
  517108:	e5901044 	ldr	r1, [r0, #68]
  51710c:	e2822008 	add	r2, r2, #8	; 0x8
  517110:	e7953003 	ldr	r3, [r5, r3]
  517114:	e3510000 	cmp	r1, #0	; 0x0
  517118:	e5802020 	str	r2, [r0, #32]
  51711c:	e2833008 	add	r3, r3, #8	; 0x8
  517120:	e5803040 	str	r3, [r0, #64]
  517124:	0a000003 	beq	517138 <_ZN28AnimatorTreeNodeTrackBlenderI23AnimatorTreeNodeBlenderI19AnimatorTreeNodeSetS1_ES0_IS2_S1_EED0Ev+0x60>
  517128:	e5913000 	ldr	r3, [r1]
  51712c:	e513000c 	ldr	r0, [r3, #-12]
  517130:	e0810000 	add	r0, r1, r0
  517134:	ebf9c928 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  517138:	e59f709c 	ldr	r7, [pc, #156]	; 5171dc <_ZN28AnimatorTreeNodeTrackBlenderI23AnimatorTreeNodeBlenderI19AnimatorTreeNodeSetS1_ES0_IS2_S1_EED0Ev+0x104>
  51713c:	e2840028 	add	r0, r4, #40	; 0x28
  517140:	e7953007 	ldr	r3, [r5, r7]
  517144:	e2833008 	add	r3, r3, #8	; 0x8
  517148:	e5843040 	str	r3, [r4, #64]
  51714c:	eb000888 	bl	519374 <_ZN23AnimatorTreeNodeBlenderI19AnimatorTreeNodeSetS0_ED1Ev>
  517150:	e59f3088 	ldr	r3, [pc, #136]	; 5171e0 <_ZN28AnimatorTreeNodeTrackBlenderI23AnimatorTreeNodeBlenderI19AnimatorTreeNodeSetS1_ES0_IS2_S1_EED0Ev+0x108>
  517154:	e7953003 	ldr	r3, [r5, r3]
  517158:	e2833008 	add	r3, r3, #8	; 0x8
  51715c:	e5843020 	str	r3, [r4, #32]
  517160:	e5963004 	ldr	r3, [r6, #4]
  517164:	e3530000 	cmp	r3, #0	; 0x0
  517168:	0a000003 	beq	51717c <_ZN28AnimatorTreeNodeTrackBlenderI23AnimatorTreeNodeBlenderI19AnimatorTreeNodeSetS1_ES0_IS2_S1_EED0Ev+0xa4>
  51716c:	e5932000 	ldr	r2, [r3]
  517170:	e512000c 	ldr	r0, [r2, #-12]
  517174:	e0830000 	add	r0, r3, r0
  517178:	ebf9c917 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  51717c:	e7953007 	ldr	r3, [r5, r7]
  517180:	e2840008 	add	r0, r4, #8	; 0x8
  517184:	e2833008 	add	r3, r3, #8	; 0x8
  517188:	e5843020 	str	r3, [r4, #32]
  51718c:	eb000878 	bl	519374 <_ZN23AnimatorTreeNodeBlenderI19AnimatorTreeNodeSetS0_ED1Ev>
  517190:	e59f304c 	ldr	r3, [pc, #76]	; 5171e4 <_ZN28AnimatorTreeNodeTrackBlenderI23AnimatorTreeNodeBlenderI19AnimatorTreeNodeSetS1_ES0_IS2_S1_EED0Ev+0x10c>
  517194:	e5942004 	ldr	r2, [r4, #4]
  517198:	e7953003 	ldr	r3, [r5, r3]
  51719c:	e3520000 	cmp	r2, #0	; 0x0
  5171a0:	e2833008 	add	r3, r3, #8	; 0x8
  5171a4:	e5843000 	str	r3, [r4]
  5171a8:	0a000003 	beq	5171bc <_ZN28AnimatorTreeNodeTrackBlenderI23AnimatorTreeNodeBlenderI19AnimatorTreeNodeSetS1_ES0_IS2_S1_EED0Ev+0xe4>
  5171ac:	e5923000 	ldr	r3, [r2]
  5171b0:	e513000c 	ldr	r0, [r3, #-12]
  5171b4:	e0820000 	add	r0, r2, r0
  5171b8:	ebf9c907 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  5171bc:	e1a00004 	mov	r0, r4
  5171c0:	ebf9d527 	bl	38c664 <_ZdlPv>
  5171c4:	e1a00004 	mov	r0, r4
  5171c8:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  5171cc:	0096e3bc 	.word	0x0096e3bc
  5171d0:	00000f78 	.word	0x00000f78
  5171d4:	0000474c 	.word	0x0000474c
  5171d8:	00002934 	.word	0x00002934
  5171dc:	00004280 	.word	0x00004280
  5171e0:	00001850 	.word	0x00001850
  5171e4:	00001fc4 	.word	0x00001fc4
