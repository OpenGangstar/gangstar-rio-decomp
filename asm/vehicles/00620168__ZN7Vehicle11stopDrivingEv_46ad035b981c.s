/* _ZN7Vehicle11stopDrivingEv
 * Vehicle::stopDriving()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5273
 * Address: 0x00620168  Size: 0x160
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 5273
 * Status: analysis listing
 */

00620168 <_ZN7Vehicle11stopDrivingEv>:
  620168:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  62016c:	e1a04000 	mov	r4, r0
  620170:	e5903000 	ldr	r3, [r0]
  620174:	e24dd014 	sub	sp, sp, #20	; 0x14
  620178:	e3a01000 	mov	r1, #0	; 0x0
  62017c:	e1a0e00f 	mov	lr, pc
  620180:	e593f180 	ldr	pc, [r3, #384]
  620184:	e5943000 	ldr	r3, [r4]
  620188:	e1a00004 	mov	r0, r4
  62018c:	e1a0e00f 	mov	lr, pc
  620190:	e593f18c 	ldr	pc, [r3, #396]
  620194:	e3500000 	cmp	r0, #0	; 0x0
  620198:	1a000042 	bne	6202a8 <_ZN7Vehicle11stopDrivingEv+0x140>
  62019c:	e28d5004 	add	r5, sp, #4	; 0x4
  6201a0:	e1a01004 	mov	r1, r4
  6201a4:	e1a00005 	mov	r0, r5
  6201a8:	e5943000 	ldr	r3, [r4]
  6201ac:	e1a0e00f 	mov	lr, pc
  6201b0:	e593f06c 	ldr	pc, [r3, #108]
  6201b4:	e1a00004 	mov	r0, r4
  6201b8:	e1a01005 	mov	r1, r5
  6201bc:	e3a02001 	mov	r2, #1	; 0x1
  6201c0:	eb0000de 	bl	620540 <_ZN7Vehicle16_updateNPCEngineERKN6glitch4core8vector3dIfEEi>
  6201c4:	e59422dc 	ldr	r2, [r4, #732]
  6201c8:	e3520000 	cmp	r2, #0	; 0x0
  6201cc:	da000010 	ble	620214 <_ZN7Vehicle11stopDrivingEv+0xac>
  6201d0:	e3a05000 	mov	r5, #0	; 0x0
  6201d4:	e1a06005 	mov	r6, r5
  6201d8:	e59432e0 	ldr	r3, [r4, #736]
  6201dc:	e3a01000 	mov	r1, #0	; 0x0
  6201e0:	e2866001 	add	r6, r6, #1	; 0x1
  6201e4:	e0833005 	add	r3, r3, r5
  6201e8:	e2855050 	add	r5, r5, #80	; 0x50
  6201ec:	e5933004 	ldr	r3, [r3, #4]
  6201f0:	e1530001 	cmp	r3, r1
  6201f4:	e1a00003 	mov	r0, r3
  6201f8:	0a000003 	beq	62020c <_ZN7Vehicle11stopDrivingEv+0xa4>
  6201fc:	e5933000 	ldr	r3, [r3]
  620200:	e1a0e00f 	mov	lr, pc
  620204:	e593f054 	ldr	pc, [r3, #84]
  620208:	e59422dc 	ldr	r2, [r4, #732]
  62020c:	e1560002 	cmp	r6, r2
  620210:	bafffff0 	blt	6201d8 <_ZN7Vehicle11stopDrivingEv+0x70>
  620214:	e1a00004 	mov	r0, r4
  620218:	ebfffe74 	bl	61fbf0 <_ZNK7Vehicle13isPlayerInCarEv>
  62021c:	e3500000 	cmp	r0, #0	; 0x0
  620220:	0a000017 	beq	620284 <_ZN7Vehicle11stopDrivingEv+0x11c>
  620224:	e59422dc 	ldr	r2, [r4, #732]
  620228:	e3520000 	cmp	r2, #0	; 0x0
  62022c:	da000014 	ble	620284 <_ZN7Vehicle11stopDrivingEv+0x11c>
  620230:	e3a05000 	mov	r5, #0	; 0x0
  620234:	e1a06005 	mov	r6, r5
  620238:	e1a07005 	mov	r7, r5
  62023c:	e59432e0 	ldr	r3, [r4, #736]
  620240:	e2866001 	add	r6, r6, #1	; 0x1
  620244:	e0833005 	add	r3, r3, r5
  620248:	e5933044 	ldr	r3, [r3, #68]
  62024c:	e3530000 	cmp	r3, #0	; 0x0
  620250:	0a000008 	beq	620278 <_ZN7Vehicle11stopDrivingEv+0x110>
  620254:	ebf61f09 	bl	3a7e80 <_ZN9GS3DStuff11GetTrailMgrEv>
  620258:	e59432e0 	ldr	r3, [r4, #736]
  62025c:	e0833005 	add	r3, r3, r5
  620260:	e5931044 	ldr	r1, [r3, #68]
  620264:	ebf91723 	bl	465ef8 <_ZN8TrailMgr9FreeTrailEP5Trail>
  620268:	e59432e0 	ldr	r3, [r4, #736]
  62026c:	e0833005 	add	r3, r3, r5
  620270:	e5837044 	str	r7, [r3, #68]
  620274:	e59422dc 	ldr	r2, [r4, #732]
  620278:	e1560002 	cmp	r6, r2
  62027c:	e2855050 	add	r5, r5, #80	; 0x50
  620280:	baffffed 	blt	62023c <_ZN7Vehicle11stopDrivingEv+0xd4>
  620284:	e5943518 	ldr	r3, [r4, #1304]
  620288:	eddf7a0d 	flds	s15, [pc, #52]
  62028c:	edc47a25 	fsts	s15, [r4, #148]
  620290:	edc47a23 	fsts	s15, [r4, #140]
  620294:	e3c33010 	bic	r3, r3, #16	; 0x10
  620298:	edc47a22 	fsts	s15, [r4, #136]
  62029c:	e5843518 	str	r3, [r4, #1304]
  6202a0:	e28dd014 	add	sp, sp, #20	; 0x14
  6202a4:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  6202a8:	e1a00004 	mov	r0, r4
  6202ac:	ebfffe4f 	bl	61fbf0 <_ZNK7Vehicle13isPlayerInCarEv>
  6202b0:	e3500000 	cmp	r0, #0	; 0x0
  6202b4:	0affffb8 	beq	62019c <_ZN7Vehicle11stopDrivingEv+0x34>
  6202b8:	e3a03000 	mov	r3, #0	; 0x0
  6202bc:	e5c437e0 	strb	r3, [r4, #2016]
  6202c0:	eaffffbf 	b	6201c4 <_ZN7Vehicle11stopDrivingEv+0x5c>
  6202c4:	00000000 	.word	0x00000000
