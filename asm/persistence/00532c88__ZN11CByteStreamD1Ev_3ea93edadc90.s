/* _ZN11CByteStreamD1Ev
 * CByteStream::~CByteStream()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 11922
 * Address: 0x00532c88  Size: 0x104
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:CByteStream
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 11922
 * Status: analysis listing
 */

00532c88 <_ZN11CByteStreamD1Ev>:
  532c88:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  532c8c:	e5903004 	ldr	r3, [r0, #4]
  532c90:	e1a08000 	mov	r8, r0
  532c94:	e3530000 	cmp	r3, #0	; 0x0
  532c98:	0a000003 	beq	532cac <_ZN11CByteStreamD1Ev+0x24>
  532c9c:	e5900000 	ldr	r0, [r0]
  532ca0:	e3500000 	cmp	r0, #0	; 0x0
  532ca4:	0a000000 	beq	532cac <_ZN11CByteStreamD1Ev+0x24>
  532ca8:	ebf9666f 	bl	38c66c <_ZdaPv>
  532cac:	e5984028 	ldr	r4, [r8, #40]
  532cb0:	e598602c 	ldr	r6, [r8, #44]
  532cb4:	e1540006 	cmp	r4, r6
  532cb8:	0a000007 	beq	532cdc <_ZN11CByteStreamD1Ev+0x54>
  532cbc:	e59f30c0 	ldr	r3, [pc, #192]	; 532d84 <_ZN11CByteStreamD1Ev+0xfc>
  532cc0:	e79f7003 	ldr	r7, [pc, r3]
  532cc4:	e4945004 	ldr	r5, [r4], #4
  532cc8:	e245500c 	sub	r5, r5, #12	; 0xc
  532ccc:	e1570005 	cmp	r7, r5
  532cd0:	1a000023 	bne	532d64 <_ZN11CByteStreamD1Ev+0xdc>
  532cd4:	e1560004 	cmp	r6, r4
  532cd8:	1afffff9 	bne	532cc4 <_ZN11CByteStreamD1Ev+0x3c>
  532cdc:	e5980028 	ldr	r0, [r8, #40]
  532ce0:	e3500000 	cmp	r0, #0	; 0x0
  532ce4:	0a000000 	beq	532cec <_ZN11CByteStreamD1Ev+0x64>
  532ce8:	ebf9665d 	bl	38c664 <_ZdlPv>
  532cec:	e598401c 	ldr	r4, [r8, #28]
  532cf0:	e5986020 	ldr	r6, [r8, #32]
  532cf4:	e1540006 	cmp	r4, r6
  532cf8:	0a000007 	beq	532d1c <_ZN11CByteStreamD1Ev+0x94>
  532cfc:	e59f3084 	ldr	r3, [pc, #132]	; 532d88 <_ZN11CByteStreamD1Ev+0x100>
  532d00:	e79f7003 	ldr	r7, [pc, r3]
  532d04:	e4945004 	ldr	r5, [r4], #4
  532d08:	e245500c 	sub	r5, r5, #12	; 0xc
  532d0c:	e1550007 	cmp	r5, r7
  532d10:	1a00000b 	bne	532d44 <_ZN11CByteStreamD1Ev+0xbc>
  532d14:	e1560004 	cmp	r6, r4
  532d18:	1afffff9 	bne	532d04 <_ZN11CByteStreamD1Ev+0x7c>
  532d1c:	e598001c 	ldr	r0, [r8, #28]
  532d20:	e3500000 	cmp	r0, #0	; 0x0
  532d24:	0a000000 	beq	532d2c <_ZN11CByteStreamD1Ev+0xa4>
  532d28:	ebf9664d 	bl	38c664 <_ZdlPv>
  532d2c:	e5980010 	ldr	r0, [r8, #16]
  532d30:	e3500000 	cmp	r0, #0	; 0x0
  532d34:	0a000000 	beq	532d3c <_ZN11CByteStreamD1Ev+0xb4>
  532d38:	ebf96649 	bl	38c664 <_ZdlPv>
  532d3c:	e1a00008 	mov	r0, r8
  532d40:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  532d44:	e3e01000 	mvn	r1, #0	; 0x0
  532d48:	e2850008 	add	r0, r5, #8	; 0x8
  532d4c:	eb1d4463 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  532d50:	e3500000 	cmp	r0, #0	; 0x0
  532d54:	caffffee 	bgt	532d14 <_ZN11CByteStreamD1Ev+0x8c>
  532d58:	e1a00005 	mov	r0, r5
  532d5c:	ebf965e6 	bl	38c4fc <_Z10GlitchFreePv>
  532d60:	eaffffeb 	b	532d14 <_ZN11CByteStreamD1Ev+0x8c>
  532d64:	e3e01000 	mvn	r1, #0	; 0x0
  532d68:	e2850008 	add	r0, r5, #8	; 0x8
  532d6c:	eb1d445b 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  532d70:	e3500000 	cmp	r0, #0	; 0x0
  532d74:	caffffd6 	bgt	532cd4 <_ZN11CByteStreamD1Ev+0x4c>
  532d78:	e1a00005 	mov	r0, r5
  532d7c:	ebf965de 	bl	38c4fc <_Z10GlitchFreePv>
  532d80:	eaffffd3 	b	532cd4 <_ZN11CByteStreamD1Ev+0x4c>
  532d84:	00954720 	.word	0x00954720
  532d88:	00955218 	.word	0x00955218
