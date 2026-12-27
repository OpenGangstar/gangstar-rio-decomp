/* _ZN6PlayerC1Eb
 * Player::Player(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 20555
 * Address: 0x004b3000  Size: 0x5b8
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player; source candidate from embedded path
 * Source file candidate: Player.cpp
 * Section: .text
 * Alias symbol indices: 20555
 * Status: analysis listing
 */

004b3000 <_ZN6PlayerC1Eb>:
  4b3000:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  4b3004:	ed2d8b04 	vstmdb	sp!, {d8-d9}
  4b3008:	e59f73f8 	ldr	r7, [pc, #1016]	; 4b3408 <_ZN6PlayerC1Eb+0x408>
  4b300c:	ed9f8afa 	flds	s16, [pc, #1000]
  4b3010:	e24dd0a4 	sub	sp, sp, #164	; 0xa4
  4b3014:	e1a04000 	mov	r4, r0
  4b3018:	eb02c934 	bl	5654f0 <_ZN9CharacterC2Eb>
  4b301c:	e59f33e8 	ldr	r3, [pc, #1000]	; 4b340c <_ZN6PlayerC1Eb+0x40c>
  4b3020:	e08f7007 	add	r7, pc, r7
  4b3024:	e1a09004 	mov	r9, r4
  4b3028:	e3a05000 	mov	r5, #0	; 0x0
  4b302c:	e2840eb1 	add	r0, r4, #2832	; 0xb10
  4b3030:	e7973003 	ldr	r3, [r7, r3]
  4b3034:	e3a06001 	mov	r6, #1	; 0x1
  4b3038:	e5c45b0c 	strb	r5, [r4, #2828]
  4b303c:	e3e08000 	mvn	r8, #0	; 0x0
  4b3040:	e2832f89 	add	r2, r3, #548	; 0x224
  4b3044:	e5c45b0d 	strb	r5, [r4, #2829]
  4b3048:	e2833008 	add	r3, r3, #8	; 0x8
  4b304c:	e5842004 	str	r2, [r4, #4]
  4b3050:	e5c45b0e 	strb	r5, [r4, #2830]
  4b3054:	ee18ba10 	fmrs	fp, s16
  4b3058:	e5843000 	str	r3, [r4]
  4b305c:	eeb79a00 	fconsts	s18, #112
  4b3060:	eb0056f6 	bl	4c8c40 <_ZN6SkillsC1Ev>
  4b3064:	ee183a10 	fmrs	r3, s16
  4b3068:	e5845b3c 	str	r5, [r4, #2876]
  4b306c:	e3022710 	movw	r2, #10000	; 0x2710
  4b3070:	e5845b40 	str	r5, [r4, #2880]
  4b3074:	e1a01005 	mov	r1, r5
  4b3078:	e5c45b44 	strb	r5, [r4, #2884]
  4b307c:	eddf8adf 	flds	s17, [pc, #892]
  4b3080:	e5845b48 	str	r5, [r4, #2888]
  4b3084:	e5842b4c 	str	r2, [r4, #2892]
  4b3088:	e5845b50 	str	r5, [r4, #2896]
  4b308c:	e5845b64 	str	r5, [r4, #2916]
  4b3090:	e5c45b6e 	strb	r5, [r4, #2926]
  4b3094:	e5c45b6f 	strb	r5, [r4, #2927]
  4b3098:	e5843b88 	str	r3, [r4, #2952]
  4b309c:	e5845b8c 	str	r5, [r4, #2956]
  4b30a0:	e5845b90 	str	r5, [r4, #2960]
  4b30a4:	e5845b98 	str	r5, [r4, #2968]
  4b30a8:	e5c45b9d 	strb	r5, [r4, #2973]
  4b30ac:	e5843ba0 	str	r3, [r4, #2976]
  4b30b0:	e5c45ba4 	strb	r5, [r4, #2980]
  4b30b4:	e5845ba8 	str	r5, [r4, #2984]
  4b30b8:	e5848bac 	str	r8, [r4, #2988]
  4b30bc:	e5c46b9c 	strb	r6, [r4, #2972]
  4b30c0:	e5e95bb0 	strb	r5, [r9, #2992]!
  4b30c4:	e2899004 	add	r9, r9, #4	; 0x4
  4b30c8:	e1a00009 	mov	r0, r9
  4b30cc:	e59fa33c 	ldr	sl, [pc, #828]	; 4b3410 <_ZN6PlayerC1Eb+0x410>
  4b30d0:	ebff539f 	bl	487f54 <_ZN13PlayerCustomsC1EP6Player>
  4b30d4:	e59f3338 	ldr	r3, [pc, #824]	; 4b3414 <_ZN6PlayerC1Eb+0x414>
  4b30d8:	e2841ec9 	add	r1, r4, #3216	; 0xc90
  4b30dc:	e2842ecb 	add	r2, r4, #3248	; 0xcb0
  4b30e0:	e281c014 	add	ip, r1, #20	; 0x14
  4b30e4:	e08fa00a 	add	sl, pc, sl
  4b30e8:	e7973003 	ldr	r3, [r7, r3]
  4b30ec:	e1a00004 	mov	r0, r4
  4b30f0:	e5845bec 	str	r5, [r4, #3052]
  4b30f4:	e2833008 	add	r3, r3, #8	; 0x8
  4b30f8:	e584bc08 	str	fp, [r4, #3080]
  4b30fc:	e5843c20 	str	r3, [r4, #3104]
  4b3100:	e5c45c0c 	strb	r5, [r4, #3084]
  4b3104:	e5c45c0d 	strb	r5, [r4, #3085]
  4b3108:	e5845c10 	str	r5, [r4, #3088]
  4b310c:	e5848c14 	str	r8, [r4, #3092]
  4b3110:	e5845c18 	str	r5, [r4, #3096]
  4b3114:	e5845c1c 	str	r5, [r4, #3100]
  4b3118:	e5845c24 	str	r5, [r4, #3108]
  4b311c:	e5845c2c 	str	r5, [r4, #3116]
  4b3120:	e5845c3c 	str	r5, [r4, #3132]
  4b3124:	e5845c40 	str	r5, [r4, #3136]
  4b3128:	e5848c44 	str	r8, [r4, #3140]
  4b312c:	e5845c48 	str	r5, [r4, #3144]
  4b3130:	e5845c4c 	str	r5, [r4, #3148]
  4b3134:	e5845c50 	str	r5, [r4, #3152]
  4b3138:	e5845c54 	str	r5, [r4, #3156]
  4b313c:	e5845c58 	str	r5, [r4, #3160]
  4b3140:	e5845c5c 	str	r5, [r4, #3164]
  4b3144:	e5845c60 	str	r5, [r4, #3168]
  4b3148:	e5845c64 	str	r5, [r4, #3172]
  4b314c:	e5845c68 	str	r5, [r4, #3176]
  4b3150:	e584bc6c 	str	fp, [r4, #3180]
  4b3154:	e584bc70 	str	fp, [r4, #3184]
  4b3158:	e584bc74 	str	fp, [r4, #3188]
  4b315c:	e5c45c78 	strb	r5, [r4, #3192]
  4b3160:	e584bc7c 	str	fp, [r4, #3196]
  4b3164:	e584bc80 	str	fp, [r4, #3200]
  4b3168:	e584bc84 	str	fp, [r4, #3204]
  4b316c:	e5848c88 	str	r8, [r4, #3208]
  4b3170:	e5845c8c 	str	r5, [r4, #3212]
  4b3174:	e5845c90 	str	r5, [r4, #3216]
  4b3178:	e5845c94 	str	r5, [r4, #3220]
  4b317c:	e5845c98 	str	r5, [r4, #3224]
  4b3180:	e5845c9c 	str	r5, [r4, #3228]
  4b3184:	e5845ca0 	str	r5, [r4, #3232]
  4b3188:	e5845ca4 	str	r5, [r4, #3236]
  4b318c:	e58c5008 	str	r5, [ip, #8]
  4b3190:	e58c5004 	str	r5, [ip, #4]
  4b3194:	e5815020 	str	r5, [r1, #32]
  4b3198:	e5825008 	str	r5, [r2, #8]
  4b319c:	e5825004 	str	r5, [r2, #4]
  4b31a0:	e5845ccc 	str	r5, [r4, #3276]
  4b31a4:	e5845cd0 	str	r5, [r4, #3280]
  4b31a8:	e5845cd4 	str	r5, [r4, #3284]
  4b31ac:	e5c45cd8 	strb	r5, [r4, #3288]
  4b31b0:	e5848ce0 	str	r8, [r4, #3296]
  4b31b4:	e5848ce4 	str	r8, [r4, #3300]
  4b31b8:	e5848ce8 	str	r8, [r4, #3304]
  4b31bc:	e5845cec 	str	r5, [r4, #3308]
  4b31c0:	e5845cf0 	str	r5, [r4, #3312]
  4b31c4:	e5845cf4 	str	r5, [r4, #3316]
  4b31c8:	e5845cf8 	str	r5, [r4, #3320]
  4b31cc:	e5845cfc 	str	r5, [r4, #3324]
  4b31d0:	e5845d00 	str	r5, [r4, #3328]
  4b31d4:	e5845d04 	str	r5, [r4, #3332]
  4b31d8:	e5845d08 	str	r5, [r4, #3336]
  4b31dc:	e5845d0c 	str	r5, [r4, #3340]
  4b31e0:	eb000858 	bl	4b5348 <_ZN6Player6encodeEv>
  4b31e4:	e300256f 	movw	r2, #1391	; 0x56f
  4b31e8:	e1a03006 	mov	r3, r6
  4b31ec:	e1a0100a 	mov	r1, sl
  4b31f0:	e5c45b68 	strb	r5, [r4, #2920]
  4b31f4:	e3a00018 	mov	r0, #24	; 0x18
  4b31f8:	e5c45b69 	strb	r5, [r4, #2921]
  4b31fc:	e5c45b6a 	strb	r5, [r4, #2922]
  4b3200:	e5c45b6b 	strb	r5, [r4, #2923]
  4b3204:	e5c45b6c 	strb	r5, [r4, #2924]
  4b3208:	e5c45b6d 	strb	r5, [r4, #2925]
  4b320c:	ebfb6426 	bl	38c2ac <_Z11CustomAllocjPKcii>
  4b3210:	e1a01004 	mov	r1, r4
  4b3214:	e1a0b000 	mov	fp, r0
  4b3218:	eb00199a 	bl	4b9888 <_ZN16MedkitConsumableC1EP6Player>
  4b321c:	e3a02e57 	mov	r2, #1392	; 0x570
  4b3220:	e1a03006 	mov	r3, r6
  4b3224:	e1a0100a 	mov	r1, sl
  4b3228:	e584bb54 	str	fp, [r4, #2900]
  4b322c:	e3a00018 	mov	r0, #24	; 0x18
  4b3230:	ebfb641d 	bl	38c2ac <_Z11CustomAllocjPKcii>
  4b3234:	e1a01004 	mov	r1, r4
  4b3238:	e1a0b000 	mov	fp, r0
  4b323c:	eb0019c9 	bl	4b9968 <_ZN19BloodlustConsumableC1EP6Player>
  4b3240:	e3002571 	movw	r2, #1393	; 0x571
  4b3244:	e1a03006 	mov	r3, r6
  4b3248:	e1a0100a 	mov	r1, sl
  4b324c:	e584bb58 	str	fp, [r4, #2904]
  4b3250:	e3a00018 	mov	r0, #24	; 0x18
  4b3254:	ebfb6414 	bl	38c2ac <_Z11CustomAllocjPKcii>
  4b3258:	e1a01004 	mov	r1, r4
  4b325c:	e1a0b000 	mov	fp, r0
  4b3260:	eb0019e6 	bl	4b9a00 <_ZN22VoodooScrollConsumableC1EP6Player>
  4b3264:	e3002572 	movw	r2, #1394	; 0x572
  4b3268:	e1a03006 	mov	r3, r6
  4b326c:	e1a0100a 	mov	r1, sl
  4b3270:	e584bb5c 	str	fp, [r4, #2908]
  4b3274:	e3a00018 	mov	r0, #24	; 0x18
  4b3278:	ebfb640b 	bl	38c2ac <_Z11CustomAllocjPKcii>
  4b327c:	e1a01004 	mov	r1, r4
  4b3280:	e1a0b000 	mov	fp, r0
  4b3284:	eb001a19 	bl	4b9af0 <_ZN17DefenseConsumableC1EP6Player>
  4b3288:	e1a01004 	mov	r1, r4
  4b328c:	e1a00009 	mov	r0, r9
  4b3290:	e584bb60 	str	fp, [r4, #2912]
  4b3294:	ebff538b 	bl	4880c8 <_ZN13PlayerCustoms9SetPlayerEP6Player>
  4b3298:	ebfb76e1 	bl	390e24 <_ZN13WeaponManager11getInstanceEv>
  4b329c:	ebfe665f 	bl	44cc20 <_ZN13WeaponManager15grabWeaponInfosEv>
  4b32a0:	e3a02000 	mov	r2, #0	; 0x0
  4b32a4:	e3a03000 	mov	r3, #0	; 0x0
  4b32a8:	e1cd20f8 	strd	r2, [sp, #8]
  4b32ac:	e59f3164 	ldr	r3, [pc, #356]	; 4b3418 <_ZN6PlayerC1Eb+0x418>
  4b32b0:	e1a0100a 	mov	r1, sl
  4b32b4:	e307eabc 	movw	lr, #31420	; 0x7abc
  4b32b8:	e300257e 	movw	r2, #1406	; 0x57e
  4b32bc:	e340e001 	movt	lr, #1	; 0x1
  4b32c0:	e797c003 	ldr	ip, [r7, r3]
  4b32c4:	e59f3150 	ldr	r3, [pc, #336]	; 4b341c <_ZN6PlayerC1Eb+0x41c>
  4b32c8:	e7979003 	ldr	r9, [r7, r3]
  4b32cc:	e1a03006 	mov	r3, r6
  4b32d0:	e5840700 	str	r0, [r4, #1792]
  4b32d4:	e3a000a0 	mov	r0, #160	; 0xa0
  4b32d8:	e58c4000 	str	r4, [ip]
  4b32dc:	e594c8b8 	ldr	ip, [r4, #2232]
  4b32e0:	e594b8bc 	ldr	fp, [r4, #2236]
  4b32e4:	e599a000 	ldr	sl, [r9]
  4b32e8:	e1a0c42c 	lsr	ip, ip, #8
  4b32ec:	e3cb80ff 	bic	r8, fp, #255	; 0xff
  4b32f0:	e18ccc0b 	orr	ip, ip, fp, lsl #24
  4b32f4:	e58d800c 	str	r8, [sp, #12]
  4b32f8:	e79ae00e 	ldr	lr, [sl, lr]
  4b32fc:	e1889c2c 	orr	r9, r8, ip, lsr #24
  4b3300:	e1a0c40c 	lsl	ip, ip, #8
  4b3304:	e58d900c 	str	r9, [sp, #12]
  4b3308:	e3a08001 	mov	r8, #1	; 0x1
  4b330c:	e58dc008 	str	ip, [sp, #8]
  4b3310:	e300c8b8 	movw	ip, #2232	; 0x8b8
  4b3314:	e1cda0d8 	ldrd	sl, [sp, #8]
  4b3318:	e3a09000 	mov	r9, #0	; 0x0
  4b331c:	e58de004 	str	lr, [sp, #4]
  4b3320:	e18bb009 	orr	fp, fp, r9
  4b3324:	e18aa008 	orr	sl, sl, r8
  4b3328:	e184a0fc 	strd	sl, [r4, ip]
  4b332c:	e3a09002 	mov	r9, #2	; 0x2
  4b3330:	ebfb63dd 	bl	38c2ac <_Z11CustomAllocjPKcii>
  4b3334:	e1a02005 	mov	r2, r5
  4b3338:	e1a01006 	mov	r1, r6
  4b333c:	e1a03006 	mov	r3, r6
  4b3340:	e1a0a000 	mov	sl, r0
  4b3344:	ebfc8dfe 	bl	3d6b44 <_ZN16PhysicAttributesC1EiP6b2Bodyb>
  4b3348:	e584a02c 	str	sl, [r4, #44]
  4b334c:	e1a00004 	mov	r0, r4
  4b3350:	ebfff1ec 	bl	4afb08 <_ZN6Player12delockTargetEv>
  4b3354:	e59f30c4 	ldr	r3, [pc, #196]	; 4b3420 <_ZN6PlayerC1Eb+0x420>
  4b3358:	e58459c0 	str	r5, [r4, #2496]
  4b335c:	e28d1018 	add	r1, sp, #24	; 0x18
  4b3360:	e58d5044 	str	r5, [sp, #68]
  4b3364:	ed8d8a07 	fsts	s16, [sp, #28]
  4b3368:	e7973003 	ldr	r3, [r7, r3]
  4b336c:	ed8d8a08 	fsts	s16, [sp, #32]
  4b3370:	e5cd503e 	strb	r5, [sp, #62]
  4b3374:	ed8d8a09 	fsts	s16, [sp, #36]
  4b3378:	e5cd503f 	strb	r5, [sp, #63]
  4b337c:	ed8d8a0a 	fsts	s16, [sp, #40]
  4b3380:	e5930000 	ldr	r0, [r3]
  4b3384:	ed8d8a0b 	fsts	s16, [sp, #44]
  4b3388:	ed8d8a0c 	fsts	s16, [sp, #48]
  4b338c:	ed8d8a0d 	fsts	s16, [sp, #52]
  4b3390:	ed8d8a0e 	fsts	s16, [sp, #56]
  4b3394:	e5cd603c 	strb	r6, [sp, #60]
  4b3398:	e5cd603d 	strb	r6, [sp, #61]
  4b339c:	ed8d9a12 	fsts	s18, [sp, #72]
  4b33a0:	e5cd6040 	strb	r6, [sp, #64]
  4b33a4:	ed8d8a13 	fsts	s16, [sp, #76]
  4b33a8:	e58d9018 	str	r9, [sp, #24]
  4b33ac:	edcd8a14 	fsts	s17, [sp, #80]
  4b33b0:	eb12e251 	bl	96bcfc <_ZN7b2World10CreateBodyEPK9b2BodyDef>
  4b33b4:	e594102c 	ldr	r1, [r4, #44]
  4b33b8:	e59fc064 	ldr	ip, [pc, #100]	; 4b3424 <_ZN6PlayerC1Eb+0x424>
  4b33bc:	eddf7a10 	flds	s15, [pc, #64]
  4b33c0:	e59f3060 	ldr	r3, [pc, #96]	; 4b3428 <_ZN6PlayerC1Eb+0x428>
  4b33c4:	e3e0a000 	mvn	sl, #0	; 0x0
  4b33c8:	e797c00c 	ldr	ip, [r7, ip]
  4b33cc:	e7973003 	ldr	r3, [r7, r3]
  4b33d0:	e28cc008 	add	ip, ip, #8	; 0x8
  4b33d4:	e2833008 	add	r3, r3, #8	; 0x8
  4b33d8:	e1a02000 	mov	r2, r0
  4b33dc:	e5842880 	str	r2, [r4, #2176]
  4b33e0:	e5812004 	str	r2, [r1, #4]
  4b33e4:	e2840e85 	add	r0, r4, #2128	; 0x850
  4b33e8:	e594e02c 	ldr	lr, [r4, #44]
  4b33ec:	edcd7a18 	fsts	s15, [sp, #96]
  4b33f0:	edcd7a1f 	fsts	s15, [sp, #124]
  4b33f4:	e58d5058 	str	r5, [sp, #88]
  4b33f8:	ea000010 	b	4b3440 <_ZN6PlayerC1Eb+0x440>
  4b33fc:	00000000 	.word	0x00000000
  4b3400:	3feccccd 	.word	0x3feccccd
  4b3404:	3e99999a 	.word	0x3e99999a
  4b3408:	009d2484 	.word	0x009d2484
  4b340c:	00002c24 	.word	0x00002c24
  4b3410:	00887d70 	.word	0x00887d70
  4b3414:	00000d8c 	.word	0x00000d8c
  4b3418:	00003748 	.word	0x00003748
  4b341c:	000047e0 	.word	0x000047e0
  4b3420:	0000192c 	.word	0x0000192c
  4b3424:	000026a0 	.word	0x000026a0
  4b3428:	0000084c 	.word	0x0000084c
  4b342c:	00002d50 	.word	0x00002d50
  4b3430:	00001430 	.word	0x00001430
  4b3434:	0088792c 	.word	0x0088792c
  4b3438:	0088783c 	.word	0x0088783c
  4b343c:	38d1b717 	.word	0x38d1b717
  4b3440:	e1cd57b2 	strh	r5, [sp, #114]
  4b3444:	ed8d8a22 	fsts	s16, [sp, #136]
  4b3448:	e58dc054 	str	ip, [sp, #84]
  4b344c:	edcd8a23 	fsts	s17, [sp, #140]
  4b3450:	e58d505c 	str	r5, [sp, #92]
  4b3454:	ed8d9a1a 	fsts	s18, [sp, #104]
  4b3458:	e5cd506c 	strb	r5, [sp, #108]
  4b345c:	ed8d8a19 	fsts	s16, [sp, #100]
  4b3460:	e58d5078 	str	r5, [sp, #120]
  4b3464:	ed8d8a20 	fsts	s16, [sp, #128]
  4b3468:	e1cda7b0 	strh	sl, [sp, #112]
  4b346c:	ed8d8a21 	fsts	s16, [sp, #132]
  4b3470:	e58d3074 	str	r3, [sp, #116]
  4b3474:	e3a02006 	mov	r2, #6	; 0x6
  4b3478:	e1cd96be 	strh	r9, [sp, #110]
  4b347c:	e28d106e 	add	r1, sp, #110	; 0x6e
  4b3480:	e59e3000 	ldr	r3, [lr]
  4b3484:	e2800004 	add	r0, r0, #4	; 0x4
  4b3488:	e28dc074 	add	ip, sp, #116	; 0x74
  4b348c:	e58dc058 	str	ip, [sp, #88]
  4b3490:	e0833006 	add	r3, r3, r6
  4b3494:	e1cd37b2 	strh	r3, [sp, #114]
  4b3498:	ebfaf6c5 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  4b349c:	e28d1054 	add	r1, sp, #84	; 0x54
  4b34a0:	e5940880 	ldr	r0, [r4, #2176]
  4b34a4:	eb12d90e 	bl	9698e4 <_ZN6b2Body13CreateFixtureEPK12b2FixtureDef>
  4b34a8:	e5940880 	ldr	r0, [r4, #2176]
  4b34ac:	eb12d9a5 	bl	969b48 <_ZN6b2Body13ResetMassDataEv>
  4b34b0:	e5943880 	ldr	r3, [r4, #2176]
  4b34b4:	edd37a0e 	flds	s15, [r3, #56]
  4b34b8:	ee277aa7 	fmuls	s14, s15, s15
  4b34bc:	edd36a0d 	flds	s13, [r3, #52]
  4b34c0:	ed936a22 	flds	s12, [r3, #136]
  4b34c4:	edd37a24 	flds	s15, [r3, #144]
  4b34c8:	e2831034 	add	r1, r3, #52	; 0x34
  4b34cc:	e28d20a0 	add	r2, sp, #160	; 0xa0
  4b34d0:	e28dc094 	add	ip, sp, #148	; 0x94
  4b34d4:	ee067aa6 	fmacs	s14, s13, s13
  4b34d8:	ee477a06 	fmacs	s15, s14, s12
  4b34dc:	edcd7a27 	fsts	s15, [sp, #156]
  4b34e0:	e8910003 	ldm	r1, {r0, r1}
  4b34e4:	ed5f7a2c 	flds	s15, [pc, #-176]
  4b34e8:	ee17ba90 	fmrs	fp, s15
  4b34ec:	e522b010 	str	fp, [r2, #-16]!
  4b34f0:	e88c0003 	stm	ip, {r0, r1}
  4b34f4:	e1a01002 	mov	r1, r2
  4b34f8:	e1a00003 	mov	r0, r3
  4b34fc:	eb12da11 	bl	969d48 <_ZN6b2Body11SetMassDataEPK10b2MassData>
  4b3500:	e59de004 	ldr	lr, [sp, #4]
  4b3504:	e59e301c 	ldr	r3, [lr, #28]
  4b3508:	e1a00003 	mov	r0, r3
  4b350c:	e5933000 	ldr	r3, [r3]
  4b3510:	e1a0e00f 	mov	lr, pc
  4b3514:	e593f00c 	ldr	pc, [r3, #12]
  4b3518:	e3022710 	movw	r2, #10000	; 0x2710
  4b351c:	e5842b4c 	str	r2, [r4, #2892]
  4b3520:	e3a03f4b 	mov	r3, #300	; 0x12c
  4b3524:	e51f2100 	ldr	r2, [pc, #-256]	; 4b342c <_ZN6PlayerC1Eb+0x42c>
  4b3528:	e3a01003 	mov	r1, #3	; 0x3
  4b352c:	e584389c 	str	r3, [r4, #2204]
  4b3530:	e5843898 	str	r3, [r4, #2200]
  4b3534:	e7972002 	ldr	r2, [r7, r2]
  4b3538:	e5843894 	str	r3, [r4, #2196]
  4b353c:	e5841008 	str	r1, [r4, #8]
  4b3540:	e5c466b0 	strb	r6, [r4, #1712]
  4b3544:	e5840bf0 	str	r0, [r4, #3056]
  4b3548:	e5940848 	ldr	r0, [r4, #2120]
  4b354c:	e5921000 	ldr	r1, [r2]
  4b3550:	ebfe6c51 	bl	44e69c <_ZN12AIController11setBehaviorEPK8Behavior>
  4b3554:	e51f312c 	ldr	r3, [pc, #-300]	; 4b3430 <_ZN6PlayerC1Eb+0x430>
  4b3558:	e58458d0 	str	r5, [r4, #2256]
  4b355c:	e7975003 	ldr	r5, [r7, r3]
  4b3560:	e5957000 	ldr	r7, [r5]
  4b3564:	e3570000 	cmp	r7, #0	; 0x0
  4b3568:	0a000008 	beq	4b3590 <_ZN6PlayerC1Eb+0x590>
  4b356c:	e51f1140 	ldr	r1, [pc, #-320]	; 4b3434 <_ZN6PlayerC1Eb+0x434>
  4b3570:	e1a00007 	mov	r0, r7
  4b3574:	e08f1001 	add	r1, pc, r1
  4b3578:	eb0227f3 	bl	53d54c <_ZNK19CharacterSFXManager11getSoundSetEPKc>
  4b357c:	e58408fc 	str	r0, [r4, #2300]
  4b3580:	e1a00004 	mov	r0, r4
  4b3584:	e28dd0a4 	add	sp, sp, #164	; 0xa4
  4b3588:	ecbd8b04 	vldmia	sp!, {d8-d9}
  4b358c:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  4b3590:	e51f1160 	ldr	r1, [pc, #-352]	; 4b3438 <_ZN6PlayerC1Eb+0x438>
  4b3594:	e1a03006 	mov	r3, r6
  4b3598:	e3a02031 	mov	r2, #49	; 0x31
  4b359c:	e3a00014 	mov	r0, #20	; 0x14
  4b35a0:	e08f1001 	add	r1, pc, r1
  4b35a4:	ebfb6340 	bl	38c2ac <_Z11CustomAllocjPKcii>
  4b35a8:	e1a07000 	mov	r7, r0
  4b35ac:	eb021fe7 	bl	53b550 <_ZN19CharacterSFXManagerC1Ev>
  4b35b0:	e5857000 	str	r7, [r5]
  4b35b4:	eaffffec 	b	4b356c <_ZN6PlayerC1Eb+0x56c>
