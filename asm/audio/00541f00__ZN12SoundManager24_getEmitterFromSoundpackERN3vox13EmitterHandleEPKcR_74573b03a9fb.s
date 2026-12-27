/* _ZN12SoundManager24_getEmitterFromSoundpackERN3vox13EmitterHandleEPKcRbRiPKN6glitch4core8vector3dIfEEb
 * SoundManager::_getEmitterFromSoundpack(vox::EmitterHandle&, char const*, bool&, int&, glitch::core::vector3d<float> const*, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 3344
 * Address: 0x00541f00  Size: 0x408
 * Instruction mode: ARM
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:SoundManager; source candidate from embedded path
 * Source file candidate: SoundManager.cpp
 * Section: .text
 * Alias symbol indices: 3344
 * Status: analysis listing
 */

00541f00 <_ZN12SoundManager24_getEmitterFromSoundpackERN3vox13EmitterHandleEPKcRbRiPKN6glitch4core8vector3dIfEEb>:
  541f00:	eef77a00 	fconsts	s15, #112
  541f04:	ed9f7ad3 	flds	s14, [pc, #844]
  541f08:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  541f0c:	ed2d8b02 	vstmdb	sp!, {d8}
  541f10:	e24dd0d4 	sub	sp, sp, #212	; 0xd4
  541f14:	e1a06003 	mov	r6, r3
  541f18:	e1a07002 	mov	r7, r2
  541f1c:	e59db100 	ldr	fp, [sp, #256]
  541f20:	e280a004 	add	sl, r0, #4	; 0x4
  541f24:	e3a03000 	mov	r3, #0	; 0x0
  541f28:	e3e02000 	mvn	r2, #0	; 0x0
  541f2c:	e5c63000 	strb	r3, [r6]
  541f30:	e1a04000 	mov	r4, r0
  541f34:	e58b2000 	str	r2, [fp]
  541f38:	e1a05001 	mov	r5, r1
  541f3c:	e1a0000a 	mov	r0, sl
  541f40:	e1a01007 	mov	r1, r7
  541f44:	e28d20cc 	add	r2, sp, #204	; 0xcc
  541f48:	e58d3064 	str	r3, [sp, #100]
  541f4c:	ed8d7a0e 	fsts	s14, [sp, #56]
  541f50:	e58d3018 	str	r3, [sp, #24]
  541f54:	edcd7a16 	fsts	s15, [sp, #88]
  541f58:	e58d301c 	str	r3, [sp, #28]
  541f5c:	e58d3020 	str	r3, [sp, #32]
  541f60:	edcd7a0d 	fsts	s15, [sp, #52]
  541f64:	e58d3024 	str	r3, [sp, #36]
  541f68:	edcd7a0f 	fsts	s15, [sp, #60]
  541f6c:	e5cd3028 	strb	r3, [sp, #40]
  541f70:	edcd7a10 	fsts	s15, [sp, #64]
  541f74:	e58d302c 	str	r3, [sp, #44]
  541f78:	edcd7a11 	fsts	s15, [sp, #68]
  541f7c:	e58d3030 	str	r3, [sp, #48]
  541f80:	edcd7a12 	fsts	s15, [sp, #72]
  541f84:	e5cd304c 	strb	r3, [sp, #76]
  541f88:	edcd7a14 	fsts	s15, [sp, #80]
  541f8c:	edcd7a15 	fsts	s15, [sp, #84]
  541f90:	e5cd305c 	strb	r3, [sp, #92]
  541f94:	e58d3060 	str	r3, [sp, #96]
  541f98:	e59d8104 	ldr	r8, [sp, #260]
  541f9c:	e5dd9108 	ldrb	r9, [sp, #264]
  541fa0:	eb100853 	bl	9440f4 <_ZN3vox15VoxSoundPackXML16GetEventSoundUidEPKcRi>
  541fa4:	e3500000 	cmp	r0, #0	; 0x0
  541fa8:	0a000081 	beq	5421b4 <_ZN12SoundManager24_getEmitterFromSoundpackERN3vox13EmitterHandleEPKcRbRiPKN6glitch4core8vector3dIfEEb+0x2b4>
  541fac:	e1a0000a 	mov	r0, sl
  541fb0:	e59d10cc 	ldr	r1, [sp, #204]
  541fb4:	e28d2018 	add	r2, sp, #24	; 0x18
  541fb8:	eb10074b 	bl	943cec <_ZNK3vox15VoxSoundPackXML14GetEmitterInfoEiRNS_14EmitterInfoXMLE>
  541fbc:	e3500000 	cmp	r0, #0	; 0x0
  541fc0:	0a000078 	beq	5421a8 <_ZN12SoundManager24_getEmitterFromSoundpackERN3vox13EmitterHandleEPKcRbRiPKN6glitch4core8vector3dIfEEb+0x2a8>
  541fc4:	e59d7018 	ldr	r7, [sp, #24]
  541fc8:	e3770001 	cmn	r7, #1	; 0x1
  541fcc:	01a02007 	moveq	r2, r7
  541fd0:	0a000014 	beq	542028 <_ZN12SoundManager24_getEmitterFromSoundpackERN3vox13EmitterHandleEPKcRbRiPKN6glitch4core8vector3dIfEEb+0x128>
  541fd4:	e1a0000a 	mov	r0, sl
  541fd8:	e1a01007 	mov	r1, r7
  541fdc:	e28d20b8 	add	r2, sp, #184	; 0xb8
  541fe0:	e28d30c0 	add	r3, sp, #192	; 0xc0
  541fe4:	e28dc0c8 	add	ip, sp, #200	; 0xc8
  541fe8:	e58dc000 	str	ip, [sp]
  541fec:	e28dc0c4 	add	ip, sp, #196	; 0xc4
  541ff0:	e58dc004 	str	ip, [sp, #4]
  541ff4:	e28dc0bc 	add	ip, sp, #188	; 0xbc
  541ff8:	e58dc008 	str	ip, [sp, #8]
  541ffc:	eb100681 	bl	943a08 <_ZNK3vox15VoxSoundPackXML17GetDataSourceInfoEiRPKcRNS_11FormatTypesERiS6_RNS_21VoxSourceLoadingFlagsE>
  542000:	e3500000 	cmp	r0, #0	; 0x0
  542004:	0a000006 	beq	542024 <_ZN12SoundManager24_getEmitterFromSoundpackERN3vox13EmitterHandleEPKcRbRiPKN6glitch4core8vector3dIfEEb+0x124>
  542008:	e59d30c4 	ldr	r3, [sp, #196]
  54200c:	e3730001 	cmn	r3, #1	; 0x1
  542010:	0a000003 	beq	542024 <_ZN12SoundManager24_getEmitterFromSoundpackERN3vox13EmitterHandleEPKcRbRiPKN6glitch4core8vector3dIfEEb+0x124>
  542014:	e5942068 	ldr	r2, [r4, #104]
  542018:	e7d23003 	ldrb	r3, [r2, r3]
  54201c:	e3530000 	cmp	r3, #0	; 0x0
  542020:	0a00008e 	beq	542260 <_ZN12SoundManager24_getEmitterFromSoundpackERN3vox13EmitterHandleEPKcRbRiPKN6glitch4core8vector3dIfEEb+0x360>
  542024:	e59d2018 	ldr	r2, [sp, #24]
  542028:	e5943064 	ldr	r3, [r4, #100]
  54202c:	e0822102 	add	r2, r2, r2, lsl #2
  542030:	e3590000 	cmp	r9, #0	; 0x0
  542034:	e28d6068 	add	r6, sp, #104	; 0x68
  542038:	e0832182 	add	r2, r3, r2, lsl #3
  54203c:	e59d3020 	ldr	r3, [sp, #32]
  542040:	e59410cc 	ldr	r1, [r4, #204]
  542044:	e1a00006 	mov	r0, r6
  542048:	12833001 	addne	r3, r3, #1	; 0x1
  54204c:	e3a07000 	mov	r7, #0	; 0x0
  542050:	e58d7000 	str	r7, [sp]
  542054:	eb0f3be4 	bl	910fec <_ZN3vox9VoxEngine18CreateEmitterAsyncERNS_10DataHandleEiPv>
  542058:	e1a01006 	mov	r1, r6
  54205c:	e1a00005 	mov	r0, r5
  542060:	eb0f5a47 	bl	918984 <_ZN3vox13EmitterHandleaSERKS0_>
  542064:	e1a00006 	mov	r0, r6
  542068:	eb0f59e2 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  54206c:	e59d202c 	ldr	r2, [sp, #44]
  542070:	e3520001 	cmp	r2, #1	; 0x1
  542074:	0a00001b 	beq	5420e8 <_ZN12SoundManager24_getEmitterFromSoundpackERN3vox13EmitterHandleEPKcRbRiPKN6glitch4core8vector3dIfEEb+0x1e8>
  542078:	e3520002 	cmp	r2, #2	; 0x2
  54207c:	0a00000d 	beq	5420b8 <_ZN12SoundManager24_getEmitterFromSoundpackERN3vox13EmitterHandleEPKcRbRiPKN6glitch4core8vector3dIfEEb+0x1b8>
  542080:	e1520007 	cmp	r2, r7
  542084:	1a000020 	bne	54210c <_ZN12SoundManager24_getEmitterFromSoundpackERN3vox13EmitterHandleEPKcRbRiPKN6glitch4core8vector3dIfEEb+0x20c>
  542088:	e59400cc 	ldr	r0, [r4, #204]
  54208c:	e1a01005 	mov	r1, r5
  542090:	e3a03001 	mov	r3, #1	; 0x1
  542094:	eb0f3d33 	bl	911568 <_ZN3vox9VoxEngine22Set3DEmitterParameteriERNS_13EmitterHandleEii>
  542098:	e3a0c000 	mov	ip, #0	; 0x0
  54209c:	e59400cc 	ldr	r0, [r4, #204]
  5420a0:	e1a0200c 	mov	r2, ip
  5420a4:	e1a01005 	mov	r1, r5
  5420a8:	e1a0300c 	mov	r3, ip
  5420ac:	e58dc000 	str	ip, [sp]
  5420b0:	eb0f3d09 	bl	9114dc <_ZN3vox9VoxEngine20Set3DEmitterPositionERNS_13EmitterHandleEfff>
  5420b4:	ea000014 	b	54210c <_ZN12SoundManager24_getEmitterFromSoundpackERN3vox13EmitterHandleEPKcRbRiPKN6glitch4core8vector3dIfEEb+0x20c>
  5420b8:	e1a02007 	mov	r2, r7
  5420bc:	e59400cc 	ldr	r0, [r4, #204]
  5420c0:	e1a01005 	mov	r1, r5
  5420c4:	e3a03001 	mov	r3, #1	; 0x1
  5420c8:	eb0f3d26 	bl	911568 <_ZN3vox9VoxEngine22Set3DEmitterParameteriERNS_13EmitterHandleEii>
  5420cc:	e3a0c000 	mov	ip, #0	; 0x0
  5420d0:	e59400cc 	ldr	r0, [r4, #204]
  5420d4:	e1a0200c 	mov	r2, ip
  5420d8:	e1a01005 	mov	r1, r5
  5420dc:	e1a0300c 	mov	r3, ip
  5420e0:	e58dc000 	str	ip, [sp]
  5420e4:	eb0f3cfc 	bl	9114dc <_ZN3vox9VoxEngine20Set3DEmitterPositionERNS_13EmitterHandleEfff>
  5420e8:	e3580000 	cmp	r8, #0	; 0x0
  5420ec:	0a00007f 	beq	5422f0 <_ZN12SoundManager24_getEmitterFromSoundpackERN3vox13EmitterHandleEPKcRbRiPKN6glitch4core8vector3dIfEEb+0x3f0>
  5420f0:	e59400cc 	ldr	r0, [r4, #204]
  5420f4:	e1a01005 	mov	r1, r5
  5420f8:	e5982000 	ldr	r2, [r8]
  5420fc:	edd87a02 	flds	s15, [r8, #8]
  542100:	e5983004 	ldr	r3, [r8, #4]
  542104:	edcd7a00 	fsts	s15, [sp]
  542108:	eb0f3cf3 	bl	9114dc <_ZN3vox9VoxEngine20Set3DEmitterPositionERNS_13EmitterHandleEfff>
  54210c:	e59400cc 	ldr	r0, [r4, #204]
  542110:	e1a01005 	mov	r1, r5
  542114:	e3a02002 	mov	r2, #2	; 0x2
  542118:	e59d3034 	ldr	r3, [sp, #52]
  54211c:	eb0f3d0a 	bl	91154c <_ZN3vox9VoxEngine22Set3DEmitterParameterfERNS_13EmitterHandleEif>
  542120:	e59400cc 	ldr	r0, [r4, #204]
  542124:	e1a01005 	mov	r1, r5
  542128:	e3a02001 	mov	r2, #1	; 0x1
  54212c:	e59d3038 	ldr	r3, [sp, #56]
  542130:	eb0f3d05 	bl	91154c <_ZN3vox9VoxEngine22Set3DEmitterParameterfERNS_13EmitterHandleEif>
  542134:	e59400cc 	ldr	r0, [r4, #204]
  542138:	e1a01005 	mov	r1, r5
  54213c:	e3a02003 	mov	r2, #3	; 0x3
  542140:	e59d303c 	ldr	r3, [sp, #60]
  542144:	eb0f3d00 	bl	91154c <_ZN3vox9VoxEngine22Set3DEmitterParameterfERNS_13EmitterHandleEif>
  542148:	e59d3030 	ldr	r3, [sp, #48]
  54214c:	e59400cc 	ldr	r0, [r4, #204]
  542150:	e1a01005 	mov	r1, r5
  542154:	e3a02000 	mov	r2, #0	; 0x0
  542158:	eb0f3dd3 	bl	9118ac <_ZN3vox9VoxEngine22SetDSPEmitterParameterERNS_13EmitterHandleEiPKv>
  54215c:	e5dd304c 	ldrb	r3, [sp, #76]
  542160:	ed9d8a10 	flds	s16, [sp, #64]
  542164:	eddd8a14 	flds	s17, [sp, #80]
  542168:	e3530000 	cmp	r3, #0	; 0x0
  54216c:	1a000027 	bne	542210 <_ZN12SoundManager24_getEmitterFromSoundpackERN3vox13EmitterHandleEPKcRbRiPKN6glitch4core8vector3dIfEEb+0x310>
  542170:	e5dd305c 	ldrb	r3, [sp, #92]
  542174:	e3530000 	cmp	r3, #0	; 0x0
  542178:	1a000012 	bne	5421c8 <_ZN12SoundManager24_getEmitterFromSoundpackERN3vox13EmitterHandleEPKcRbRiPKN6glitch4core8vector3dIfEEb+0x2c8>
  54217c:	ee182a10 	fmrs	r2, s16
  542180:	e59400cc 	ldr	r0, [r4, #204]
  542184:	e1a01005 	mov	r1, r5
  542188:	e3a03000 	mov	r3, #0	; 0x0
  54218c:	eb0f3be1 	bl	911118 <_ZN3vox9VoxEngine7SetGainERNS_13EmitterHandleEff>
  542190:	e59400cc 	ldr	r0, [r4, #204]
  542194:	e1a01005 	mov	r1, r5
  542198:	ee182a90 	fmrs	r2, s17
  54219c:	e3a03000 	mov	r3, #0	; 0x0
  5421a0:	eb0f3bf3 	bl	911174 <_ZN3vox9VoxEngine8SetPitchERNS_13EmitterHandleEff>
  5421a4:	e3a00001 	mov	r0, #1	; 0x1
  5421a8:	e28dd0d4 	add	sp, sp, #212	; 0xd4
  5421ac:	ecbd8b02 	vldmia	sp!, {d8}
  5421b0:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  5421b4:	e1a01007 	mov	r1, r7
  5421b8:	e1a0000a 	mov	r0, sl
  5421bc:	e28d2018 	add	r2, sp, #24	; 0x18
  5421c0:	eb1006c0 	bl	943cc8 <_ZNK3vox15VoxSoundPackXML14GetEmitterInfoEPKcRNS_14EmitterInfoXMLE>
  5421c4:	eaffff7c 	b	541fbc <_ZN12SoundManager24_getEmitterFromSoundpackERN3vox13EmitterHandleEPKcRbRiPKN6glitch4core8vector3dIfEEb+0xbc>
  5421c8:	ebf8bcc6 	bl	3714e8 <_ZN3glf11GlobalsBaseD1Ev-0x60>
  5421cc:	e30f30cb 	movw	r3, #61643	; 0xf0cb
  5421d0:	e342388d 	movt	r3, #10381	; 0x288d
  5421d4:	eddf6a20 	flds	s13, [pc, #128]
  5421d8:	eddd7a15 	flds	s15, [sp, #84]
  5421dc:	ed9d7a16 	flds	s14, [sp, #88]
  5421e0:	ee377a67 	fsubs	s14, s14, s15
  5421e4:	e0c31093 	smull	r1, r3, r3, r0
  5421e8:	e1a02fc0 	asr	r2, r0, #31
  5421ec:	e0623243 	rsb	r3, r2, r3, asr #4
  5421f0:	e3a02065 	mov	r2, #101	; 0x65
  5421f4:	e0620392 	mls	r2, r2, r3, r0
  5421f8:	ee062a10 	fmsr	s12, r2
  5421fc:	eeb86ac6 	fsitos	s12, s12
  542200:	eec66a26 	fdivs	s13, s12, s13
  542204:	ee467a87 	fmacs	s15, s13, s14
  542208:	ee688aa7 	fmuls	s17, s17, s15
  54220c:	eaffffda 	b	54217c <_ZN12SoundManager24_getEmitterFromSoundpackERN3vox13EmitterHandleEPKcRbRiPKN6glitch4core8vector3dIfEEb+0x27c>
  542210:	ebf8bcb4 	bl	3714e8 <_ZN3glf11GlobalsBaseD1Ev-0x60>
  542214:	e30f30cb 	movw	r3, #61643	; 0xf0cb
  542218:	e342388d 	movt	r3, #10381	; 0x288d
  54221c:	eddf6a0e 	flds	s13, [pc, #56]
  542220:	eddd7a11 	flds	s15, [sp, #68]
  542224:	ed9d7a12 	flds	s14, [sp, #72]
  542228:	ee377a67 	fsubs	s14, s14, s15
  54222c:	e0c31093 	smull	r1, r3, r3, r0
  542230:	e1a02fc0 	asr	r2, r0, #31
  542234:	e0623243 	rsb	r3, r2, r3, asr #4
  542238:	e3a02065 	mov	r2, #101	; 0x65
  54223c:	e0620392 	mls	r2, r2, r3, r0
  542240:	ee062a10 	fmsr	s12, r2
  542244:	eeb86ac6 	fsitos	s12, s12
  542248:	eec66a26 	fdivs	s13, s12, s13
  54224c:	ee467a87 	fmacs	s15, s13, s14
  542250:	ee288a27 	fmuls	s16, s16, s15
  542254:	eaffffc5 	b	542170 <_ZN12SoundManager24_getEmitterFromSoundpackERN3vox13EmitterHandleEPKcRbRiPKN6glitch4core8vector3dIfEEb+0x270>
  542258:	7f7fffff 	.word	0x7f7fffff
  54225c:	42c80000 	.word	0x42c80000
  542260:	e087c107 	add	ip, r7, r7, lsl #2
  542264:	e59de0c8 	ldr	lr, [sp, #200]
  542268:	e5943064 	ldr	r3, [r4, #100]
  54226c:	e28da090 	add	sl, sp, #144	; 0x90
  542270:	e1a0c18c 	lsl	ip, ip, #3
  542274:	e59d20c0 	ldr	r2, [sp, #192]
  542278:	e083300c 	add	r3, r3, ip
  54227c:	e59d10b8 	ldr	r1, [sp, #184]
  542280:	e58d3014 	str	r3, [sp, #20]
  542284:	e1a0000a 	mov	r0, sl
  542288:	e59d30bc 	ldr	r3, [sp, #188]
  54228c:	e58de000 	str	lr, [sp]
  542290:	e58dc010 	str	ip, [sp, #16]
  542294:	eb0f723e 	bl	91eb94 <_ZN3vox8VoxUtils24LoadDataSourceFromFileExEPKciNS_21VoxSourceLoadingFlagsEi>
  542298:	e1a0100a 	mov	r1, sl
  54229c:	e59d0014 	ldr	r0, [sp, #20]
  5422a0:	eb0f58d4 	bl	9185f8 <_ZN3vox10DataHandleaSERKS0_>
  5422a4:	e1a0000a 	mov	r0, sl
  5422a8:	eb0f586f 	bl	91846c <_ZN3vox10DataHandleD1Ev>
  5422ac:	e59dc010 	ldr	ip, [sp, #16]
  5422b0:	e5941064 	ldr	r1, [r4, #100]
  5422b4:	e59400cc 	ldr	r0, [r4, #204]
  5422b8:	e081100c 	add	r1, r1, ip
  5422bc:	e59d20c4 	ldr	r2, [sp, #196]
  5422c0:	eb0f3ae8 	bl	910e68 <_ZN3vox9VoxEngine17SetPriorityBankIdERNS_10DataHandleEi>
  5422c4:	e5941064 	ldr	r1, [r4, #100]
  5422c8:	e59dc010 	ldr	ip, [sp, #16]
  5422cc:	e1a02007 	mov	r2, r7
  5422d0:	e59400cc 	ldr	r0, [r4, #204]
  5422d4:	e081100c 	add	r1, r1, ip
  5422d8:	eb0f3ae9 	bl	910e84 <_ZN3vox9VoxEngine6SetUidERNS_10DataHandleEi>
  5422dc:	e59d2018 	ldr	r2, [sp, #24]
  5422e0:	e3a03001 	mov	r3, #1	; 0x1
  5422e4:	e5c63000 	strb	r3, [r6]
  5422e8:	e58b7000 	str	r7, [fp]
  5422ec:	eaffff4d 	b	542028 <_ZN12SoundManager24_getEmitterFromSoundpackERN3vox13EmitterHandleEPKcRbRiPKN6glitch4core8vector3dIfEEb+0x128>
  5422f0:	e1a02008 	mov	r2, r8
  5422f4:	e59400cc 	ldr	r0, [r4, #204]
  5422f8:	e1a01005 	mov	r1, r5
  5422fc:	e3a03001 	mov	r3, #1	; 0x1
  542300:	eb0f3c98 	bl	911568 <_ZN3vox9VoxEngine22Set3DEmitterParameteriERNS_13EmitterHandleEii>
  542304:	eaffff80 	b	54210c <_ZN12SoundManager24_getEmitterFromSoundpackERN3vox13EmitterHandleEPKcRbRiPKN6glitch4core8vector3dIfEEb+0x20c>
