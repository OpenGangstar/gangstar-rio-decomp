/* _Z11CustomAllocjPKcii
 * CustomAlloc(unsigned int, char const*, int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16769
 * Address: 0x0038c2ac  Size: 0xbc
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:CustomAlloc
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 16769
 * Status: analysis listing
 */

0038c2ac <_Z11CustomAllocjPKcii>:
  38c2ac:	e59f30b0 	ldr	r3, [pc, #176]	; 38c364 <_Z11CustomAllocjPKcii+0xb8>
  38c2b0:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  38c2b4:	e79f4003 	ldr	r4, [pc, r3]
  38c2b8:	e1a06000 	mov	r6, r0
  38c2bc:	e1a08001 	mov	r8, r1
  38c2c0:	e5943000 	ldr	r3, [r4]
  38c2c4:	e1a07002 	mov	r7, r2
  38c2c8:	e3530000 	cmp	r3, #0	; 0x0
  38c2cc:	0a000003 	beq	38c2e0 <_Z11CustomAllocjPKcii+0x34>
  38c2d0:	e5935018 	ldr	r5, [r3, #24]
  38c2d4:	ebff916b 	bl	370888 <_ZN3glf11GlobalsBaseD1Ev-0xcc0>
  38c2d8:	e1550000 	cmp	r5, r0
  38c2dc:	0a000006 	beq	38c2fc <_Z11CustomAllocjPKcii+0x50>
  38c2e0:	e3560000 	cmp	r6, #0	; 0x0
  38c2e4:	01a00006 	moveq	r0, r6
  38c2e8:	08bd81f0 	popeq	{r4, r5, r6, r7, r8, pc}
  38c2ec:	ebffffae 	bl	38c1ac <_Z9GetMemMgrv>
  38c2f0:	e1a00006 	mov	r0, r6
  38c2f4:	e8bd41f0 	pop	{r4, r5, r6, r7, r8, lr}
  38c2f8:	eaff92ca 	b	370e28 <_ZN3glf11GlobalsBaseD1Ev-0x720>
  38c2fc:	e5945000 	ldr	r5, [r4]
  38c300:	e595300c 	ldr	r3, [r5, #12]
  38c304:	e5952008 	ldr	r2, [r5, #8]
  38c308:	e0861003 	add	r1, r6, r3
  38c30c:	e1510002 	cmp	r1, r2
  38c310:	2a000007 	bcs	38c334 <_Z11CustomAllocjPKcii+0x88>
  38c314:	e3560000 	cmp	r6, #0	; 0x0
  38c318:	e5950004 	ldr	r0, [r5, #4]
  38c31c:	12866003 	addne	r6, r6, #3	; 0x3
  38c320:	13c66003 	bicne	r6, r6, #3	; 0x3
  38c324:	e0800003 	add	r0, r0, r3
  38c328:	e0863003 	add	r3, r6, r3
  38c32c:	e585300c 	str	r3, [r5, #12]
  38c330:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  38c334:	e5953010 	ldr	r3, [r5, #16]
  38c338:	e3a0c000 	mov	ip, #0	; 0x0
  38c33c:	e1a00006 	mov	r0, r6
  38c340:	e1a01008 	mov	r1, r8
  38c344:	e0836006 	add	r6, r3, r6
  38c348:	e1a02007 	mov	r2, r7
  38c34c:	e5856010 	str	r6, [r5, #16]
  38c350:	e1a0300c 	mov	r3, ip
  38c354:	e584c000 	str	ip, [r4]
  38c358:	ebffffd3 	bl	38c2ac <_Z11CustomAllocjPKcii>
  38c35c:	e5845000 	str	r5, [r4]
  38c360:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  38c364:	00af9810 	.word	0x00af9810
