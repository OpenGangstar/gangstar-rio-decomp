/* _ZN4Moto4stepEv
 * Moto::step()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8085
 * Address: 0x004f4efc  Size: 0x9ac
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Moto; source candidate from embedded path
 * Source file candidate: Moto.cpp
 * Section: .text
 * Alias symbol indices: 8085
 * Status: analysis listing
 */

004f4efc <_ZN4Moto4stepEv>:
  4f4efc:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  4f4f00:	ed2d8b0a 	vstmdb	sp!, {d8-d12}
  4f4f04:	e24ddf4d 	sub	sp, sp, #308	; 0x134
  4f4f08:	e1a04000 	mov	r4, r0
  4f4f0c:	ebfb5cb8 	bl	3cc1f4 <_ZNK11LevelObject9isEnabledEv>
  4f4f10:	e3500000 	cmp	r0, #0	; 0x0
  4f4f14:	1a000002 	bne	4f4f24 <_ZN4Moto4stepEv+0x28>
  4f4f18:	e28ddf4d 	add	sp, sp, #308	; 0x134
  4f4f1c:	ecbd8b0a 	vldmia	sp!, {d8-d12}
  4f4f20:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  4f4f24:	e5943000 	ldr	r3, [r4]
  4f4f28:	e1a00004 	mov	r0, r4
  4f4f2c:	e1a0e00f 	mov	lr, pc
  4f4f30:	e593f154 	ldr	pc, [r3, #340]
  4f4f34:	e3500000 	cmp	r0, #0	; 0x0
  4f4f38:	0a000216 	beq	4f5798 <_ZN4Moto4stepEv+0x89c>
  4f4f3c:	e59437d0 	ldr	r3, [r4, #2000]
  4f4f40:	e3530000 	cmp	r3, #0	; 0x0
  4f4f44:	eddf7afc 	flds	s15, [pc, #1008]
  4f4f48:	ee173a90 	fmrs	r3, s15
  4f4f4c:	e5843510 	str	r3, [r4, #1296]
  4f4f50:	da00000c 	ble	4f4f88 <_ZN4Moto4stepEv+0x8c>
  4f4f54:	e59437dc 	ldr	r3, [r4, #2012]
  4f4f58:	e5930000 	ldr	r0, [r3]
  4f4f5c:	e3500000 	cmp	r0, #0	; 0x0
  4f4f60:	0a000008 	beq	4f4f88 <_ZN4Moto4stepEv+0x8c>
  4f4f64:	eb01d766 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  4f4f68:	e3500000 	cmp	r0, #0	; 0x0
  4f4f6c:	0a000005 	beq	4f4f88 <_ZN4Moto4stepEv+0x8c>
  4f4f70:	e5943000 	ldr	r3, [r4]
  4f4f74:	e1a00004 	mov	r0, r4
  4f4f78:	e3a01001 	mov	r1, #1	; 0x1
  4f4f7c:	e3a020c0 	mov	r2, #192	; 0xc0
  4f4f80:	e1a0e00f 	mov	lr, pc
  4f4f84:	e593f19c 	ldr	pc, [r3, #412]
  4f4f88:	e5942518 	ldr	r2, [r4, #1304]
  4f4f8c:	edd47a51 	flds	s15, [r4, #324]
  4f4f90:	e5943184 	ldr	r3, [r4, #388]
  4f4f94:	edc47a4e 	fsts	s15, [r4, #312]
  4f4f98:	e3c2200f 	bic	r2, r2, #15	; 0xf
  4f4f9c:	edd47a52 	flds	s15, [r4, #328]
  4f4fa0:	e5842518 	str	r2, [r4, #1304]
  4f4fa4:	edc47a4f 	fsts	s15, [r4, #316]
  4f4fa8:	edd47a53 	flds	s15, [r4, #332]
  4f4fac:	edc47a50 	fsts	s15, [r4, #320]
  4f4fb0:	eddf7ae2 	flds	s15, [pc, #904]
  4f4fb4:	edd36a15 	flds	s13, [r3, #84]
  4f4fb8:	ed937a16 	flds	s14, [r3, #88]
  4f4fbc:	edc46a51 	fsts	s13, [r4, #324]
  4f4fc0:	ed847a52 	fsts	s14, [r4, #328]
  4f4fc4:	ed937a14 	flds	s14, [r3, #80]
  4f4fc8:	ee677a27 	fmuls	s15, s14, s15
  4f4fcc:	ed9f7adc 	flds	s14, [pc, #880]
  4f4fd0:	e1a00004 	mov	r0, r4
  4f4fd4:	ee676a87 	fmuls	s13, s15, s14
  4f4fd8:	edc47ab4 	fsts	s15, [r4, #720]
  4f4fdc:	ee161a90 	fmrs	r1, s13
  4f4fe0:	eb04bcb6 	bl	6242c0 <_ZN7Vehicle7_setYawEf>
  4f4fe4:	e1a00004 	mov	r0, r4
  4f4fe8:	edd48a51 	flds	s17, [r4, #324]
  4f4fec:	ed948a52 	flds	s16, [r4, #328]
  4f4ff0:	ed94aa53 	flds	s20, [r4, #332]
  4f4ff4:	edd46a4e 	flds	s13, [r4, #312]
  4f4ff8:	ed947a4f 	flds	s14, [r4, #316]
  4f4ffc:	edd47a50 	flds	s15, [r4, #320]
  4f5000:	ee788ae6 	fsubs	s17, s17, s13
  4f5004:	ee388a47 	fsubs	s16, s16, s14
  4f5008:	ee3aaa67 	fsubs	s20, s20, s15
  4f500c:	ebfff1a2 	bl	4f169c <_ZN4Moto19UseTweakerOverridesEv>
  4f5010:	e3500000 	cmp	r0, #0	; 0x0
  4f5014:	1a0001db 	bne	4f5788 <_ZN4Moto4stepEv+0x88c>
  4f5018:	ed949abc 	flds	s18, [r4, #752]
  4f501c:	eeb89a49 	fuitos	s18, s18
  4f5020:	eef57a00 	fconsts	s15, #80
  4f5024:	e59432e0 	ldr	r3, [r4, #736]
  4f5028:	eddf9ac6 	flds	s19, [pc, #792]
  4f502c:	eddfaac6 	flds	s21, [pc, #792]
  4f5030:	ed9fbac6 	flds	s22, [pc, #792]
  4f5034:	e1a00004 	mov	r0, r4
  4f5038:	ee697a27 	fmuls	s15, s18, s15
  4f503c:	edc37a0e 	fsts	s15, [r3, #56]
  4f5040:	e59432e0 	ldr	r3, [r4, #736]
  4f5044:	edc37a22 	fsts	s15, [r3, #136]
  4f5048:	edd47aa8 	flds	s15, [r4, #672]
  4f504c:	ee687a27 	fmuls	s15, s16, s15
  4f5050:	ed946aa7 	flds	s12, [r4, #668]
  4f5054:	edd46aa9 	flds	s13, [r4, #676]
  4f5058:	e59432e0 	ldr	r3, [r4, #736]
  4f505c:	ed937a0e 	flds	s14, [r3, #56]
  4f5060:	ee487a86 	fmacs	s15, s17, s12
  4f5064:	ee4a7a26 	fmacs	s15, s20, s13
  4f5068:	eddf6ab9 	flds	s13, [pc, #740]
  4f506c:	ee697a27 	fmuls	s15, s18, s15
  4f5070:	ee296a26 	fmuls	s12, s18, s13
  4f5074:	eddf6ab7 	flds	s13, [pc, #732]
  4f5078:	ee678aa9 	fmuls	s17, s15, s19
  4f507c:	ee268a26 	fmuls	s16, s12, s13
  4f5080:	eeb6aa00 	fconsts	s20, #96
  4f5084:	ee787a68 	fsubs	s15, s16, s17
  4f5088:	ee677a8a 	fmuls	s15, s15, s20
  4f508c:	ee677aaa 	fmuls	s15, s15, s21
  4f5090:	eec7ca8b 	fdivs	s25, s15, s22
  4f5094:	ee7cca87 	fadds	s25, s25, s14
  4f5098:	ebfff19b 	bl	4f170c <_ZN4Moto25GetSpringLengthUnderWheelEv>
  4f509c:	ee388a28 	fadds	s16, s16, s17
  4f50a0:	ee0b0a90 	fmsr	s23, r0
  4f50a4:	e1a00004 	mov	r0, r4
  4f50a8:	ebfff18b 	bl	4f16dc <_ZN4Moto24GetSpringLengthOverWheelEv>
  4f50ac:	ee287a0a 	fmuls	s14, s16, s20
  4f50b0:	e59432e0 	ldr	r3, [r4, #736]
  4f50b4:	edd37a22 	flds	s15, [r3, #136]
  4f50b8:	ee277a2a 	fmuls	s14, s14, s21
  4f50bc:	eec78a0b 	fdivs	s17, s14, s22
  4f50c0:	ee0c0a10 	fmsr	s24, r0
  4f50c4:	e1a00004 	mov	r0, r4
  4f50c8:	ee788aa7 	fadds	s17, s17, s15
  4f50cc:	ebfff18e 	bl	4f170c <_ZN4Moto25GetSpringLengthUnderWheelEv>
  4f50d0:	ee7bba8c 	fadds	s23, s23, s24
  4f50d4:	ee080a10 	fmsr	s16, r0
  4f50d8:	e1a00004 	mov	r0, r4
  4f50dc:	ebfff17e 	bl	4f16dc <_ZN4Moto24GetSpringLengthOverWheelEv>
  4f50e0:	ee2c7aab 	fmuls	s14, s25, s23
  4f50e4:	e59432e0 	ldr	r3, [r4, #736]
  4f50e8:	edd37a0f 	flds	s15, [r3, #60]
  4f50ec:	eec76a09 	fdivs	s13, s14, s18
  4f50f0:	ee070a10 	fmsr	s14, r0
  4f50f4:	e1a00004 	mov	r0, r4
  4f50f8:	ee388a07 	fadds	s16, s16, s14
  4f50fc:	ee287a88 	fmuls	s14, s17, s16
  4f5100:	ee876a09 	fdivs	s12, s14, s18
  4f5104:	eeb07a08 	fconsts	s14, #8
  4f5108:	eec66a87 	fdivs	s13, s13, s14
  4f510c:	ee867a07 	fdivs	s14, s12, s14
  4f5110:	ee467aa9 	fmacs	s15, s13, s19
  4f5114:	edc37a0f 	fsts	s15, [r3, #60]
  4f5118:	e59432e0 	ldr	r3, [r4, #736]
  4f511c:	e2833050 	add	r3, r3, #80	; 0x50
  4f5120:	edd37a0f 	flds	s15, [r3, #60]
  4f5124:	ee477a29 	fmacs	s15, s14, s19
  4f5128:	edc37a0f 	fsts	s15, [r3, #60]
  4f512c:	e59452e0 	ldr	r5, [r4, #736]
  4f5130:	ed958a0f 	flds	s16, [r5, #60]
  4f5134:	ebfff174 	bl	4f170c <_ZN4Moto25GetSpringLengthUnderWheelEv>
  4f5138:	e1a06000 	mov	r6, r0
  4f513c:	e1a00004 	mov	r0, r4
  4f5140:	ebfff165 	bl	4f16dc <_ZN4Moto24GetSpringLengthOverWheelEv>
  4f5144:	ee070a90 	fmsr	s15, r0
  4f5148:	eeb48ae7 	fcmpes	s16, s15
  4f514c:	eef1fa10 	fmstat
  4f5150:	ca000004 	bgt	4f5168 <_ZN4Moto4stepEv+0x26c>
  4f5154:	ee066a90 	fmsr	s13, r6
  4f5158:	eef17a66 	fnegs	s15, s13
  4f515c:	eeb48ae7 	fcmpes	s16, s15
  4f5160:	eef1fa10 	fmstat
  4f5164:	5ef07a48 	fcpyspl	s15, s16
  4f5168:	edc57a0f 	fsts	s15, [r5, #60]
  4f516c:	e59452e0 	ldr	r5, [r4, #736]
  4f5170:	e1a00004 	mov	r0, r4
  4f5174:	e2855050 	add	r5, r5, #80	; 0x50
  4f5178:	ed958a0f 	flds	s16, [r5, #60]
  4f517c:	ebfff162 	bl	4f170c <_ZN4Moto25GetSpringLengthUnderWheelEv>
  4f5180:	e1a06000 	mov	r6, r0
  4f5184:	e1a00004 	mov	r0, r4
  4f5188:	ebfff153 	bl	4f16dc <_ZN4Moto24GetSpringLengthOverWheelEv>
  4f518c:	ee070a90 	fmsr	s15, r0
  4f5190:	eeb48ae7 	fcmpes	s16, s15
  4f5194:	eef1fa10 	fmstat
  4f5198:	ca000004 	bgt	4f51b0 <_ZN4Moto4stepEv+0x2b4>
  4f519c:	ee076a10 	fmsr	s14, r6
  4f51a0:	eef17a47 	fnegs	s15, s14
  4f51a4:	eeb48ae7 	fcmpes	s16, s15
  4f51a8:	eef1fa10 	fmstat
  4f51ac:	5ef07a48 	fcpyspl	s15, s16
  4f51b0:	edc57a0f 	fsts	s15, [r5, #60]
  4f51b4:	e28d0f46 	add	r0, sp, #280	; 0x118
  4f51b8:	e1a01004 	mov	r1, r4
  4f51bc:	e59452e0 	ldr	r5, [r4, #736]
  4f51c0:	ebfeb9bd 	bl	4a38bc <_ZNK11LevelObject5GetUpEv>
  4f51c4:	e59482e0 	ldr	r8, [r4, #736]
  4f51c8:	e1a01004 	mov	r1, r4
  4f51cc:	e28d0f43 	add	r0, sp, #268	; 0x10c
  4f51d0:	edd87a0f 	flds	s15, [r8, #60]
  4f51d4:	edd59a05 	flds	s19, [r5, #20]
  4f51d8:	edd58a03 	flds	s17, [r5, #12]
  4f51dc:	ed9d7a48 	flds	s14, [sp, #288]
  4f51e0:	e2888050 	add	r8, r8, #80	; 0x50
  4f51e4:	ee479a87 	fmacs	s19, s15, s14
  4f51e8:	ed959a04 	flds	s18, [r5, #16]
  4f51ec:	ed9d7a46 	flds	s14, [sp, #280]
  4f51f0:	e28d6c01 	add	r6, sp, #256	; 0x100
  4f51f4:	ed9f8a50 	flds	s16, [pc, #320]
  4f51f8:	e28d50dc 	add	r5, sp, #220	; 0xdc
  4f51fc:	e28d70e8 	add	r7, sp, #232	; 0xe8
  4f5200:	e28db0c4 	add	fp, sp, #196	; 0xc4
  4f5204:	ee478a87 	fmacs	s17, s15, s14
  4f5208:	ed9d7a47 	flds	s14, [sp, #284]
  4f520c:	ee079a87 	fmacs	s18, s15, s14
  4f5210:	ebfeb9a9 	bl	4a38bc <_ZNK11LevelObject5GetUpEv>
  4f5214:	e59432e0 	ldr	r3, [r4, #736]
  4f5218:	edd87a05 	flds	s15, [r8, #20]
  4f521c:	ed936a23 	flds	s12, [r3, #140]
  4f5220:	edd86a03 	flds	s13, [r8, #12]
  4f5224:	ed987a04 	flds	s14, [r8, #16]
  4f5228:	eddd5a45 	flds	s11, [sp, #276]
  4f522c:	e3083000 	movw	r3, #32768	; 0x8000
  4f5230:	e3a02000 	mov	r2, #0	; 0x0
  4f5234:	e34c3056 	movt	r3, #49238	; 0xc056
  4f5238:	e1a00006 	mov	r0, r6
  4f523c:	e28d10f4 	add	r1, sp, #244	; 0xf4
  4f5240:	ed8d8a3d 	fsts	s16, [sp, #244]
  4f5244:	e58d1000 	str	r1, [sp]
  4f5248:	ed8d8a3e 	fsts	s16, [sp, #248]
  4f524c:	ed8d8a3f 	fsts	s16, [sp, #252]
  4f5250:	ee467a25 	fmacs	s15, s12, s11
  4f5254:	eddd5a43 	flds	s11, [sp, #268]
  4f5258:	ee466a25 	fmacs	s13, s12, s11
  4f525c:	eddd5a44 	flds	s11, [sp, #272]
  4f5260:	ee067a25 	fmacs	s14, s12, s11
  4f5264:	ee788ae6 	fsubs	s17, s17, s13
  4f5268:	ee399a47 	fsubs	s18, s18, s14
  4f526c:	edcd8a40 	fsts	s17, [sp, #256]
  4f5270:	edcd8a49 	fsts	s17, [sp, #292]
  4f5274:	ee799ae7 	fsubs	s19, s19, s15
  4f5278:	ed8d9a41 	fsts	s18, [sp, #260]
  4f527c:	ed8d9a4a 	fsts	s18, [sp, #296]
  4f5280:	edcd9a42 	fsts	s19, [sp, #264]
  4f5284:	edcd9a4b 	fsts	s19, [sp, #300]
  4f5288:	eb007e74 	bl	514c60 <_ZN6glitch4core8vector3dIfE10rotateXYByEdRKS2_>
  4f528c:	e28d0f49 	add	r0, sp, #292	; 0x124
  4f5290:	ebfbfd50 	bl	3f47d8 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  4f5294:	e1a00006 	mov	r0, r6
  4f5298:	ebfbfd4e 	bl	3f47d8 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  4f529c:	e59432e0 	ldr	r3, [r4, #736]
  4f52a0:	edd36a03 	flds	s13, [r3, #12]
  4f52a4:	edcd6a3a 	fsts	s13, [sp, #232]
  4f52a8:	e2831050 	add	r1, r3, #80	; 0x50
  4f52ac:	ed937a04 	flds	s14, [r3, #16]
  4f52b0:	ed8d7a3b 	fsts	s14, [sp, #236]
  4f52b4:	edd37a05 	flds	s15, [r3, #20]
  4f52b8:	edcd7a3c 	fsts	s15, [sp, #240]
  4f52bc:	ed916a03 	flds	s12, [r1, #12]
  4f52c0:	ee766ac6 	fsubs	s13, s13, s12
  4f52c4:	e3083000 	movw	r3, #32768	; 0x8000
  4f52c8:	e3a02000 	mov	r2, #0	; 0x0
  4f52cc:	e34c3056 	movt	r3, #49238	; 0xc056
  4f52d0:	e1a00005 	mov	r0, r5
  4f52d4:	edcd6a3a 	fsts	s13, [sp, #232]
  4f52d8:	ed916a04 	flds	s12, [r1, #16]
  4f52dc:	ee377a46 	fsubs	s14, s14, s12
  4f52e0:	ed8d7a3b 	fsts	s14, [sp, #236]
  4f52e4:	ed916a05 	flds	s12, [r1, #20]
  4f52e8:	ee777ac6 	fsubs	s15, s15, s12
  4f52ec:	e28d10d0 	add	r1, sp, #208	; 0xd0
  4f52f0:	edcd6a37 	fsts	s13, [sp, #220]
  4f52f4:	ed8d7a38 	fsts	s14, [sp, #224]
  4f52f8:	e58d1000 	str	r1, [sp]
  4f52fc:	ed8d8a34 	fsts	s16, [sp, #208]
  4f5300:	ed8d8a35 	fsts	s16, [sp, #212]
  4f5304:	ed8d8a36 	fsts	s16, [sp, #216]
  4f5308:	edcd7a39 	fsts	s15, [sp, #228]
  4f530c:	edcd7a3c 	fsts	s15, [sp, #240]
  4f5310:	eb007e52 	bl	514c60 <_ZN6glitch4core8vector3dIfE10rotateXYByEdRKS2_>
  4f5314:	e1a00007 	mov	r0, r7
  4f5318:	ebfbfd2e 	bl	3f47d8 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  4f531c:	e1a00005 	mov	r0, r5
  4f5320:	ebfbfd2c 	bl	3f47d8 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  4f5324:	eddd5a38 	flds	s11, [sp, #224]
  4f5328:	ed9d6a3c 	flds	s12, [sp, #240]
  4f532c:	eddd4a39 	flds	s9, [sp, #228]
  4f5330:	eddd3a3b 	flds	s7, [sp, #236]
  4f5334:	ed9d5a3a 	flds	s10, [sp, #232]
  4f5338:	ea000009 	b	4f5364 <_ZN4Moto4stepEv+0x468>
  4f533c:	00000000 	.word	0x00000000
  4f5340:	42652ee0 	.word	0x42652ee0
  4f5344:	3c8efa35 	.word	0x3c8efa35
  4f5348:	42480000 	.word	0x42480000
  4f534c:	3b6a0ea1 	.word	0x3b6a0ea1
  4f5350:	c11ccccd 	.word	0xc11ccccd
  4f5354:	430c0000 	.word	0x430c0000
  4f5358:	411ccccd 	.word	0x411ccccd
  4f535c:	3f666666 	.word	0x3f666666
  4f5360:	00000000 	.word	0x00000000
  4f5364:	ed9d4a37 	flds	s8, [sp, #220]
  4f5368:	ee656a85 	fmuls	s13, s11, s10
  4f536c:	e1a0000b 	mov	r0, fp
  4f5370:	ee267a04 	fmuls	s14, s12, s8
  4f5374:	ee647aa3 	fmuls	s15, s9, s7
  4f5378:	ee536a84 	fmscs	s13, s7, s8
  4f537c:	ee557a86 	fmscs	s15, s11, s12
  4f5380:	edcd6a33 	fsts	s13, [sp, #204]
  4f5384:	ee147a85 	fmscs	s14, s9, s10
  4f5388:	edcd7a31 	fsts	s15, [sp, #196]
  4f538c:	ed8d7a32 	fsts	s14, [sp, #200]
  4f5390:	ebfbfd10 	bl	3f47d8 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  4f5394:	ed9d6a4a 	flds	s12, [sp, #296]
  4f5398:	eddd7a3b 	flds	s15, [sp, #236]
  4f539c:	ee667a27 	fmuls	s15, s12, s15
  4f53a0:	eddd5a3a 	flds	s11, [sp, #232]
  4f53a4:	eddd6a49 	flds	s13, [sp, #292]
  4f53a8:	ed9d7a4b 	flds	s14, [sp, #300]
  4f53ac:	ee467aa5 	fmacs	s15, s13, s11
  4f53b0:	eddd5a3c 	flds	s11, [sp, #240]
  4f53b4:	ee477a25 	fmacs	s15, s14, s11
  4f53b8:	eef75a00 	fconsts	s11, #112
  4f53bc:	eef47ae5 	fcmpes	s15, s11
  4f53c0:	eef1fa10 	fmstat
  4f53c4:	ca00000e 	bgt	4f5404 <_ZN4Moto4stepEv+0x508>
  4f53c8:	eeff5a00 	fconsts	s11, #240
  4f53cc:	eef47ae5 	fcmpes	s15, s11
  4f53d0:	eef1fa10 	fmstat
  4f53d4:	4a000009 	bmi	4f5400 <_ZN4Moto4stepEv+0x504>
  4f53d8:	ee170a90 	fmrs	r0, s15
  4f53dc:	ebf9edbc 	bl	370ad4 <_ZN3glf11GlobalsBaseD1Ev-0xa74>
  4f53e0:	ed5f7a23 	flds	s15, [pc, #-140]
  4f53e4:	ee080a10 	fmsr	s16, r0
  4f53e8:	eeb48ae7 	fcmpes	s16, s15
  4f53ec:	eef1fa10 	fmstat
  4f53f0:	da000121 	ble	4f587c <_ZN4Moto4stepEv+0x980>
  4f53f4:	eddd6a49 	flds	s13, [sp, #292]
  4f53f8:	ed9d6a4a 	flds	s12, [sp, #296]
  4f53fc:	ed9d7a4b 	flds	s14, [sp, #300]
  4f5400:	ed1f8a2b 	flds	s16, [pc, #-172]
  4f5404:	eddd7a32 	flds	s15, [sp, #200]
  4f5408:	ee667a27 	fmuls	s15, s12, s15
  4f540c:	ed848ab5 	fsts	s16, [r4, #724]
  4f5410:	e5943000 	ldr	r3, [r4]
  4f5414:	ed9d6a31 	flds	s12, [sp, #196]
  4f5418:	e1a00004 	mov	r0, r4
  4f541c:	ee467a86 	fmacs	s15, s13, s12
  4f5420:	eddd6a33 	flds	s13, [sp, #204]
  4f5424:	ee477a26 	fmacs	s15, s14, s13
  4f5428:	eef57ac0 	fcmpezs	s15
  4f542c:	eef1fa10 	fmstat
  4f5430:	4eb18a48 	fnegsmi	s16, s16
  4f5434:	4d848ab5 	fstsmi	s16, [r4, #724]
  4f5438:	e1a0e00f 	mov	lr, pc
  4f543c:	e593f098 	ldr	pc, [r3, #152]
  4f5440:	e3500000 	cmp	r0, #0	; 0x0
  4f5444:	1a0000fa 	bne	4f5834 <_ZN4Moto4stepEv+0x938>
  4f5448:	e59432e0 	ldr	r3, [r4, #736]
  4f544c:	edd37a23 	flds	s15, [r3, #140]
  4f5450:	ed937a0f 	flds	s14, [r3, #60]
  4f5454:	ee377a27 	fadds	s14, s14, s15
  4f5458:	e5943824 	ldr	r3, [r4, #2084]
  4f545c:	e3a06000 	mov	r6, #0	; 0x0
  4f5460:	e28d10b8 	add	r1, sp, #184	; 0xb8
  4f5464:	e28da06c 	add	sl, sp, #108	; 0x6c
  4f5468:	e1a00003 	mov	r0, r3
  4f546c:	e5933000 	ldr	r3, [r3]
  4f5470:	e59330a8 	ldr	r3, [r3, #168]
  4f5474:	e58d60b8 	str	r6, [sp, #184]
  4f5478:	e58d60bc 	str	r6, [sp, #188]
  4f547c:	eef67a00 	fconsts	s15, #96
  4f5480:	ee677a27 	fmuls	s15, s14, s15
  4f5484:	edcd7a30 	fsts	s15, [sp, #192]
  4f5488:	e12fff33 	blx	r3
  4f548c:	e59412d4 	ldr	r1, [r4, #724]
  4f5490:	e5948824 	ldr	r8, [r4, #2084]
  4f5494:	e1a02006 	mov	r2, r6
  4f5498:	e1a0000a 	mov	r0, sl
  4f549c:	e1a03006 	mov	r3, r6
  4f54a0:	e2211102 	eor	r1, r1, #-2147483648	; 0x80000000
  4f54a4:	e598c000 	ldr	ip, [r8]
  4f54a8:	e59c60a0 	ldr	r6, [ip, #160]
  4f54ac:	ebfeb607 	bl	4a2cd0 <_ZN6glitch4core10quaternion3setEfff>
  4f54b0:	e1a00008 	mov	r0, r8
  4f54b4:	e1a0100a 	mov	r1, sl
  4f54b8:	e12fff36 	blx	r6
  4f54bc:	e5943488 	ldr	r3, [r4, #1160]
  4f54c0:	ee073a10 	fmsr	s14, r3
  4f54c4:	eeb87a47 	fuitos	s14, s14
  4f54c8:	e59422e0 	ldr	r2, [r4, #736]
  4f54cc:	ed926a0a 	flds	s12, [r2, #40]
  4f54d0:	edd27a06 	flds	s15, [r2, #24]
  4f54d4:	ed1f8a5f 	flds	s16, [pc, #-380]
  4f54d8:	e28d10a0 	add	r1, sp, #160	; 0xa0
  4f54dc:	e28d9088 	add	r9, sp, #136	; 0x88
  4f54e0:	e5923000 	ldr	r3, [r2]
  4f54e4:	e3a06000 	mov	r6, #0	; 0x0
  4f54e8:	e28d8008 	add	r8, sp, #8	; 0x8
  4f54ec:	e28da04c 	add	sl, sp, #76	; 0x4c
  4f54f0:	e1a00003 	mov	r0, r3
  4f54f4:	ee377a06 	fadds	s14, s14, s12
  4f54f8:	e5933000 	ldr	r3, [r3]
  4f54fc:	e59330a8 	ldr	r3, [r3, #168]
  4f5500:	edcd7a28 	fsts	s15, [sp, #160]
  4f5504:	ee775a88 	fadds	s11, s15, s16
  4f5508:	edd27a07 	flds	s15, [r2, #28]
  4f550c:	edcd7a29 	fsts	s15, [sp, #164]
  4f5510:	edd26a08 	flds	s13, [r2, #32]
  4f5514:	ee777a88 	fadds	s15, s15, s16
  4f5518:	edcd5a28 	fsts	s11, [sp, #160]
  4f551c:	ee377a26 	fadds	s14, s14, s13
  4f5520:	edcd7a29 	fsts	s15, [sp, #164]
  4f5524:	ed8d7a2a 	fsts	s14, [sp, #168]
  4f5528:	e12fff33 	blx	r3
  4f552c:	e5943488 	ldr	r3, [r4, #1160]
  4f5530:	ee063a90 	fmsr	s13, r3
  4f5534:	eef86a66 	fuitos	s13, s13
  4f5538:	e59432e0 	ldr	r3, [r4, #736]
  4f553c:	e28d1094 	add	r1, sp, #148	; 0x94
  4f5540:	e2832050 	add	r2, r3, #80	; 0x50
  4f5544:	edd27a0a 	flds	s15, [r2, #40]
  4f5548:	e5933050 	ldr	r3, [r3, #80]
  4f554c:	ed927a06 	flds	s14, [r2, #24]
  4f5550:	e1a00003 	mov	r0, r3
  4f5554:	ee766aa7 	fadds	s13, s13, s15
  4f5558:	e5933000 	ldr	r3, [r3]
  4f555c:	e59330a8 	ldr	r3, [r3, #168]
  4f5560:	ed8d7a25 	fsts	s14, [sp, #148]
  4f5564:	edd27a07 	flds	s15, [r2, #28]
  4f5568:	edcd7a26 	fsts	s15, [sp, #152]
  4f556c:	ed926a08 	flds	s12, [r2, #32]
  4f5570:	ee377a08 	fadds	s14, s14, s16
  4f5574:	ee766a86 	fadds	s13, s13, s12
  4f5578:	ed8d7a25 	fsts	s14, [sp, #148]
  4f557c:	ee777a88 	fadds	s15, s15, s16
  4f5580:	edcd6a27 	fsts	s13, [sp, #156]
  4f5584:	edcd7a26 	fsts	s15, [sp, #152]
  4f5588:	e12fff33 	blx	r3
  4f558c:	e1a00009 	mov	r0, r9
  4f5590:	e1a01004 	mov	r1, r4
  4f5594:	e5943000 	ldr	r3, [r4]
  4f5598:	e1a0e00f 	mov	lr, pc
  4f559c:	e593f06c 	ldr	pc, [r3, #108]
  4f55a0:	eef07a08 	fconsts	s15, #8
  4f55a4:	ed947a67 	flds	s14, [r4, #412]
  4f55a8:	e59430e0 	ldr	r3, [r4, #224]
  4f55ac:	e1a01009 	mov	r1, r9
  4f55b0:	e1a00003 	mov	r0, r3
  4f55b4:	ee777a27 	fadds	s15, s14, s15
  4f55b8:	edcd7a24 	fsts	s15, [sp, #144]
  4f55bc:	e5933000 	ldr	r3, [r3]
  4f55c0:	e1a0e00f 	mov	lr, pc
  4f55c4:	e593f0a8 	ldr	pc, [r3, #168]
  4f55c8:	e59432e0 	ldr	r3, [r4, #736]
  4f55cc:	ed937a03 	flds	s14, [r3, #12]
  4f55d0:	edd37a04 	flds	s15, [r3, #16]
  4f55d4:	edd36a09 	flds	s13, [r3, #36]
  4f55d8:	e2832050 	add	r2, r3, #80	; 0x50
  4f55dc:	edd25a03 	flds	s11, [r2, #12]
  4f55e0:	ed926a09 	flds	s12, [r2, #36]
  4f55e4:	ee357ac7 	fsubs	s14, s11, s14
  4f55e8:	e3083000 	movw	r3, #32768	; 0x8000
  4f55ec:	e34c3056 	movt	r3, #49238	; 0xc056
  4f55f0:	e1a00005 	mov	r0, r5
  4f55f4:	e28d107c 	add	r1, sp, #124	; 0x7c
  4f55f8:	ee766a66 	fsubs	s13, s12, s13
  4f55fc:	ed926a04 	flds	s12, [r2, #16]
  4f5600:	e3a02000 	mov	r2, #0	; 0x0
  4f5604:	e58d1000 	str	r1, [sp]
  4f5608:	ed8d7a37 	fsts	s14, [sp, #220]
  4f560c:	ed8d7a3a 	fsts	s14, [sp, #232]
  4f5610:	ed8d8a1f 	fsts	s16, [sp, #124]
  4f5614:	ed8d8a20 	fsts	s16, [sp, #128]
  4f5618:	ed8d8a21 	fsts	s16, [sp, #132]
  4f561c:	ee767a67 	fsubs	s15, s12, s15
  4f5620:	edcd6a39 	fsts	s13, [sp, #228]
  4f5624:	edcd6a3c 	fsts	s13, [sp, #240]
  4f5628:	edcd7a38 	fsts	s15, [sp, #224]
  4f562c:	edcd7a3b 	fsts	s15, [sp, #236]
  4f5630:	eb007d8a 	bl	514c60 <_ZN6glitch4core8vector3dIfE10rotateXYByEdRKS2_>
  4f5634:	e1a00007 	mov	r0, r7
  4f5638:	ebfbfc66 	bl	3f47d8 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  4f563c:	e1a00005 	mov	r0, r5
  4f5640:	ebfbfc64 	bl	3f47d8 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  4f5644:	eddd5a38 	flds	s11, [sp, #224]
  4f5648:	ed9d6a3c 	flds	s12, [sp, #240]
  4f564c:	eddd4a39 	flds	s9, [sp, #228]
  4f5650:	eddd3a3b 	flds	s7, [sp, #236]
  4f5654:	ed9d5a3a 	flds	s10, [sp, #232]
  4f5658:	ed9d4a37 	flds	s8, [sp, #220]
  4f565c:	ee647aa3 	fmuls	s15, s9, s7
  4f5660:	e1a0000b 	mov	r0, fp
  4f5664:	ee656a85 	fmuls	s13, s11, s10
  4f5668:	ee267a04 	fmuls	s14, s12, s8
  4f566c:	ee557a86 	fmscs	s15, s11, s12
  4f5670:	ee536a84 	fmscs	s13, s7, s8
  4f5674:	edcd7a31 	fsts	s15, [sp, #196]
  4f5678:	ee147a85 	fmscs	s14, s9, s10
  4f567c:	edcd6a33 	fsts	s13, [sp, #204]
  4f5680:	ed8d7a32 	fsts	s14, [sp, #200]
  4f5684:	ebfbfc53 	bl	3f47d8 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  4f5688:	e3a02040 	mov	r2, #64	; 0x40
  4f568c:	e1a01006 	mov	r1, r6
  4f5690:	e1a00008 	mov	r0, r8
  4f5694:	ebf9ed35 	bl	370b70 <_ZN3glf11GlobalsBaseD1Ev-0x9d8>
  4f5698:	eef77a00 	fconsts	s15, #112
  4f569c:	e59450e0 	ldr	r5, [r4, #224]
  4f56a0:	e1a01008 	mov	r1, r8
  4f56a4:	e5cd6048 	strb	r6, [sp, #72]
  4f56a8:	e1a0000a 	mov	r0, sl
  4f56ac:	edcd7a11 	fsts	s15, [sp, #68]
  4f56b0:	eddd7a37 	flds	s15, [sp, #220]
  4f56b4:	edcd7a02 	fsts	s15, [sp, #8]
  4f56b8:	eddd7a38 	flds	s15, [sp, #224]
  4f56bc:	edcd7a03 	fsts	s15, [sp, #12]
  4f56c0:	eddd7a39 	flds	s15, [sp, #228]
  4f56c4:	edcd7a04 	fsts	s15, [sp, #16]
  4f56c8:	eddd7a3a 	flds	s15, [sp, #232]
  4f56cc:	edcd7a06 	fsts	s15, [sp, #24]
  4f56d0:	eddd7a3b 	flds	s15, [sp, #236]
  4f56d4:	edcd7a07 	fsts	s15, [sp, #28]
  4f56d8:	eddd7a3c 	flds	s15, [sp, #240]
  4f56dc:	edcd7a08 	fsts	s15, [sp, #32]
  4f56e0:	eddd7a31 	flds	s15, [sp, #196]
  4f56e4:	edcd7a0a 	fsts	s15, [sp, #40]
  4f56e8:	eddd7a32 	flds	s15, [sp, #200]
  4f56ec:	edcd7a0b 	fsts	s15, [sp, #44]
  4f56f0:	eddd7a33 	flds	s15, [sp, #204]
  4f56f4:	edcd7a0c 	fsts	s15, [sp, #48]
  4f56f8:	e5953000 	ldr	r3, [r5]
  4f56fc:	e59370a0 	ldr	r7, [r3, #160]
  4f5700:	ebfeb5c6 	bl	4a2e20 <_ZN6glitch4core10quaternionC1ERKNS0_8CMatrix4IfEE>
  4f5704:	e1a00005 	mov	r0, r5
  4f5708:	e1a0100a 	mov	r1, sl
  4f570c:	e12fff37 	blx	r7
  4f5710:	e59432dc 	ldr	r3, [r4, #732]
  4f5714:	e1530006 	cmp	r3, r6
  4f5718:	da000008 	ble	4f5740 <_ZN4Moto4stepEv+0x844>
  4f571c:	e1a03006 	mov	r3, r6
  4f5720:	e59422e0 	ldr	r2, [r4, #736]
  4f5724:	e2833001 	add	r3, r3, #1	; 0x1
  4f5728:	e0822006 	add	r2, r2, r6
  4f572c:	ed828a09 	fsts	s16, [r2, #36]
  4f5730:	e59422dc 	ldr	r2, [r4, #732]
  4f5734:	e2866050 	add	r6, r6, #80	; 0x50
  4f5738:	e1520003 	cmp	r2, r3
  4f573c:	cafffff7 	bgt	4f5720 <_ZN4Moto4stepEv+0x824>
  4f5740:	e5943024 	ldr	r3, [r4, #36]
  4f5744:	e3530000 	cmp	r3, #0	; 0x0
  4f5748:	0a00000a 	beq	4f5778 <_ZN4Moto4stepEv+0x87c>
  4f574c:	e594309c 	ldr	r3, [r4, #156]
  4f5750:	e3530000 	cmp	r3, #0	; 0x0
  4f5754:	0a000007 	beq	4f5778 <_ZN4Moto4stepEv+0x87c>
  4f5758:	e5943824 	ldr	r3, [r4, #2084]
  4f575c:	e1a00003 	mov	r0, r3
  4f5760:	e5933000 	ldr	r3, [r3]
  4f5764:	e1a0e00f 	mov	lr, pc
  4f5768:	e593f050 	ldr	pc, [r3, #80]
  4f576c:	e1a01000 	mov	r1, r0
  4f5770:	e28400a0 	add	r0, r4, #160	; 0xa0
  4f5774:	ebfbba85 	bl	3e4190 <_ZN13CollisionMesh9transformERKN6glitch4core8CMatrix4IfEE>
  4f5778:	eddf7a47 	flds	s15, [pc, #284]
  4f577c:	ee173a90 	fmrs	r3, s15
  4f5780:	e5843524 	str	r3, [r4, #1316]
  4f5784:	eafffde3 	b	4f4f18 <_ZN4Moto4stepEv+0x1c>
  4f5788:	e59f3114 	ldr	r3, [pc, #276]	; 4f58a4 <_ZN4Moto4stepEv+0x9a8>
  4f578c:	e79f3003 	ldr	r3, [pc, r3]
  4f5790:	ed939a00 	flds	s18, [r3]
  4f5794:	eafffe21 	b	4f5020 <_ZN4Moto4stepEv+0x124>
  4f5798:	e5943000 	ldr	r3, [r4]
  4f579c:	e1a00004 	mov	r0, r4
  4f57a0:	e1a0e00f 	mov	lr, pc
  4f57a4:	e593f158 	ldr	pc, [r3, #344]
  4f57a8:	e3500000 	cmp	r0, #0	; 0x0
  4f57ac:	1afffde2 	bne	4f4f3c <_ZN4Moto4stepEv+0x40>
  4f57b0:	e59437d0 	ldr	r3, [r4, #2000]
  4f57b4:	e3530000 	cmp	r3, #0	; 0x0
  4f57b8:	dafffde0 	ble	4f4f40 <_ZN4Moto4stepEv+0x44>
  4f57bc:	e59427dc 	ldr	r2, [r4, #2012]
  4f57c0:	e5920000 	ldr	r0, [r2]
  4f57c4:	e3500000 	cmp	r0, #0	; 0x0
  4f57c8:	0afffddc 	beq	4f4f40 <_ZN4Moto4stepEv+0x44>
  4f57cc:	e5902884 	ldr	r2, [r0, #2180]
  4f57d0:	e3520000 	cmp	r2, #0	; 0x0
  4f57d4:	0afffdd9 	beq	4f4f40 <_ZN4Moto4stepEv+0x44>
  4f57d8:	e30028b8 	movw	r2, #2232	; 0x8b8
  4f57dc:	e3a08c01 	mov	r8, #256	; 0x100
  4f57e0:	e3a09000 	mov	r9, #0	; 0x0
  4f57e4:	e180a0d2 	ldrd	sl, [r0, r2]
  4f57e8:	e00a6008 	and	r6, sl, r8
  4f57ec:	e00b7009 	and	r7, fp, r9
  4f57f0:	e3560c01 	cmp	r6, #256	; 0x100
  4f57f4:	1afffdd1 	bne	4f4f40 <_ZN4Moto4stepEv+0x44>
  4f57f8:	e3570000 	cmp	r7, #0	; 0x0
  4f57fc:	1afffdcf 	bne	4f4f40 <_ZN4Moto4stepEv+0x44>
  4f5800:	e59029c0 	ldr	r2, [r0, #2496]
  4f5804:	e3520000 	cmp	r2, #0	; 0x0
  4f5808:	1afffdcc 	bne	4f4f40 <_ZN4Moto4stepEv+0x44>
  4f580c:	e5d4350c 	ldrb	r3, [r4, #1292]
  4f5810:	e59026ac 	ldr	r2, [r0, #1708]
  4f5814:	e3530000 	cmp	r3, #0	; 0x0
  4f5818:	02843e51 	addeq	r3, r4, #1296	; 0x510
  4f581c:	0dd37a00 	fldseq	s15, [r3]
  4f5820:	0ef17a67 	fnegseq	s15, s15
  4f5824:	15941510 	ldrne	r1, [r4, #1296]
  4f5828:	0e171a90 	fmrseq	r1, s15
  4f582c:	eb020ad5 	bl	578388 <_ZN9Character4leanEff>
  4f5830:	eafffdc1 	b	4f4f3c <_ZN4Moto4stepEv+0x40>
  4f5834:	e5943824 	ldr	r3, [r4, #2084]
  4f5838:	e3a06000 	mov	r6, #0	; 0x0
  4f583c:	e28d10ac 	add	r1, sp, #172	; 0xac
  4f5840:	e28da05c 	add	sl, sp, #92	; 0x5c
  4f5844:	e1a00003 	mov	r0, r3
  4f5848:	e5933000 	ldr	r3, [r3]
  4f584c:	e59330a8 	ldr	r3, [r3, #168]
  4f5850:	e58d60ac 	str	r6, [sp, #172]
  4f5854:	e58d60b0 	str	r6, [sp, #176]
  4f5858:	e58d60b4 	str	r6, [sp, #180]
  4f585c:	e12fff33 	blx	r3
  4f5860:	e5948824 	ldr	r8, [r4, #2084]
  4f5864:	e1a01006 	mov	r1, r6
  4f5868:	e1a0000a 	mov	r0, sl
  4f586c:	e1a02006 	mov	r2, r6
  4f5870:	e1a03006 	mov	r3, r6
  4f5874:	e598c000 	ldr	ip, [r8]
  4f5878:	eaffff0a 	b	4f54a8 <_ZN4Moto4stepEv+0x5ac>
  4f587c:	eddf7a07 	flds	s15, [pc, #28]
  4f5880:	eeb48ae7 	fcmpes	s16, s15
  4f5884:	eddd6a49 	flds	s13, [sp, #292]
  4f5888:	ed9d6a4a 	flds	s12, [sp, #296]
  4f588c:	ed9d7a4b 	flds	s14, [sp, #300]
  4f5890:	eef1fa10 	fmstat
  4f5894:	4eb08a67 	fcpysmi	s16, s15
  4f5898:	eafffed9 	b	4f5404 <_ZN4Moto4stepEv+0x508>
  4f589c:	00000000 	.word	0x00000000
  4f58a0:	bf666666 	.word	0xbf666666
  4f58a4:	00993e24 	.word	0x00993e24
