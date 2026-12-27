/* _ZN7Vehicle11_shiftGearsEj
 * Vehicle::_shiftGears(unsigned int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12461
 * Address: 0x00623ed4  Size: 0x104
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 12461
 * Status: analysis listing
 */

00623ed4 <_ZN7Vehicle11_shiftGearsEj>:
  623ed4:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  623ed8:	e1a04000 	mov	r4, r0
  623edc:	e1a05001 	mov	r5, r1
  623ee0:	eb000154 	bl	624438 <_ZN7Vehicle11getVelDirecEv>
  623ee4:	e3500003 	cmp	r0, #3	; 0x3
  623ee8:	03e03000 	mvneq	r3, #0	; 0x0
  623eec:	05843530 	streq	r3, [r4, #1328]
  623ef0:	08bd81f0 	popeq	{r4, r5, r6, r7, r8, pc}
  623ef4:	e59404e8 	ldr	r0, [r4, #1256]
  623ef8:	e59f30d0 	ldr	r3, [pc, #208]	; 623fd0 <_ZN7Vehicle11_shiftGearsEj+0xfc>
  623efc:	e5942530 	ldr	r2, [r4, #1328]
  623f00:	e1a06280 	lsl	r6, r0, #5
  623f04:	e1a0c100 	lsl	ip, r0, #2
  623f08:	e08f3003 	add	r3, pc, r3
  623f0c:	e06c0006 	rsb	r0, ip, r6
  623f10:	e3720001 	cmn	r2, #1	; 0x1
  623f14:	e0837000 	add	r7, r3, r0
  623f18:	03a01001 	moveq	r1, #1	; 0x1
  623f1c:	05841530 	streq	r1, [r4, #1328]
  623f20:	e7933000 	ldr	r3, [r3, r0]
  623f24:	11a01002 	movne	r1, r2
  623f28:	01a02001 	moveq	r2, r1
  623f2c:	e1530001 	cmp	r3, r1
  623f30:	8a000014 	bhi	623f88 <_ZN7Vehicle11_shiftGearsEj+0xb4>
  623f34:	e3520001 	cmp	r2, #1	; 0x1
  623f38:	d8bd81f0 	pople	{r4, r5, r6, r7, r8, pc}
  623f3c:	e59f3090 	ldr	r3, [pc, #144]	; 623fd4 <_ZN7Vehicle11_shiftGearsEj+0x100>
  623f40:	e06cc006 	rsb	ip, ip, r6
  623f44:	e2411002 	sub	r1, r1, #2	; 0x2
  623f48:	e2840e5a 	add	r0, r4, #1440	; 0x5a0
  623f4c:	e08f3003 	add	r3, pc, r3
  623f50:	ee065a90 	fmsr	s13, r5
  623f54:	e083300c 	add	r3, r3, ip
  623f58:	eeb87a66 	fuitos	s14, s13
  623f5c:	e2800008 	add	r0, r0, #8	; 0x8
  623f60:	edd07a00 	flds	s15, [r0]
  623f64:	e5933010 	ldr	r3, [r3, #16]
  623f68:	e0833101 	add	r3, r3, r1, lsl #2
  623f6c:	edd36a00 	flds	s13, [r3]
  623f70:	ee667aa7 	fmuls	s15, s13, s15
  623f74:	eeb47ae7 	fcmpes	s14, s15
  623f78:	eef1fa10 	fmstat
  623f7c:	42422001 	submi	r2, r2, #1	; 0x1
  623f80:	45842530 	strmi	r2, [r4, #1328]
  623f84:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  623f88:	e5973010 	ldr	r3, [r7, #16]
  623f8c:	e2410001 	sub	r0, r1, #1	; 0x1
  623f90:	e2847e5a 	add	r7, r4, #1440	; 0x5a0
  623f94:	ee065a90 	fmsr	s13, r5
  623f98:	e2877008 	add	r7, r7, #8	; 0x8
  623f9c:	eeb87a66 	fuitos	s14, s13
  623fa0:	edd77a00 	flds	s15, [r7]
  623fa4:	e0833100 	add	r3, r3, r0, lsl #2
  623fa8:	edd36a00 	flds	s13, [r3]
  623fac:	ee667aa7 	fmuls	s15, s13, s15
  623fb0:	eeb47ae7 	fcmpes	s14, s15
  623fb4:	eef1fa10 	fmstat
  623fb8:	a2822001 	addge	r2, r2, #1	; 0x1
  623fbc:	a5842530 	strge	r2, [r4, #1328]
  623fc0:	a8bd81f0 	popge	{r4, r5, r6, r7, r8, pc}
  623fc4:	e3520001 	cmp	r2, #1	; 0x1
  623fc8:	caffffdb 	bgt	623f3c <_ZN7Vehicle11_shiftGearsEj+0x68>
  623fcc:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  623fd0:	00a0cff0 	.word	0x00a0cff0
  623fd4:	00a0cfac 	.word	0x00a0cfac
