/* _ZN12AnimatorTree20synchronizeAnimatorsEii
 * AnimatorTree::synchronizeAnimators(int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13493
 * Address: 0x004cc12c  Size: 0x1e4
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:AnimatorTree; source candidate from embedded path
 * Source file candidate: AnimatorTree.cpp
 * Section: .text
 * Alias symbol indices: 13493
 * Status: analysis listing
 */

004cc12c <_ZN12AnimatorTree20synchronizeAnimatorsEii>:
  4cc12c:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  4cc130:	ed2d8b02 	vstmdb	sp!, {d8}
  4cc134:	e1a05002 	mov	r5, r2
  4cc138:	e1a07001 	mov	r7, r1
  4cc13c:	e1a04000 	mov	r4, r0
  4cc140:	ebfffb7f 	bl	4caf44 <_ZNK12AnimatorTree11getAnimatorEi>
  4cc144:	e5903000 	ldr	r3, [r0]
  4cc148:	e1a0e00f 	mov	lr, pc
  4cc14c:	e593f044 	ldr	pc, [r3, #68]
  4cc150:	e5903000 	ldr	r3, [r0]
  4cc154:	e1a06000 	mov	r6, r0
  4cc158:	e3530000 	cmp	r3, #0	; 0x0
  4cc15c:	0a000037 	beq	4cc240 <_ZN12AnimatorTree20synchronizeAnimatorsEii+0x114>
  4cc160:	e1a01007 	mov	r1, r7
  4cc164:	e1a00004 	mov	r0, r4
  4cc168:	ed938a01 	flds	s16, [r3, #4]
  4cc16c:	ebfffb74 	bl	4caf44 <_ZNK12AnimatorTree11getAnimatorEi>
  4cc170:	e5903000 	ldr	r3, [r0]
  4cc174:	e1a0e00f 	mov	lr, pc
  4cc178:	e593f044 	ldr	pc, [r3, #68]
  4cc17c:	e5903000 	ldr	r3, [r0]
  4cc180:	e1a06000 	mov	r6, r0
  4cc184:	e3530000 	cmp	r3, #0	; 0x0
  4cc188:	0a000036 	beq	4cc268 <_ZN12AnimatorTree20synchronizeAnimatorsEii+0x13c>
  4cc18c:	e1a00003 	mov	r0, r3
  4cc190:	e5933000 	ldr	r3, [r3]
  4cc194:	e1a0e00f 	mov	lr, pc
  4cc198:	e593f030 	ldr	pc, [r3, #48]
  4cc19c:	e1a01005 	mov	r1, r5
  4cc1a0:	ee070a90 	fmsr	s15, r0
  4cc1a4:	e1a00004 	mov	r0, r4
  4cc1a8:	ee388a67 	fsubs	s16, s16, s15
  4cc1ac:	ebfffb64 	bl	4caf44 <_ZNK12AnimatorTree11getAnimatorEi>
  4cc1b0:	eefd8ac8 	ftosizs	s17, s16
  4cc1b4:	e5903000 	ldr	r3, [r0]
  4cc1b8:	e1a0e00f 	mov	lr, pc
  4cc1bc:	e593f044 	ldr	pc, [r3, #68]
  4cc1c0:	e5903000 	ldr	r3, [r0]
  4cc1c4:	e1a06000 	mov	r6, r0
  4cc1c8:	e3530000 	cmp	r3, #0	; 0x0
  4cc1cc:	0a00002f 	beq	4cc290 <_ZN12AnimatorTree20synchronizeAnimatorsEii+0x164>
  4cc1d0:	e1a00003 	mov	r0, r3
  4cc1d4:	e5933000 	ldr	r3, [r3]
  4cc1d8:	e1a0e00f 	mov	lr, pc
  4cc1dc:	e593f030 	ldr	pc, [r3, #48]
  4cc1e0:	e1a01005 	mov	r1, r5
  4cc1e4:	ee070a90 	fmsr	s15, r0
  4cc1e8:	e1a00004 	mov	r0, r4
  4cc1ec:	eebd8ae7 	ftosizs	s16, s15
  4cc1f0:	ebfffb53 	bl	4caf44 <_ZNK12AnimatorTree11getAnimatorEi>
  4cc1f4:	e5903000 	ldr	r3, [r0]
  4cc1f8:	e1a0e00f 	mov	lr, pc
  4cc1fc:	e593f044 	ldr	pc, [r3, #68]
  4cc200:	e5903000 	ldr	r3, [r0]
  4cc204:	e1a04000 	mov	r4, r0
  4cc208:	e3530000 	cmp	r3, #0	; 0x0
  4cc20c:	0a000029 	beq	4cc2b8 <_ZN12AnimatorTree20synchronizeAnimatorsEii+0x18c>
  4cc210:	ee181a10 	fmrs	r1, s16
  4cc214:	ee182a90 	fmrs	r2, s17
  4cc218:	e0811002 	add	r1, r1, r2
  4cc21c:	ee081a10 	fmsr	s16, r1
  4cc220:	eeb88ac8 	fsitos	s16, s16
  4cc224:	e1a00003 	mov	r0, r3
  4cc228:	e5933000 	ldr	r3, [r3]
  4cc22c:	ee181a10 	fmrs	r1, s16
  4cc230:	e1a0e00f 	mov	lr, pc
  4cc234:	e593f010 	ldr	pc, [r3, #16]
  4cc238:	ecbd8b02 	vldmia	sp!, {d8}
  4cc23c:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  4cc240:	e59f0098 	ldr	r0, [pc, #152]	; 4cc2e0 <_ZN12AnimatorTree20synchronizeAnimatorsEii+0x1b4>
  4cc244:	e3a010a6 	mov	r1, #166	; 0xa6
  4cc248:	e59f2094 	ldr	r2, [pc, #148]	; 4cc2e4 <_ZN12AnimatorTree20synchronizeAnimatorsEii+0x1b8>
  4cc24c:	e59f3094 	ldr	r3, [pc, #148]	; 4cc2e8 <_ZN12AnimatorTree20synchronizeAnimatorsEii+0x1bc>
  4cc250:	e08f0000 	add	r0, pc, r0
  4cc254:	e08f2002 	add	r2, pc, r2
  4cc258:	e08f3003 	add	r3, pc, r3
  4cc25c:	ebfa9447 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4cc260:	e5963000 	ldr	r3, [r6]
  4cc264:	eaffffbd 	b	4cc160 <_ZN12AnimatorTree20synchronizeAnimatorsEii+0x34>
  4cc268:	e59f007c 	ldr	r0, [pc, #124]	; 4cc2ec <_ZN12AnimatorTree20synchronizeAnimatorsEii+0x1c0>
  4cc26c:	e3a010a6 	mov	r1, #166	; 0xa6
  4cc270:	e59f2078 	ldr	r2, [pc, #120]	; 4cc2f0 <_ZN12AnimatorTree20synchronizeAnimatorsEii+0x1c4>
  4cc274:	e59f3078 	ldr	r3, [pc, #120]	; 4cc2f4 <_ZN12AnimatorTree20synchronizeAnimatorsEii+0x1c8>
  4cc278:	e08f0000 	add	r0, pc, r0
  4cc27c:	e08f2002 	add	r2, pc, r2
  4cc280:	e08f3003 	add	r3, pc, r3
  4cc284:	ebfa943d 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4cc288:	e5963000 	ldr	r3, [r6]
  4cc28c:	eaffffbe 	b	4cc18c <_ZN12AnimatorTree20synchronizeAnimatorsEii+0x60>
  4cc290:	e59f0060 	ldr	r0, [pc, #96]	; 4cc2f8 <_ZN12AnimatorTree20synchronizeAnimatorsEii+0x1cc>
  4cc294:	e3a010a6 	mov	r1, #166	; 0xa6
  4cc298:	e59f205c 	ldr	r2, [pc, #92]	; 4cc2fc <_ZN12AnimatorTree20synchronizeAnimatorsEii+0x1d0>
  4cc29c:	e59f305c 	ldr	r3, [pc, #92]	; 4cc300 <_ZN12AnimatorTree20synchronizeAnimatorsEii+0x1d4>
  4cc2a0:	e08f0000 	add	r0, pc, r0
  4cc2a4:	e08f2002 	add	r2, pc, r2
  4cc2a8:	e08f3003 	add	r3, pc, r3
  4cc2ac:	ebfa9433 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4cc2b0:	e5963000 	ldr	r3, [r6]
  4cc2b4:	eaffffc5 	b	4cc1d0 <_ZN12AnimatorTree20synchronizeAnimatorsEii+0xa4>
  4cc2b8:	e59f0044 	ldr	r0, [pc, #68]	; 4cc304 <_ZN12AnimatorTree20synchronizeAnimatorsEii+0x1d8>
  4cc2bc:	e3a010a6 	mov	r1, #166	; 0xa6
  4cc2c0:	e59f2040 	ldr	r2, [pc, #64]	; 4cc308 <_ZN12AnimatorTree20synchronizeAnimatorsEii+0x1dc>
  4cc2c4:	e59f3040 	ldr	r3, [pc, #64]	; 4cc30c <_ZN12AnimatorTree20synchronizeAnimatorsEii+0x1e0>
  4cc2c8:	e08f0000 	add	r0, pc, r0
  4cc2cc:	e08f2002 	add	r2, pc, r2
  4cc2d0:	e08f3003 	add	r3, pc, r3
  4cc2d4:	ebfa9429 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4cc2d8:	e5943000 	ldr	r3, [r4]
  4cc2dc:	eaffffcb 	b	4cc210 <_ZN12AnimatorTree20synchronizeAnimatorsEii+0xe4>
  4cc2e0:	0085db44 	.word	0x0085db44
  4cc2e4:	00878b94 	.word	0x00878b94
  4cc2e8:	0085db78 	.word	0x0085db78
  4cc2ec:	0085db1c 	.word	0x0085db1c
  4cc2f0:	00878b6c 	.word	0x00878b6c
  4cc2f4:	0085db50 	.word	0x0085db50
  4cc2f8:	0085daf4 	.word	0x0085daf4
  4cc2fc:	00878b44 	.word	0x00878b44
  4cc300:	0085db28 	.word	0x0085db28
  4cc304:	0085dacc 	.word	0x0085dacc
  4cc308:	00878b1c 	.word	0x00878b1c
  4cc30c:	0085db00 	.word	0x0085db00
