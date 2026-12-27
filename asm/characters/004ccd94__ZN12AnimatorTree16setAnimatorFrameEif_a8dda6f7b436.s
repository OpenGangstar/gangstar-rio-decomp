/* _ZN12AnimatorTree16setAnimatorFrameEif
 * AnimatorTree::setAnimatorFrame(int, float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10537
 * Address: 0x004ccd94  Size: 0x23c
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:AnimatorTree; source candidate from embedded path
 * Source file candidate: AnimatorTree.cpp
 * Section: .text
 * Alias symbol indices: 10537
 * Status: analysis listing
 */

004ccd94 <_ZN12AnimatorTree16setAnimatorFrameEif>:
  4ccd94:	e92d4070 	push	{r4, r5, r6, lr}
  4ccd98:	ed2d8b02 	vstmdb	sp!, {d8}
  4ccd9c:	e1a04001 	mov	r4, r1
  4ccda0:	ee082a10 	fmsr	s16, r2
  4ccda4:	e1a05000 	mov	r5, r0
  4ccda8:	ebfff865 	bl	4caf44 <_ZNK12AnimatorTree11getAnimatorEi>
  4ccdac:	e5903000 	ldr	r3, [r0]
  4ccdb0:	e1a0e00f 	mov	lr, pc
  4ccdb4:	e593f044 	ldr	pc, [r3, #68]
  4ccdb8:	e5903000 	ldr	r3, [r0]
  4ccdbc:	e1a06000 	mov	r6, r0
  4ccdc0:	e3530000 	cmp	r3, #0	; 0x0
  4ccdc4:	0a000041 	beq	4cced0 <_ZN12AnimatorTree16setAnimatorFrameEif+0x13c>
  4ccdc8:	e1a00003 	mov	r0, r3
  4ccdcc:	e5933000 	ldr	r3, [r3]
  4ccdd0:	e1a0e00f 	mov	lr, pc
  4ccdd4:	e593f038 	ldr	pc, [r3, #56]
  4ccdd8:	e1a01004 	mov	r1, r4
  4ccddc:	ee070a10 	fmsr	s14, r0
  4ccde0:	eefd7ac7 	ftosizs	s15, s14
  4ccde4:	e1a00005 	mov	r0, r5
  4ccde8:	eef87ae7 	fsitos	s15, s15
  4ccdec:	ee678a88 	fmuls	s17, s15, s16
  4ccdf0:	ebfff853 	bl	4caf44 <_ZNK12AnimatorTree11getAnimatorEi>
  4ccdf4:	eefd8ae8 	ftosizs	s17, s17
  4ccdf8:	e5903000 	ldr	r3, [r0]
  4ccdfc:	e1a0e00f 	mov	lr, pc
  4cce00:	e593f044 	ldr	pc, [r3, #68]
  4cce04:	e5903000 	ldr	r3, [r0]
  4cce08:	e1a06000 	mov	r6, r0
  4cce0c:	e3530000 	cmp	r3, #0	; 0x0
  4cce10:	0a000038 	beq	4ccef8 <_ZN12AnimatorTree16setAnimatorFrameEif+0x164>
  4cce14:	e1a01004 	mov	r1, r4
  4cce18:	e1a00005 	mov	r0, r5
  4cce1c:	ed938a04 	flds	s16, [r3, #16]
  4cce20:	ebfff847 	bl	4caf44 <_ZNK12AnimatorTree11getAnimatorEi>
  4cce24:	eebd8ac8 	ftosizs	s16, s16
  4cce28:	e5903000 	ldr	r3, [r0]
  4cce2c:	e1a0e00f 	mov	lr, pc
  4cce30:	e593f044 	ldr	pc, [r3, #68]
  4cce34:	e5903000 	ldr	r3, [r0]
  4cce38:	e3530000 	cmp	r3, #0	; 0x0
  4cce3c:	0a000037 	beq	4ccf20 <_ZN12AnimatorTree16setAnimatorFrameEif+0x18c>
  4cce40:	e1a01004 	mov	r1, r4
  4cce44:	e1a00005 	mov	r0, r5
  4cce48:	ebfff83d 	bl	4caf44 <_ZNK12AnimatorTree11getAnimatorEi>
  4cce4c:	e5903000 	ldr	r3, [r0]
  4cce50:	e1a0e00f 	mov	lr, pc
  4cce54:	e593f044 	ldr	pc, [r3, #68]
  4cce58:	e5903000 	ldr	r3, [r0]
  4cce5c:	e1a06000 	mov	r6, r0
  4cce60:	e3530000 	cmp	r3, #0	; 0x0
  4cce64:	0a000036 	beq	4ccf44 <_ZN12AnimatorTree16setAnimatorFrameEif+0x1b0>
  4cce68:	e1a00003 	mov	r0, r3
  4cce6c:	e5933000 	ldr	r3, [r3]
  4cce70:	e1a0e00f 	mov	lr, pc
  4cce74:	e593f030 	ldr	pc, [r3, #48]
  4cce78:	e1a01004 	mov	r1, r4
  4cce7c:	e1a00005 	mov	r0, r5
  4cce80:	ebfff82f 	bl	4caf44 <_ZNK12AnimatorTree11getAnimatorEi>
  4cce84:	e5903000 	ldr	r3, [r0]
  4cce88:	e1a0e00f 	mov	lr, pc
  4cce8c:	e593f044 	ldr	pc, [r3, #68]
  4cce90:	e5903000 	ldr	r3, [r0]
  4cce94:	e1a04000 	mov	r4, r0
  4cce98:	e3530000 	cmp	r3, #0	; 0x0
  4cce9c:	0a000032 	beq	4ccf6c <_ZN12AnimatorTree16setAnimatorFrameEif+0x1d8>
  4ccea0:	ee182a10 	fmrs	r2, s16
  4ccea4:	ee181a90 	fmrs	r1, s17
  4ccea8:	e0811002 	add	r1, r1, r2
  4cceac:	ee081a10 	fmsr	s16, r1
  4cceb0:	eeb88ac8 	fsitos	s16, s16
  4cceb4:	e1a00003 	mov	r0, r3
  4cceb8:	e5933000 	ldr	r3, [r3]
  4ccebc:	ee181a10 	fmrs	r1, s16
  4ccec0:	e1a0e00f 	mov	lr, pc
  4ccec4:	e593f010 	ldr	pc, [r3, #16]
  4ccec8:	ecbd8b02 	vldmia	sp!, {d8}
  4ccecc:	e8bd8070 	pop	{r4, r5, r6, pc}
  4cced0:	e59f00bc 	ldr	r0, [pc, #188]	; 4ccf94 <_ZN12AnimatorTree16setAnimatorFrameEif+0x200>
  4cced4:	e3a010a6 	mov	r1, #166	; 0xa6
  4cced8:	e59f20b8 	ldr	r2, [pc, #184]	; 4ccf98 <_ZN12AnimatorTree16setAnimatorFrameEif+0x204>
  4ccedc:	e59f30b8 	ldr	r3, [pc, #184]	; 4ccf9c <_ZN12AnimatorTree16setAnimatorFrameEif+0x208>
  4ccee0:	e08f0000 	add	r0, pc, r0
  4ccee4:	e08f2002 	add	r2, pc, r2
  4ccee8:	e08f3003 	add	r3, pc, r3
  4cceec:	ebfa9123 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4ccef0:	e5963000 	ldr	r3, [r6]
  4ccef4:	eaffffb3 	b	4ccdc8 <_ZN12AnimatorTree16setAnimatorFrameEif+0x34>
  4ccef8:	e59f00a0 	ldr	r0, [pc, #160]	; 4ccfa0 <_ZN12AnimatorTree16setAnimatorFrameEif+0x20c>
  4ccefc:	e3a010a6 	mov	r1, #166	; 0xa6
  4ccf00:	e59f209c 	ldr	r2, [pc, #156]	; 4ccfa4 <_ZN12AnimatorTree16setAnimatorFrameEif+0x210>
  4ccf04:	e59f309c 	ldr	r3, [pc, #156]	; 4ccfa8 <_ZN12AnimatorTree16setAnimatorFrameEif+0x214>
  4ccf08:	e08f0000 	add	r0, pc, r0
  4ccf0c:	e08f2002 	add	r2, pc, r2
  4ccf10:	e08f3003 	add	r3, pc, r3
  4ccf14:	ebfa9119 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4ccf18:	e5963000 	ldr	r3, [r6]
  4ccf1c:	eaffffbc 	b	4cce14 <_ZN12AnimatorTree16setAnimatorFrameEif+0x80>
  4ccf20:	e59f0084 	ldr	r0, [pc, #132]	; 4ccfac <_ZN12AnimatorTree16setAnimatorFrameEif+0x218>
  4ccf24:	e3a010a6 	mov	r1, #166	; 0xa6
  4ccf28:	e59f2080 	ldr	r2, [pc, #128]	; 4ccfb0 <_ZN12AnimatorTree16setAnimatorFrameEif+0x21c>
  4ccf2c:	e59f3080 	ldr	r3, [pc, #128]	; 4ccfb4 <_ZN12AnimatorTree16setAnimatorFrameEif+0x220>
  4ccf30:	e08f0000 	add	r0, pc, r0
  4ccf34:	e08f2002 	add	r2, pc, r2
  4ccf38:	e08f3003 	add	r3, pc, r3
  4ccf3c:	ebfa910f 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4ccf40:	eaffffbe 	b	4cce40 <_ZN12AnimatorTree16setAnimatorFrameEif+0xac>
  4ccf44:	e59f006c 	ldr	r0, [pc, #108]	; 4ccfb8 <_ZN12AnimatorTree16setAnimatorFrameEif+0x224>
  4ccf48:	e3a010a6 	mov	r1, #166	; 0xa6
  4ccf4c:	e59f2068 	ldr	r2, [pc, #104]	; 4ccfbc <_ZN12AnimatorTree16setAnimatorFrameEif+0x228>
  4ccf50:	e59f3068 	ldr	r3, [pc, #104]	; 4ccfc0 <_ZN12AnimatorTree16setAnimatorFrameEif+0x22c>
  4ccf54:	e08f0000 	add	r0, pc, r0
  4ccf58:	e08f2002 	add	r2, pc, r2
  4ccf5c:	e08f3003 	add	r3, pc, r3
  4ccf60:	ebfa9106 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4ccf64:	e5963000 	ldr	r3, [r6]
  4ccf68:	eaffffbe 	b	4cce68 <_ZN12AnimatorTree16setAnimatorFrameEif+0xd4>
  4ccf6c:	e59f0050 	ldr	r0, [pc, #80]	; 4ccfc4 <_ZN12AnimatorTree16setAnimatorFrameEif+0x230>
  4ccf70:	e3a010a6 	mov	r1, #166	; 0xa6
  4ccf74:	e59f204c 	ldr	r2, [pc, #76]	; 4ccfc8 <_ZN12AnimatorTree16setAnimatorFrameEif+0x234>
  4ccf78:	e59f304c 	ldr	r3, [pc, #76]	; 4ccfcc <_ZN12AnimatorTree16setAnimatorFrameEif+0x238>
  4ccf7c:	e08f0000 	add	r0, pc, r0
  4ccf80:	e08f2002 	add	r2, pc, r2
  4ccf84:	e08f3003 	add	r3, pc, r3
  4ccf88:	ebfa90fc 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4ccf8c:	e5943000 	ldr	r3, [r4]
  4ccf90:	eaffffc2 	b	4ccea0 <_ZN12AnimatorTree16setAnimatorFrameEif+0x10c>
  4ccf94:	0085ceb4 	.word	0x0085ceb4
  4ccf98:	00877f04 	.word	0x00877f04
  4ccf9c:	0085cee8 	.word	0x0085cee8
  4ccfa0:	0085ce8c 	.word	0x0085ce8c
  4ccfa4:	00877edc 	.word	0x00877edc
  4ccfa8:	0085cec0 	.word	0x0085cec0
  4ccfac:	0085ce64 	.word	0x0085ce64
  4ccfb0:	00877eb4 	.word	0x00877eb4
  4ccfb4:	0085ce98 	.word	0x0085ce98
  4ccfb8:	0085ce40 	.word	0x0085ce40
  4ccfbc:	00877e90 	.word	0x00877e90
  4ccfc0:	0085ce74 	.word	0x0085ce74
  4ccfc4:	0085ce18 	.word	0x0085ce18
  4ccfc8:	00877e68 	.word	0x00877e68
  4ccfcc:	0085ce4c 	.word	0x0085ce4c
