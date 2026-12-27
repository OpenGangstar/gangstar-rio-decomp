/* _Z9GetMemMgrv
 * GetMemMgr()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17668
 * Address: 0x0038c1ac  Size: 0xa4
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:GetMemMgr
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 17668
 * Status: analysis listing
 */

0038c1ac <_Z9GetMemMgrv>:
  38c1ac:	e92d4070 	push	{r4, r5, r6, lr}
  38c1b0:	e59f4084 	ldr	r4, [pc, #132]	; 38c23c <_Z9GetMemMgrv+0x90>
  38c1b4:	e08f4004 	add	r4, pc, r4
  38c1b8:	e5946000 	ldr	r6, [r4]
  38c1bc:	e2166001 	ands	r6, r6, #1	; 0x1
  38c1c0:	0a000002 	beq	38c1d0 <_Z9GetMemMgrv+0x24>
  38c1c4:	e59f0074 	ldr	r0, [pc, #116]	; 38c240 <_Z9GetMemMgrv+0x94>
  38c1c8:	e08f0000 	add	r0, pc, r0
  38c1cc:	e8bd8070 	pop	{r4, r5, r6, pc}
  38c1d0:	e1a00004 	mov	r0, r4
  38c1d4:	ebff9337 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  38c1d8:	e3500000 	cmp	r0, #0	; 0x0
  38c1dc:	0afffff8 	beq	38c1c4 <_Z9GetMemMgrv+0x18>
  38c1e0:	e59f505c 	ldr	r5, [pc, #92]	; 38c244 <_Z9GetMemMgrv+0x98>
  38c1e4:	e1a00004 	mov	r0, r4
  38c1e8:	e3e03000 	mvn	r3, #0	; 0x0
  38c1ec:	e08f5005 	add	r5, pc, r5
  38c1f0:	e5853004 	str	r3, [r5, #4]
  38c1f4:	e5856020 	str	r6, [r5, #32]
  38c1f8:	e5856000 	str	r6, [r5]
  38c1fc:	e5856008 	str	r6, [r5, #8]
  38c200:	e585600c 	str	r6, [r5, #12]
  38c204:	e585601c 	str	r6, [r5, #28]
  38c208:	e5856024 	str	r6, [r5, #36]
  38c20c:	e5856028 	str	r6, [r5, #40]
  38c210:	e585602c 	str	r6, [r5, #44]
  38c214:	e5856030 	str	r6, [r5, #48]
  38c218:	e5856034 	str	r6, [r5, #52]
  38c21c:	ebff93d3 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  38c220:	e59f3020 	ldr	r3, [pc, #32]	; 38c248 <_Z9GetMemMgrv+0x9c>
  38c224:	e1a00005 	mov	r0, r5
  38c228:	e79f1003 	ldr	r1, [pc, r3]
  38c22c:	e59f3018 	ldr	r3, [pc, #24]	; 38c24c <_Z9GetMemMgrv+0xa0>
  38c230:	e79f2003 	ldr	r2, [pc, r3]
  38c234:	ebff91f9 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  38c238:	eaffffe1 	b	38c1c4 <_Z9GetMemMgrv+0x18>
  38c23c:	00b12018 	.word	0x00b12018
  38c240:	00c924d0 	.word	0x00c924d0
  38c244:	00c924ac 	.word	0x00c924ac
  38c248:	00afc870 	.word	0x00afc870
  38c24c:	00afaaac 	.word	0x00afaaac
