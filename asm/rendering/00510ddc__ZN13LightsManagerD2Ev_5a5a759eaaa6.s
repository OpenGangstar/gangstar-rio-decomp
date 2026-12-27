/* _ZN13LightsManagerD2Ev
 * LightsManager::~LightsManager()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24191
 * Address: 0x00510ddc  Size: 0x148
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:LightsManager; source candidate from embedded path
 * Source file candidate: LightsManager.cpp
 * Section: .text
 * Alias symbol indices: 24191
 * Status: analysis listing
 */

00510ddc <_ZN13LightsManagerD2Ev>:
  510ddc:	e92d4ff8 	push	{r3, r4, r5, r6, r7, r8, r9, sl, fp, lr}
  510de0:	e59f3134 	ldr	r3, [pc, #308]	; 510f1c <_ZN13LightsManagerD2Ev+0x140>
  510de4:	e1a09000 	mov	r9, r0
  510de8:	e79f5003 	ldr	r5, [pc, r3]
  510dec:	e5954000 	ldr	r4, [r5]
  510df0:	e3540000 	cmp	r4, #0	; 0x0
  510df4:	0a000005 	beq	510e10 <_ZN13LightsManagerD2Ev+0x34>
  510df8:	e1a00004 	mov	r0, r4
  510dfc:	eb000048 	bl	510f24 <_ZN13LightsManagerD1Ev>
  510e00:	e1a00004 	mov	r0, r4
  510e04:	ebf9ee16 	bl	38c664 <_ZdlPv>
  510e08:	e3a03000 	mov	r3, #0	; 0x0
  510e0c:	e5853000 	str	r3, [r5]
  510e10:	e8990500 	ldm	r9, {r8, sl}
  510e14:	e158000a 	cmp	r8, sl
  510e18:	0a000027 	beq	510ebc <_ZN13LightsManagerD2Ev+0xe0>
  510e1c:	e59f30fc 	ldr	r3, [pc, #252]	; 510f20 <_ZN13LightsManagerD2Ev+0x144>
  510e20:	e79f7003 	ldr	r7, [pc, r3]
  510e24:	e5984018 	ldr	r4, [r8, #24]
  510e28:	e2886018 	add	r6, r8, #24	; 0x18
  510e2c:	e598501c 	ldr	r5, [r8, #28]
  510e30:	e1540005 	cmp	r4, r5
  510e34:	0a000006 	beq	510e54 <_ZN13LightsManagerD2Ev+0x78>
  510e38:	e5943010 	ldr	r3, [r4, #16]
  510e3c:	e28440d8 	add	r4, r4, #216	; 0xd8
  510e40:	e2530000 	subs	r0, r3, #0	; 0x0
  510e44:	0a000000 	beq	510e4c <_ZN13LightsManagerD2Ev+0x70>
  510e48:	ebf9ee05 	bl	38c664 <_ZdlPv>
  510e4c:	e1550004 	cmp	r5, r4
  510e50:	1afffff8 	bne	510e38 <_ZN13LightsManagerD2Ev+0x5c>
  510e54:	e5960000 	ldr	r0, [r6]
  510e58:	e3500000 	cmp	r0, #0	; 0x0
  510e5c:	0a000000 	beq	510e64 <_ZN13LightsManagerD2Ev+0x88>
  510e60:	ebf9edff 	bl	38c664 <_ZdlPv>
  510e64:	e598400c 	ldr	r4, [r8, #12]
  510e68:	e288b00c 	add	fp, r8, #12	; 0xc
  510e6c:	e5986010 	ldr	r6, [r8, #16]
  510e70:	e1540006 	cmp	r4, r6
  510e74:	0a000005 	beq	510e90 <_ZN13LightsManagerD2Ev+0xb4>
  510e78:	e4945004 	ldr	r5, [r4], #4
  510e7c:	e245500c 	sub	r5, r5, #12	; 0xc
  510e80:	e1550007 	cmp	r5, r7
  510e84:	1a000012 	bne	510ed4 <_ZN13LightsManagerD2Ev+0xf8>
  510e88:	e1560004 	cmp	r6, r4
  510e8c:	1afffff9 	bne	510e78 <_ZN13LightsManagerD2Ev+0x9c>
  510e90:	e59b0000 	ldr	r0, [fp]
  510e94:	e3500000 	cmp	r0, #0	; 0x0
  510e98:	0a000000 	beq	510ea0 <_ZN13LightsManagerD2Ev+0xc4>
  510e9c:	ebf9edf0 	bl	38c664 <_ZdlPv>
  510ea0:	e5984004 	ldr	r4, [r8, #4]
  510ea4:	e244400c 	sub	r4, r4, #12	; 0xc
  510ea8:	e1540007 	cmp	r4, r7
  510eac:	1a000011 	bne	510ef8 <_ZN13LightsManagerD2Ev+0x11c>
  510eb0:	e2888028 	add	r8, r8, #40	; 0x28
  510eb4:	e15a0008 	cmp	sl, r8
  510eb8:	1affffd9 	bne	510e24 <_ZN13LightsManagerD2Ev+0x48>
  510ebc:	e5990000 	ldr	r0, [r9]
  510ec0:	e3500000 	cmp	r0, #0	; 0x0
  510ec4:	0a000000 	beq	510ecc <_ZN13LightsManagerD2Ev+0xf0>
  510ec8:	ebf9ede5 	bl	38c664 <_ZdlPv>
  510ecc:	e1a00009 	mov	r0, r9
  510ed0:	e8bd8ff8 	pop	{r3, r4, r5, r6, r7, r8, r9, sl, fp, pc}
  510ed4:	e3e01000 	mvn	r1, #0	; 0x0
  510ed8:	e2850008 	add	r0, r5, #8	; 0x8
  510edc:	eb1dcbff 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  510ee0:	e3500000 	cmp	r0, #0	; 0x0
  510ee4:	caffffe7 	bgt	510e88 <_ZN13LightsManagerD2Ev+0xac>
  510ee8:	e1a00005 	mov	r0, r5
  510eec:	e3a01000 	mov	r1, #0	; 0x0
  510ef0:	ebf9ed22 	bl	38c380 <_Z10CustomFreePvi>
  510ef4:	eaffffe3 	b	510e88 <_ZN13LightsManagerD2Ev+0xac>
  510ef8:	e2840008 	add	r0, r4, #8	; 0x8
  510efc:	e3e01000 	mvn	r1, #0	; 0x0
  510f00:	eb1dcbf6 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  510f04:	e3500000 	cmp	r0, #0	; 0x0
  510f08:	caffffe8 	bgt	510eb0 <_ZN13LightsManagerD2Ev+0xd4>
  510f0c:	e1a00004 	mov	r0, r4
  510f10:	e3a01000 	mov	r1, #0	; 0x0
  510f14:	ebf9ed19 	bl	38c380 <_Z10CustomFreePvi>
  510f18:	eaffffe4 	b	510eb0 <_ZN13LightsManagerD2Ev+0xd4>
  510f1c:	00975430 	.word	0x00975430
  510f20:	0097883c 	.word	0x0097883c
