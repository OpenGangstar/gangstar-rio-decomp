/* _ZN10FileStream4LoadEPKcPi
 * FileStream::Load(char const*, int*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29916
 * Address: 0x00536000  Size: 0xe0
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:FileStream
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 29916
 * Status: analysis listing
 */

00536000 <_ZN10FileStream4LoadEPKcPi>:
  536000:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  536004:	e24dd00c 	sub	sp, sp, #12	; 0xc
  536008:	e1a07000 	mov	r7, r0
  53600c:	e1a05001 	mov	r5, r1
  536010:	ebf96d64 	bl	3915a8 <_Z9GetDevicev>
  536014:	e1a02007 	mov	r2, r7
  536018:	e590302c 	ldr	r3, [r0, #44]
  53601c:	e28d0004 	add	r0, sp, #4	; 0x4
  536020:	e1a01003 	mov	r1, r3
  536024:	e5933000 	ldr	r3, [r3]
  536028:	e1a0e00f 	mov	lr, pc
  53602c:	e593f00c 	ldr	pc, [r3, #12]
  536030:	e59d4004 	ldr	r4, [sp, #4]
  536034:	e3540000 	cmp	r4, #0	; 0x0
  536038:	0a000018 	beq	5360a0 <_ZN10FileStream4LoadEPKcPi+0xa0>
  53603c:	e5943000 	ldr	r3, [r4]
  536040:	e1a00004 	mov	r0, r4
  536044:	e1a0e00f 	mov	lr, pc
  536048:	e593f020 	ldr	pc, [r3, #32]
  53604c:	e3a02000 	mov	r2, #0	; 0x0
  536050:	e1a03002 	mov	r3, r2
  536054:	e1a01007 	mov	r1, r7
  536058:	e1a06000 	mov	r6, r0
  53605c:	ebf95892 	bl	38c2ac <_Z11CustomAllocjPKcii>
  536060:	e59d3004 	ldr	r3, [sp, #4]
  536064:	e3530000 	cmp	r3, #0	; 0x0
  536068:	e1a04000 	mov	r4, r0
  53606c:	0a00000e 	beq	5360ac <_ZN10FileStream4LoadEPKcPi+0xac>
  536070:	e1a00003 	mov	r0, r3
  536074:	e1a01004 	mov	r1, r4
  536078:	e5933000 	ldr	r3, [r3]
  53607c:	e1a02006 	mov	r2, r6
  536080:	e1a0e00f 	mov	lr, pc
  536084:	e593f00c 	ldr	pc, [r3, #12]
  536088:	e3550000 	cmp	r5, #0	; 0x0
  53608c:	15856000 	strne	r6, [r5]
  536090:	e59d0004 	ldr	r0, [sp, #4]
  536094:	e3500000 	cmp	r0, #0	; 0x0
  536098:	0a000000 	beq	5360a0 <_ZN10FileStream4LoadEPKcPi+0xa0>
  53609c:	ebf94d4e 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  5360a0:	e1a00004 	mov	r0, r4
  5360a4:	e28dd00c 	add	sp, sp, #12	; 0xc
  5360a8:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  5360ac:	e59f0020 	ldr	r0, [pc, #32]	; 5360d4 <_ZN10FileStream4LoadEPKcPi+0xd4>
  5360b0:	e3a010a6 	mov	r1, #166	; 0xa6
  5360b4:	e59f201c 	ldr	r2, [pc, #28]	; 5360d8 <_ZN10FileStream4LoadEPKcPi+0xd8>
  5360b8:	e59f301c 	ldr	r3, [pc, #28]	; 5360dc <_ZN10FileStream4LoadEPKcPi+0xdc>
  5360bc:	e08f0000 	add	r0, pc, r0
  5360c0:	e08f2002 	add	r2, pc, r2
  5360c4:	e08f3003 	add	r3, pc, r3
  5360c8:	ebf8ecac 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  5360cc:	e59d3004 	ldr	r3, [sp, #4]
  5360d0:	eaffffe6 	b	536070 <_ZN10FileStream4LoadEPKcPi+0x70>
  5360d4:	007f3cd8 	.word	0x007f3cd8
  5360d8:	00811338 	.word	0x00811338
  5360dc:	007f3d0c 	.word	0x007f3d0c
