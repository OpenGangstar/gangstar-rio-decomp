/* _ZN4Data8BehaviorD1Ev
 * Data::Behavior::~Behavior()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 31384
 * Address: 0x0044e7f0  Size: 0xf4
 * Instruction mode: ARM
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: reviewed record responsibility:Data::Behavior
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 31384
 * Status: analysis listing
 */

0044e7f0 <_ZN4Data8BehaviorD1Ev>:
  44e7f0:	e92d4070 	push	{r4, r5, r6, lr}
  44e7f4:	e59f60d8 	ldr	r6, [pc, #216]	; 44e8d4 <_ZN4Data8BehaviorD1Ev+0xe4>
  44e7f8:	e59f20d8 	ldr	r2, [pc, #216]	; 44e8d8 <_ZN4Data8BehaviorD1Ev+0xe8>
  44e7fc:	e1a04000 	mov	r4, r0
  44e800:	e08f6006 	add	r6, pc, r6
  44e804:	e5903010 	ldr	r3, [r0, #16]
  44e808:	e7962002 	ldr	r2, [r6, r2]
  44e80c:	e3530000 	cmp	r3, #0	; 0x0
  44e810:	e2822008 	add	r2, r2, #8	; 0x8
  44e814:	e5802000 	str	r2, [r0]
  44e818:	0a000010 	beq	44e860 <_ZN4Data8BehaviorD1Ev+0x70>
  44e81c:	e5130004 	ldr	r0, [r3, #-4]
  44e820:	e0800080 	add	r0, r0, r0, lsl #1
  44e824:	e0830180 	add	r0, r3, r0, lsl #3
  44e828:	e1530000 	cmp	r3, r0
  44e82c:	1a000001 	bne	44e838 <_ZN4Data8BehaviorD1Ev+0x48>
  44e830:	ea000008 	b	44e858 <_ZN4Data8BehaviorD1Ev+0x68>
  44e834:	e1a00005 	mov	r0, r5
  44e838:	e2405018 	sub	r5, r0, #24	; 0x18
  44e83c:	e5103018 	ldr	r3, [r0, #-24]
  44e840:	e1a00005 	mov	r0, r5
  44e844:	e1a0e00f 	mov	lr, pc
  44e848:	e593f000 	ldr	pc, [r3]
  44e84c:	e5940010 	ldr	r0, [r4, #16]
  44e850:	e1500005 	cmp	r0, r5
  44e854:	1afffff6 	bne	44e834 <_ZN4Data8BehaviorD1Ev+0x44>
  44e858:	e2400008 	sub	r0, r0, #8	; 0x8
  44e85c:	ebfcf782 	bl	38c66c <_ZdaPv>
  44e860:	e594001c 	ldr	r0, [r4, #28]
  44e864:	e3500000 	cmp	r0, #0	; 0x0
  44e868:	0a000000 	beq	44e870 <_ZN4Data8BehaviorD1Ev+0x80>
  44e86c:	ebfcf77e 	bl	38c66c <_ZdaPv>
  44e870:	e5940024 	ldr	r0, [r4, #36]
  44e874:	e3500000 	cmp	r0, #0	; 0x0
  44e878:	0a000000 	beq	44e880 <_ZN4Data8BehaviorD1Ev+0x90>
  44e87c:	ebfcf77a 	bl	38c66c <_ZdaPv>
  44e880:	e59f2054 	ldr	r2, [pc, #84]	; 44e8dc <_ZN4Data8BehaviorD1Ev+0xec>
  44e884:	e59f3054 	ldr	r3, [pc, #84]	; 44e8e0 <_ZN4Data8BehaviorD1Ev+0xf0>
  44e888:	e5945008 	ldr	r5, [r4, #8]
  44e88c:	e7962002 	ldr	r2, [r6, r2]
  44e890:	e245500c 	sub	r5, r5, #12	; 0xc
  44e894:	e7963003 	ldr	r3, [r6, r3]
  44e898:	e1550002 	cmp	r5, r2
  44e89c:	e2833008 	add	r3, r3, #8	; 0x8
  44e8a0:	e5843000 	str	r3, [r4]
  44e8a4:	1a000001 	bne	44e8b0 <_ZN4Data8BehaviorD1Ev+0xc0>
  44e8a8:	e1a00004 	mov	r0, r4
  44e8ac:	e8bd8070 	pop	{r4, r5, r6, pc}
  44e8b0:	e2850008 	add	r0, r5, #8	; 0x8
  44e8b4:	e3e01000 	mvn	r1, #0	; 0x0
  44e8b8:	eb20d588 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  44e8bc:	e3500000 	cmp	r0, #0	; 0x0
  44e8c0:	cafffff8 	bgt	44e8a8 <_ZN4Data8BehaviorD1Ev+0xb8>
  44e8c4:	e1a00005 	mov	r0, r5
  44e8c8:	e3a01000 	mov	r1, #0	; 0x0
  44e8cc:	ebfcf6ab 	bl	38c380 <_Z10CustomFreePvi>
  44e8d0:	eafffff4 	b	44e8a8 <_ZN4Data8BehaviorD1Ev+0xb8>
  44e8d4:	00a36ca4 	.word	0x00a36ca4
  44e8d8:	00003390 	.word	0x00003390
  44e8dc:	000041b8 	.word	0x000041b8
  44e8e0:	00002290 	.word	0x00002290
