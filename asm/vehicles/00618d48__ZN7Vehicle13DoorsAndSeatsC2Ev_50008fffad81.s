/* _ZN7Vehicle13DoorsAndSeatsC2Ev
 * Vehicle::DoorsAndSeats::DoorsAndSeats()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10165
 * Address: 0x00618d48  Size: 0x19c
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 10165
 * Status: analysis listing
 */

00618d48 <_ZN7Vehicle13DoorsAndSeatsC2Ev>:
  618d48:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  618d4c:	e59f9178 	ldr	r9, [pc, #376]	; 618ecc <_ZN7Vehicle13DoorsAndSeatsC2Ev+0x184>
  618d50:	e59f1178 	ldr	r1, [pc, #376]	; 618ed0 <_ZN7Vehicle13DoorsAndSeatsC2Ev+0x188>
  618d54:	e24ddd11 	sub	sp, sp, #1088	; 0x440
  618d58:	e24dd004 	sub	sp, sp, #4	; 0x4
  618d5c:	e08f9009 	add	r9, pc, r9
  618d60:	e28d3020 	add	r3, sp, #32	; 0x20
  618d64:	e28d8010 	add	r8, sp, #16	; 0x10
  618d68:	e2433004 	sub	r3, r3, #4	; 0x4
  618d6c:	e58d3000 	str	r3, [sp]
  618d70:	e7993001 	ldr	r3, [r9, r1]
  618d74:	e1a07000 	mov	r7, r0
  618d78:	e58d1004 	str	r1, [sp, #4]
  618d7c:	e3a02001 	mov	r2, #1	; 0x1
  618d80:	e59f114c 	ldr	r1, [pc, #332]	; 618ed4 <_ZN7Vehicle13DoorsAndSeatsC2Ev+0x18c>
  618d84:	e2488004 	sub	r8, r8, #4	; 0x4
  618d88:	e5933000 	ldr	r3, [r3]
  618d8c:	e08f1001 	add	r1, pc, r1
  618d90:	e59d0000 	ldr	r0, [sp]
  618d94:	e59fa13c 	ldr	sl, [pc, #316]	; 618ed8 <_ZN7Vehicle13DoorsAndSeatsC2Ev+0x190>
  618d98:	e58d343c 	str	r3, [sp, #1084]
  618d9c:	ebfc7525 	bl	536238 <_ZN9ResStreamC1EPKci>
  618da0:	e59d1000 	ldr	r1, [sp]
  618da4:	e3a02000 	mov	r2, #0	; 0x0
  618da8:	e1a00008 	mov	r0, r8
  618dac:	e08fa00a 	add	sl, pc, sl
  618db0:	ebfc712d 	bl	53526c <_ZN10DataStreamC1ER6StreamNS_6endianE>
  618db4:	e1a00008 	mov	r0, r8
  618db8:	ebfc718a 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  618dbc:	e3a03002 	mov	r3, #2	; 0x2
  618dc0:	e1a0100a 	mov	r1, sl
  618dc4:	e3002123 	movw	r2, #291	; 0x123
  618dc8:	e5870000 	str	r0, [r7]
  618dcc:	e1a00100 	lsl	r0, r0, #2
  618dd0:	ebf5cd35 	bl	38c2ac <_Z11CustomAllocjPKcii>
  618dd4:	e5973000 	ldr	r3, [r7]
  618dd8:	e3530000 	cmp	r3, #0	; 0x0
  618ddc:	e5870004 	str	r0, [r7, #4]
  618de0:	da000024 	ble	618e78 <_ZN7Vehicle13DoorsAndSeatsC2Ev+0x130>
  618de4:	e59f30f0 	ldr	r3, [pc, #240]	; 618edc <_ZN7Vehicle13DoorsAndSeatsC2Ev+0x194>
  618de8:	e3a05000 	mov	r5, #0	; 0x0
  618dec:	e1a04005 	mov	r4, r5
  618df0:	e7996003 	ldr	r6, [r9, r3]
  618df4:	e286600c 	add	r6, r6, #12	; 0xc
  618df8:	e3a03001 	mov	r3, #1	; 0x1
  618dfc:	e1a0100a 	mov	r1, sl
  618e00:	e3002127 	movw	r2, #295	; 0x127
  618e04:	e3a00048 	mov	r0, #72	; 0x48
  618e08:	ebf5cd27 	bl	38c2ac <_Z11CustomAllocjPKcii>
  618e0c:	e1a01008 	mov	r1, r8
  618e10:	e5804000 	str	r4, [r0]
  618e14:	e1a0b000 	mov	fp, r0
  618e18:	e5804004 	str	r4, [r0, #4]
  618e1c:	e5804008 	str	r4, [r0, #8]
  618e20:	e580600c 	str	r6, [r0, #12]
  618e24:	e5804010 	str	r4, [r0, #16]
  618e28:	e5804014 	str	r4, [r0, #20]
  618e2c:	e5804018 	str	r4, [r0, #24]
  618e30:	e580601c 	str	r6, [r0, #28]
  618e34:	e5804020 	str	r4, [r0, #32]
  618e38:	e5804024 	str	r4, [r0, #36]
  618e3c:	e5804028 	str	r4, [r0, #40]
  618e40:	e580602c 	str	r6, [r0, #44]
  618e44:	e5804030 	str	r4, [r0, #48]
  618e48:	e5804034 	str	r4, [r0, #52]
  618e4c:	e5804038 	str	r4, [r0, #56]
  618e50:	e580403c 	str	r4, [r0, #60]
  618e54:	e5804040 	str	r4, [r0, #64]
  618e58:	e5804044 	str	r4, [r0, #68]
  618e5c:	ebfffd19 	bl	6182c8 <_ZN7Structs13DoorsAndSeats4ReadER10DataStream>
  618e60:	e5973004 	ldr	r3, [r7, #4]
  618e64:	e783b105 	str	fp, [r3, r5, lsl #2]
  618e68:	e2855001 	add	r5, r5, #1	; 0x1
  618e6c:	e5973000 	ldr	r3, [r7]
  618e70:	e1530005 	cmp	r3, r5
  618e74:	caffffdf 	bgt	618df8 <_ZN7Vehicle13DoorsAndSeatsC2Ev+0xb0>
  618e78:	e1a00008 	mov	r0, r8
  618e7c:	ebfc7550 	bl	5363c4 <_ZN6Stream5CloseEv>
  618e80:	e59d0000 	ldr	r0, [sp]
  618e84:	ebfc662c 	bl	53273c <_ZN12BufferStream5CloseEv>
  618e88:	e59f3050 	ldr	r3, [pc, #80]	; 618ee0 <_ZN7Vehicle13DoorsAndSeatsC2Ev+0x198>
  618e8c:	e59d0000 	ldr	r0, [sp]
  618e90:	e7993003 	ldr	r3, [r9, r3]
  618e94:	e2833008 	add	r3, r3, #8	; 0x8
  618e98:	e58d300c 	str	r3, [sp, #12]
  618e9c:	ebfc7518 	bl	536304 <_ZN9ResStreamD1Ev>
  618ea0:	e59d2004 	ldr	r2, [sp, #4]
  618ea4:	e1a00007 	mov	r0, r7
  618ea8:	e7993002 	ldr	r3, [r9, r2]
  618eac:	e59d243c 	ldr	r2, [sp, #1084]
  618eb0:	e5933000 	ldr	r3, [r3]
  618eb4:	e1520003 	cmp	r2, r3
  618eb8:	1a000002 	bne	618ec8 <_ZN7Vehicle13DoorsAndSeatsC2Ev+0x180>
  618ebc:	e28dd044 	add	sp, sp, #68	; 0x44
  618ec0:	e28ddb01 	add	sp, sp, #1024	; 0x400
  618ec4:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  618ec8:	ebf55ed7 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  618ecc:	0086c748 	.word	0x0086c748
  618ed0:	00004038 	.word	0x00004038
  618ed4:	0073c4a0 	.word	0x0073c4a0
  618ed8:	0073c49c 	.word	0x0073c49c
  618edc:	000041b8 	.word	0x000041b8
  618ee0:	00003058 	.word	0x00003058
