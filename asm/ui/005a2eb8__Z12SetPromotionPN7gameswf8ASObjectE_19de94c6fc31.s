/* _Z12SetPromotionPN7gameswf8ASObjectE
 * SetPromotion(gameswf::ASObject*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13945
 * Address: 0x005a2eb8  Size: 0x7c4
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:SetPromotion
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 13945
 * Status: analysis listing
 */

005a2eb8 <_Z12SetPromotionPN7gameswf8ASObjectE>:
  5a2eb8:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  5a2ebc:	e59f5474 	ldr	r5, [pc, #1140]	; 5a3338 <_Z12SetPromotionPN7gameswf8ASObjectE+0x480>
  5a2ec0:	e59f1474 	ldr	r1, [pc, #1140]	; 5a333c <_Z12SetPromotionPN7gameswf8ASObjectE+0x484>
  5a2ec4:	e24dd0d4 	sub	sp, sp, #212	; 0xd4
  5a2ec8:	e08f5005 	add	r5, pc, r5
  5a2ecc:	e28d70b8 	add	r7, sp, #184	; 0xb8
  5a2ed0:	e1a0b000 	mov	fp, r0
  5a2ed4:	e28d4054 	add	r4, sp, #84	; 0x54
  5a2ed8:	e7952001 	ldr	r2, [r5, r1]
  5a2edc:	e58d1020 	str	r1, [sp, #32]
  5a2ee0:	e59f1458 	ldr	r1, [pc, #1112]	; 5a3340 <_Z12SetPromotionPN7gameswf8ASObjectE+0x488>
  5a2ee4:	e5903000 	ldr	r3, [r0]
  5a2ee8:	e1a00007 	mov	r0, r7
  5a2eec:	e5922000 	ldr	r2, [r2]
  5a2ef0:	e08f1001 	add	r1, pc, r1
  5a2ef4:	e58d20cc 	str	r2, [sp, #204]
  5a2ef8:	e593601c 	ldr	r6, [r3, #28]
  5a2efc:	ebffd889 	bl	599128 <_ZN7gameswf7StringIC1EPKc>
  5a2f00:	e59f143c 	ldr	r1, [pc, #1084]	; 5a3344 <_Z12SetPromotionPN7gameswf8ASObjectE+0x48c>
  5a2f04:	e1a00004 	mov	r0, r4
  5a2f08:	e3a03000 	mov	r3, #0	; 0x0
  5a2f0c:	e5cd3055 	strb	r3, [sp, #85]
  5a2f10:	e08f1001 	add	r1, pc, r1
  5a2f14:	e5cd3054 	strb	r3, [sp, #84]
  5a2f18:	eb11d8e3 	bl	a192ac <_ZN7gameswf7ASValue9setStringEPKc>
  5a2f1c:	e1a01007 	mov	r1, r7
  5a2f20:	e1a02004 	mov	r2, r4
  5a2f24:	e1a0000b 	mov	r0, fp
  5a2f28:	e12fff36 	blx	r6
  5a2f2c:	e1a00004 	mov	r0, r4
  5a2f30:	eb11d664 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5a2f34:	e1dd3bd8 	ldrsb	r3, [sp, #184]
  5a2f38:	e3730001 	cmn	r3, #1	; 0x1
  5a2f3c:	0a000198 	beq	5a35a4 <_Z12SetPromotionPN7gameswf8ASObjectE+0x6ec>
  5a2f40:	e59b3000 	ldr	r3, [fp]
  5a2f44:	e28d60a4 	add	r6, sp, #164	; 0xa4
  5a2f48:	e59f13f8 	ldr	r1, [pc, #1016]	; 5a3348 <_Z12SetPromotionPN7gameswf8ASObjectE+0x490>
  5a2f4c:	e1a00006 	mov	r0, r6
  5a2f50:	e28d2060 	add	r2, sp, #96	; 0x60
  5a2f54:	e58d201c 	str	r2, [sp, #28]
  5a2f58:	e08f1001 	add	r1, pc, r1
  5a2f5c:	e593701c 	ldr	r7, [r3, #28]
  5a2f60:	ebffd870 	bl	599128 <_ZN7gameswf7StringIC1EPKc>
  5a2f64:	e59d301c 	ldr	r3, [sp, #28]
  5a2f68:	ed9f7bf0 	vldr	d7, [pc, #960]	; 5a3330 <_Z12SetPromotionPN7gameswf8ASObjectE+0x478>
  5a2f6c:	e28d4048 	add	r4, sp, #72	; 0x48
  5a2f70:	e3a0c002 	mov	ip, #2	; 0x2
  5a2f74:	e1a02004 	mov	r2, r4
  5a2f78:	ed8d7b18 	vstr	d7, [sp, #96]
  5a2f7c:	e8930003 	ldm	r3, {r0, r1}
  5a2f80:	e2843004 	add	r3, r4, #4	; 0x4
  5a2f84:	e5cdc048 	strb	ip, [sp, #72]
  5a2f88:	e8830003 	stm	r3, {r0, r1}
  5a2f8c:	e3a03000 	mov	r3, #0	; 0x0
  5a2f90:	e1a01006 	mov	r1, r6
  5a2f94:	e5cd3049 	strb	r3, [sp, #73]
  5a2f98:	e1a0000b 	mov	r0, fp
  5a2f9c:	e12fff37 	blx	r7
  5a2fa0:	e1a00004 	mov	r0, r4
  5a2fa4:	eb11d647 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5a2fa8:	e1dd3ad4 	ldrsb	r3, [sp, #164]
  5a2fac:	e3730001 	cmn	r3, #1	; 0x1
  5a2fb0:	0a00017f 	beq	5a35b4 <_Z12SetPromotionPN7gameswf8ASObjectE+0x6fc>
  5a2fb4:	e59fc390 	ldr	ip, [pc, #912]	; 5a334c <_Z12SetPromotionPN7gameswf8ASObjectE+0x494>
  5a2fb8:	e3073afc 	movw	r3, #31484	; 0x7afc
  5a2fbc:	e3403001 	movt	r3, #1	; 0x1
  5a2fc0:	e795200c 	ldr	r2, [r5, ip]
  5a2fc4:	e58dc00c 	str	ip, [sp, #12]
  5a2fc8:	e5922000 	ldr	r2, [r2]
  5a2fcc:	e7923003 	ldr	r3, [r2, r3]
  5a2fd0:	e5933014 	ldr	r3, [r3, #20]
  5a2fd4:	e3530000 	cmp	r3, #0	; 0x0
  5a2fd8:	0a0000e7 	beq	5a337c <_Z12SetPromotionPN7gameswf8ASObjectE+0x4c4>
  5a2fdc:	e59f336c 	ldr	r3, [pc, #876]	; 5a3350 <_Z12SetPromotionPN7gameswf8ASObjectE+0x498>
  5a2fe0:	e3041dd3 	movw	r1, #19923	; 0x4dd3
  5a2fe4:	e59f2368 	ldr	r2, [pc, #872]	; 5a3354 <_Z12SetPromotionPN7gameswf8ASObjectE+0x49c>
  5a2fe8:	e3411062 	movt	r1, #4194	; 0x1062
  5a2fec:	e08f3003 	add	r3, pc, r3
  5a2ff0:	e58d3024 	str	r3, [sp, #36]
  5a2ff4:	e59f335c 	ldr	r3, [pc, #860]	; 5a3358 <_Z12SetPromotionPN7gameswf8ASObjectE+0x4a0>
  5a2ff8:	e3a06000 	mov	r6, #0	; 0x0
  5a2ffc:	e58d1010 	str	r1, [sp, #16]
  5a3000:	e08f3003 	add	r3, pc, r3
  5a3004:	e58d3028 	str	r3, [sp, #40]
  5a3008:	e59f334c 	ldr	r3, [pc, #844]	; 5a335c <_Z12SetPromotionPN7gameswf8ASObjectE+0x4a4>
  5a300c:	e58d2008 	str	r2, [sp, #8]
  5a3010:	e08f3003 	add	r3, pc, r3
  5a3014:	e58d302c 	str	r3, [sp, #44]
  5a3018:	e59f3340 	ldr	r3, [pc, #832]	; 5a3360 <_Z12SetPromotionPN7gameswf8ASObjectE+0x4a8>
  5a301c:	e58db014 	str	fp, [sp, #20]
  5a3020:	e58d3018 	str	r3, [sp, #24]
  5a3024:	eb12f7cb 	bl	a60f58 <_ZN3iap10InAppStore16GetStoreInstanceEv>
  5a3028:	eb130105 	bl	a63444 <_ZNK3iap10InAppStore17GetPromotionCountEv>
  5a302c:	e1500006 	cmp	r0, r6
  5a3030:	9a0000d1 	bls	5a337c <_Z12SetPromotionPN7gameswf8ASObjectE+0x4c4>
  5a3034:	eb12f7c7 	bl	a60f58 <_ZN3iap10InAppStore16GetStoreInstanceEv>
  5a3038:	e1a01006 	mov	r1, r6
  5a303c:	eb130108 	bl	a63464 <_ZNK3iap10InAppStore12GetPromotionEj>
  5a3040:	e1a0b000 	mov	fp, r0
  5a3044:	eb12f6bc 	bl	a60b3c <_ZNK3iap9Promotion12GetStartTimeEv>
  5a3048:	e250a000 	subs	sl, r0, #0	; 0x0
  5a304c:	0a000147 	beq	5a3570 <_Z12SetPromotionPN7gameswf8ASObjectE+0x6b8>
  5a3050:	ebf73543 	bl	370564 <strlen@plt>
  5a3054:	e08a0000 	add	r0, sl, r0
  5a3058:	e15a0000 	cmp	sl, r0
  5a305c:	0a000137 	beq	5a3540 <_Z12SetPromotionPN7gameswf8ASObjectE+0x688>
  5a3060:	e06a4000 	rsb	r4, sl, r0
  5a3064:	e3740113 	cmn	r4, #-1073741820	; 0xc0000004
  5a3068:	8a00017f 	bhi	5a366c <_Z12SetPromotionPN7gameswf8ASObjectE+0x7b4>
  5a306c:	e284801d 	add	r8, r4, #29	; 0x1d
  5a3070:	e284000d 	add	r0, r4, #13	; 0xd
  5a3074:	e3540000 	cmp	r4, #0	; 0x0
  5a3078:	13580a01 	cmpne	r8, #4096	; 0x1000
  5a307c:	91a08004 	movls	r8, r4
  5a3080:	9a000007 	bls	5a30a4 <_Z12SetPromotionPN7gameswf8ASObjectE+0x1ec>
  5a3084:	e1a08a08 	lsl	r8, r8, #20
  5a3088:	e2843a01 	add	r3, r4, #4096	; 0x1000
  5a308c:	e1a08a28 	lsr	r8, r8, #20
  5a3090:	e0688003 	rsb	r8, r8, r3
  5a3094:	e3e0310f 	mvn	r3, #-1073741821	; 0xc0000003
  5a3098:	e1580003 	cmp	r8, r3
  5a309c:	21a08003 	movcs	r8, r3
  5a30a0:	e288000d 	add	r0, r8, #13	; 0xd
  5a30a4:	ebf7a4af 	bl	38c368 <_Z11CustomAllocj>
  5a30a8:	e3540001 	cmp	r4, #1	; 0x1
  5a30ac:	e3a03000 	mov	r3, #0	; 0x0
  5a30b0:	e5808004 	str	r8, [r0, #4]
  5a30b4:	e1a07000 	mov	r7, r0
  5a30b8:	e280800c 	add	r8, r0, #12	; 0xc
  5a30bc:	e5803008 	str	r3, [r0, #8]
  5a30c0:	0a000115 	beq	5a351c <_Z12SetPromotionPN7gameswf8ASObjectE+0x664>
  5a30c4:	e1a0100a 	mov	r1, sl
  5a30c8:	e1a00008 	mov	r0, r8
  5a30cc:	e1a02004 	mov	r2, r4
  5a30d0:	ebf737b7 	bl	370fb4 <memcpy@plt>
  5a30d4:	e3a03000 	mov	r3, #0	; 0x0
  5a30d8:	e5874000 	str	r4, [r7]
  5a30dc:	e5873008 	str	r3, [r7, #8]
  5a30e0:	e7c83004 	strb	r3, [r8, r4]
  5a30e4:	e28d00d0 	add	r0, sp, #208	; 0xd0
  5a30e8:	e520805c 	str	r8, [r0, #-92]!
  5a30ec:	ebffff18 	bl	5a2d54 <_Z24GetSecondsFromTimeStringRKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  5a30f0:	e59d1008 	ldr	r1, [sp, #8]
  5a30f4:	e59d4074 	ldr	r4, [sp, #116]
  5a30f8:	e7957001 	ldr	r7, [r5, r1]
  5a30fc:	e244400c 	sub	r4, r4, #12	; 0xc
  5a3100:	e1540007 	cmp	r4, r7
  5a3104:	e58d0004 	str	r0, [sp, #4]
  5a3108:	1a000148 	bne	5a3630 <_Z12SetPromotionPN7gameswf8ASObjectE+0x778>
  5a310c:	e1a0000b 	mov	r0, fp
  5a3110:	eb12f68b 	bl	a60b44 <_ZNK3iap9Promotion10GetEndTimeEv>
  5a3114:	e2509000 	subs	r9, r0, #0	; 0x0
  5a3118:	0a00011a 	beq	5a3588 <_Z12SetPromotionPN7gameswf8ASObjectE+0x6d0>
  5a311c:	ebf73510 	bl	370564 <strlen@plt>
  5a3120:	e0890000 	add	r0, r9, r0
  5a3124:	e1590000 	cmp	r9, r0
  5a3128:	0a000108 	beq	5a3550 <_Z12SetPromotionPN7gameswf8ASObjectE+0x698>
  5a312c:	e0694000 	rsb	r4, r9, r0
  5a3130:	e3740113 	cmn	r4, #-1073741820	; 0xc0000004
  5a3134:	8a000146 	bhi	5a3654 <_Z12SetPromotionPN7gameswf8ASObjectE+0x79c>
  5a3138:	e284a01d 	add	sl, r4, #29	; 0x1d
  5a313c:	e284000d 	add	r0, r4, #13	; 0xd
  5a3140:	e3540000 	cmp	r4, #0	; 0x0
  5a3144:	135a0a01 	cmpne	sl, #4096	; 0x1000
  5a3148:	91a0a004 	movls	sl, r4
  5a314c:	9a000007 	bls	5a3170 <_Z12SetPromotionPN7gameswf8ASObjectE+0x2b8>
  5a3150:	e1a0aa0a 	lsl	sl, sl, #20
  5a3154:	e2843a01 	add	r3, r4, #4096	; 0x1000
  5a3158:	e1a0aa2a 	lsr	sl, sl, #20
  5a315c:	e06aa003 	rsb	sl, sl, r3
  5a3160:	e3e0310f 	mvn	r3, #-1073741821	; 0xc0000003
  5a3164:	e15a0003 	cmp	sl, r3
  5a3168:	21a0a003 	movcs	sl, r3
  5a316c:	e28a000d 	add	r0, sl, #13	; 0xd
  5a3170:	ebf7a47c 	bl	38c368 <_Z11CustomAllocj>
  5a3174:	e3540001 	cmp	r4, #1	; 0x1
  5a3178:	e3a03000 	mov	r3, #0	; 0x0
  5a317c:	e580a004 	str	sl, [r0, #4]
  5a3180:	e1a08000 	mov	r8, r0
  5a3184:	e280a00c 	add	sl, r0, #12	; 0xc
  5a3188:	e5803008 	str	r3, [r0, #8]
  5a318c:	0a0000e5 	beq	5a3528 <_Z12SetPromotionPN7gameswf8ASObjectE+0x670>
  5a3190:	e1a01009 	mov	r1, r9
  5a3194:	e1a0000a 	mov	r0, sl
  5a3198:	e1a02004 	mov	r2, r4
  5a319c:	ebf73784 	bl	370fb4 <memcpy@plt>
  5a31a0:	e3a03000 	mov	r3, #0	; 0x0
  5a31a4:	e5884000 	str	r4, [r8]
  5a31a8:	e5883008 	str	r3, [r8, #8]
  5a31ac:	e7ca3004 	strb	r3, [sl, r4]
  5a31b0:	e28d00d0 	add	r0, sp, #208	; 0xd0
  5a31b4:	e520a060 	str	sl, [r0, #-96]!
  5a31b8:	ebfffee5 	bl	5a2d54 <_Z24GetSecondsFromTimeStringRKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  5a31bc:	e59d4070 	ldr	r4, [sp, #112]
  5a31c0:	e244400c 	sub	r4, r4, #12	; 0xc
  5a31c4:	e1540007 	cmp	r4, r7
  5a31c8:	e1a09000 	mov	r9, r0
  5a31cc:	1a0000fc 	bne	5a35c4 <_Z12SetPromotionPN7gameswf8ASObjectE+0x70c>
  5a31d0:	eb12f760 	bl	a60f58 <_ZN3iap10InAppStore16GetStoreInstanceEv>
  5a31d4:	e1a01000 	mov	r1, r0
  5a31d8:	e28d006c 	add	r0, sp, #108	; 0x6c
  5a31dc:	eb130205 	bl	a639f8 <_ZN3iap10InAppStore17GetLastServerDateEv>
  5a31e0:	e59d106c 	ldr	r1, [sp, #108]
  5a31e4:	e3510000 	cmp	r1, #0	; 0x0
  5a31e8:	0a0000e3 	beq	5a357c <_Z12SetPromotionPN7gameswf8ASObjectE+0x6c4>
  5a31ec:	e1a00001 	mov	r0, r1
  5a31f0:	e58d1000 	str	r1, [sp]
  5a31f4:	ebf734da 	bl	370564 <strlen@plt>
  5a31f8:	e59d1000 	ldr	r1, [sp]
  5a31fc:	e0810000 	add	r0, r1, r0
  5a3200:	e1510000 	cmp	r1, r0
  5a3204:	0a0000d5 	beq	5a3560 <_Z12SetPromotionPN7gameswf8ASObjectE+0x6a8>
  5a3208:	e0614000 	rsb	r4, r1, r0
  5a320c:	e3740113 	cmn	r4, #-1073741820	; 0xc0000004
  5a3210:	8a000112 	bhi	5a3660 <_Z12SetPromotionPN7gameswf8ASObjectE+0x7a8>
  5a3214:	e284a01d 	add	sl, r4, #29	; 0x1d
  5a3218:	e284000d 	add	r0, r4, #13	; 0xd
  5a321c:	e3540000 	cmp	r4, #0	; 0x0
  5a3220:	135a0a01 	cmpne	sl, #4096	; 0x1000
  5a3224:	91a0a004 	movls	sl, r4
  5a3228:	9a000007 	bls	5a324c <_Z12SetPromotionPN7gameswf8ASObjectE+0x394>
  5a322c:	e1a0aa0a 	lsl	sl, sl, #20
  5a3230:	e2843a01 	add	r3, r4, #4096	; 0x1000
  5a3234:	e1a0aa2a 	lsr	sl, sl, #20
  5a3238:	e06aa003 	rsb	sl, sl, r3
  5a323c:	e3e0310f 	mvn	r3, #-1073741821	; 0xc0000003
  5a3240:	e15a0003 	cmp	sl, r3
  5a3244:	21a0a003 	movcs	sl, r3
  5a3248:	e28a000d 	add	r0, sl, #13	; 0xd
  5a324c:	e58d1000 	str	r1, [sp]
  5a3250:	ebf7a444 	bl	38c368 <_Z11CustomAllocj>
  5a3254:	e3540001 	cmp	r4, #1	; 0x1
  5a3258:	e3a03000 	mov	r3, #0	; 0x0
  5a325c:	e580a004 	str	sl, [r0, #4]
  5a3260:	e1a08000 	mov	r8, r0
  5a3264:	e5803008 	str	r3, [r0, #8]
  5a3268:	e280a00c 	add	sl, r0, #12	; 0xc
  5a326c:	e59d1000 	ldr	r1, [sp]
  5a3270:	0a0000af 	beq	5a3534 <_Z12SetPromotionPN7gameswf8ASObjectE+0x67c>
  5a3274:	e1a0000a 	mov	r0, sl
  5a3278:	e1a02004 	mov	r2, r4
  5a327c:	ebf7374c 	bl	370fb4 <memcpy@plt>
  5a3280:	e3a03000 	mov	r3, #0	; 0x0
  5a3284:	e5884000 	str	r4, [r8]
  5a3288:	e5883008 	str	r3, [r8, #8]
  5a328c:	e7ca3004 	strb	r3, [sl, r4]
  5a3290:	e28d00d0 	add	r0, sp, #208	; 0xd0
  5a3294:	e520a068 	str	sl, [r0, #-104]!
  5a3298:	ebfffead 	bl	5a2d54 <_Z24GetSecondsFromTimeStringRKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  5a329c:	e1a0a000 	mov	sl, r0
  5a32a0:	eb09e084 	bl	81b4b8 <_ZN6glitch2os5Timer11getRealTimeEv>
  5a32a4:	e59dc00c 	ldr	ip, [sp, #12]
  5a32a8:	e3073afc 	movw	r3, #31484	; 0x7afc
  5a32ac:	e3403001 	movt	r3, #1	; 0x1
  5a32b0:	e59d1010 	ldr	r1, [sp, #16]
  5a32b4:	e59d8068 	ldr	r8, [sp, #104]
  5a32b8:	e795200c 	ldr	r2, [r5, ip]
  5a32bc:	e248800c 	sub	r8, r8, #12	; 0xc
  5a32c0:	e1580007 	cmp	r8, r7
  5a32c4:	e5922000 	ldr	r2, [r2]
  5a32c8:	e7923003 	ldr	r3, [r2, r3]
  5a32cc:	e5934014 	ldr	r4, [r3, #20]
  5a32d0:	e0644000 	rsb	r4, r4, r0
  5a32d4:	e0841491 	umull	r1, r4, r1, r4
  5a32d8:	e08a4324 	add	r4, sl, r4, lsr #6
  5a32dc:	1a0000ca 	bne	5a360c <_Z12SetPromotionPN7gameswf8ASObjectE+0x754>
  5a32e0:	e59d2018 	ldr	r2, [sp, #24]
  5a32e4:	e59d706c 	ldr	r7, [sp, #108]
  5a32e8:	e7953002 	ldr	r3, [r5, r2]
  5a32ec:	e247700c 	sub	r7, r7, #12	; 0xc
  5a32f0:	e1570003 	cmp	r7, r3
  5a32f4:	1a0000bb 	bne	5a35e8 <_Z12SetPromotionPN7gameswf8ASObjectE+0x730>
  5a32f8:	e59dc004 	ldr	ip, [sp, #4]
  5a32fc:	e1590004 	cmp	r9, r4
  5a3300:	b3a03000 	movlt	r3, #0	; 0x0
  5a3304:	a3a03001 	movge	r3, #1	; 0x1
  5a3308:	e15c0004 	cmp	ip, r4
  5a330c:	c3a03000 	movgt	r3, #0	; 0x0
  5a3310:	e3530000 	cmp	r3, #0	; 0x0
  5a3314:	1a000020 	bne	5a339c <_Z12SetPromotionPN7gameswf8ASObjectE+0x4e4>
  5a3318:	e2866001 	add	r6, r6, #1	; 0x1
  5a331c:	eb12f70d 	bl	a60f58 <_ZN3iap10InAppStore16GetStoreInstanceEv>
  5a3320:	eb130047 	bl	a63444 <_ZNK3iap10InAppStore17GetPromotionCountEv>
  5a3324:	e1500006 	cmp	r0, r6
  5a3328:	8affff41 	bhi	5a3034 <_Z12SetPromotionPN7gameswf8ASObjectE+0x17c>
  5a332c:	ea000012 	b	5a337c <_Z12SetPromotionPN7gameswf8ASObjectE+0x4c4>
  5a3330:	00000000 	.word	0x00000000
  5a3334:	00000000 	.word	0x00000000
  5a3338:	008e25dc 	.word	0x008e25dc
  5a333c:	00004038 	.word	0x00004038
  5a3340:	007ad314 	.word	0x007ad314
  5a3344:	007d15d4 	.word	0x007d15d4
  5a3348:	00812af4 	.word	0x00812af4
  5a334c:	000047e0 	.word	0x000047e0
  5a3350:	007ad218 	.word	0x007ad218
  5a3354:	000041b8 	.word	0x000041b8
  5a3358:	007c6dd8 	.word	0x007c6dd8
  5a335c:	00812a3c 	.word	0x00812a3c
  5a3360:	00004b4c 	.word	0x00004b4c
  5a3364:	0078ad8c 	.word	0x0078ad8c
  5a3368:	0078ad80 	.word	0x0078ad80
  5a336c:	0078ad74 	.word	0x0078ad74
  5a3370:	0078ac84 	.word	0x0078ac84
  5a3374:	0078ac78 	.word	0x0078ac78
  5a3378:	0078ac6c 	.word	0x0078ac6c
  5a337c:	e59d1020 	ldr	r1, [sp, #32]
  5a3380:	e59d20cc 	ldr	r2, [sp, #204]
  5a3384:	e7953001 	ldr	r3, [r5, r1]
  5a3388:	e5933000 	ldr	r3, [r3]
  5a338c:	e1520003 	cmp	r2, r3
  5a3390:	1a0000b8 	bne	5a3678 <_Z12SetPromotionPN7gameswf8ASObjectE+0x7c0>
  5a3394:	e28dd0d4 	add	sp, sp, #212	; 0xd4
  5a3398:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  5a339c:	e59d1014 	ldr	r1, [sp, #20]
  5a33a0:	e28d8090 	add	r8, sp, #144	; 0x90
  5a33a4:	e1a00008 	mov	r0, r8
  5a33a8:	e28d703c 	add	r7, sp, #60	; 0x3c
  5a33ac:	e5913000 	ldr	r3, [r1]
  5a33b0:	e3a01005 	mov	r1, #5	; 0x5
  5a33b4:	e593a01c 	ldr	sl, [r3, #28]
  5a33b8:	e3a03001 	mov	r3, #1	; 0x1
  5a33bc:	e5cd3090 	strb	r3, [sp, #144]
  5a33c0:	e3a03000 	mov	r3, #0	; 0x0
  5a33c4:	e5cd3091 	strb	r3, [sp, #145]
  5a33c8:	eb0f8e96 	bl	986e28 <_ZN7gameswf6String6resizeEi>
  5a33cc:	e1dd39d0 	ldrsb	r3, [sp, #144]
  5a33d0:	e3a01006 	mov	r1, #6	; 0x6
  5a33d4:	e59d2024 	ldr	r2, [sp, #36]
  5a33d8:	e3730001 	cmn	r3, #1	; 0x1
  5a33dc:	12880001 	addne	r0, r8, #1	; 0x1
  5a33e0:	059d009c 	ldreq	r0, [sp, #156]
  5a33e4:	eb0f9bf1 	bl	98a3b0 <_ZN7gameswf8Strcpy_sEPcjPKc>
  5a33e8:	e59d30a0 	ldr	r3, [sp, #160]
  5a33ec:	e3e02000 	mvn	r2, #0	; 0x0
  5a33f0:	e59d1028 	ldr	r1, [sp, #40]
  5a33f4:	e7d73012 	bfi	r3, r2, #0, #24
  5a33f8:	e1a0000b 	mov	r0, fp
  5a33fc:	e58d30a0 	str	r3, [sp, #160]
  5a3400:	e1a03c23 	lsr	r3, r3, #24
  5a3404:	e7c0301f 	bfc	r3, #0, #1
  5a3408:	e5cd30a3 	strb	r3, [sp, #163]
  5a340c:	eb12f5dc 	bl	a60b84 <_ZNK3iap9Promotion14GetDescriptionEPKc>
  5a3410:	e3a03000 	mov	r3, #0	; 0x0
  5a3414:	e5cd303d 	strb	r3, [sp, #61]
  5a3418:	e5cd303c 	strb	r3, [sp, #60]
  5a341c:	e1a01000 	mov	r1, r0
  5a3420:	e1a00007 	mov	r0, r7
  5a3424:	eb11d7a0 	bl	a192ac <_ZN7gameswf7ASValue9setStringEPKc>
  5a3428:	e1a01008 	mov	r1, r8
  5a342c:	e1a02007 	mov	r2, r7
  5a3430:	e59d0014 	ldr	r0, [sp, #20]
  5a3434:	e12fff3a 	blx	sl
  5a3438:	e1a00007 	mov	r0, r7
  5a343c:	eb11d521 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5a3440:	e1dd39d0 	ldrsb	r3, [sp, #144]
  5a3444:	e3730001 	cmn	r3, #1	; 0x1
  5a3448:	0a000051 	beq	5a3594 <_Z12SetPromotionPN7gameswf8ASObjectE+0x6dc>
  5a344c:	e59d2014 	ldr	r2, [sp, #20]
  5a3450:	e28d807c 	add	r8, sp, #124	; 0x7c
  5a3454:	e1a00008 	mov	r0, r8
  5a3458:	e3a01007 	mov	r1, #7	; 0x7
  5a345c:	e0649009 	rsb	r9, r4, r9
  5a3460:	e28d7030 	add	r7, sp, #48	; 0x30
  5a3464:	e5923000 	ldr	r3, [r2]
  5a3468:	e593a01c 	ldr	sl, [r3, #28]
  5a346c:	e3a03001 	mov	r3, #1	; 0x1
  5a3470:	e5cd307c 	strb	r3, [sp, #124]
  5a3474:	e3a03000 	mov	r3, #0	; 0x0
  5a3478:	e5cd307d 	strb	r3, [sp, #125]
  5a347c:	eb0f8e69 	bl	986e28 <_ZN7gameswf6String6resizeEi>
  5a3480:	e1dd37dc 	ldrsb	r3, [sp, #124]
  5a3484:	e3a01008 	mov	r1, #8	; 0x8
  5a3488:	e59d202c 	ldr	r2, [sp, #44]
  5a348c:	e3730001 	cmn	r3, #1	; 0x1
  5a3490:	12880001 	addne	r0, r8, #1	; 0x1
  5a3494:	059d0088 	ldreq	r0, [sp, #136]
  5a3498:	eb0f9bc4 	bl	98a3b0 <_ZN7gameswf8Strcpy_sEPcjPKc>
  5a349c:	ee079a10 	fmsr	s14, r9
  5a34a0:	eeb87bc7 	fsitod	d7, s14
  5a34a4:	e59d108c 	ldr	r1, [sp, #140]
  5a34a8:	e3e02000 	mvn	r2, #0	; 0x0
  5a34ac:	e59dc01c 	ldr	ip, [sp, #28]
  5a34b0:	e7d71012 	bfi	r1, r2, #0, #24
  5a34b4:	e58d108c 	str	r1, [sp, #140]
  5a34b8:	e3a00002 	mov	r0, #2	; 0x2
  5a34bc:	e5cd0030 	strb	r0, [sp, #48]
  5a34c0:	e1a01c21 	lsr	r1, r1, #24
  5a34c4:	e2873004 	add	r3, r7, #4	; 0x4
  5a34c8:	e7c0101f 	bfc	r1, #0, #1
  5a34cc:	e5cd108f 	strb	r1, [sp, #143]
  5a34d0:	e3a01000 	mov	r1, #0	; 0x0
  5a34d4:	e5cd1031 	strb	r1, [sp, #49]
  5a34d8:	ed8d7b18 	vstr	d7, [sp, #96]
  5a34dc:	e1a02007 	mov	r2, r7
  5a34e0:	e89c0003 	ldm	ip, {r0, r1}
  5a34e4:	e8830003 	stm	r3, {r0, r1}
  5a34e8:	e1a01008 	mov	r1, r8
  5a34ec:	e59d0014 	ldr	r0, [sp, #20]
  5a34f0:	e12fff3a 	blx	sl
  5a34f4:	e1a00007 	mov	r0, r7
  5a34f8:	eb11d4f2 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5a34fc:	e1dd37dc 	ldrsb	r3, [sp, #124]
  5a3500:	e3730001 	cmn	r3, #1	; 0x1
  5a3504:	1affff83 	bne	5a3318 <_Z12SetPromotionPN7gameswf8ASObjectE+0x460>
  5a3508:	e59d0088 	ldr	r0, [sp, #136]
  5a350c:	e2866001 	add	r6, r6, #1	; 0x1
  5a3510:	e59d1084 	ldr	r1, [sp, #132]
  5a3514:	eb0f8daa 	bl	986bc4 <_ZN7gameswf13free_internalEPvj>
  5a3518:	eaffff7f 	b	5a331c <_Z12SetPromotionPN7gameswf8ASObjectE+0x464>
  5a351c:	e5da3000 	ldrb	r3, [sl]
  5a3520:	e5c0300c 	strb	r3, [r0, #12]
  5a3524:	eafffeea 	b	5a30d4 <_Z12SetPromotionPN7gameswf8ASObjectE+0x21c>
  5a3528:	e5d93000 	ldrb	r3, [r9]
  5a352c:	e5c0300c 	strb	r3, [r0, #12]
  5a3530:	eaffff1a 	b	5a31a0 <_Z12SetPromotionPN7gameswf8ASObjectE+0x2e8>
  5a3534:	e5d13000 	ldrb	r3, [r1]
  5a3538:	e5c0300c 	strb	r3, [r0, #12]
  5a353c:	eaffff4f 	b	5a3280 <_Z12SetPromotionPN7gameswf8ASObjectE+0x3c8>
  5a3540:	e59dc008 	ldr	ip, [sp, #8]
  5a3544:	e795800c 	ldr	r8, [r5, ip]
  5a3548:	e288800c 	add	r8, r8, #12	; 0xc
  5a354c:	eafffee4 	b	5a30e4 <_Z12SetPromotionPN7gameswf8ASObjectE+0x22c>
  5a3550:	e59d2008 	ldr	r2, [sp, #8]
  5a3554:	e795a002 	ldr	sl, [r5, r2]
  5a3558:	e28aa00c 	add	sl, sl, #12	; 0xc
  5a355c:	eaffff13 	b	5a31b0 <_Z12SetPromotionPN7gameswf8ASObjectE+0x2f8>
  5a3560:	e59d3008 	ldr	r3, [sp, #8]
  5a3564:	e795a003 	ldr	sl, [r5, r3]
  5a3568:	e28aa00c 	add	sl, sl, #12	; 0xc
  5a356c:	eaffff47 	b	5a3290 <_Z12SetPromotionPN7gameswf8ASObjectE+0x3d8>
  5a3570:	e51f0214 	ldr	r0, [pc, #-532]	; 5a3364 <_Z12SetPromotionPN7gameswf8ASObjectE+0x4ac>
  5a3574:	e08f0000 	add	r0, pc, r0
  5a3578:	eb1a5885 	bl	c39794 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x1658>
  5a357c:	e51f021c 	ldr	r0, [pc, #-540]	; 5a3368 <_Z12SetPromotionPN7gameswf8ASObjectE+0x4b0>
  5a3580:	e08f0000 	add	r0, pc, r0
  5a3584:	eb1a5882 	bl	c39794 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x1658>
  5a3588:	e51f0224 	ldr	r0, [pc, #-548]	; 5a336c <_Z12SetPromotionPN7gameswf8ASObjectE+0x4b4>
  5a358c:	e08f0000 	add	r0, pc, r0
  5a3590:	eb1a587f 	bl	c39794 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x1658>
  5a3594:	e59d009c 	ldr	r0, [sp, #156]
  5a3598:	e59d1098 	ldr	r1, [sp, #152]
  5a359c:	eb0f8d88 	bl	986bc4 <_ZN7gameswf13free_internalEPvj>
  5a35a0:	eaffffa9 	b	5a344c <_Z12SetPromotionPN7gameswf8ASObjectE+0x594>
  5a35a4:	e59d00c4 	ldr	r0, [sp, #196]
  5a35a8:	e59d10c0 	ldr	r1, [sp, #192]
  5a35ac:	eb0f8d84 	bl	986bc4 <_ZN7gameswf13free_internalEPvj>
  5a35b0:	eafffe62 	b	5a2f40 <_Z12SetPromotionPN7gameswf8ASObjectE+0x88>
  5a35b4:	e59d00b0 	ldr	r0, [sp, #176]
  5a35b8:	e59d10ac 	ldr	r1, [sp, #172]
  5a35bc:	eb0f8d80 	bl	986bc4 <_ZN7gameswf13free_internalEPvj>
  5a35c0:	eafffe7b 	b	5a2fb4 <_Z12SetPromotionPN7gameswf8ASObjectE+0xfc>
  5a35c4:	e2840008 	add	r0, r4, #8	; 0x8
  5a35c8:	e3e01000 	mvn	r1, #0	; 0x0
  5a35cc:	eb1b8243 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  5a35d0:	e3500000 	cmp	r0, #0	; 0x0
  5a35d4:	cafffefd 	bgt	5a31d0 <_Z12SetPromotionPN7gameswf8ASObjectE+0x318>
  5a35d8:	e1a00004 	mov	r0, r4
  5a35dc:	e3a01000 	mov	r1, #0	; 0x0
  5a35e0:	ebf7a366 	bl	38c380 <_Z10CustomFreePvi>
  5a35e4:	eafffef9 	b	5a31d0 <_Z12SetPromotionPN7gameswf8ASObjectE+0x318>
  5a35e8:	e2870008 	add	r0, r7, #8	; 0x8
  5a35ec:	e3e01000 	mvn	r1, #0	; 0x0
  5a35f0:	eb1b823a 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  5a35f4:	e3500000 	cmp	r0, #0	; 0x0
  5a35f8:	caffff3e 	bgt	5a32f8 <_Z12SetPromotionPN7gameswf8ASObjectE+0x440>
  5a35fc:	e1a00007 	mov	r0, r7
  5a3600:	e28d1078 	add	r1, sp, #120	; 0x78
  5a3604:	eb1b2a5a 	bl	c6df74 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e38>
  5a3608:	eaffff3a 	b	5a32f8 <_Z12SetPromotionPN7gameswf8ASObjectE+0x440>
  5a360c:	e2880008 	add	r0, r8, #8	; 0x8
  5a3610:	e3e01000 	mvn	r1, #0	; 0x0
  5a3614:	eb1b8231 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  5a3618:	e3500000 	cmp	r0, #0	; 0x0
  5a361c:	caffff2f 	bgt	5a32e0 <_Z12SetPromotionPN7gameswf8ASObjectE+0x428>
  5a3620:	e1a00008 	mov	r0, r8
  5a3624:	e3a01000 	mov	r1, #0	; 0x0
  5a3628:	ebf7a354 	bl	38c380 <_Z10CustomFreePvi>
  5a362c:	eaffff2b 	b	5a32e0 <_Z12SetPromotionPN7gameswf8ASObjectE+0x428>
  5a3630:	e2840008 	add	r0, r4, #8	; 0x8
  5a3634:	e3e01000 	mvn	r1, #0	; 0x0
  5a3638:	eb1b8228 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  5a363c:	e3500000 	cmp	r0, #0	; 0x0
  5a3640:	cafffeb1 	bgt	5a310c <_Z12SetPromotionPN7gameswf8ASObjectE+0x254>
  5a3644:	e1a00004 	mov	r0, r4
  5a3648:	e3a01000 	mov	r1, #0	; 0x0
  5a364c:	ebf7a34b 	bl	38c380 <_Z10CustomFreePvi>
  5a3650:	eafffead 	b	5a310c <_Z12SetPromotionPN7gameswf8ASObjectE+0x254>
  5a3654:	e51f02ec 	ldr	r0, [pc, #-748]	; 5a3370 <_Z12SetPromotionPN7gameswf8ASObjectE+0x4b8>
  5a3658:	e08f0000 	add	r0, pc, r0
  5a365c:	eb1a57b3 	bl	c39530 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x13f4>
  5a3660:	e51f02f4 	ldr	r0, [pc, #-756]	; 5a3374 <_Z12SetPromotionPN7gameswf8ASObjectE+0x4bc>
  5a3664:	e08f0000 	add	r0, pc, r0
  5a3668:	eb1a57b0 	bl	c39530 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x13f4>
  5a366c:	e51f02fc 	ldr	r0, [pc, #-764]	; 5a3378 <_Z12SetPromotionPN7gameswf8ASObjectE+0x4c0>
  5a3670:	e08f0000 	add	r0, pc, r0
  5a3674:	eb1a57ad 	bl	c39530 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x13f4>
  5a3678:	ebf734eb 	bl	370a2c <__stack_chk_fail@plt>
