/* _Z18GetFactoryFromNamePKc
 * GetFactoryFromName(char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23559
 * Address: 0x0046cf28  Size: 0x114
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:GetFactoryFromName
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 23559
 * Status: analysis listing
 */

0046cf28 <_Z18GetFactoryFromNamePKc>:
  46cf28:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  46cf2c:	e59fe0ec 	ldr	lr, [pc, #236]	; 46d020 <_Z18GetFactoryFromNamePKc+0xf8>
  46cf30:	e1a05000 	mov	r5, r0
  46cf34:	e24dd034 	sub	sp, sp, #52	; 0x34
  46cf38:	e08fe00e 	add	lr, pc, lr
  46cf3c:	e1a0c00d 	mov	ip, sp
  46cf40:	e59f70dc 	ldr	r7, [pc, #220]	; 46d024 <_Z18GetFactoryFromNamePKc+0xfc>
  46cf44:	e28d602c 	add	r6, sp, #44	; 0x2c
  46cf48:	e8be000f 	ldm	lr!, {r0, r1, r2, r3}
  46cf4c:	e24d4004 	sub	r4, sp, #4	; 0x4
  46cf50:	e08f7007 	add	r7, pc, r7
  46cf54:	e8ac000f 	stmia	ip!, {r0, r1, r2, r3}
  46cf58:	e8be000f 	ldm	lr!, {r0, r1, r2, r3}
  46cf5c:	e8ac000f 	stmia	ip!, {r0, r1, r2, r3}
  46cf60:	e89e000f 	ldm	lr, {r0, r1, r2, r3}
  46cf64:	e88c000f 	stm	ip, {r0, r1, r2, r3}
  46cf68:	e5b41004 	ldr	r1, [r4, #4]!
  46cf6c:	e1a00005 	mov	r0, r5
  46cf70:	ebfc10e1 	bl	3712fc <_ZN3glf11GlobalsBaseD1Ev-0x24c>
  46cf74:	e3500000 	cmp	r0, #0	; 0x0
  46cf78:	0a000004 	beq	46cf90 <_Z18GetFactoryFromNamePKc+0x68>
  46cf7c:	e1500005 	cmp	r0, r5
  46cf80:	0a000007 	beq	46cfa4 <_Z18GetFactoryFromNamePKc+0x7c>
  46cf84:	e15030d1 	ldrsb	r3, [r0, #-1]
  46cf88:	e353002f 	cmp	r3, #47	; 0x2f
  46cf8c:	0a000004 	beq	46cfa4 <_Z18GetFactoryFromNamePKc+0x7c>
  46cf90:	e1540006 	cmp	r4, r6
  46cf94:	1afffff3 	bne	46cf68 <_Z18GetFactoryFromNamePKc+0x40>
  46cf98:	e3a00000 	mov	r0, #0	; 0x0
  46cf9c:	e28dd034 	add	sp, sp, #52	; 0x34
  46cfa0:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  46cfa4:	e59f307c 	ldr	r3, [pc, #124]	; 46d028 <_Z18GetFactoryFromNamePKc+0x100>
  46cfa8:	e7975003 	ldr	r5, [r7, r3]
  46cfac:	e5954000 	ldr	r4, [r5]
  46cfb0:	e2144001 	ands	r4, r4, #1	; 0x1
  46cfb4:	0a000002 	beq	46cfc4 <_Z18GetFactoryFromNamePKc+0x9c>
  46cfb8:	e59f306c 	ldr	r3, [pc, #108]	; 46d02c <_Z18GetFactoryFromNamePKc+0x104>
  46cfbc:	e7970003 	ldr	r0, [r7, r3]
  46cfc0:	eafffff5 	b	46cf9c <_Z18GetFactoryFromNamePKc+0x74>
  46cfc4:	e1a00005 	mov	r0, r5
  46cfc8:	ebfc0fba 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  46cfcc:	e3500000 	cmp	r0, #0	; 0x0
  46cfd0:	0afffff8 	beq	46cfb8 <_Z18GetFactoryFromNamePKc+0x90>
  46cfd4:	e59f3050 	ldr	r3, [pc, #80]	; 46d02c <_Z18GetFactoryFromNamePKc+0x104>
  46cfd8:	e1a01004 	mov	r1, r4
  46cfdc:	e7974003 	ldr	r4, [r7, r3]
  46cfe0:	e1a00004 	mov	r0, r4
  46cfe4:	ebfffdf8 	bl	46c7cc <_ZN13CLightFactoryC2Eb>
  46cfe8:	e59f3040 	ldr	r3, [pc, #64]	; 46d030 <_Z18GetFactoryFromNamePKc+0x108>
  46cfec:	e1a00005 	mov	r0, r5
  46cff0:	e7973003 	ldr	r3, [r7, r3]
  46cff4:	e2833008 	add	r3, r3, #8	; 0x8
  46cff8:	e5843000 	str	r3, [r4]
  46cffc:	ebfc105b 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  46d000:	e59f302c 	ldr	r3, [pc, #44]	; 46d034 <_Z18GetFactoryFromNamePKc+0x10c>
  46d004:	e1a00004 	mov	r0, r4
  46d008:	e7971003 	ldr	r1, [r7, r3]
  46d00c:	e59f3024 	ldr	r3, [pc, #36]	; 46d038 <_Z18GetFactoryFromNamePKc+0x110>
  46d010:	e7972003 	ldr	r2, [r7, r3]
  46d014:	ebfc0e81 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  46d018:	e1a00004 	mov	r0, r4
  46d01c:	eaffffde 	b	46cf9c <_Z18GetFactoryFromNamePKc+0x74>
  46d020:	009bc834 	.word	0x009bc834
  46d024:	00a18554 	.word	0x00a18554
  46d028:	000044e0 	.word	0x000044e0
  46d02c:	0000153c 	.word	0x0000153c
  46d030:	00004040 	.word	0x00004040
  46d034:	00003fc0 	.word	0x00003fc0
  46d038:	00001838 	.word	0x00001838
