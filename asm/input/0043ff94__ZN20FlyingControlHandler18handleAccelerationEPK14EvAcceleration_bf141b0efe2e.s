/* _ZN20FlyingControlHandler18handleAccelerationEPK14EvAcceleration
 * FlyingControlHandler::handleAcceleration(EvAcceleration const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23774
 * Address: 0x0043ff94  Size: 0x264
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:FlyingControlHandler
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 23774
 * Status: analysis listing
 */

0043ff94 <_ZN20FlyingControlHandler18handleAccelerationEPK14EvAcceleration>:
  43ff94:	e92d4070 	push	{r4, r5, r6, lr}
  43ff98:	ed2d8b04 	vstmdb	sp!, {d8-d9}
  43ff9c:	e1a06000 	mov	r6, r0
  43ffa0:	e5913000 	ldr	r3, [r1]
  43ffa4:	e1a00001 	mov	r0, r1
  43ffa8:	e1a05001 	mov	r5, r1
  43ffac:	e1a0e00f 	mov	lr, pc
  43ffb0:	e593f008 	ldr	pc, [r3, #8]
  43ffb4:	edd58a03 	flds	s17, [r5, #12]
  43ffb8:	eeb08ae8 	fabss	s16, s17
  43ffbc:	e59f421c 	ldr	r4, [pc, #540]	; 4401e0 <_ZN20FlyingControlHandler18handleAccelerationEPK14EvAcceleration+0x24c>
  43ffc0:	ed959a04 	flds	s18, [r5, #16]
  43ffc4:	e08f4004 	add	r4, pc, r4
  43ffc8:	eeb58ac0 	fcmpezs	s16
  43ffcc:	eef1fa10 	fmstat
  43ffd0:	ca000065 	bgt	44016c <_ZN20FlyingControlHandler18handleAccelerationEPK14EvAcceleration+0x1d8>
  43ffd4:	ed9f8a7c 	flds	s16, [pc, #496]
  43ffd8:	e59f5204 	ldr	r5, [pc, #516]	; 4401e4 <_ZN20FlyingControlHandler18handleAccelerationEPK14EvAcceleration+0x250>
  43ffdc:	e7943005 	ldr	r3, [r4, r5]
  43ffe0:	e5930000 	ldr	r0, [r3]
  43ffe4:	ebfd7f17 	bl	39fc48 <_ZNK11Application19isLandscapeReversedEv>
  43ffe8:	eef58ac0 	fcmpezs	s17
  43ffec:	e3500000 	cmp	r0, #0	; 0x0
  43fff0:	1eb18a48 	fnegsne	s16, s16
  43fff4:	eef1fa10 	fmstat
  43fff8:	ca000001 	bgt	440004 <_ZN20FlyingControlHandler18handleAccelerationEPK14EvAcceleration+0x70>
  43fffc:	5a000064 	bpl	440194 <_ZN20FlyingControlHandler18handleAccelerationEPK14EvAcceleration+0x200>
  440000:	eeb18a48 	fnegs	s16, s16
  440004:	e5963004 	ldr	r3, [r6, #4]
  440008:	ed838a24 	fsts	s16, [r3, #144]
  44000c:	e7942005 	ldr	r2, [r4, r5]
  440010:	e3073ad8 	movw	r3, #31448	; 0x7ad8
  440014:	e3403001 	movt	r3, #1	; 0x1
  440018:	e5922000 	ldr	r2, [r2]
  44001c:	e1a00002 	mov	r0, r2
  440020:	e7923003 	ldr	r3, [r2, r3]
  440024:	ed938a12 	flds	s16, [r3, #72]
  440028:	ebfd7f06 	bl	39fc48 <_ZNK11Application19isLandscapeReversedEv>
  44002c:	e59f31b4 	ldr	r3, [pc, #436]	; 4401e8 <_ZN20FlyingControlHandler18handleAccelerationEPK14EvAcceleration+0x254>
  440030:	eddf7a66 	flds	s15, [pc, #408]
  440034:	e7943003 	ldr	r3, [r4, r3]
  440038:	edd36a00 	flds	s13, [r3]
  44003c:	eef86ae6 	fsitos	s13, s13
  440040:	e3500000 	cmp	r0, #0	; 0x0
  440044:	1eb18a48 	fnegsne	s16, s16
  440048:	ee387a08 	fadds	s14, s16, s16
  44004c:	ee877a27 	fdivs	s14, s14, s15
  440050:	eddf7a5f 	flds	s15, [pc, #380]
  440054:	eec66aa7 	fdivs	s13, s13, s15
  440058:	ee777a66 	fsubs	s15, s14, s13
  44005c:	eef07ae7 	fabss	s15, s15
  440060:	eef57ac0 	fcmpezs	s15
  440064:	eef1fa10 	fmstat
  440068:	ca000039 	bgt	440154 <_ZN20FlyingControlHandler18handleAccelerationEPK14EvAcceleration+0x1c0>
  44006c:	eddf7a56 	flds	s15, [pc, #344]
  440070:	e59f3174 	ldr	r3, [pc, #372]	; 4401ec <_ZN20FlyingControlHandler18handleAccelerationEPK14EvAcceleration+0x258>
  440074:	e7943003 	ldr	r3, [r4, r3]
  440078:	e5d33000 	ldrb	r3, [r3]
  44007c:	e3530000 	cmp	r3, #0	; 0x0
  440080:	0a000004 	beq	440098 <_ZN20FlyingControlHandler18handleAccelerationEPK14EvAcceleration+0x104>
  440084:	e59f3164 	ldr	r3, [pc, #356]	; 4401f0 <_ZN20FlyingControlHandler18handleAccelerationEPK14EvAcceleration+0x25c>
  440088:	e7943003 	ldr	r3, [r4, r3]
  44008c:	e5d33000 	ldrb	r3, [r3]
  440090:	e3530000 	cmp	r3, #0	; 0x0
  440094:	1a000042 	bne	4401a4 <_ZN20FlyingControlHandler18handleAccelerationEPK14EvAcceleration+0x210>
  440098:	eef46ac7 	fcmpes	s13, s14
  44009c:	eef1fa10 	fmstat
  4400a0:	4a000037 	bmi	440184 <_ZN20FlyingControlHandler18handleAccelerationEPK14EvAcceleration+0x1f0>
  4400a4:	da000044 	ble	4401bc <_ZN20FlyingControlHandler18handleAccelerationEPK14EvAcceleration+0x228>
  4400a8:	e5963004 	ldr	r3, [r6, #4]
  4400ac:	edc37a25 	fsts	s15, [r3, #148]
  4400b0:	edd67a05 	flds	s15, [r6, #20]
  4400b4:	eddf6a47 	flds	s13, [pc, #284]
  4400b8:	ee677aa6 	fmuls	s15, s15, s13
  4400bc:	ed9f6a46 	flds	s12, [pc, #280]
  4400c0:	ed967a04 	flds	s14, [r6, #16]
  4400c4:	edd64a03 	flds	s9, [r6, #12]
  4400c8:	ee497a06 	fmacs	s15, s18, s12
  4400cc:	ee277a26 	fmuls	s14, s14, s13
  4400d0:	edc67a05 	fsts	s15, [r6, #20]
  4400d4:	ee087a06 	fmacs	s14, s16, s12
  4400d8:	ee675aa7 	fmuls	s11, s15, s15
  4400dc:	ed867a04 	fsts	s14, [r6, #16]
  4400e0:	ee475a07 	fmacs	s11, s14, s14
  4400e4:	eeb75ae5 	fcvtds	d5, s11
  4400e8:	eeb15bc5 	fsqrtd	d5, d5
  4400ec:	ee646aa6 	fmuls	s13, s9, s13
  4400f0:	ee486a86 	fmacs	s13, s17, s12
  4400f4:	ee399a67 	fsubs	s18, s18, s15
  4400f8:	edc66a03 	fsts	s13, [r6, #12]
  4400fc:	ee160a90 	fmrs	r0, s13
  440100:	ee788ae6 	fsubs	s17, s17, s13
  440104:	ed869a08 	fsts	s18, [r6, #32]
  440108:	ee388a47 	fsubs	s16, s16, s14
  44010c:	edc68a06 	fsts	s17, [r6, #24]
  440110:	eeb77bc5 	fcvtsd	s14, d5
  440114:	ed868a07 	fsts	s16, [r6, #28]
  440118:	ee171a10 	fmrs	r1, s14
  44011c:	ebfcc0ec 	bl	3704d4 <_ZN3glf11GlobalsBaseD1Ev-0x1074>
  440120:	e7943005 	ldr	r3, [r4, r5]
  440124:	ee080a10 	fmsr	s16, r0
  440128:	e5930000 	ldr	r0, [r3]
  44012c:	ebfd7ec5 	bl	39fc48 <_ZNK11Application19isLandscapeReversedEv>
  440130:	e3500000 	cmp	r0, #0	; 0x0
  440134:	1eb18a48 	fnegsne	s16, s16
  440138:	eb030519 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  44013c:	eef67a00 	fconsts	s15, #96
  440140:	ee287a27 	fmuls	s14, s16, s15
  440144:	ee171a10 	fmrs	r1, s14
  440148:	ecbd8b04 	vldmia	sp!, {d8-d9}
  44014c:	e8bd4070 	pop	{r4, r5, r6, lr}
  440150:	ea030858 	b	5022b8 <_ZN13CameraManager14updateUpVectorEf>
  440154:	ee777aa7 	fadds	s15, s15, s15
  440158:	eeb76a00 	fconsts	s12, #112
  44015c:	eef47a46 	fcmps	s15, s12
  440160:	eef1fa10 	fmstat
  440164:	cef07a46 	fcpysgt	s15, s12
  440168:	eaffffc0 	b	440070 <_ZN20FlyingControlHandler18handleAccelerationEPK14EvAcceleration+0xdc>
  44016c:	ee388a08 	fadds	s16, s16, s16
  440170:	eef77a00 	fconsts	s15, #112
  440174:	eeb48a67 	fcmps	s16, s15
  440178:	eef1fa10 	fmstat
  44017c:	ceb08a67 	fcpysgt	s16, s15
  440180:	eaffff94 	b	43ffd8 <_ZN20FlyingControlHandler18handleAccelerationEPK14EvAcceleration+0x44>
  440184:	eef17a67 	fnegs	s15, s15
  440188:	e5963004 	ldr	r3, [r6, #4]
  44018c:	edc37a25 	fsts	s15, [r3, #148]
  440190:	eaffffc6 	b	4400b0 <_ZN20FlyingControlHandler18handleAccelerationEPK14EvAcceleration+0x11c>
  440194:	e5963004 	ldr	r3, [r6, #4]
  440198:	eddf7a0b 	flds	s15, [pc, #44]
  44019c:	edc37a24 	fsts	s15, [r3, #144]
  4401a0:	eaffff99 	b	44000c <_ZN20FlyingControlHandler18handleAccelerationEPK14EvAcceleration+0x78>
  4401a4:	ebfcd464 	bl	37533c <_ZN3glf3App11GetInstanceEv>
  4401a8:	e59f3044 	ldr	r3, [pc, #68]	; 4401f4 <_ZN20FlyingControlHandler18handleAccelerationEPK14EvAcceleration+0x260>
  4401ac:	e7943003 	ldr	r3, [r4, r3]
  4401b0:	e5d33000 	ldrb	r3, [r3]
  4401b4:	e3530000 	cmp	r3, #0	; 0x0
  4401b8:	0affffbc 	beq	4400b0 <_ZN20FlyingControlHandler18handleAccelerationEPK14EvAcceleration+0x11c>
  4401bc:	e5963004 	ldr	r3, [r6, #4]
  4401c0:	eddf7a01 	flds	s15, [pc, #4]
  4401c4:	edc37a25 	fsts	s15, [r3, #148]
  4401c8:	eaffffb8 	b	4400b0 <_ZN20FlyingControlHandler18handleAccelerationEPK14EvAcceleration+0x11c>
  4401cc:	00000000 	.word	0x00000000
  4401d0:	40490fdb 	.word	0x40490fdb
  4401d4:	42b40000 	.word	0x42b40000
  4401d8:	3f333333 	.word	0x3f333333
  4401dc:	3e99999a 	.word	0x3e99999a
  4401e0:	00a454e0 	.word	0x00a454e0
  4401e4:	000047e0 	.word	0x000047e0
  4401e8:	00003750 	.word	0x00003750
  4401ec:	000009c0 	.word	0x000009c0
  4401f0:	00003c28 	.word	0x00003c28
  4401f4:	00003790 	.word	0x00003790
