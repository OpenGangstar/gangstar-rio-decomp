/* _ZN11TrackingLogD1Ev
 * TrackingLog::~TrackingLog()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14568
 * Address: 0x0055bfa4  Size: 0x108
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:TrackingLog; source candidate from embedded path
 * Source file candidate: TrackingLog.cpp
 * Section: .text
 * Alias symbol indices: 14568
 * Status: analysis listing
 */

0055bfa4 <_ZN11TrackingLogD1Ev>:
  55bfa4:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  55bfa8:	e24dd008 	sub	sp, sp, #8	; 0x8
  55bfac:	e1a08000 	mov	r8, r0
  55bfb0:	eb0e61b7 	bl	8f4694 <_ZN4glwt10GlWebTools11GetInstanceEv>
  55bfb4:	e5903000 	ldr	r3, [r0]
  55bfb8:	e1a0e00f 	mov	lr, pc
  55bfbc:	e593f010 	ldr	pc, [r3, #16]
  55bfc0:	e59f30d4 	ldr	r3, [pc, #212]	; 55c09c <_ZN11TrackingLogD1Ev+0xf8>
  55bfc4:	e79f3003 	ldr	r3, [pc, r3]
  55bfc8:	e3530000 	cmp	r3, #0	; 0x0
  55bfcc:	0a000003 	beq	55bfe0 <_ZN11TrackingLogD1Ev+0x3c>
  55bfd0:	e1a00003 	mov	r0, r3
  55bfd4:	e5933000 	ldr	r3, [r3]
  55bfd8:	e1a0e00f 	mov	lr, pc
  55bfdc:	e593f004 	ldr	pc, [r3, #4]
  55bfe0:	e59f30b8 	ldr	r3, [pc, #184]	; 55c0a0 <_ZN11TrackingLogD1Ev+0xfc>
  55bfe4:	e3a02000 	mov	r2, #0	; 0x0
  55bfe8:	e08f3003 	add	r3, pc, r3
  55bfec:	e5832000 	str	r2, [r3]
  55bff0:	e9980050 	ldmib	r8, {r4, r6}
  55bff4:	e1540006 	cmp	r4, r6
  55bff8:	0a000008 	beq	55c020 <_ZN11TrackingLogD1Ev+0x7c>
  55bffc:	e59f30a0 	ldr	r3, [pc, #160]	; 55c0a4 <_ZN11TrackingLogD1Ev+0x100>
  55c000:	e79f7003 	ldr	r7, [pc, r3]
  55c004:	e5945030 	ldr	r5, [r4, #48]
  55c008:	e2844034 	add	r4, r4, #52	; 0x34
  55c00c:	e245500c 	sub	r5, r5, #12	; 0xc
  55c010:	e1550007 	cmp	r5, r7
  55c014:	1a00000e 	bne	55c054 <_ZN11TrackingLogD1Ev+0xb0>
  55c018:	e1560004 	cmp	r6, r4
  55c01c:	1afffff8 	bne	55c004 <_ZN11TrackingLogD1Ev+0x60>
  55c020:	e5980004 	ldr	r0, [r8, #4]
  55c024:	e3500000 	cmp	r0, #0	; 0x0
  55c028:	0a000000 	beq	55c030 <_ZN11TrackingLogD1Ev+0x8c>
  55c02c:	ebf8c18c 	bl	38c664 <_ZdlPv>
  55c030:	e5984000 	ldr	r4, [r8]
  55c034:	e59f306c 	ldr	r3, [pc, #108]	; 55c0a8 <_ZN11TrackingLogD1Ev+0x104>
  55c038:	e244400c 	sub	r4, r4, #12	; 0xc
  55c03c:	e79f3003 	ldr	r3, [pc, r3]
  55c040:	e1540003 	cmp	r4, r3
  55c044:	1a00000b 	bne	55c078 <_ZN11TrackingLogD1Ev+0xd4>
  55c048:	e1a00008 	mov	r0, r8
  55c04c:	e28dd008 	add	sp, sp, #8	; 0x8
  55c050:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  55c054:	e3e01000 	mvn	r1, #0	; 0x0
  55c058:	e2850008 	add	r0, r5, #8	; 0x8
  55c05c:	eb1c9f9f 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  55c060:	e3500000 	cmp	r0, #0	; 0x0
  55c064:	caffffeb 	bgt	55c018 <_ZN11TrackingLogD1Ev+0x74>
  55c068:	e1a00005 	mov	r0, r5
  55c06c:	e3a01000 	mov	r1, #0	; 0x0
  55c070:	ebf8c0c2 	bl	38c380 <_Z10CustomFreePvi>
  55c074:	eaffffe7 	b	55c018 <_ZN11TrackingLogD1Ev+0x74>
  55c078:	e2840008 	add	r0, r4, #8	; 0x8
  55c07c:	e3e01000 	mvn	r1, #0	; 0x0
  55c080:	eb1c9f96 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  55c084:	e3500000 	cmp	r0, #0	; 0x0
  55c088:	caffffee 	bgt	55c048 <_ZN11TrackingLogD1Ev+0xa4>
  55c08c:	e1a00004 	mov	r0, r4
  55c090:	e28d1004 	add	r1, sp, #4	; 0x4
  55c094:	eb1c47b6 	bl	c6df74 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e38>
  55c098:	eaffffea 	b	55c048 <_ZN11TrackingLogD1Ev+0xa4>
  55c09c:	00ad4110 	.word	0x00ad4110
  55c0a0:	00ad40ec 	.word	0x00ad40ec
  55c0a4:	0092d65c 	.word	0x0092d65c
  55c0a8:	0092dfb4 	.word	0x0092dfb4
