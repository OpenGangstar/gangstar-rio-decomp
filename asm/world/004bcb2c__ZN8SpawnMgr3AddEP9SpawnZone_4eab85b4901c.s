/* _ZN8SpawnMgr3AddEP9SpawnZone
 * SpawnMgr::Add(SpawnZone*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5089
 * Address: 0x004bcb2c  Size: 0x188
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SpawnMgr
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 5089
 * Status: analysis listing
 */

004bcb2c <_ZN8SpawnMgr3AddEP9SpawnZone>:
  4bcb2c:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  4bcb30:	e30e20a4 	movw	r2, #57508	; 0xe0a4
  4bcb34:	e1a05001 	mov	r5, r1
  4bcb38:	e30e10a8 	movw	r1, #57512	; 0xe0a8
  4bcb3c:	e7903002 	ldr	r3, [r0, r2]
  4bcb40:	e24dd008 	sub	sp, sp, #8	; 0x8
  4bcb44:	e7901001 	ldr	r1, [r0, r1]
  4bcb48:	e1a04000 	mov	r4, r0
  4bcb4c:	e1530001 	cmp	r3, r1
  4bcb50:	0a000007 	beq	4bcb74 <_ZN8SpawnMgr3AddEP9SpawnZone+0x48>
  4bcb54:	e3530000 	cmp	r3, #0	; 0x0
  4bcb58:	15835000 	strne	r5, [r3]
  4bcb5c:	17903002 	ldrne	r3, [r0, r2]
  4bcb60:	e30e20a4 	movw	r2, #57508	; 0xe0a4
  4bcb64:	e2833004 	add	r3, r3, #4	; 0x4
  4bcb68:	e7803002 	str	r3, [r0, r2]
  4bcb6c:	e28dd008 	add	sp, sp, #8	; 0x8
  4bcb70:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  4bcb74:	e59f2134 	ldr	r2, [pc, #308]	; 4bccb0 <_ZN8SpawnMgr3AddEP9SpawnZone+0x184>
  4bcb78:	e2800a0e 	add	r0, r0, #57344	; 0xe000
  4bcb7c:	e3a01001 	mov	r1, #1	; 0x1
  4bcb80:	e28000a0 	add	r0, r0, #160	; 0xa0
  4bcb84:	e08f2002 	add	r2, pc, r2
  4bcb88:	e58d3004 	str	r3, [sp, #4]
  4bcb8c:	eb017008 	bl	518bb4 <_ZNKSt6vectorIP9SpawnZone13GameAllocatorIS1_EE12_M_check_lenEjPKc>
  4bcb90:	e30e30a0 	movw	r3, #57504	; 0xe0a0
  4bcb94:	e1a0100d 	mov	r1, sp
  4bcb98:	e7943003 	ldr	r3, [r4, r3]
  4bcb9c:	e58d3000 	str	r3, [sp]
  4bcba0:	e1a06000 	mov	r6, r0
  4bcba4:	e28d0004 	add	r0, sp, #4	; 0x4
  4bcba8:	eb01679a 	bl	516a18 <_ZN9__gnu_cxxmiIPP9SpawnZoneSt6vectorIS2_13GameAllocatorIS2_EEEENS_17__normal_iteratorIT_T0_E15difference_typeERKSB_SE_>
  4bcbac:	e3560000 	cmp	r6, #0	; 0x0
  4bcbb0:	01a07006 	moveq	r7, r6
  4bcbb4:	e1a08000 	mov	r8, r0
  4bcbb8:	1a000037 	bne	4bcc9c <_ZN8SpawnMgr3AddEP9SpawnZone+0x170>
  4bcbbc:	e0873108 	add	r3, r7, r8, lsl #2
  4bcbc0:	e3530000 	cmp	r3, #0	; 0x0
  4bcbc4:	e30e30a0 	movw	r3, #57504	; 0xe0a0
  4bcbc8:	17875108 	strne	r5, [r7, r8, lsl #2]
  4bcbcc:	e7941003 	ldr	r1, [r4, r3]
  4bcbd0:	e59dc004 	ldr	ip, [sp, #4]
  4bcbd4:	e151000c 	cmp	r1, ip
  4bcbd8:	01a03007 	moveq	r3, r7
  4bcbdc:	0a00000d 	beq	4bcc18 <_ZN8SpawnMgr3AddEP9SpawnZone+0xec>
  4bcbe0:	e2810004 	add	r0, r1, #4	; 0x4
  4bcbe4:	e3a03000 	mov	r3, #0	; 0x0
  4bcbe8:	e060000c 	rsb	r0, r0, ip
  4bcbec:	e3c00003 	bic	r0, r0, #3	; 0x3
  4bcbf0:	e2800004 	add	r0, r0, #4	; 0x4
  4bcbf4:	e0872003 	add	r2, r7, r3
  4bcbf8:	e3520000 	cmp	r2, #0	; 0x0
  4bcbfc:	17912003 	ldrne	r2, [r1, r3]
  4bcc00:	17872003 	strne	r2, [r7, r3]
  4bcc04:	e2833004 	add	r3, r3, #4	; 0x4
  4bcc08:	e1530000 	cmp	r3, r0
  4bcc0c:	1afffff8 	bne	4bcbf4 <_ZN8SpawnMgr3AddEP9SpawnZone+0xc8>
  4bcc10:	e59dc004 	ldr	ip, [sp, #4]
  4bcc14:	e0873003 	add	r3, r7, r3
  4bcc18:	e2835004 	add	r5, r3, #4	; 0x4
  4bcc1c:	e30e30a4 	movw	r3, #57508	; 0xe0a4
  4bcc20:	e7940003 	ldr	r0, [r4, r3]
  4bcc24:	e15c0000 	cmp	ip, r0
  4bcc28:	0a00000d 	beq	4bcc64 <_ZN8SpawnMgr3AddEP9SpawnZone+0x138>
  4bcc2c:	e1a0200c 	mov	r2, ip
  4bcc30:	e1a03005 	mov	r3, r5
  4bcc34:	e3530000 	cmp	r3, #0	; 0x0
  4bcc38:	15921000 	ldrne	r1, [r2]
  4bcc3c:	e2822004 	add	r2, r2, #4	; 0x4
  4bcc40:	15831000 	strne	r1, [r3]
  4bcc44:	e1500002 	cmp	r0, r2
  4bcc48:	e2833004 	add	r3, r3, #4	; 0x4
  4bcc4c:	1afffff8 	bne	4bcc34 <_ZN8SpawnMgr3AddEP9SpawnZone+0x108>
  4bcc50:	e28c3004 	add	r3, ip, #4	; 0x4
  4bcc54:	e0633000 	rsb	r3, r3, r0
  4bcc58:	e3c33003 	bic	r3, r3, #3	; 0x3
  4bcc5c:	e2833004 	add	r3, r3, #4	; 0x4
  4bcc60:	e0855003 	add	r5, r5, r3
  4bcc64:	e30e30a0 	movw	r3, #57504	; 0xe0a0
  4bcc68:	e7940003 	ldr	r0, [r4, r3]
  4bcc6c:	e3500000 	cmp	r0, #0	; 0x0
  4bcc70:	0a000001 	beq	4bcc7c <_ZN8SpawnMgr3AddEP9SpawnZone+0x150>
  4bcc74:	e3a01000 	mov	r1, #0	; 0x0
  4bcc78:	ebfb3dc0 	bl	38c380 <_Z10CustomFreePvi>
  4bcc7c:	e30e30a4 	movw	r3, #57508	; 0xe0a4
  4bcc80:	e0876006 	add	r6, r7, r6
  4bcc84:	e7845003 	str	r5, [r4, r3]
  4bcc88:	e30e30a8 	movw	r3, #57512	; 0xe0a8
  4bcc8c:	e7846003 	str	r6, [r4, r3]
  4bcc90:	e30e30a0 	movw	r3, #57504	; 0xe0a0
  4bcc94:	e7847003 	str	r7, [r4, r3]
  4bcc98:	eaffffb3 	b	4bcb6c <_ZN8SpawnMgr3AddEP9SpawnZone+0x40>
  4bcc9c:	e1a06106 	lsl	r6, r6, #2
  4bcca0:	e1a00006 	mov	r0, r6
  4bcca4:	ebfb3daf 	bl	38c368 <_Z11CustomAllocj>
  4bcca8:	e1a07000 	mov	r7, r0
  4bccac:	eaffffc2 	b	4bcbbc <_ZN8SpawnMgr3AddEP9SpawnZone+0x90>
  4bccb0:	0086d318 	.word	0x0086d318
