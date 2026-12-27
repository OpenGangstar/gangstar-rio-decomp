/* _ZN13PlayerCustomsC1EP6Player
 * PlayerCustoms::PlayerCustoms(Player*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29780
 * Address: 0x00487f54  Size: 0x12c
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:PlayerCustoms
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 29780
 * Status: analysis listing
 */

00487f54 <_ZN13PlayerCustomsC1EP6Player>:
  487f54:	e92d4070 	push	{r4, r5, r6, lr}
  487f58:	e1a04000 	mov	r4, r0
  487f5c:	e3a05000 	mov	r5, #0	; 0x0
  487f60:	e3a00010 	mov	r0, #16	; 0x10
  487f64:	e5845000 	str	r5, [r4]
  487f68:	e1a06001 	mov	r6, r1
  487f6c:	e5845004 	str	r5, [r4, #4]
  487f70:	e5845008 	str	r5, [r4, #8]
  487f74:	e584500c 	str	r5, [r4, #12]
  487f78:	ebfc10fa 	bl	38c368 <_Z11CustomAllocj>
  487f7c:	e1500005 	cmp	r0, r5
  487f80:	e2803010 	add	r3, r0, #16	; 0x10
  487f84:	e5840004 	str	r0, [r4, #4]
  487f88:	e5840008 	str	r0, [r4, #8]
  487f8c:	e584300c 	str	r3, [r4, #12]
  487f90:	0a00002b 	beq	488044 <_ZN13PlayerCustomsC1EP6Player+0xf0>
  487f94:	e4805004 	str	r5, [r0], #4
  487f98:	e1500005 	cmp	r0, r5
  487f9c:	0a00002f 	beq	488060 <_ZN13PlayerCustomsC1EP6Player+0x10c>
  487fa0:	e3a03000 	mov	r3, #0	; 0x0
  487fa4:	e4803004 	str	r3, [r0], #4
  487fa8:	e1500003 	cmp	r0, r3
  487fac:	0a000029 	beq	488058 <_ZN13PlayerCustomsC1EP6Player+0x104>
  487fb0:	e3a03000 	mov	r3, #0	; 0x0
  487fb4:	e4803004 	str	r3, [r0], #4
  487fb8:	e1500003 	cmp	r0, r3
  487fbc:	0a000001 	beq	487fc8 <_ZN13PlayerCustomsC1EP6Player+0x74>
  487fc0:	e3a03000 	mov	r3, #0	; 0x0
  487fc4:	e5803000 	str	r3, [r0]
  487fc8:	e594200c 	ldr	r2, [r4, #12]
  487fcc:	e3073aec 	movw	r3, #31468	; 0x7aec
  487fd0:	e3403001 	movt	r3, #1	; 0x1
  487fd4:	e3560000 	cmp	r6, #0	; 0x0
  487fd8:	e5842008 	str	r2, [r4, #8]
  487fdc:	e59f2094 	ldr	r2, [pc, #148]	; 488078 <_ZN13PlayerCustomsC1EP6Player+0x124>
  487fe0:	e79f2002 	ldr	r2, [pc, r2]
  487fe4:	e5922000 	ldr	r2, [r2]
  487fe8:	e7923003 	ldr	r3, [r2, r3]
  487fec:	e5843030 	str	r3, [r4, #48]
  487ff0:	0a00001c 	beq	488068 <_ZN13PlayerCustomsC1EP6Player+0x114>
  487ff4:	e5942004 	ldr	r2, [r4, #4]
  487ff8:	e3a03000 	mov	r3, #0	; 0x0
  487ffc:	e5846034 	str	r6, [r4, #52]
  488000:	e1a00004 	mov	r0, r4
  488004:	e5843010 	str	r3, [r4, #16]
  488008:	e5843020 	str	r3, [r4, #32]
  48800c:	e5843014 	str	r3, [r4, #20]
  488010:	e5843024 	str	r3, [r4, #36]
  488014:	e5843018 	str	r3, [r4, #24]
  488018:	e5843028 	str	r3, [r4, #40]
  48801c:	e584301c 	str	r3, [r4, #28]
  488020:	e584302c 	str	r3, [r4, #44]
  488024:	e5823000 	str	r3, [r2]
  488028:	e5942004 	ldr	r2, [r4, #4]
  48802c:	e5823004 	str	r3, [r2, #4]
  488030:	e5942004 	ldr	r2, [r4, #4]
  488034:	e5823008 	str	r3, [r2, #8]
  488038:	e5942004 	ldr	r2, [r4, #4]
  48803c:	e582300c 	str	r3, [r2, #12]
  488040:	e8bd8070 	pop	{r4, r5, r6, pc}
  488044:	e3a00004 	mov	r0, #4	; 0x4
  488048:	e3a03000 	mov	r3, #0	; 0x0
  48804c:	e4803004 	str	r3, [r0], #4
  488050:	e1500003 	cmp	r0, r3
  488054:	1affffd5 	bne	487fb0 <_ZN13PlayerCustomsC1EP6Player+0x5c>
  488058:	e3a00004 	mov	r0, #4	; 0x4
  48805c:	eaffffd7 	b	487fc0 <_ZN13PlayerCustomsC1EP6Player+0x6c>
  488060:	e3a00004 	mov	r0, #4	; 0x4
  488064:	eaffffd1 	b	487fb0 <_ZN13PlayerCustomsC1EP6Player+0x5c>
  488068:	e59f300c 	ldr	r3, [pc, #12]	; 48807c <_ZN13PlayerCustomsC1EP6Player+0x128>
  48806c:	e79f3003 	ldr	r3, [pc, r3]
  488070:	e5936000 	ldr	r6, [r3]
  488074:	eaffffde 	b	487ff4 <_ZN13PlayerCustomsC1EP6Player+0xa0>
  488078:	00a01ca4 	.word	0x00a01ca4
  48807c:	00a00b80 	.word	0x00a00b80
