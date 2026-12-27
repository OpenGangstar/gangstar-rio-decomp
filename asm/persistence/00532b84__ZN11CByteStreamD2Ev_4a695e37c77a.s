/* _ZN11CByteStreamD2Ev
 * CByteStream::~CByteStream()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24037
 * Address: 0x00532b84  Size: 0x104
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:CByteStream
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 24037
 * Status: analysis listing
 */

00532b84 <_ZN11CByteStreamD2Ev>:
  532b84:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  532b88:	e5903004 	ldr	r3, [r0, #4]
  532b8c:	e1a08000 	mov	r8, r0
  532b90:	e3530000 	cmp	r3, #0	; 0x0
  532b94:	0a000003 	beq	532ba8 <_ZN11CByteStreamD2Ev+0x24>
  532b98:	e5900000 	ldr	r0, [r0]
  532b9c:	e3500000 	cmp	r0, #0	; 0x0
  532ba0:	0a000000 	beq	532ba8 <_ZN11CByteStreamD2Ev+0x24>
  532ba4:	ebf966b0 	bl	38c66c <_ZdaPv>
  532ba8:	e5984028 	ldr	r4, [r8, #40]
  532bac:	e598602c 	ldr	r6, [r8, #44]
  532bb0:	e1540006 	cmp	r4, r6
  532bb4:	0a000007 	beq	532bd8 <_ZN11CByteStreamD2Ev+0x54>
  532bb8:	e59f30c0 	ldr	r3, [pc, #192]	; 532c80 <_ZN11CByteStreamD2Ev+0xfc>
  532bbc:	e79f7003 	ldr	r7, [pc, r3]
  532bc0:	e4945004 	ldr	r5, [r4], #4
  532bc4:	e245500c 	sub	r5, r5, #12	; 0xc
  532bc8:	e1570005 	cmp	r7, r5
  532bcc:	1a000023 	bne	532c60 <_ZN11CByteStreamD2Ev+0xdc>
  532bd0:	e1560004 	cmp	r6, r4
  532bd4:	1afffff9 	bne	532bc0 <_ZN11CByteStreamD2Ev+0x3c>
  532bd8:	e5980028 	ldr	r0, [r8, #40]
  532bdc:	e3500000 	cmp	r0, #0	; 0x0
  532be0:	0a000000 	beq	532be8 <_ZN11CByteStreamD2Ev+0x64>
  532be4:	ebf9669e 	bl	38c664 <_ZdlPv>
  532be8:	e598401c 	ldr	r4, [r8, #28]
  532bec:	e5986020 	ldr	r6, [r8, #32]
  532bf0:	e1540006 	cmp	r4, r6
  532bf4:	0a000007 	beq	532c18 <_ZN11CByteStreamD2Ev+0x94>
  532bf8:	e59f3084 	ldr	r3, [pc, #132]	; 532c84 <_ZN11CByteStreamD2Ev+0x100>
  532bfc:	e79f7003 	ldr	r7, [pc, r3]
  532c00:	e4945004 	ldr	r5, [r4], #4
  532c04:	e245500c 	sub	r5, r5, #12	; 0xc
  532c08:	e1550007 	cmp	r5, r7
  532c0c:	1a00000b 	bne	532c40 <_ZN11CByteStreamD2Ev+0xbc>
  532c10:	e1560004 	cmp	r6, r4
  532c14:	1afffff9 	bne	532c00 <_ZN11CByteStreamD2Ev+0x7c>
  532c18:	e598001c 	ldr	r0, [r8, #28]
  532c1c:	e3500000 	cmp	r0, #0	; 0x0
  532c20:	0a000000 	beq	532c28 <_ZN11CByteStreamD2Ev+0xa4>
  532c24:	ebf9668e 	bl	38c664 <_ZdlPv>
  532c28:	e5980010 	ldr	r0, [r8, #16]
  532c2c:	e3500000 	cmp	r0, #0	; 0x0
  532c30:	0a000000 	beq	532c38 <_ZN11CByteStreamD2Ev+0xb4>
  532c34:	ebf9668a 	bl	38c664 <_ZdlPv>
  532c38:	e1a00008 	mov	r0, r8
  532c3c:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  532c40:	e3e01000 	mvn	r1, #0	; 0x0
  532c44:	e2850008 	add	r0, r5, #8	; 0x8
  532c48:	eb1d44a4 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  532c4c:	e3500000 	cmp	r0, #0	; 0x0
  532c50:	caffffee 	bgt	532c10 <_ZN11CByteStreamD2Ev+0x8c>
  532c54:	e1a00005 	mov	r0, r5
  532c58:	ebf96627 	bl	38c4fc <_Z10GlitchFreePv>
  532c5c:	eaffffeb 	b	532c10 <_ZN11CByteStreamD2Ev+0x8c>
  532c60:	e3e01000 	mvn	r1, #0	; 0x0
  532c64:	e2850008 	add	r0, r5, #8	; 0x8
  532c68:	eb1d449c 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  532c6c:	e3500000 	cmp	r0, #0	; 0x0
  532c70:	caffffd6 	bgt	532bd0 <_ZN11CByteStreamD2Ev+0x4c>
  532c74:	e1a00005 	mov	r0, r5
  532c78:	ebf9661f 	bl	38c4fc <_Z10GlitchFreePv>
  532c7c:	eaffffd3 	b	532bd0 <_ZN11CByteStreamD2Ev+0x4c>
  532c80:	00954824 	.word	0x00954824
  532c84:	0095531c 	.word	0x0095531c
