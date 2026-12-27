/* _ZN19SunOcclusionManager12RemoveVolumeEi
 * SunOcclusionManager::RemoveVolume(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5748
 * Address: 0x00512ff8  Size: 0x17c
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:SunOcclusionManager; source candidate from embedded path
 * Source file candidate: SunOcclusionManager.cpp
 * Section: .text
 * Alias symbol indices: 5748
 * Status: analysis listing
 */

00512ff8 <_ZN19SunOcclusionManager12RemoveVolumeEi>:
  512ff8:	e92d4070 	push	{r4, r5, r6, lr}
  512ffc:	e1a04000 	mov	r4, r0
  513000:	ebfffff1 	bl	512fcc <_ZNK19SunOcclusionManager9GetVolumeEi>
  513004:	e2505000 	subs	r5, r0, #0	; 0x0
  513008:	08bd8070 	popeq	{r4, r5, r6, pc}
  51300c:	eb0000d6 	bl	51336c <_ZN18SunOcclusionVolumeD1Ev>
  513010:	e1a00005 	mov	r0, r5
  513014:	ebf9e592 	bl	38c664 <_ZdlPv>
  513018:	e594001c 	ldr	r0, [r4, #28]
  51301c:	e5942020 	ldr	r2, [r4, #32]
  513020:	e0601002 	rsb	r1, r0, r2
  513024:	e1a03241 	asr	r3, r1, #4
  513028:	e1a01141 	asr	r1, r1, #2
  51302c:	e3530000 	cmp	r3, #0	; 0x0
  513030:	da000021 	ble	5130bc <_ZN19SunOcclusionManager12RemoveVolumeEi+0xc4>
  513034:	e5901000 	ldr	r1, [r0]
  513038:	e1550001 	cmp	r5, r1
  51303c:	0a000025 	beq	5130d8 <_ZN19SunOcclusionManager12RemoveVolumeEi+0xe0>
  513040:	e590c004 	ldr	ip, [r0, #4]
  513044:	e2801004 	add	r1, r0, #4	; 0x4
  513048:	e155000c 	cmp	r5, ip
  51304c:	0a00002e 	beq	51310c <_ZN19SunOcclusionManager12RemoveVolumeEi+0x114>
  513050:	e591c004 	ldr	ip, [r1, #4]
  513054:	e2811004 	add	r1, r1, #4	; 0x4
  513058:	e155000c 	cmp	r5, ip
  51305c:	0a00002a 	beq	51310c <_ZN19SunOcclusionManager12RemoveVolumeEi+0x114>
  513060:	e591c004 	ldr	ip, [r1, #4]
  513064:	e2811004 	add	r1, r1, #4	; 0x4
  513068:	e155000c 	cmp	r5, ip
  51306c:	1a00000d 	bne	5130a8 <_ZN19SunOcclusionManager12RemoveVolumeEi+0xb0>
  513070:	ea000025 	b	51310c <_ZN19SunOcclusionManager12RemoveVolumeEi+0x114>
  513074:	e5901010 	ldr	r1, [r0, #16]
  513078:	e1550001 	cmp	r5, r1
  51307c:	0a000032 	beq	51314c <_ZN19SunOcclusionManager12RemoveVolumeEi+0x154>
  513080:	e5901014 	ldr	r1, [r0, #20]
  513084:	e1550001 	cmp	r5, r1
  513088:	0a000033 	beq	51315c <_ZN19SunOcclusionManager12RemoveVolumeEi+0x164>
  51308c:	e5901018 	ldr	r1, [r0, #24]
  513090:	e1550001 	cmp	r5, r1
  513094:	0a000033 	beq	513168 <_ZN19SunOcclusionManager12RemoveVolumeEi+0x170>
  513098:	e2800010 	add	r0, r0, #16	; 0x10
  51309c:	e590100c 	ldr	r1, [r0, #12]
  5130a0:	e1550001 	cmp	r5, r1
  5130a4:	0a000017 	beq	513108 <_ZN19SunOcclusionManager12RemoveVolumeEi+0x110>
  5130a8:	e2533001 	subs	r3, r3, #1	; 0x1
  5130ac:	1afffff0 	bne	513074 <_ZN19SunOcclusionManager12RemoveVolumeEi+0x7c>
  5130b0:	e2800010 	add	r0, r0, #16	; 0x10
  5130b4:	e0601002 	rsb	r1, r0, r2
  5130b8:	e1a01141 	asr	r1, r1, #2
  5130bc:	e3510002 	cmp	r1, #2	; 0x2
  5130c0:	0a000019 	beq	51312c <_ZN19SunOcclusionManager12RemoveVolumeEi+0x134>
  5130c4:	e3510003 	cmp	r1, #3	; 0x3
  5130c8:	0a000013 	beq	51311c <_ZN19SunOcclusionManager12RemoveVolumeEi+0x124>
  5130cc:	e3510001 	cmp	r1, #1	; 0x1
  5130d0:	0a000019 	beq	51313c <_ZN19SunOcclusionManager12RemoveVolumeEi+0x144>
  5130d4:	e1a00002 	mov	r0, r2
  5130d8:	e1520000 	cmp	r2, r0
  5130dc:	08bd8070 	popeq	{r4, r5, r6, pc}
  5130e0:	e2801004 	add	r1, r0, #4	; 0x4
  5130e4:	e1520001 	cmp	r2, r1
  5130e8:	0a000003 	beq	5130fc <_ZN19SunOcclusionManager12RemoveVolumeEi+0x104>
  5130ec:	e0612002 	rsb	r2, r1, r2
  5130f0:	e3c22003 	bic	r2, r2, #3	; 0x3
  5130f4:	ebf9754d 	bl	370630 <_ZN3glf11GlobalsBaseD1Ev-0xf18>
  5130f8:	e5941020 	ldr	r1, [r4, #32]
  5130fc:	e2411004 	sub	r1, r1, #4	; 0x4
  513100:	e5841020 	str	r1, [r4, #32]
  513104:	e8bd8070 	pop	{r4, r5, r6, pc}
  513108:	e280100c 	add	r1, r0, #12	; 0xc
  51310c:	e1a00001 	mov	r0, r1
  513110:	e1520000 	cmp	r2, r0
  513114:	1afffff1 	bne	5130e0 <_ZN19SunOcclusionManager12RemoveVolumeEi+0xe8>
  513118:	e8bd8070 	pop	{r4, r5, r6, pc}
  51311c:	e5903000 	ldr	r3, [r0]
  513120:	e1550003 	cmp	r5, r3
  513124:	0affffeb 	beq	5130d8 <_ZN19SunOcclusionManager12RemoveVolumeEi+0xe0>
  513128:	e2800004 	add	r0, r0, #4	; 0x4
  51312c:	e5903000 	ldr	r3, [r0]
  513130:	e1550003 	cmp	r5, r3
  513134:	0affffe7 	beq	5130d8 <_ZN19SunOcclusionManager12RemoveVolumeEi+0xe0>
  513138:	e2800004 	add	r0, r0, #4	; 0x4
  51313c:	e5903000 	ldr	r3, [r0]
  513140:	e1550003 	cmp	r5, r3
  513144:	11a00002 	movne	r0, r2
  513148:	eaffffe2 	b	5130d8 <_ZN19SunOcclusionManager12RemoveVolumeEi+0xe0>
  51314c:	e2800010 	add	r0, r0, #16	; 0x10
  513150:	e1520000 	cmp	r2, r0
  513154:	1affffe1 	bne	5130e0 <_ZN19SunOcclusionManager12RemoveVolumeEi+0xe8>
  513158:	e8bd8070 	pop	{r4, r5, r6, pc}
  51315c:	e2801014 	add	r1, r0, #20	; 0x14
  513160:	e1a00001 	mov	r0, r1
  513164:	eaffffe9 	b	513110 <_ZN19SunOcclusionManager12RemoveVolumeEi+0x118>
  513168:	e2801018 	add	r1, r0, #24	; 0x18
  51316c:	e1a00001 	mov	r0, r1
  513170:	eaffffe6 	b	513110 <_ZN19SunOcclusionManager12RemoveVolumeEi+0x118>
