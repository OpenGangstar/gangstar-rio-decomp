/* _ZN11CByteStream7EndReadEv
 * CByteStream::EndRead()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 27300
 * Address: 0x00534e2c  Size: 0xe4
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:CByteStream
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 27300
 * Status: analysis listing
 */

00534e2c <_ZN11CByteStream7EndReadEv>:
  534e2c:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  534e30:	e5d03035 	ldrb	r3, [r0, #53]
  534e34:	e1a07000 	mov	r7, r0
  534e38:	e3530000 	cmp	r3, #0	; 0x0
  534e3c:	0a000010 	beq	534e84 <_ZN11CByteStream7EndReadEv+0x58>
  534e40:	e590a028 	ldr	sl, [r0, #40]
  534e44:	e590602c 	ldr	r6, [r0, #44]
  534e48:	e15a0006 	cmp	sl, r6
  534e4c:	0a000008 	beq	534e74 <_ZN11CByteStream7EndReadEv+0x48>
  534e50:	e59f30b0 	ldr	r3, [pc, #176]	; 534f08 <_ZN11CByteStream7EndReadEv+0xdc>
  534e54:	e1a0400a 	mov	r4, sl
  534e58:	e79f8003 	ldr	r8, [pc, r3]
  534e5c:	e4945004 	ldr	r5, [r4], #4
  534e60:	e245500c 	sub	r5, r5, #12	; 0xc
  534e64:	e1550008 	cmp	r5, r8
  534e68:	1a00001e 	bne	534ee8 <_ZN11CByteStream7EndReadEv+0xbc>
  534e6c:	e1560004 	cmp	r6, r4
  534e70:	1afffff9 	bne	534e5c <_ZN11CByteStream7EndReadEv+0x30>
  534e74:	e3a03000 	mov	r3, #0	; 0x0
  534e78:	e587a02c 	str	sl, [r7, #44]
  534e7c:	e5c73034 	strb	r3, [r7, #52]
  534e80:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  534e84:	e590a01c 	ldr	sl, [r0, #28]
  534e88:	e5906020 	ldr	r6, [r0, #32]
  534e8c:	e15a0006 	cmp	sl, r6
  534e90:	0a000008 	beq	534eb8 <_ZN11CByteStream7EndReadEv+0x8c>
  534e94:	e59f3070 	ldr	r3, [pc, #112]	; 534f0c <_ZN11CByteStream7EndReadEv+0xe0>
  534e98:	e1a0400a 	mov	r4, sl
  534e9c:	e79f8003 	ldr	r8, [pc, r3]
  534ea0:	e4945004 	ldr	r5, [r4], #4
  534ea4:	e245500c 	sub	r5, r5, #12	; 0xc
  534ea8:	e1550008 	cmp	r5, r8
  534eac:	1a000005 	bne	534ec8 <_ZN11CByteStream7EndReadEv+0x9c>
  534eb0:	e1560004 	cmp	r6, r4
  534eb4:	1afffff9 	bne	534ea0 <_ZN11CByteStream7EndReadEv+0x74>
  534eb8:	e3a03000 	mov	r3, #0	; 0x0
  534ebc:	e587a020 	str	sl, [r7, #32]
  534ec0:	e5c73034 	strb	r3, [r7, #52]
  534ec4:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  534ec8:	e3e01000 	mvn	r1, #0	; 0x0
  534ecc:	e2850008 	add	r0, r5, #8	; 0x8
  534ed0:	eb1d3c02 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  534ed4:	e3500000 	cmp	r0, #0	; 0x0
  534ed8:	cafffff4 	bgt	534eb0 <_ZN11CByteStream7EndReadEv+0x84>
  534edc:	e1a00005 	mov	r0, r5
  534ee0:	ebf95d85 	bl	38c4fc <_Z10GlitchFreePv>
  534ee4:	eafffff1 	b	534eb0 <_ZN11CByteStream7EndReadEv+0x84>
  534ee8:	e3e01000 	mvn	r1, #0	; 0x0
  534eec:	e2850008 	add	r0, r5, #8	; 0x8
  534ef0:	eb1d3bfa 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  534ef4:	e3500000 	cmp	r0, #0	; 0x0
  534ef8:	caffffdb 	bgt	534e6c <_ZN11CByteStream7EndReadEv+0x40>
  534efc:	e1a00005 	mov	r0, r5
  534f00:	ebf95d7d 	bl	38c4fc <_Z10GlitchFreePv>
  534f04:	eaffffd8 	b	534e6c <_ZN11CByteStream7EndReadEv+0x40>
  534f08:	00952588 	.word	0x00952588
  534f0c:	0095307c 	.word	0x0095307c
