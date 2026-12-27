/* _ZN7Jetpack10stepPhysicEv
 * Jetpack::stepPhysic()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 35560
 * Address: 0x004eef18  Size: 0x8b0
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Jetpack; source candidate from embedded path
 * Source file candidate: Jetpack.cpp
 * Section: .text
 * Alias symbol indices: 35560
 * Status: analysis listing
 */

004eef18 <_ZN7Jetpack10stepPhysicEv>:
  4eef18:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  4eef1c:	ed2d8b04 	vstmdb	sp!, {d8-d9}
  4eef20:	e5d0391c 	ldrb	r3, [r0, #2332]
  4eef24:	e59f5344 	ldr	r5, [pc, #836]	; 4ef270 <_ZN7Jetpack10stepPhysicEv+0x358>
  4eef28:	e24ddf56 	sub	sp, sp, #344	; 0x158
  4eef2c:	e3530000 	cmp	r3, #0	; 0x0
  4eef30:	e1a04000 	mov	r4, r0
  4eef34:	e08f5005 	add	r5, pc, r5
  4eef38:	0a000002 	beq	4eef48 <_ZN7Jetpack10stepPhysicEv+0x30>
  4eef3c:	e28ddf56 	add	sp, sp, #344	; 0x158
  4eef40:	ecbd8b04 	vldmia	sp!, {d8-d9}
  4eef44:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  4eef48:	e5903024 	ldr	r3, [r0, #36]
  4eef4c:	e3530000 	cmp	r3, #0	; 0x0
  4eef50:	0a0001f4 	beq	4ef728 <_ZN7Jetpack10stepPhysicEv+0x810>
  4eef54:	e1a00003 	mov	r0, r3
  4eef58:	e5933000 	ldr	r3, [r3]
  4eef5c:	e1a0e00f 	mov	lr, pc
  4eef60:	e593f050 	ldr	pc, [r3, #80]
  4eef64:	ed946a5f 	flds	s12, [r4, #380]
  4eef68:	edd46a5e 	flds	s13, [r4, #376]
  4eef6c:	ed947a60 	flds	s14, [r4, #384]
  4eef70:	e5942184 	ldr	r2, [r4, #388]
  4eef74:	eddf5abb 	flds	s11, [pc, #748]
  4eef78:	e5943024 	ldr	r3, [r4, #36]
  4eef7c:	e59412e0 	ldr	r1, [r4, #736]
  4eef80:	e3530000 	cmp	r3, #0	; 0x0
  4eef84:	edd07a04 	flds	s15, [r0, #16]
  4eef88:	ee667a27 	fmuls	s15, s12, s15
  4eef8c:	edd04a00 	flds	s9, [r0]
  4eef90:	ed905a08 	flds	s10, [r0, #32]
  4eef94:	ee467aa4 	fmacs	s15, s13, s9
  4eef98:	ee477a05 	fmacs	s15, s14, s10
  4eef9c:	edc47a45 	fsts	s15, [r4, #276]
  4eefa0:	edd07a05 	flds	s15, [r0, #20]
  4eefa4:	ee667a27 	fmuls	s15, s12, s15
  4eefa8:	edd04a01 	flds	s9, [r0, #4]
  4eefac:	ed905a09 	flds	s10, [r0, #36]
  4eefb0:	ee467aa4 	fmacs	s15, s13, s9
  4eefb4:	ee477a05 	fmacs	s15, s14, s10
  4eefb8:	edc47a46 	fsts	s15, [r4, #280]
  4eefbc:	edd07a06 	flds	s15, [r0, #24]
  4eefc0:	ee667a27 	fmuls	s15, s12, s15
  4eefc4:	ed905a02 	flds	s10, [r0, #8]
  4eefc8:	ed906a0a 	flds	s12, [r0, #40]
  4eefcc:	ee467a85 	fmacs	s15, s13, s10
  4eefd0:	ee477a06 	fmacs	s15, s14, s12
  4eefd4:	edc47a47 	fsts	s15, [r4, #284]
  4eefd8:	edd27a03 	flds	s15, [r2, #12]
  4eefdc:	ee277aa5 	fmuls	s14, s15, s11
  4eefe0:	edd27a04 	flds	s15, [r2, #16]
  4eefe4:	edd16a05 	flds	s13, [r1, #20]
  4eefe8:	edcd6a55 	fsts	s13, [sp, #340]
  4eefec:	ee677aa5 	fmuls	s15, s15, s11
  4eeff0:	ed8d7a53 	fsts	s14, [sp, #332]
  4eeff4:	edcd7a54 	fsts	s15, [sp, #336]
  4eeff8:	0a0001d4 	beq	4ef750 <_ZN7Jetpack10stepPhysicEv+0x838>
  4eeffc:	e1a00003 	mov	r0, r3
  4ef000:	e5933000 	ldr	r3, [r3]
  4ef004:	e1a0e00f 	mov	lr, pc
  4ef008:	e593f09c 	ldr	pc, [r3, #156]
  4ef00c:	e2843d22 	add	r3, r4, #2176	; 0x880
  4ef010:	e283300c 	add	r3, r3, #12	; 0xc
  4ef014:	ed939a00 	flds	s18, [r3]
  4ef018:	e2843d22 	add	r3, r4, #2176	; 0x880
  4ef01c:	e28d80ac 	add	r8, sp, #172	; 0xac
  4ef020:	e2833004 	add	r3, r3, #4	; 0x4
  4ef024:	edd39a00 	flds	s19, [r3]
  4ef028:	e28d6d05 	add	r6, sp, #320	; 0x140
  4ef02c:	e594c000 	ldr	ip, [r4]
  4ef030:	e890000f 	ldm	r0, {r0, r1, r2, r3}
  4ef034:	e888000f 	stm	r8, {r0, r1, r2, r3}
  4ef038:	e1a00006 	mov	r0, r6
  4ef03c:	e1a01004 	mov	r1, r4
  4ef040:	e1a0e00f 	mov	lr, pc
  4ef044:	e59cf078 	ldr	pc, [ip, #120]
  4ef048:	eddf7a9f 	flds	s15, [pc, #636]
  4ef04c:	edcd7a4b 	fsts	s15, [sp, #300]
  4ef050:	edcd7a4a 	fsts	s15, [sp, #296]
  4ef054:	eef77a00 	fconsts	s15, #112
  4ef058:	e28d0f4d 	add	r0, sp, #308	; 0x134
  4ef05c:	e1a01008 	mov	r1, r8
  4ef060:	e28d2f4a 	add	r2, sp, #296	; 0x128
  4ef064:	edcd7a4c 	fsts	s15, [sp, #304]
  4ef068:	ebfa6896 	bl	3892c8 <_ZNK6glitch4core10quaternionmlERKNS0_8vector3dIfEE>
  4ef06c:	eddd7a4f 	flds	s15, [sp, #316]
  4ef070:	eef57ac0 	fcmpezs	s15
  4ef074:	eef1fa10 	fmstat
  4ef078:	4a000073 	bmi	4ef24c <_ZN7Jetpack10stepPhysicEv+0x334>
  4ef07c:	e1a00006 	mov	r0, r6
  4ef080:	eddf7a91 	flds	s15, [pc, #580]
  4ef084:	edcd7a52 	fsts	s15, [sp, #328]
  4ef088:	ebfc15d2 	bl	3f47d8 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  4ef08c:	eddd6a51 	flds	s13, [sp, #324]
  4ef090:	ee667aa6 	fmuls	s15, s13, s13
  4ef094:	ed9d6a50 	flds	s12, [sp, #320]
  4ef098:	ed9d7a52 	flds	s14, [sp, #328]
  4ef09c:	ee467a06 	fmacs	s15, s12, s12
  4ef0a0:	ee477a07 	fmacs	s15, s14, s14
  4ef0a4:	eef17ae7 	fsqrts	s15, s15
  4ef0a8:	eef57a40 	fcmpzs	s15
  4ef0ac:	eef1fa10 	fmstat
  4ef0b0:	0a000160 	beq	4ef638 <_ZN7Jetpack10stepPhysicEv+0x720>
  4ef0b4:	ee163a10 	fmrs	r3, s12
  4ef0b8:	e58438a8 	str	r3, [r4, #2216]
  4ef0bc:	ee163a90 	fmrs	r3, s13
  4ef0c0:	e58438ac 	str	r3, [r4, #2220]
  4ef0c4:	ee173a10 	fmrs	r3, s14
  4ef0c8:	e58438b0 	str	r3, [r4, #2224]
  4ef0cc:	eef78a00 	fconsts	s17, #112
  4ef0d0:	e2843d22 	add	r3, r4, #2176	; 0x880
  4ef0d4:	ed9f8a7c 	flds	s16, [pc, #496]
  4ef0d8:	e2833004 	add	r3, r3, #4	; 0x4
  4ef0dc:	edd37a00 	flds	s15, [r3]
  4ef0e0:	ed8d8a27 	fsts	s16, [sp, #156]
  4ef0e4:	ed8d8a28 	fsts	s16, [sp, #160]
  4ef0e8:	ed8d8a29 	fsts	s16, [sp, #164]
  4ef0ec:	ed8d8a44 	fsts	s16, [sp, #272]
  4ef0f0:	ed8d8a45 	fsts	s16, [sp, #276]
  4ef0f4:	ed8d8a46 	fsts	s16, [sp, #280]
  4ef0f8:	eef47ac8 	fcmpes	s15, s16
  4ef0fc:	edcd8a2a 	fsts	s17, [sp, #168]
  4ef100:	eef1fa10 	fmstat
  4ef104:	ca0000cb 	bgt	4ef438 <_ZN7Jetpack10stepPhysicEv+0x520>
  4ef108:	e5943820 	ldr	r3, [r4, #2080]
  4ef10c:	e3530000 	cmp	r3, #0	; 0x0
  4ef110:	1a00006f 	bne	4ef2d4 <_ZN7Jetpack10stepPhysicEv+0x3bc>
  4ef114:	e2846e89 	add	r6, r4, #2192	; 0x890
  4ef118:	e28da004 	add	sl, sp, #4	; 0x4
  4ef11c:	e2866004 	add	r6, r6, #4	; 0x4
  4ef120:	e5947024 	ldr	r7, [r4, #36]
  4ef124:	eddf7a68 	flds	s15, [pc, #416]
  4ef128:	edcd7a09 	fsts	s15, [sp, #36]
  4ef12c:	edcd7a07 	fsts	s15, [sp, #28]
  4ef130:	edcd7a08 	fsts	s15, [sp, #32]
  4ef134:	eef77a00 	fconsts	s15, #112
  4ef138:	e3570000 	cmp	r7, #0	; 0x0
  4ef13c:	edcd7a0a 	fsts	s15, [sp, #40]
  4ef140:	0a000196 	beq	4ef7a0 <_ZN7Jetpack10stepPhysicEv+0x888>
  4ef144:	e896000f 	ldm	r6, {r0, r1, r2, r3}
  4ef148:	eddf7a47 	flds	s15, [pc, #284]
  4ef14c:	e597c000 	ldr	ip, [r7]
  4ef150:	e59c60a0 	ldr	r6, [ip, #160]
  4ef154:	e88a000f 	stm	sl, {r0, r1, r2, r3}
  4ef158:	edcd7a05 	fsts	s15, [sp, #20]
  4ef15c:	e59dc0b8 	ldr	ip, [sp, #184]
  4ef160:	e898000e 	ldm	r8, {r1, r2, r3}
  4ef164:	e28d001c 	add	r0, sp, #28	; 0x1c
  4ef168:	e58dc000 	str	ip, [sp]
  4ef16c:	ebfed036 	bl	4a324c <_ZN6glitch4core10quaternion5slerpES1_S1_f>
  4ef170:	e1a01000 	mov	r1, r0
  4ef174:	e1a00007 	mov	r0, r7
  4ef178:	e12fff36 	blx	r6
  4ef17c:	e5943024 	ldr	r3, [r4, #36]
  4ef180:	e3530000 	cmp	r3, #0	; 0x0
  4ef184:	0a00017b 	beq	4ef778 <_ZN7Jetpack10stepPhysicEv+0x860>
  4ef188:	e28d6f53 	add	r6, sp, #332	; 0x14c
  4ef18c:	e1a00003 	mov	r0, r3
  4ef190:	e1a01006 	mov	r1, r6
  4ef194:	e5933000 	ldr	r3, [r3]
  4ef198:	e1a0e00f 	mov	lr, pc
  4ef19c:	e593f0a8 	ldr	pc, [r3, #168]
  4ef1a0:	e5940024 	ldr	r0, [r4, #36]
  4ef1a4:	e3500000 	cmp	r0, #0	; 0x0
  4ef1a8:	0a000154 	beq	4ef700 <_ZN7Jetpack10stepPhysicEv+0x7e8>
  4ef1ac:	e3a01000 	mov	r1, #0	; 0x0
  4ef1b0:	eb06a6d2 	bl	698d00 <_ZN6glitch5scene10ISceneNode22updateAbsolutePositionEb>
  4ef1b4:	e59437d0 	ldr	r3, [r4, #2000]
  4ef1b8:	e3530000 	cmp	r3, #0	; 0x0
  4ef1bc:	da000006 	ble	4ef1dc <_ZN7Jetpack10stepPhysicEv+0x2c4>
  4ef1c0:	e59f20ac 	ldr	r2, [pc, #172]	; 4ef274 <_ZN7Jetpack10stepPhysicEv+0x35c>
  4ef1c4:	e59437dc 	ldr	r3, [r4, #2012]
  4ef1c8:	e7955002 	ldr	r5, [r5, r2]
  4ef1cc:	e5932000 	ldr	r2, [r3]
  4ef1d0:	e5953000 	ldr	r3, [r5]
  4ef1d4:	e1520003 	cmp	r2, r3
  4ef1d8:	0a00013b 	beq	4ef6cc <_ZN7Jetpack10stepPhysicEv+0x7b4>
  4ef1dc:	ed9d7a55 	flds	s14, [sp, #340]
  4ef1e0:	ed9d6a53 	flds	s12, [sp, #332]
  4ef1e4:	eddd6a54 	flds	s13, [sp, #336]
  4ef1e8:	ee163a10 	fmrs	r3, s12
  4ef1ec:	eddf7a36 	flds	s15, [pc, #216]
  4ef1f0:	e58435bc 	str	r3, [r4, #1468]
  4ef1f4:	ee163a90 	fmrs	r3, s13
  4ef1f8:	e58435c0 	str	r3, [r4, #1472]
  4ef1fc:	ee173a10 	fmrs	r3, s14
  4ef200:	e58435c4 	str	r3, [r4, #1476]
  4ef204:	edcd7a36 	fsts	s15, [sp, #216]
  4ef208:	edcd7a35 	fsts	s15, [sp, #212]
  4ef20c:	eef77a00 	fconsts	s15, #112
  4ef210:	e5943000 	ldr	r3, [r4]
  4ef214:	e1a01004 	mov	r1, r4
  4ef218:	e28d00c8 	add	r0, sp, #200	; 0xc8
  4ef21c:	e5944184 	ldr	r4, [r4, #388]
  4ef220:	edcd7a37 	fsts	s15, [sp, #220]
  4ef224:	e1a0e00f 	mov	lr, pc
  4ef228:	e593f06c 	ldr	pc, [r3, #108]
  4ef22c:	eddf7a0d 	flds	s15, [pc, #52]
  4ef230:	ed9d7a34 	flds	s14, [sp, #208]
  4ef234:	ee876a27 	fdivs	s12, s14, s15
  4ef238:	e1a00004 	mov	r0, r4
  4ef23c:	e28d20d4 	add	r2, sp, #212	; 0xd4
  4ef240:	ee161a10 	fmrs	r1, s12
  4ef244:	eb11eb27 	bl	969ee8 <_ZN6b2Body13SetTransformZEfPKf>
  4ef248:	eaffff3b 	b	4eef3c <_ZN7Jetpack10stepPhysicEv+0x24>
  4ef24c:	ed9d7a50 	flds	s14, [sp, #320]
  4ef250:	eddd7a51 	flds	s15, [sp, #324]
  4ef254:	eeb17a47 	fnegs	s14, s14
  4ef258:	eef17a67 	fnegs	s15, s15
  4ef25c:	ed8d7a50 	fsts	s14, [sp, #320]
  4ef260:	edcd7a51 	fsts	s15, [sp, #324]
  4ef264:	eaffff84 	b	4ef07c <_ZN7Jetpack10stepPhysicEv+0x164>
  4ef268:	42c80000 	.word	0x42c80000
  4ef26c:	3d4ccccd 	.word	0x3d4ccccd
  4ef270:	00996570 	.word	0x00996570
  4ef274:	00003748 	.word	0x00003748
  4ef278:	00003824 	.word	0x00003824
  4ef27c:	00001f28 	.word	0x00001f28
  4ef280:	00004668 	.word	0x00004668
  4ef284:	000010c8 	.word	0x000010c8
  4ef288:	00001f34 	.word	0x00001f34
  4ef28c:	0083a684 	.word	0x0083a684
  4ef290:	0085536c 	.word	0x0085536c
  4ef294:	0083a6b8 	.word	0x0083a6b8
  4ef298:	0083a65c 	.word	0x0083a65c
  4ef29c:	00855344 	.word	0x00855344
  4ef2a0:	0083a690 	.word	0x0083a690
  4ef2a4:	0083a634 	.word	0x0083a634
  4ef2a8:	0085531c 	.word	0x0085531c
  4ef2ac:	0083a668 	.word	0x0083a668
  4ef2b0:	0083a60c 	.word	0x0083a60c
  4ef2b4:	008552f4 	.word	0x008552f4
  4ef2b8:	0083a640 	.word	0x0083a640
  4ef2bc:	0083a5e4 	.word	0x0083a5e4
  4ef2c0:	008552cc 	.word	0x008552cc
  4ef2c4:	0083a618 	.word	0x0083a618
  4ef2c8:	3e4ccccd 	.word	0x3e4ccccd
  4ef2cc:	00000000 	.word	0x00000000
  4ef2d0:	3c8efa35 	.word	0x3c8efa35
  4ef2d4:	e2846e89 	add	r6, r4, #2192	; 0x890
  4ef2d8:	eef78a00 	fconsts	s17, #112
  4ef2dc:	e2866004 	add	r6, r6, #4	; 0x4
  4ef2e0:	e28da004 	add	sl, sp, #4	; 0x4
  4ef2e4:	ed1f8a08 	flds	s16, [pc, #-32]
  4ef2e8:	e28d707c 	add	r7, sp, #124	; 0x7c
  4ef2ec:	e896000f 	ldm	r6, {r0, r1, r2, r3}
  4ef2f0:	ed8d8a1f 	fsts	s16, [sp, #124]
  4ef2f4:	ed8d8a20 	fsts	s16, [sp, #128]
  4ef2f8:	ed8d8a21 	fsts	s16, [sp, #132]
  4ef2fc:	ed5f7a0f 	flds	s15, [pc, #-60]
  4ef300:	e28d90ec 	add	r9, sp, #236	; 0xec
  4ef304:	e88a000f 	stm	sl, {r0, r1, r2, r3}
  4ef308:	edcd7a05 	fsts	s15, [sp, #20]
  4ef30c:	e59dc0b8 	ldr	ip, [sp, #184]
  4ef310:	e898000e 	ldm	r8, {r1, r2, r3}
  4ef314:	edcd8a22 	fsts	s17, [sp, #136]
  4ef318:	e1a00007 	mov	r0, r7
  4ef31c:	e58dc000 	str	ip, [sp]
  4ef320:	ebfecfc9 	bl	4a324c <_ZN6glitch4core10quaternion5slerpES1_S1_f>
  4ef324:	e1a01007 	mov	r1, r7
  4ef328:	e1a00009 	mov	r0, r9
  4ef32c:	e28d20e0 	add	r2, sp, #224	; 0xe0
  4ef330:	edcd8a3a 	fsts	s17, [sp, #232]
  4ef334:	ed8d8a38 	fsts	s16, [sp, #224]
  4ef338:	ed8d8a39 	fsts	s16, [sp, #228]
  4ef33c:	ebfa67e1 	bl	3892c8 <_ZNK6glitch4core10quaternionmlERKNS0_8vector3dIfEE>
  4ef340:	e1a00009 	mov	r0, r9
  4ef344:	ed8d8a3d 	fsts	s16, [sp, #244]
  4ef348:	ebfc1522 	bl	3f47d8 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  4ef34c:	e5943820 	ldr	r3, [r4, #2080]
  4ef350:	ed9d6a3b 	flds	s12, [sp, #236]
  4ef354:	ed1f7a24 	flds	s14, [pc, #-144]
  4ef358:	e3530002 	cmp	r3, #2	; 0x2
  4ef35c:	0ddd7a3c 	fldseq	s15, [sp, #240]
  4ef360:	1ddd7a3c 	fldsne	s15, [sp, #240]
  4ef364:	0ddd6a3d 	fldseq	s13, [sp, #244]
  4ef368:	0eb16a46 	fnegseq	s12, s12
  4ef36c:	1ddd6a3d 	fldsne	s13, [sp, #244]
  4ef370:	0d8d6a3b 	fstseq	s12, [sp, #236]
  4ef374:	0ef17a67 	fnegseq	s15, s15
  4ef378:	0dcd7a3c 	fstseq	s15, [sp, #240]
  4ef37c:	ee567a07 	fmscs	s15, s12, s14
  4ef380:	0ef16a66 	fnegseq	s13, s13
  4ef384:	ee467a87 	fmacs	s15, s13, s14
  4ef388:	0dcd6a3d 	fstseq	s13, [sp, #244]
  4ef38c:	eeb77a00 	fconsts	s14, #112
  4ef390:	eef47ac7 	fcmpes	s15, s14
  4ef394:	eef1fa10 	fmstat
  4ef398:	cef07a47 	fcpysgt	s15, s14
  4ef39c:	ca000003 	bgt	4ef3b0 <_ZN7Jetpack10stepPhysicEv+0x498>
  4ef3a0:	eebf7a00 	fconsts	s14, #240
  4ef3a4:	eef47a47 	fcmps	s15, s14
  4ef3a8:	eef1fa10 	fmstat
  4ef3ac:	4ef07a47 	fcpysmi	s15, s14
  4ef3b0:	eeb76ae7 	fcvtds	d6, s15
  4ef3b4:	ec510b16 	vmov	r0, r1, d6
  4ef3b8:	ebfa06e5 	bl	370f54 <_ZN3glf11GlobalsBaseD1Ev-0x5f4>
  4ef3bc:	ed1f7a3e 	flds	s14, [pc, #-248]
  4ef3c0:	eddd6a3c 	flds	s13, [sp, #240]
  4ef3c4:	eddd7a3b 	flds	s15, [sp, #236]
  4ef3c8:	ee467a87 	fmacs	s15, s13, s14
  4ef3cc:	eddd6a3d 	flds	s13, [sp, #244]
  4ef3d0:	ee467a87 	fmacs	s15, s13, s14
  4ef3d4:	ec410b16 	vmov	d6, r0, r1
  4ef3d8:	e3a01000 	mov	r1, #0	; 0x0
  4ef3dc:	e28d006c 	add	r0, sp, #108	; 0x6c
  4ef3e0:	e1a02001 	mov	r2, r1
  4ef3e4:	eef47ac7 	fcmpes	s15, s14
  4ef3e8:	eef77bc6 	fcvtsd	s15, d6
  4ef3ec:	eef1fa10 	fmstat
  4ef3f0:	4ef17a67 	fnegsmi	s15, s15
  4ef3f4:	ee173a90 	fmrs	r3, s15
  4ef3f8:	ebfece34 	bl	4a2cd0 <_ZN6glitch4core10quaternion3setEfff>
  4ef3fc:	eddd6a1c 	flds	s13, [sp, #112]
  4ef400:	ed9d7a1d 	flds	s14, [sp, #116]
  4ef404:	eddd7a1e 	flds	s15, [sp, #120]
  4ef408:	ed9d6a1b 	flds	s12, [sp, #108]
  4ef40c:	ee163a10 	fmrs	r3, s12
  4ef410:	e5843894 	str	r3, [r4, #2196]
  4ef414:	ee163a90 	fmrs	r3, s13
  4ef418:	e5843898 	str	r3, [r4, #2200]
  4ef41c:	ee173a10 	fmrs	r3, s14
  4ef420:	e584389c 	str	r3, [r4, #2204]
  4ef424:	ee173a90 	fmrs	r3, s15
  4ef428:	e58438a0 	str	r3, [r4, #2208]
  4ef42c:	e3a03000 	mov	r3, #0	; 0x0
  4ef430:	e5843820 	str	r3, [r4, #2080]
  4ef434:	eaffff39 	b	4ef120 <_ZN7Jetpack10stepPhysicEv+0x208>
  4ef438:	ee173a90 	fmrs	r3, s15
  4ef43c:	e28d008c 	add	r0, sp, #140	; 0x8c
  4ef440:	e1a01004 	mov	r1, r4
  4ef444:	e5942880 	ldr	r2, [r4, #2176]
  4ef448:	e28d709c 	add	r7, sp, #156	; 0x9c
  4ef44c:	eb0004f7 	bl	4f0830 <_ZN7Jetpack17calculateRotationEff>
  4ef450:	e28d00f8 	add	r0, sp, #248	; 0xf8
  4ef454:	e1a01007 	mov	r1, r7
  4ef458:	e28d2f41 	add	r2, sp, #260	; 0x104
  4ef45c:	eddd7a23 	flds	s15, [sp, #140]
  4ef460:	edcd8a42 	fsts	s17, [sp, #264]
  4ef464:	edcd7a27 	fsts	s15, [sp, #156]
  4ef468:	ed8d8a41 	fsts	s16, [sp, #260]
  4ef46c:	eddd7a24 	flds	s15, [sp, #144]
  4ef470:	ed8d8a43 	fsts	s16, [sp, #268]
  4ef474:	edcd7a28 	fsts	s15, [sp, #160]
  4ef478:	eddd7a25 	flds	s15, [sp, #148]
  4ef47c:	edcd7a29 	fsts	s15, [sp, #164]
  4ef480:	eddd7a26 	flds	s15, [sp, #152]
  4ef484:	edcd7a2a 	fsts	s15, [sp, #168]
  4ef488:	ebfa678e 	bl	3892c8 <_ZNK6glitch4core10quaternionmlERKNS0_8vector3dIfEE>
  4ef48c:	e28d0e11 	add	r0, sp, #272	; 0x110
  4ef490:	eddd7a3e 	flds	s15, [sp, #248]
  4ef494:	ed8d8a46 	fsts	s16, [sp, #280]
  4ef498:	edcd7a44 	fsts	s15, [sp, #272]
  4ef49c:	eddd7a3f 	flds	s15, [sp, #252]
  4ef4a0:	edcd7a45 	fsts	s15, [sp, #276]
  4ef4a4:	ebfc14cb 	bl	3f47d8 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  4ef4a8:	e2843d22 	add	r3, r4, #2176	; 0x880
  4ef4ac:	e2833004 	add	r3, r3, #4	; 0x4
  4ef4b0:	edd06a00 	flds	s13, [r0]
  4ef4b4:	ed907a01 	flds	s14, [r0, #4]
  4ef4b8:	edd07a02 	flds	s15, [r0, #8]
  4ef4bc:	eeb17a47 	fnegs	s14, s14
  4ef4c0:	eef16a66 	fnegs	s13, s13
  4ef4c4:	ed807a01 	fsts	s14, [r0, #4]
  4ef4c8:	eef17a67 	fnegs	s15, s15
  4ef4cc:	edc06a00 	fsts	s13, [r0]
  4ef4d0:	edc07a02 	fsts	s15, [r0, #8]
  4ef4d4:	ed937a00 	flds	s14, [r3]
  4ef4d8:	eeb47ac8 	fcmpes	s14, s16
  4ef4dc:	eef1fa10 	fmstat
  4ef4e0:	daffff08 	ble	4ef108 <_ZN7Jetpack10stepPhysicEv+0x1f0>
  4ef4e4:	ed5f7a87 	flds	s15, [pc, #-540]
  4ef4e8:	ee697a27 	fmuls	s15, s18, s15
  4ef4ec:	e5943820 	ldr	r3, [r4, #2080]
  4ef4f0:	e3530001 	cmp	r3, #1	; 0x1
  4ef4f4:	ee677aa9 	fmuls	s15, s15, s19
  4ef4f8:	9a00005b 	bls	4ef66c <_ZN7Jetpack10stepPhysicEv+0x754>
  4ef4fc:	e3530002 	cmp	r3, #2	; 0x2
  4ef500:	13530000 	cmpne	r3, #0	; 0x0
  4ef504:	1a000005 	bne	4ef520 <_ZN7Jetpack10stepPhysicEv+0x608>
  4ef508:	e51f2298 	ldr	r2, [pc, #-664]	; 4ef278 <_ZN7Jetpack10stepPhysicEv+0x360>
  4ef50c:	e7952002 	ldr	r2, [r5, r2]
  4ef510:	edd26a00 	flds	s13, [r2]
  4ef514:	eeb47ae6 	fcmpes	s14, s13
  4ef518:	eef1fa10 	fmstat
  4ef51c:	9a000022 	bls	4ef5ac <_ZN7Jetpack10stepPhysicEv+0x694>
  4ef520:	e3530001 	cmp	r3, #1	; 0x1
  4ef524:	0a000031 	beq	4ef5f0 <_ZN7Jetpack10stepPhysicEv+0x6d8>
  4ef528:	e3530002 	cmp	r3, #2	; 0x2
  4ef52c:	1afffef8 	bne	4ef114 <_ZN7Jetpack10stepPhysicEv+0x1fc>
  4ef530:	e51f12bc 	ldr	r1, [pc, #-700]	; 4ef27c <_ZN7Jetpack10stepPhysicEv+0x364>
  4ef534:	e28da03c 	add	sl, sp, #60	; 0x3c
  4ef538:	e3003fdb 	movw	r3, #4059	; 0xfdb
  4ef53c:	e3a02000 	mov	r2, #0	; 0x0
  4ef540:	e1a0000a 	mov	r0, sl
  4ef544:	e3443049 	movt	r3, #16457	; 0x4049
  4ef548:	e7951001 	ldr	r1, [r5, r1]
  4ef54c:	ed917a00 	flds	s14, [r1]
  4ef550:	ee276ac7 	fnmuls	s12, s15, s14
  4ef554:	e2846e89 	add	r6, r4, #2192	; 0x890
  4ef558:	e2866004 	add	r6, r6, #4	; 0x4
  4ef55c:	ee161a10 	fmrs	r1, s12
  4ef560:	ebfecdda 	bl	4a2cd0 <_ZN6glitch4core10quaternion3setEfff>
  4ef564:	e1a0200a 	mov	r2, sl
  4ef568:	e28da004 	add	sl, sp, #4	; 0x4
  4ef56c:	e1a01007 	mov	r1, r7
  4ef570:	e28d002c 	add	r0, sp, #44	; 0x2c
  4ef574:	ebfecee6 	bl	4a3114 <_ZNK6glitch4core10quaternionmlERKS1_>
  4ef578:	eddd6a0c 	flds	s13, [sp, #48]
  4ef57c:	ed9d7a0d 	flds	s14, [sp, #52]
  4ef580:	eddd7a0e 	flds	s15, [sp, #56]
  4ef584:	ed9d6a0b 	flds	s12, [sp, #44]
  4ef588:	ee163a10 	fmrs	r3, s12
  4ef58c:	e5843894 	str	r3, [r4, #2196]
  4ef590:	ee163a90 	fmrs	r3, s13
  4ef594:	e5843898 	str	r3, [r4, #2200]
  4ef598:	ee173a10 	fmrs	r3, s14
  4ef59c:	e584389c 	str	r3, [r4, #2204]
  4ef5a0:	ee173a90 	fmrs	r3, s15
  4ef5a4:	e58438a0 	str	r3, [r4, #2208]
  4ef5a8:	eafffedc 	b	4ef120 <_ZN7Jetpack10stepPhysicEv+0x208>
  4ef5ac:	eddd6a45 	flds	s13, [sp, #276]
  4ef5b0:	ed9d7a51 	flds	s14, [sp, #324]
  4ef5b4:	ee267a87 	fmuls	s14, s13, s14
  4ef5b8:	ed9d6a50 	flds	s12, [sp, #320]
  4ef5bc:	eddd5a44 	flds	s11, [sp, #272]
  4ef5c0:	e51f2348 	ldr	r2, [pc, #-840]	; 4ef280 <_ZN7Jetpack10stepPhysicEv+0x368>
  4ef5c4:	e7952002 	ldr	r2, [r5, r2]
  4ef5c8:	edd26a00 	flds	s13, [r2]
  4ef5cc:	ee057a86 	fmacs	s14, s11, s12
  4ef5d0:	ed9d6a52 	flds	s12, [sp, #328]
  4ef5d4:	eddd5a46 	flds	s11, [sp, #280]
  4ef5d8:	ee057a86 	fmacs	s14, s11, s12
  4ef5dc:	eef46ac7 	fcmpes	s13, s14
  4ef5e0:	eef1fa10 	fmstat
  4ef5e4:	43a03001 	movmi	r3, #1	; 0x1
  4ef5e8:	45843820 	strmi	r3, [r4, #2080]
  4ef5ec:	5affffcb 	bpl	4ef520 <_ZN7Jetpack10stepPhysicEv+0x608>
  4ef5f0:	e3a02000 	mov	r2, #0	; 0x0
  4ef5f4:	e28da05c 	add	sl, sp, #92	; 0x5c
  4ef5f8:	ee171a90 	fmrs	r1, s15
  4ef5fc:	e1a03002 	mov	r3, r2
  4ef600:	e1a0000a 	mov	r0, sl
  4ef604:	e2846e89 	add	r6, r4, #2192	; 0x890
  4ef608:	ebfecdb0 	bl	4a2cd0 <_ZN6glitch4core10quaternion3setEfff>
  4ef60c:	e1a0200a 	mov	r2, sl
  4ef610:	e1a01007 	mov	r1, r7
  4ef614:	e28d004c 	add	r0, sp, #76	; 0x4c
  4ef618:	ebfecebd 	bl	4a3114 <_ZNK6glitch4core10quaternionmlERKS1_>
  4ef61c:	e2866004 	add	r6, r6, #4	; 0x4
  4ef620:	eddd6a14 	flds	s13, [sp, #80]
  4ef624:	ed9d7a15 	flds	s14, [sp, #84]
  4ef628:	e28da004 	add	sl, sp, #4	; 0x4
  4ef62c:	eddd7a16 	flds	s15, [sp, #88]
  4ef630:	ed9d6a13 	flds	s12, [sp, #76]
  4ef634:	eaffffd3 	b	4ef588 <_ZN7Jetpack10stepPhysicEv+0x670>
  4ef638:	e28d0f47 	add	r0, sp, #284	; 0x11c
  4ef63c:	e1a01004 	mov	r1, r4
  4ef640:	ebfb7899 	bl	3cd8ac <_ZNK11LevelObject8GetFrontEv>
  4ef644:	ed9d7a48 	flds	s14, [sp, #288]
  4ef648:	eddd7a49 	flds	s15, [sp, #292]
  4ef64c:	eddd6a47 	flds	s13, [sp, #284]
  4ef650:	ee163a90 	fmrs	r3, s13
  4ef654:	e58438a8 	str	r3, [r4, #2216]
  4ef658:	ee173a10 	fmrs	r3, s14
  4ef65c:	e58438ac 	str	r3, [r4, #2220]
  4ef660:	ee173a90 	fmrs	r3, s15
  4ef664:	e58438b0 	str	r3, [r4, #2224]
  4ef668:	eafffe97 	b	4ef0cc <_ZN7Jetpack10stepPhysicEv+0x1b4>
  4ef66c:	e51f23f0 	ldr	r2, [pc, #-1008]	; 4ef284 <_ZN7Jetpack10stepPhysicEv+0x36c>
  4ef670:	e7952002 	ldr	r2, [r5, r2]
  4ef674:	edd26a00 	flds	s13, [r2]
  4ef678:	eeb47ae6 	fcmpes	s14, s13
  4ef67c:	eef1fa10 	fmstat
  4ef680:	8affff9d 	bhi	4ef4fc <_ZN7Jetpack10stepPhysicEv+0x5e4>
  4ef684:	ed9d6a45 	flds	s12, [sp, #276]
  4ef688:	eddd6a51 	flds	s13, [sp, #324]
  4ef68c:	ee666a26 	fmuls	s13, s12, s13
  4ef690:	eddd5a50 	flds	s11, [sp, #320]
  4ef694:	ed9d5a44 	flds	s10, [sp, #272]
  4ef698:	e51f2418 	ldr	r2, [pc, #-1048]	; 4ef288 <_ZN7Jetpack10stepPhysicEv+0x370>
  4ef69c:	e7952002 	ldr	r2, [r5, r2]
  4ef6a0:	ed926a00 	flds	s12, [r2]
  4ef6a4:	ee456a25 	fmacs	s13, s10, s11
  4ef6a8:	eddd5a52 	flds	s11, [sp, #328]
  4ef6ac:	ed9d5a46 	flds	s10, [sp, #280]
  4ef6b0:	ee456a25 	fmacs	s13, s10, s11
  4ef6b4:	eeb46ae6 	fcmpes	s12, s13
  4ef6b8:	eef1fa10 	fmstat
  4ef6bc:	c3a03002 	movgt	r3, #2	; 0x2
  4ef6c0:	c5843820 	strgt	r3, [r4, #2080]
  4ef6c4:	caffff99 	bgt	4ef530 <_ZN7Jetpack10stepPhysicEv+0x618>
  4ef6c8:	eaffff8b 	b	4ef4fc <_ZN7Jetpack10stepPhysicEv+0x5e4>
  4ef6cc:	e28d70bc 	add	r7, sp, #188	; 0xbc
  4ef6d0:	e2842e5b 	add	r2, r4, #1456	; 0x5b0
  4ef6d4:	e1a01006 	mov	r1, r6
  4ef6d8:	e282200c 	add	r2, r2, #12	; 0xc
  4ef6dc:	e1a00007 	mov	r0, r7
  4ef6e0:	ebfc1462 	bl	3f4870 <_ZNK6glitch4core8vector3dIfEmiERKS2_>
  4ef6e4:	e1a00007 	mov	r0, r7
  4ef6e8:	ebfc1cbd 	bl	3f69e4 <_ZNK6glitch4core8vector3dIfE9getLengthEv>
  4ef6ec:	e3a02002 	mov	r2, #2	; 0x2
  4ef6f0:	e1a01000 	mov	r1, r0
  4ef6f4:	e5950000 	ldr	r0, [r5]
  4ef6f8:	ebff178a 	bl	4b5528 <_ZN6Player20addDistanceTravelledEfi>
  4ef6fc:	eafffeb6 	b	4ef1dc <_ZN7Jetpack10stepPhysicEv+0x2c4>
  4ef700:	e51f047c 	ldr	r0, [pc, #-1148]	; 4ef28c <_ZN7Jetpack10stepPhysicEv+0x374>
  4ef704:	e3a010a6 	mov	r1, #166	; 0xa6
  4ef708:	e51f2480 	ldr	r2, [pc, #-1152]	; 4ef290 <_ZN7Jetpack10stepPhysicEv+0x378>
  4ef70c:	e51f3480 	ldr	r3, [pc, #-1152]	; 4ef294 <_ZN7Jetpack10stepPhysicEv+0x37c>
  4ef710:	e08f0000 	add	r0, pc, r0
  4ef714:	e08f2002 	add	r2, pc, r2
  4ef718:	e08f3003 	add	r3, pc, r3
  4ef71c:	ebfa0717 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4ef720:	e5940024 	ldr	r0, [r4, #36]
  4ef724:	eafffea0 	b	4ef1ac <_ZN7Jetpack10stepPhysicEv+0x294>
  4ef728:	e51f0498 	ldr	r0, [pc, #-1176]	; 4ef298 <_ZN7Jetpack10stepPhysicEv+0x380>
  4ef72c:	e3a010a6 	mov	r1, #166	; 0xa6
  4ef730:	e51f249c 	ldr	r2, [pc, #-1180]	; 4ef29c <_ZN7Jetpack10stepPhysicEv+0x384>
  4ef734:	e51f349c 	ldr	r3, [pc, #-1180]	; 4ef2a0 <_ZN7Jetpack10stepPhysicEv+0x388>
  4ef738:	e08f0000 	add	r0, pc, r0
  4ef73c:	e08f2002 	add	r2, pc, r2
  4ef740:	e08f3003 	add	r3, pc, r3
  4ef744:	ebfa070d 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4ef748:	e5943024 	ldr	r3, [r4, #36]
  4ef74c:	eafffe00 	b	4eef54 <_ZN7Jetpack10stepPhysicEv+0x3c>
  4ef750:	e51f04b4 	ldr	r0, [pc, #-1204]	; 4ef2a4 <_ZN7Jetpack10stepPhysicEv+0x38c>
  4ef754:	e3a010a6 	mov	r1, #166	; 0xa6
  4ef758:	e51f24b8 	ldr	r2, [pc, #-1208]	; 4ef2a8 <_ZN7Jetpack10stepPhysicEv+0x390>
  4ef75c:	e51f34b8 	ldr	r3, [pc, #-1208]	; 4ef2ac <_ZN7Jetpack10stepPhysicEv+0x394>
  4ef760:	e08f0000 	add	r0, pc, r0
  4ef764:	e08f2002 	add	r2, pc, r2
  4ef768:	e08f3003 	add	r3, pc, r3
  4ef76c:	ebfa0703 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4ef770:	e5943024 	ldr	r3, [r4, #36]
  4ef774:	eafffe20 	b	4eeffc <_ZN7Jetpack10stepPhysicEv+0xe4>
  4ef778:	e51f04d0 	ldr	r0, [pc, #-1232]	; 4ef2b0 <_ZN7Jetpack10stepPhysicEv+0x398>
  4ef77c:	e3a010a6 	mov	r1, #166	; 0xa6
  4ef780:	e51f24d4 	ldr	r2, [pc, #-1236]	; 4ef2b4 <_ZN7Jetpack10stepPhysicEv+0x39c>
  4ef784:	e51f34d4 	ldr	r3, [pc, #-1236]	; 4ef2b8 <_ZN7Jetpack10stepPhysicEv+0x3a0>
  4ef788:	e08f0000 	add	r0, pc, r0
  4ef78c:	e08f2002 	add	r2, pc, r2
  4ef790:	e08f3003 	add	r3, pc, r3
  4ef794:	ebfa06f9 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4ef798:	e5943024 	ldr	r3, [r4, #36]
  4ef79c:	eafffe79 	b	4ef188 <_ZN7Jetpack10stepPhysicEv+0x270>
  4ef7a0:	e51f04ec 	ldr	r0, [pc, #-1260]	; 4ef2bc <_ZN7Jetpack10stepPhysicEv+0x3a4>
  4ef7a4:	e3a010a6 	mov	r1, #166	; 0xa6
  4ef7a8:	e51f24f0 	ldr	r2, [pc, #-1264]	; 4ef2c0 <_ZN7Jetpack10stepPhysicEv+0x3a8>
  4ef7ac:	e51f34f0 	ldr	r3, [pc, #-1264]	; 4ef2c4 <_ZN7Jetpack10stepPhysicEv+0x3ac>
  4ef7b0:	e08f0000 	add	r0, pc, r0
  4ef7b4:	e08f2002 	add	r2, pc, r2
  4ef7b8:	e08f3003 	add	r3, pc, r3
  4ef7bc:	ebfa06ef 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4ef7c0:	e5947024 	ldr	r7, [r4, #36]
  4ef7c4:	eafffe5e 	b	4ef144 <_ZN7Jetpack10stepPhysicEv+0x22c>
