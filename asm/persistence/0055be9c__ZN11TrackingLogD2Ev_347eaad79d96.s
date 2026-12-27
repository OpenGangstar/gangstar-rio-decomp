/* _ZN11TrackingLogD2Ev
 * TrackingLog::~TrackingLog()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 20526
 * Address: 0x0055be9c  Size: 0x108
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:TrackingLog; source candidate from embedded path
 * Source file candidate: TrackingLog.cpp
 * Section: .text
 * Alias symbol indices: 20526
 * Status: analysis listing
 */

0055be9c <_ZN11TrackingLogD2Ev>:
  55be9c:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  55bea0:	e24dd008 	sub	sp, sp, #8	; 0x8
  55bea4:	e1a08000 	mov	r8, r0
  55bea8:	eb0e61f9 	bl	8f4694 <_ZN4glwt10GlWebTools11GetInstanceEv>
  55beac:	e5903000 	ldr	r3, [r0]
  55beb0:	e1a0e00f 	mov	lr, pc
  55beb4:	e593f010 	ldr	pc, [r3, #16]
  55beb8:	e59f30d4 	ldr	r3, [pc, #212]	; 55bf94 <_ZN11TrackingLogD2Ev+0xf8>
  55bebc:	e79f3003 	ldr	r3, [pc, r3]
  55bec0:	e3530000 	cmp	r3, #0	; 0x0
  55bec4:	0a000003 	beq	55bed8 <_ZN11TrackingLogD2Ev+0x3c>
  55bec8:	e1a00003 	mov	r0, r3
  55becc:	e5933000 	ldr	r3, [r3]
  55bed0:	e1a0e00f 	mov	lr, pc
  55bed4:	e593f004 	ldr	pc, [r3, #4]
  55bed8:	e59f30b8 	ldr	r3, [pc, #184]	; 55bf98 <_ZN11TrackingLogD2Ev+0xfc>
  55bedc:	e3a02000 	mov	r2, #0	; 0x0
  55bee0:	e08f3003 	add	r3, pc, r3
  55bee4:	e5832000 	str	r2, [r3]
  55bee8:	e9980050 	ldmib	r8, {r4, r6}
  55beec:	e1540006 	cmp	r4, r6
  55bef0:	0a000008 	beq	55bf18 <_ZN11TrackingLogD2Ev+0x7c>
  55bef4:	e59f30a0 	ldr	r3, [pc, #160]	; 55bf9c <_ZN11TrackingLogD2Ev+0x100>
  55bef8:	e79f7003 	ldr	r7, [pc, r3]
  55befc:	e5945030 	ldr	r5, [r4, #48]
  55bf00:	e2844034 	add	r4, r4, #52	; 0x34
  55bf04:	e245500c 	sub	r5, r5, #12	; 0xc
  55bf08:	e1550007 	cmp	r5, r7
  55bf0c:	1a00000e 	bne	55bf4c <_ZN11TrackingLogD2Ev+0xb0>
  55bf10:	e1560004 	cmp	r6, r4
  55bf14:	1afffff8 	bne	55befc <_ZN11TrackingLogD2Ev+0x60>
  55bf18:	e5980004 	ldr	r0, [r8, #4]
  55bf1c:	e3500000 	cmp	r0, #0	; 0x0
  55bf20:	0a000000 	beq	55bf28 <_ZN11TrackingLogD2Ev+0x8c>
  55bf24:	ebf8c1ce 	bl	38c664 <_ZdlPv>
  55bf28:	e5984000 	ldr	r4, [r8]
  55bf2c:	e59f306c 	ldr	r3, [pc, #108]	; 55bfa0 <_ZN11TrackingLogD2Ev+0x104>
  55bf30:	e244400c 	sub	r4, r4, #12	; 0xc
  55bf34:	e79f3003 	ldr	r3, [pc, r3]
  55bf38:	e1540003 	cmp	r4, r3
  55bf3c:	1a00000b 	bne	55bf70 <_ZN11TrackingLogD2Ev+0xd4>
  55bf40:	e1a00008 	mov	r0, r8
  55bf44:	e28dd008 	add	sp, sp, #8	; 0x8
  55bf48:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  55bf4c:	e3e01000 	mvn	r1, #0	; 0x0
  55bf50:	e2850008 	add	r0, r5, #8	; 0x8
  55bf54:	eb1c9fe1 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  55bf58:	e3500000 	cmp	r0, #0	; 0x0
  55bf5c:	caffffeb 	bgt	55bf10 <_ZN11TrackingLogD2Ev+0x74>
  55bf60:	e1a00005 	mov	r0, r5
  55bf64:	e3a01000 	mov	r1, #0	; 0x0
  55bf68:	ebf8c104 	bl	38c380 <_Z10CustomFreePvi>
  55bf6c:	eaffffe7 	b	55bf10 <_ZN11TrackingLogD2Ev+0x74>
  55bf70:	e2840008 	add	r0, r4, #8	; 0x8
  55bf74:	e3e01000 	mvn	r1, #0	; 0x0
  55bf78:	eb1c9fd8 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  55bf7c:	e3500000 	cmp	r0, #0	; 0x0
  55bf80:	caffffee 	bgt	55bf40 <_ZN11TrackingLogD2Ev+0xa4>
  55bf84:	e1a00004 	mov	r0, r4
  55bf88:	e28d1004 	add	r1, sp, #4	; 0x4
  55bf8c:	eb1c47f8 	bl	c6df74 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e38>
  55bf90:	eaffffea 	b	55bf40 <_ZN11TrackingLogD2Ev+0xa4>
  55bf94:	00ad4218 	.word	0x00ad4218
  55bf98:	00ad41f4 	.word	0x00ad41f4
  55bf9c:	0092d764 	.word	0x0092d764
  55bfa0:	0092e0bc 	.word	0x0092e0bc
