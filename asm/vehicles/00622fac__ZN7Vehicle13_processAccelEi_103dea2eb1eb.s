/* _ZN7Vehicle13_processAccelEi
 * Vehicle::_processAccel(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 35718
 * Address: 0x00622fac  Size: 0x2a8
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 35718
 * Status: analysis listing
 */

00622fac <_ZN7Vehicle13_processAccelEi>:
  622fac:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  622fb0:	ed2d8b02 	vstmdb	sp!, {d8}
  622fb4:	e59032c4 	ldr	r3, [r0, #708]
  622fb8:	ee081a10 	fmsr	s16, r1
  622fbc:	e1a04000 	mov	r4, r0
  622fc0:	e3530003 	cmp	r3, #3	; 0x3
  622fc4:	0a00008f 	beq	623208 <_ZN7Vehicle13_processAccelEi+0x25c>
  622fc8:	e59024e8 	ldr	r2, [r0, #1256]
  622fcc:	e59f3270 	ldr	r3, [pc, #624]	; 623244 <_ZN7Vehicle13_processAccelEi+0x298>
  622fd0:	e1a01282 	lsl	r1, r2, #5
  622fd4:	e1a02102 	lsl	r2, r2, #2
  622fd8:	e08f3003 	add	r3, pc, r3
  622fdc:	e0620001 	rsb	r0, r2, r1
  622fe0:	e0835000 	add	r5, r3, r0
  622fe4:	e793c000 	ldr	ip, [r3, r0]
  622fe8:	e35c0001 	cmp	ip, #1	; 0x1
  622fec:	9a000069 	bls	623198 <_ZN7Vehicle13_processAccelEi+0x1ec>
  622ff0:	e59f0250 	ldr	r0, [pc, #592]	; 623248 <_ZN7Vehicle13_processAccelEi+0x29c>
  622ff4:	e0627001 	rsb	r7, r2, r1
  622ff8:	e5943530 	ldr	r3, [r4, #1328]
  622ffc:	edd47ab9 	flds	s15, [r4, #740]
  623000:	e08f0000 	add	r0, pc, r0
  623004:	e3730001 	cmn	r3, #1	; 0x1
  623008:	13530001 	cmpne	r3, #1	; 0x1
  62300c:	e0800007 	add	r0, r0, r7
  623010:	12435001 	subne	r5, r3, #1	; 0x1
  623014:	03a05000 	moveq	r5, #0	; 0x0
  623018:	e5900014 	ldr	r0, [r0, #20]
  62301c:	13a06000 	movne	r6, #0	; 0x0
  623020:	03a06001 	moveq	r6, #1	; 0x1
  623024:	11a05105 	lslne	r5, r5, #2
  623028:	03a08001 	moveq	r8, #1	; 0x1
  62302c:	e0855000 	add	r5, r5, r0
  623030:	ed957a00 	flds	s14, [r5]
  623034:	ee277a87 	fmuls	s14, s15, s14
  623038:	11a08003 	movne	r8, r3
  62303c:	e153000c 	cmp	r3, ip
  623040:	0eb06a47 	fcpyseq	s12, s14
  623044:	10808108 	addne	r8, r0, r8, lsl #2
  623048:	1dd86a00 	fldsne	s13, [r8]
  62304c:	1e276aa6 	fmulsne	s12, s15, s13
  623050:	e3560000 	cmp	r6, #0	; 0x0
  623054:	1a00003e 	bne	623154 <_ZN7Vehicle13_processAccelEi+0x1a8>
  623058:	edd46a26 	flds	s13, [r4, #152]
  62305c:	eddf7a74 	flds	s15, [pc, #464]
  623060:	eec64aa7 	fdivs	s9, s13, s15
  623064:	ed9f5a73 	flds	s10, [pc, #460]
  623068:	e2840e5a 	add	r0, r4, #1440	; 0x5a0
  62306c:	e0622001 	rsb	r2, r2, r1
  623070:	e2800008 	add	r0, r0, #8	; 0x8
  623074:	edd05a00 	flds	s11, [r0]
  623078:	e59f01cc 	ldr	r0, [pc, #460]	; 62324c <_ZN7Vehicle13_processAccelEi+0x2a0>
  62307c:	e243c001 	sub	ip, r3, #1	; 0x1
  623080:	e2433002 	sub	r3, r3, #2	; 0x2
  623084:	e08f0000 	add	r0, pc, r0
  623088:	e0800002 	add	r0, r0, r2
  62308c:	e5902010 	ldr	r2, [r0, #16]
  623090:	e082c10c 	add	ip, r2, ip, lsl #2
  623094:	e0823103 	add	r3, r2, r3, lsl #2
  623098:	eddc6a00 	flds	s13, [ip]
  62309c:	edd37a00 	flds	s15, [r3]
  6230a0:	ee245a85 	fmuls	s10, s9, s10
  6230a4:	eec55a25 	fdivs	s11, s10, s11
  6230a8:	ee766ae7 	fsubs	s13, s13, s15
  6230ac:	ee757ae7 	fsubs	s15, s11, s15
  6230b0:	eec77aa6 	fdivs	s15, s15, s13
  6230b4:	eef76a00 	fconsts	s13, #112
  6230b8:	eef47ae6 	fcmpes	s15, s13
  6230bc:	eef1fa10 	fmstat
  6230c0:	cef07a66 	fcpysgt	s15, s13
  6230c4:	ca000003 	bgt	6230d8 <_ZN7Vehicle13_processAccelEi+0x12c>
  6230c8:	eef57a40 	fcmpzs	s15
  6230cc:	eddf6a5a 	flds	s13, [pc, #360]
  6230d0:	eef1fa10 	fmstat
  6230d4:	4ef07a66 	fcpysmi	s15, s13
  6230d8:	ee366a47 	fsubs	s12, s12, s14
  6230dc:	e2843e52 	add	r3, r4, #1312	; 0x520
  6230e0:	e2833004 	add	r3, r3, #4	; 0x4
  6230e4:	edd36a00 	flds	s13, [r3]
  6230e8:	ee067a27 	fmacs	s14, s12, s15
  6230ec:	ee677a26 	fmuls	s15, s14, s13
  6230f0:	ee170a90 	fmrs	r0, s15
  6230f4:	e5840550 	str	r0, [r4, #1360]
  6230f8:	eeb88ac8 	fsitos	s16, s16
  6230fc:	ed9f7a4f 	flds	s14, [pc, #316]
  623100:	e2843e55 	add	r3, r4, #1360	; 0x550
  623104:	e2833004 	add	r3, r3, #4	; 0x4
  623108:	edd37a00 	flds	s15, [r3]
  62310c:	ee887a07 	fdivs	s14, s16, s14
  623110:	ee777a27 	fadds	s15, s14, s15
  623114:	eef57ac0 	fcmpezs	s15
  623118:	ee170a90 	fmrs	r0, s15
  62311c:	e5840554 	str	r0, [r4, #1364]
  623120:	eef1fa10 	fmstat
  623124:	4ddf7a44 	fldsmi	s15, [pc, #272]
  623128:	4e173a90 	fmrsmi	r3, s15
  62312c:	45843554 	strmi	r3, [r4, #1364]
  623130:	e5943184 	ldr	r3, [r4, #388]
  623134:	e1d320b4 	ldrh	r2, [r3, #4]
  623138:	e3120b01 	tst	r2, #1024	; 0x400
  62313c:	03822b01 	orreq	r2, r2, #1024	; 0x400
  623140:	0ddf7a3d 	fldseq	s15, [pc, #244]
  623144:	01c320b4 	strheq	r2, [r3, #4]
  623148:	0dc37a28 	fstseq	s15, [r3, #160]
  62314c:	ecbd8b02 	vldmia	sp!, {d8}
  623150:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  623154:	edd46a26 	flds	s13, [r4, #152]
  623158:	eddf7a35 	flds	s15, [pc, #212]
  62315c:	ee865aa7 	fdivs	s10, s13, s15
  623160:	eddf5a34 	flds	s11, [pc, #208]
  623164:	e2843e5a 	add	r3, r4, #1440	; 0x5a0
  623168:	e0622001 	rsb	r2, r2, r1
  62316c:	e2833008 	add	r3, r3, #8	; 0x8
  623170:	edd36a00 	flds	s13, [r3]
  623174:	e59f30d4 	ldr	r3, [pc, #212]	; 623250 <_ZN7Vehicle13_processAccelEi+0x2a4>
  623178:	e08f3003 	add	r3, pc, r3
  62317c:	e0833002 	add	r3, r3, r2
  623180:	e5933010 	ldr	r3, [r3, #16]
  623184:	edd37a00 	flds	s15, [r3]
  623188:	ee655a25 	fmuls	s11, s10, s11
  62318c:	eec56aa6 	fdivs	s13, s11, s13
  623190:	eec67aa7 	fdivs	s15, s13, s15
  623194:	eaffffc6 	b	6230b4 <_ZN7Vehicle13_processAccelEi+0x108>
  623198:	ed947a26 	flds	s14, [r4, #152]
  62319c:	edd47a3d 	flds	s15, [r4, #244]
  6231a0:	eec75a27 	fdivs	s11, s14, s15
  6231a4:	e5942530 	ldr	r2, [r4, #1328]
  6231a8:	e5953014 	ldr	r3, [r5, #20]
  6231ac:	ed946ab9 	flds	s12, [r4, #740]
  6231b0:	e2422001 	sub	r2, r2, #1	; 0x1
  6231b4:	edd56a06 	flds	s13, [r5, #24]
  6231b8:	e0833102 	add	r3, r3, r2, lsl #2
  6231bc:	ed937a00 	flds	s14, [r3]
  6231c0:	eef77a00 	fconsts	s15, #112
  6231c4:	ee266a07 	fmuls	s12, s12, s14
  6231c8:	ee775ae5 	fsubs	s11, s15, s11
  6231cc:	eeb77a08 	fconsts	s14, #120
  6231d0:	eef46ae7 	fcmpes	s13, s15
  6231d4:	ee655a87 	fmuls	s11, s11, s14
  6231d8:	eef1fa10 	fmstat
  6231dc:	cef06a67 	fcpysgt	s13, s15
  6231e0:	ca000003 	bgt	6231f4 <_ZN7Vehicle13_processAccelEi+0x248>
  6231e4:	eef56a40 	fcmpzs	s13
  6231e8:	eddf7a13 	flds	s15, [pc, #76]
  6231ec:	eef1fa10 	fmstat
  6231f0:	4ef06a67 	fcpysmi	s13, s15
  6231f4:	eef77a00 	fconsts	s15, #112
  6231f8:	ed9f7a0f 	flds	s14, [pc, #60]
  6231fc:	ee777ae6 	fsubs	s15, s15, s13
  623200:	ee457aa6 	fmacs	s15, s11, s13
  623204:	eaffffaa 	b	6230b4 <_ZN7Vehicle13_processAccelEi+0x108>
  623208:	e5903000 	ldr	r3, [r0]
  62320c:	e1a0e00f 	mov	lr, pc
  623210:	e593f164 	ldr	pc, [r3, #356]
  623214:	e2843e52 	add	r3, r4, #1312	; 0x520
  623218:	e2833004 	add	r3, r3, #4	; 0x4
  62321c:	edd37a00 	flds	s15, [r3]
  623220:	ee070a10 	fmsr	s14, r0
  623224:	ee677a27 	fmuls	s15, s14, s15
  623228:	ee170a90 	fmrs	r0, s15
  62322c:	e5840550 	str	r0, [r4, #1360]
  623230:	eaffffb0 	b	6230f8 <_ZN7Vehicle13_processAccelEi+0x14c>
  623234:	447a0000 	.word	0x447a0000
  623238:	45610000 	.word	0x45610000
  62323c:	00000000 	.word	0x00000000
  623240:	c2c80000 	.word	0xc2c80000
  623244:	00a0df20 	.word	0x00a0df20
  623248:	00a0def8 	.word	0x00a0def8
  62324c:	00a0de74 	.word	0x00a0de74
  623250:	00a0dd80 	.word	0x00a0dd80
