/* _ZN23AnimatorTreeNodeBlenderI19AnimatorTreeNodeSetS0_ED1Ev
 * AnimatorTreeNodeBlender<AnimatorTreeNodeSet, AnimatorTreeNodeSet>::~AnimatorTreeNodeBlender()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22516
 * Address: 0x00519374  Size: 0xdc
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:AnimatorTreeNodeBlender
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 22516
 * Status: analysis listing
 */

00519374 <_ZN23AnimatorTreeNodeBlenderI19AnimatorTreeNodeSetS0_ED1Ev>:
  519374:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  519378:	e59f50bc 	ldr	r5, [pc, #188]	; 51943c <_ZN23AnimatorTreeNodeBlenderI19AnimatorTreeNodeSetS0_ED1Ev+0xc8>
  51937c:	e59f20bc 	ldr	r2, [pc, #188]	; 519440 <_ZN23AnimatorTreeNodeBlenderI19AnimatorTreeNodeSetS0_ED1Ev+0xcc>
  519380:	e1a03000 	mov	r3, r0
  519384:	e59f70b8 	ldr	r7, [pc, #184]	; 519444 <_ZN23AnimatorTreeNodeBlenderI19AnimatorTreeNodeSetS0_ED1Ev+0xd0>
  519388:	e08f5005 	add	r5, pc, r5
  51938c:	e1a04000 	mov	r4, r0
  519390:	e7952002 	ldr	r2, [r5, r2]
  519394:	e7951007 	ldr	r1, [r5, r7]
  519398:	e2822008 	add	r2, r2, #8	; 0x8
  51939c:	e4832010 	str	r2, [r3], #16
  5193a0:	e2812008 	add	r2, r1, #8	; 0x8
  5193a4:	e5802010 	str	r2, [r0, #16]
  5193a8:	e5933004 	ldr	r3, [r3, #4]
  5193ac:	e3530000 	cmp	r3, #0	; 0x0
  5193b0:	0a000004 	beq	5193c8 <_ZN23AnimatorTreeNodeBlenderI19AnimatorTreeNodeSetS0_ED1Ev+0x54>
  5193b4:	e5932000 	ldr	r2, [r3]
  5193b8:	e512000c 	ldr	r0, [r2, #-12]
  5193bc:	e0830000 	add	r0, r3, r0
  5193c0:	ebf9c085 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  5193c4:	e7951007 	ldr	r1, [r5, r7]
  5193c8:	e59f6078 	ldr	r6, [pc, #120]	; 519448 <_ZN23AnimatorTreeNodeBlenderI19AnimatorTreeNodeSetS0_ED1Ev+0xd4>
  5193cc:	e2811008 	add	r1, r1, #8	; 0x8
  5193d0:	e594300c 	ldr	r3, [r4, #12]
  5193d4:	e5841008 	str	r1, [r4, #8]
  5193d8:	e7952006 	ldr	r2, [r5, r6]
  5193dc:	e3530000 	cmp	r3, #0	; 0x0
  5193e0:	e2822008 	add	r2, r2, #8	; 0x8
  5193e4:	e5842010 	str	r2, [r4, #16]
  5193e8:	0a000003 	beq	5193fc <_ZN23AnimatorTreeNodeBlenderI19AnimatorTreeNodeSetS0_ED1Ev+0x88>
  5193ec:	e5932000 	ldr	r2, [r3]
  5193f0:	e512000c 	ldr	r0, [r2, #-12]
  5193f4:	e0830000 	add	r0, r3, r0
  5193f8:	ebf9c077 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  5193fc:	e59f3048 	ldr	r3, [pc, #72]	; 51944c <_ZN23AnimatorTreeNodeBlenderI19AnimatorTreeNodeSetS0_ED1Ev+0xd8>
  519400:	e5942004 	ldr	r2, [r4, #4]
  519404:	e7951006 	ldr	r1, [r5, r6]
  519408:	e7953003 	ldr	r3, [r5, r3]
  51940c:	e3520000 	cmp	r2, #0	; 0x0
  519410:	e2811008 	add	r1, r1, #8	; 0x8
  519414:	e5841008 	str	r1, [r4, #8]
  519418:	e2833008 	add	r3, r3, #8	; 0x8
  51941c:	e5843000 	str	r3, [r4]
  519420:	0a000003 	beq	519434 <_ZN23AnimatorTreeNodeBlenderI19AnimatorTreeNodeSetS0_ED1Ev+0xc0>
  519424:	e5923000 	ldr	r3, [r2]
  519428:	e513000c 	ldr	r0, [r3, #-12]
  51942c:	e0820000 	add	r0, r2, r0
  519430:	ebf9c069 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  519434:	e1a00004 	mov	r0, r4
  519438:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  51943c:	0096c11c 	.word	0x0096c11c
  519440:	0000275c 	.word	0x0000275c
  519444:	00002934 	.word	0x00002934
  519448:	00004280 	.word	0x00004280
  51944c:	00001850 	.word	0x00001850
