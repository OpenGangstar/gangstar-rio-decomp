/* _ZN7Vehicle13DoorsAndSeatsC1Ev
 * Vehicle::DoorsAndSeats::DoorsAndSeats()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 11654
 * Address: 0x00618ee4  Size: 0x19c
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 11654
 * Status: analysis listing
 */

00618ee4 <_ZN7Vehicle13DoorsAndSeatsC1Ev>:
  618ee4:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  618ee8:	e59f9178 	ldr	r9, [pc, #376]	; 619068 <_ZN7Vehicle13DoorsAndSeatsC1Ev+0x184>
  618eec:	e59f1178 	ldr	r1, [pc, #376]	; 61906c <_ZN7Vehicle13DoorsAndSeatsC1Ev+0x188>
  618ef0:	e24ddd11 	sub	sp, sp, #1088	; 0x440
  618ef4:	e24dd004 	sub	sp, sp, #4	; 0x4
  618ef8:	e08f9009 	add	r9, pc, r9
  618efc:	e28d3020 	add	r3, sp, #32	; 0x20
  618f00:	e28d8010 	add	r8, sp, #16	; 0x10
  618f04:	e2433004 	sub	r3, r3, #4	; 0x4
  618f08:	e58d3000 	str	r3, [sp]
  618f0c:	e7993001 	ldr	r3, [r9, r1]
  618f10:	e1a07000 	mov	r7, r0
  618f14:	e58d1004 	str	r1, [sp, #4]
  618f18:	e3a02001 	mov	r2, #1	; 0x1
  618f1c:	e59f114c 	ldr	r1, [pc, #332]	; 619070 <_ZN7Vehicle13DoorsAndSeatsC1Ev+0x18c>
  618f20:	e2488004 	sub	r8, r8, #4	; 0x4
  618f24:	e5933000 	ldr	r3, [r3]
  618f28:	e08f1001 	add	r1, pc, r1
  618f2c:	e59d0000 	ldr	r0, [sp]
  618f30:	e59fa13c 	ldr	sl, [pc, #316]	; 619074 <_ZN7Vehicle13DoorsAndSeatsC1Ev+0x190>
  618f34:	e58d343c 	str	r3, [sp, #1084]
  618f38:	ebfc74be 	bl	536238 <_ZN9ResStreamC1EPKci>
  618f3c:	e59d1000 	ldr	r1, [sp]
  618f40:	e3a02000 	mov	r2, #0	; 0x0
  618f44:	e1a00008 	mov	r0, r8
  618f48:	e08fa00a 	add	sl, pc, sl
  618f4c:	ebfc70c6 	bl	53526c <_ZN10DataStreamC1ER6StreamNS_6endianE>
  618f50:	e1a00008 	mov	r0, r8
  618f54:	ebfc7123 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  618f58:	e3a03002 	mov	r3, #2	; 0x2
  618f5c:	e1a0100a 	mov	r1, sl
  618f60:	e3002123 	movw	r2, #291	; 0x123
  618f64:	e5870000 	str	r0, [r7]
  618f68:	e1a00100 	lsl	r0, r0, #2
  618f6c:	ebf5ccce 	bl	38c2ac <_Z11CustomAllocjPKcii>
  618f70:	e5973000 	ldr	r3, [r7]
  618f74:	e3530000 	cmp	r3, #0	; 0x0
  618f78:	e5870004 	str	r0, [r7, #4]
  618f7c:	da000024 	ble	619014 <_ZN7Vehicle13DoorsAndSeatsC1Ev+0x130>
  618f80:	e59f30f0 	ldr	r3, [pc, #240]	; 619078 <_ZN7Vehicle13DoorsAndSeatsC1Ev+0x194>
  618f84:	e3a05000 	mov	r5, #0	; 0x0
  618f88:	e1a04005 	mov	r4, r5
  618f8c:	e7996003 	ldr	r6, [r9, r3]
  618f90:	e286600c 	add	r6, r6, #12	; 0xc
  618f94:	e3a03001 	mov	r3, #1	; 0x1
  618f98:	e1a0100a 	mov	r1, sl
  618f9c:	e3002127 	movw	r2, #295	; 0x127
  618fa0:	e3a00048 	mov	r0, #72	; 0x48
  618fa4:	ebf5ccc0 	bl	38c2ac <_Z11CustomAllocjPKcii>
  618fa8:	e1a01008 	mov	r1, r8
  618fac:	e5804000 	str	r4, [r0]
  618fb0:	e1a0b000 	mov	fp, r0
  618fb4:	e5804004 	str	r4, [r0, #4]
  618fb8:	e5804008 	str	r4, [r0, #8]
  618fbc:	e580600c 	str	r6, [r0, #12]
  618fc0:	e5804010 	str	r4, [r0, #16]
  618fc4:	e5804014 	str	r4, [r0, #20]
  618fc8:	e5804018 	str	r4, [r0, #24]
  618fcc:	e580601c 	str	r6, [r0, #28]
  618fd0:	e5804020 	str	r4, [r0, #32]
  618fd4:	e5804024 	str	r4, [r0, #36]
  618fd8:	e5804028 	str	r4, [r0, #40]
  618fdc:	e580602c 	str	r6, [r0, #44]
  618fe0:	e5804030 	str	r4, [r0, #48]
  618fe4:	e5804034 	str	r4, [r0, #52]
  618fe8:	e5804038 	str	r4, [r0, #56]
  618fec:	e580403c 	str	r4, [r0, #60]
  618ff0:	e5804040 	str	r4, [r0, #64]
  618ff4:	e5804044 	str	r4, [r0, #68]
  618ff8:	ebfffcb2 	bl	6182c8 <_ZN7Structs13DoorsAndSeats4ReadER10DataStream>
  618ffc:	e5973004 	ldr	r3, [r7, #4]
  619000:	e783b105 	str	fp, [r3, r5, lsl #2]
  619004:	e2855001 	add	r5, r5, #1	; 0x1
  619008:	e5973000 	ldr	r3, [r7]
  61900c:	e1530005 	cmp	r3, r5
  619010:	caffffdf 	bgt	618f94 <_ZN7Vehicle13DoorsAndSeatsC1Ev+0xb0>
  619014:	e1a00008 	mov	r0, r8
  619018:	ebfc74e9 	bl	5363c4 <_ZN6Stream5CloseEv>
  61901c:	e59d0000 	ldr	r0, [sp]
  619020:	ebfc65c5 	bl	53273c <_ZN12BufferStream5CloseEv>
  619024:	e59f3050 	ldr	r3, [pc, #80]	; 61907c <_ZN7Vehicle13DoorsAndSeatsC1Ev+0x198>
  619028:	e59d0000 	ldr	r0, [sp]
  61902c:	e7993003 	ldr	r3, [r9, r3]
  619030:	e2833008 	add	r3, r3, #8	; 0x8
  619034:	e58d300c 	str	r3, [sp, #12]
  619038:	ebfc74b1 	bl	536304 <_ZN9ResStreamD1Ev>
  61903c:	e59d2004 	ldr	r2, [sp, #4]
  619040:	e1a00007 	mov	r0, r7
  619044:	e7993002 	ldr	r3, [r9, r2]
  619048:	e59d243c 	ldr	r2, [sp, #1084]
  61904c:	e5933000 	ldr	r3, [r3]
  619050:	e1520003 	cmp	r2, r3
  619054:	1a000002 	bne	619064 <_ZN7Vehicle13DoorsAndSeatsC1Ev+0x180>
  619058:	e28dd044 	add	sp, sp, #68	; 0x44
  61905c:	e28ddb01 	add	sp, sp, #1024	; 0x400
  619060:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  619064:	ebf55e70 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  619068:	0086c5ac 	.word	0x0086c5ac
  61906c:	00004038 	.word	0x00004038
  619070:	0073c304 	.word	0x0073c304
  619074:	0073c300 	.word	0x0073c300
  619078:	000041b8 	.word	0x000041b8
  61907c:	00003058 	.word	0x00003058
