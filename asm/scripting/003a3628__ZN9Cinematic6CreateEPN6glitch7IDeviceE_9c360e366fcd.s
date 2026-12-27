/* _ZN9Cinematic6CreateEPN6glitch7IDeviceE
 * Cinematic::Create(glitch::IDevice*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17642
 * Address: 0x003a3628  Size: 0x1e8
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:Cinematic
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 17642
 * Status: analysis listing
 */

003a3628 <_ZN9Cinematic6CreateEPN6glitch7IDeviceE>:
  3a3628:	e59f11b0 	ldr	r1, [pc, #432]	; 3a37e0 <_ZN9Cinematic6CreateEPN6glitch7IDeviceE+0x1b8>
  3a362c:	e3a03001 	mov	r3, #1	; 0x1
  3a3630:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  3a3634:	e3002429 	movw	r2, #1065	; 0x429
  3a3638:	e24dd0dc 	sub	sp, sp, #220	; 0xdc
  3a363c:	e08f1001 	add	r1, pc, r1
  3a3640:	e1a05000 	mov	r5, r0
  3a3644:	e3a0005c 	mov	r0, #92	; 0x5c
  3a3648:	ebffa317 	bl	38c2ac <_Z11CustomAllocjPKcii>
  3a364c:	e59fb190 	ldr	fp, [pc, #400]	; 3a37e4 <_ZN9Cinematic6CreateEPN6glitch7IDeviceE+0x1bc>
  3a3650:	e59f7190 	ldr	r7, [pc, #400]	; 3a37e8 <_ZN9Cinematic6CreateEPN6glitch7IDeviceE+0x1c0>
  3a3654:	e3a04000 	mov	r4, #0	; 0x0
  3a3658:	e08fb00b 	add	fp, pc, fp
  3a365c:	e58d0008 	str	r0, [sp, #8]
  3a3660:	eb15acd3 	bl	90e9b4 <_ZN3glf8debugger9TweakableC2Ev>
  3a3664:	e59d0008 	ldr	r0, [sp, #8]
  3a3668:	e3a02009 	mov	r2, #9	; 0x9
  3a366c:	e59f3178 	ldr	r3, [pc, #376]	; 3a37ec <_ZN9Cinematic6CreateEPN6glitch7IDeviceE+0x1c4>
  3a3670:	e59f1178 	ldr	r1, [pc, #376]	; 3a37f0 <_ZN9Cinematic6CreateEPN6glitch7IDeviceE+0x1c8>
  3a3674:	e5805054 	str	r5, [r0, #84]
  3a3678:	e59dc008 	ldr	ip, [sp, #8]
  3a367c:	e08f1001 	add	r1, pc, r1
  3a3680:	e79b3003 	ldr	r3, [fp, r3]
  3a3684:	e28c0040 	add	r0, ip, #64	; 0x40
  3a3688:	e58c4058 	str	r4, [ip, #88]
  3a368c:	e2833008 	add	r3, r3, #8	; 0x8
  3a3690:	e58c3000 	str	r3, [ip]
  3a3694:	e28d3014 	add	r3, sp, #20	; 0x14
  3a3698:	e58d300c 	str	r3, [sp, #12]
  3a369c:	eb2331b9 	bl	c6fd88 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x37c4c>
  3a36a0:	e59d000c 	ldr	r0, [sp, #12]
  3a36a4:	eb01db5c 	bl	41a41c <_ZSt22__uninitialized_move_aIPN6glitch5scene15SLodSegmentInfoES3_NS0_4core10SAllocatorIS2_LNS0_6memory13E_MEMORY_HINTE0EEEET0_T_SA_S9_RT1_+0x1c04>
  3a36a8:	e79b3007 	ldr	r3, [fp, r7]
  3a36ac:	e5933000 	ldr	r3, [r3]
  3a36b0:	e1530004 	cmp	r3, r4
  3a36b4:	da00002a 	ble	3a3764 <_ZN9Cinematic6CreateEPN6glitch7IDeviceE+0x13c>
  3a36b8:	e59f6134 	ldr	r6, [pc, #308]	; 3a37f4 <_ZN9Cinematic6CreateEPN6glitch7IDeviceE+0x1cc>
  3a36bc:	e59dc00c 	ldr	ip, [sp, #12]
  3a36c0:	e59f8130 	ldr	r8, [pc, #304]	; 3a37f8 <_ZN9Cinematic6CreateEPN6glitch7IDeviceE+0x1d0>
  3a36c4:	e79b6006 	ldr	r6, [fp, r6]
  3a36c8:	e28ca008 	add	sl, ip, #8	; 0x8
  3a36cc:	e59f9128 	ldr	r9, [pc, #296]	; 3a37fc <_ZN9Cinematic6CreateEPN6glitch7IDeviceE+0x1d4>
  3a36d0:	e08f8008 	add	r8, pc, r8
  3a36d4:	e2466004 	sub	r6, r6, #4	; 0x4
  3a36d8:	e08f9009 	add	r9, pc, r9
  3a36dc:	ea00000e 	b	3a371c <_ZN9Cinematic6CreateEPN6glitch7IDeviceE+0xf4>
  3a36e0:	e58d1004 	str	r1, [sp, #4]
  3a36e4:	ebff339e 	bl	370564 <_ZN3glf11GlobalsBaseD1Ev-0xfe4>
  3a36e8:	e59d1004 	ldr	r1, [sp, #4]
  3a36ec:	e1a02000 	mov	r2, r0
  3a36f0:	e1a00005 	mov	r0, r5
  3a36f4:	eb230bb7 	bl	c665d8 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x2e49c>
  3a36f8:	e3a02001 	mov	r2, #1	; 0x1
  3a36fc:	e1a00005 	mov	r0, r5
  3a3700:	e1a01009 	mov	r1, r9
  3a3704:	e0844002 	add	r4, r4, r2
  3a3708:	eb230bb2 	bl	c665d8 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x2e49c>
  3a370c:	e79b3007 	ldr	r3, [fp, r7]
  3a3710:	e5933000 	ldr	r3, [r3]
  3a3714:	e1540003 	cmp	r4, r3
  3a3718:	aa000011 	bge	3a3764 <_ZN9Cinematic6CreateEPN6glitch7IDeviceE+0x13c>
  3a371c:	e1a01004 	mov	r1, r4
  3a3720:	e1a0000a 	mov	r0, sl
  3a3724:	eb2308ee 	bl	c65ae4 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x2d9a8>
  3a3728:	e1a01008 	mov	r1, r8
  3a372c:	e3a02001 	mov	r2, #1	; 0x1
  3a3730:	e1a05000 	mov	r5, r0
  3a3734:	eb230ba7 	bl	c665d8 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x2e49c>
  3a3738:	e5b61004 	ldr	r1, [r6, #4]!
  3a373c:	e2510000 	subs	r0, r1, #0	; 0x0
  3a3740:	1affffe6 	bne	3a36e0 <_ZN9Cinematic6CreateEPN6glitch7IDeviceE+0xb8>
  3a3744:	e5953000 	ldr	r3, [r5]
  3a3748:	e513300c 	ldr	r3, [r3, #-12]
  3a374c:	e0853003 	add	r3, r5, r3
  3a3750:	e1a00003 	mov	r0, r3
  3a3754:	e5931014 	ldr	r1, [r3, #20]
  3a3758:	e3811001 	orr	r1, r1, #1	; 0x1
  3a375c:	eb22940c 	bl	c48794 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x10658>
  3a3760:	eaffffe4 	b	3a36f8 <_ZN9Cinematic6CreateEPN6glitch7IDeviceE+0xd0>
  3a3764:	e59f4094 	ldr	r4, [pc, #148]	; 3a3800 <_ZN9Cinematic6CreateEPN6glitch7IDeviceE+0x1d8>
  3a3768:	e59d0008 	ldr	r0, [sp, #8]
  3a376c:	e08f4004 	add	r4, pc, r4
  3a3770:	e2802058 	add	r2, r0, #88	; 0x58
  3a3774:	e1a01004 	mov	r1, r4
  3a3778:	ebff9fec 	bl	38b730 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRi>
  3a377c:	e59d300c 	ldr	r3, [sp, #12]
  3a3780:	e28d00d0 	add	r0, sp, #208	; 0xd0
  3a3784:	e283100c 	add	r1, r3, #12	; 0xc
  3a3788:	eb231e62 	bl	c6b118 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x32fdc>
  3a378c:	e59f3070 	ldr	r3, [pc, #112]	; 3a3804 <_ZN9Cinematic6CreateEPN6glitch7IDeviceE+0x1dc>
  3a3790:	e59d20d0 	ldr	r2, [sp, #208]
  3a3794:	e1a01004 	mov	r1, r4
  3a3798:	e08f3003 	add	r3, pc, r3
  3a379c:	e59d0008 	ldr	r0, [sp, #8]
  3a37a0:	ebffa0e1 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  3a37a4:	e59d00d0 	ldr	r0, [sp, #208]
  3a37a8:	e28d10d4 	add	r1, sp, #212	; 0xd4
  3a37ac:	e240000c 	sub	r0, r0, #12	; 0xc
  3a37b0:	eb2329f0 	bl	c6df78 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e3c>
  3a37b4:	e59f304c 	ldr	r3, [pc, #76]	; 3a3808 <_ZN9Cinematic6CreateEPN6glitch7IDeviceE+0x1e0>
  3a37b8:	e59f104c 	ldr	r1, [pc, #76]	; 3a380c <_ZN9Cinematic6CreateEPN6glitch7IDeviceE+0x1e4>
  3a37bc:	e59d0008 	ldr	r0, [sp, #8]
  3a37c0:	e79b2003 	ldr	r2, [fp, r3]
  3a37c4:	e08f1001 	add	r1, pc, r1
  3a37c8:	ebffa03e 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  3a37cc:	e59d000c 	ldr	r0, [sp, #12]
  3a37d0:	eb231822 	bl	c69860 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x31724>
  3a37d4:	e59d0008 	ldr	r0, [sp, #8]
  3a37d8:	e28dd0dc 	add	sp, sp, #220	; 0xdc
  3a37dc:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  3a37e0:	00987a14 	.word	0x00987a14
  3a37e4:	00ae1e4c 	.word	0x00ae1e4c
  3a37e8:	00003490 	.word	0x00003490
  3a37ec:	0000454c 	.word	0x0000454c
  3a37f0:	00988494 	.word	0x00988494
  3a37f4:	0000111c 	.word	0x0000111c
  3a37f8:	00a0432c 	.word	0x00a0432c
  3a37fc:	009ae218 	.word	0x009ae218
  3a3800:	009883a4 	.word	0x009883a4
  3a3804:	009d0d4c 	.word	0x009d0d4c
  3a3808:	00003e14 	.word	0x00003e14
  3a380c:	009b0770 	.word	0x009b0770
