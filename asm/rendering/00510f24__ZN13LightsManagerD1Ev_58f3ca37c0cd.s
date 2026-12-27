/* _ZN13LightsManagerD1Ev
 * LightsManager::~LightsManager()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 35310
 * Address: 0x00510f24  Size: 0x148
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:LightsManager; source candidate from embedded path
 * Source file candidate: LightsManager.cpp
 * Section: .text
 * Alias symbol indices: 35310
 * Status: analysis listing
 */

00510f24 <_ZN13LightsManagerD1Ev>:
  510f24:	e92d4ff8 	push	{r3, r4, r5, r6, r7, r8, r9, sl, fp, lr}
  510f28:	e59f3134 	ldr	r3, [pc, #308]	; 511064 <_ZN13LightsManagerD1Ev+0x140>
  510f2c:	e1a09000 	mov	r9, r0
  510f30:	e79f5003 	ldr	r5, [pc, r3]
  510f34:	e5954000 	ldr	r4, [r5]
  510f38:	e3540000 	cmp	r4, #0	; 0x0
  510f3c:	0a000005 	beq	510f58 <_ZN13LightsManagerD1Ev+0x34>
  510f40:	e1a00004 	mov	r0, r4
  510f44:	ebfffff6 	bl	510f24 <_ZN13LightsManagerD1Ev>
  510f48:	e1a00004 	mov	r0, r4
  510f4c:	ebf9edc4 	bl	38c664 <_ZdlPv>
  510f50:	e3a03000 	mov	r3, #0	; 0x0
  510f54:	e5853000 	str	r3, [r5]
  510f58:	e8990500 	ldm	r9, {r8, sl}
  510f5c:	e158000a 	cmp	r8, sl
  510f60:	0a000027 	beq	511004 <_ZN13LightsManagerD1Ev+0xe0>
  510f64:	e59f30fc 	ldr	r3, [pc, #252]	; 511068 <_ZN13LightsManagerD1Ev+0x144>
  510f68:	e79f7003 	ldr	r7, [pc, r3]
  510f6c:	e5984018 	ldr	r4, [r8, #24]
  510f70:	e2886018 	add	r6, r8, #24	; 0x18
  510f74:	e598501c 	ldr	r5, [r8, #28]
  510f78:	e1540005 	cmp	r4, r5
  510f7c:	0a000006 	beq	510f9c <_ZN13LightsManagerD1Ev+0x78>
  510f80:	e5943010 	ldr	r3, [r4, #16]
  510f84:	e28440d8 	add	r4, r4, #216	; 0xd8
  510f88:	e2530000 	subs	r0, r3, #0	; 0x0
  510f8c:	0a000000 	beq	510f94 <_ZN13LightsManagerD1Ev+0x70>
  510f90:	ebf9edb3 	bl	38c664 <_ZdlPv>
  510f94:	e1550004 	cmp	r5, r4
  510f98:	1afffff8 	bne	510f80 <_ZN13LightsManagerD1Ev+0x5c>
  510f9c:	e5960000 	ldr	r0, [r6]
  510fa0:	e3500000 	cmp	r0, #0	; 0x0
  510fa4:	0a000000 	beq	510fac <_ZN13LightsManagerD1Ev+0x88>
  510fa8:	ebf9edad 	bl	38c664 <_ZdlPv>
  510fac:	e598400c 	ldr	r4, [r8, #12]
  510fb0:	e288b00c 	add	fp, r8, #12	; 0xc
  510fb4:	e5986010 	ldr	r6, [r8, #16]
  510fb8:	e1540006 	cmp	r4, r6
  510fbc:	0a000005 	beq	510fd8 <_ZN13LightsManagerD1Ev+0xb4>
  510fc0:	e4945004 	ldr	r5, [r4], #4
  510fc4:	e245500c 	sub	r5, r5, #12	; 0xc
  510fc8:	e1550007 	cmp	r5, r7
  510fcc:	1a000012 	bne	51101c <_ZN13LightsManagerD1Ev+0xf8>
  510fd0:	e1560004 	cmp	r6, r4
  510fd4:	1afffff9 	bne	510fc0 <_ZN13LightsManagerD1Ev+0x9c>
  510fd8:	e59b0000 	ldr	r0, [fp]
  510fdc:	e3500000 	cmp	r0, #0	; 0x0
  510fe0:	0a000000 	beq	510fe8 <_ZN13LightsManagerD1Ev+0xc4>
  510fe4:	ebf9ed9e 	bl	38c664 <_ZdlPv>
  510fe8:	e5984004 	ldr	r4, [r8, #4]
  510fec:	e244400c 	sub	r4, r4, #12	; 0xc
  510ff0:	e1540007 	cmp	r4, r7
  510ff4:	1a000011 	bne	511040 <_ZN13LightsManagerD1Ev+0x11c>
  510ff8:	e2888028 	add	r8, r8, #40	; 0x28
  510ffc:	e15a0008 	cmp	sl, r8
  511000:	1affffd9 	bne	510f6c <_ZN13LightsManagerD1Ev+0x48>
  511004:	e5990000 	ldr	r0, [r9]
  511008:	e3500000 	cmp	r0, #0	; 0x0
  51100c:	0a000000 	beq	511014 <_ZN13LightsManagerD1Ev+0xf0>
  511010:	ebf9ed93 	bl	38c664 <_ZdlPv>
  511014:	e1a00009 	mov	r0, r9
  511018:	e8bd8ff8 	pop	{r3, r4, r5, r6, r7, r8, r9, sl, fp, pc}
  51101c:	e3e01000 	mvn	r1, #0	; 0x0
  511020:	e2850008 	add	r0, r5, #8	; 0x8
  511024:	eb1dcbad 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  511028:	e3500000 	cmp	r0, #0	; 0x0
  51102c:	caffffe7 	bgt	510fd0 <_ZN13LightsManagerD1Ev+0xac>
  511030:	e1a00005 	mov	r0, r5
  511034:	e3a01000 	mov	r1, #0	; 0x0
  511038:	ebf9ecd0 	bl	38c380 <_Z10CustomFreePvi>
  51103c:	eaffffe3 	b	510fd0 <_ZN13LightsManagerD1Ev+0xac>
  511040:	e2840008 	add	r0, r4, #8	; 0x8
  511044:	e3e01000 	mvn	r1, #0	; 0x0
  511048:	eb1dcba4 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  51104c:	e3500000 	cmp	r0, #0	; 0x0
  511050:	caffffe8 	bgt	510ff8 <_ZN13LightsManagerD1Ev+0xd4>
  511054:	e1a00004 	mov	r0, r4
  511058:	e3a01000 	mov	r1, #0	; 0x0
  51105c:	ebf9ecc7 	bl	38c380 <_Z10CustomFreePvi>
  511060:	eaffffe4 	b	510ff8 <_ZN13LightsManagerD1Ev+0xd4>
  511064:	009752e8 	.word	0x009752e8
  511068:	009786f4 	.word	0x009786f4
