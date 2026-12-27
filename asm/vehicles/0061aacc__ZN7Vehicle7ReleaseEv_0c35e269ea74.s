/* _ZN7Vehicle7ReleaseEv
 * Vehicle::Release()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 30245
 * Address: 0x0061aacc  Size: 0x40c
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 30245
 * Status: analysis listing
 */

0061aacc <_ZN7Vehicle7ReleaseEv>:
  61aacc:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  61aad0:	e59f53ec 	ldr	r5, [pc, #1004]	; 61aec4 <_ZN7Vehicle7ReleaseEv+0x3f8>
  61aad4:	e59f63ec 	ldr	r6, [pc, #1004]	; 61aec8 <_ZN7Vehicle7ReleaseEv+0x3fc>
  61aad8:	e1a04000 	mov	r4, r0
  61aadc:	e5903000 	ldr	r3, [r0]
  61aae0:	e24dd008 	sub	sp, sp, #8	; 0x8
  61aae4:	e3a01001 	mov	r1, #1	; 0x1
  61aae8:	e08f5005 	add	r5, pc, r5
  61aaec:	e1a0e00f 	mov	lr, pc
  61aaf0:	e593f180 	ldr	pc, [r3, #384]
  61aaf4:	e1a00004 	mov	r0, r4
  61aaf8:	eb003093 	bl	626d4c <_ZN7Vehicle9stopSirenEv>
  61aafc:	e7957006 	ldr	r7, [r5, r6]
  61ab00:	e5943518 	ldr	r3, [r4, #1304]
  61ab04:	e3130801 	tst	r3, #65536	; 0x10000
  61ab08:	e5978000 	ldr	r8, [r7]
  61ab0c:	01a03008 	moveq	r3, r8
  61ab10:	1a0000c0 	bne	61ae18 <_ZN7Vehicle7ReleaseEv+0x34c>
  61ab14:	e3530000 	cmp	r3, #0	; 0x0
  61ab18:	0a000005 	beq	61ab34 <_ZN7Vehicle7ReleaseEv+0x68>
  61ab1c:	e1a00003 	mov	r0, r3
  61ab20:	e5933000 	ldr	r3, [r3]
  61ab24:	e1a0e00f 	mov	lr, pc
  61ab28:	e593f140 	ldr	pc, [r3, #320]
  61ab2c:	e1540000 	cmp	r4, r0
  61ab30:	0a0000d5 	beq	61ae8c <_ZN7Vehicle7ReleaseEv+0x3c0>
  61ab34:	e5943184 	ldr	r3, [r4, #388]
  61ab38:	e3530000 	cmp	r3, #0	; 0x0
  61ab3c:	0a000009 	beq	61ab68 <_ZN7Vehicle7ReleaseEv+0x9c>
  61ab40:	e1a00004 	mov	r0, r4
  61ab44:	e5943000 	ldr	r3, [r4]
  61ab48:	e1a0e00f 	mov	lr, pc
  61ab4c:	e593f140 	ldr	pc, [r3, #320]
  61ab50:	e59f3374 	ldr	r3, [pc, #884]	; 61aecc <_ZN7Vehicle7ReleaseEv+0x400>
  61ab54:	e2841f61 	add	r1, r4, #388	; 0x184
  61ab58:	e3a02001 	mov	r2, #1	; 0x1
  61ab5c:	e7953003 	ldr	r3, [r5, r3]
  61ab60:	e5930000 	ldr	r0, [r3]
  61ab64:	ebf6d325 	bl	3cf800 <_Z11DestroyBodyP7b2WorldRP6b2Bodyb>
  61ab68:	e594602c 	ldr	r6, [r4, #44]
  61ab6c:	e3560000 	cmp	r6, #0	; 0x0
  61ab70:	0a000003 	beq	61ab84 <_ZN7Vehicle7ReleaseEv+0xb8>
  61ab74:	e1a00006 	mov	r0, r6
  61ab78:	ebf6f0b7 	bl	3d6e5c <_ZN16PhysicAttributesD1Ev>
  61ab7c:	e1a00006 	mov	r0, r6
  61ab80:	ebf5c6b7 	bl	38c664 <_ZdlPv>
  61ab84:	e5942050 	ldr	r2, [r4, #80]
  61ab88:	e3a03000 	mov	r3, #0	; 0x0
  61ab8c:	e584302c 	str	r3, [r4, #44]
  61ab90:	e300311d 	movw	r3, #285	; 0x11d
  61ab94:	e1520003 	cmp	r2, r3
  61ab98:	0a000006 	beq	61abb8 <_ZN7Vehicle7ReleaseEv+0xec>
  61ab9c:	e594657c 	ldr	r6, [r4, #1404]
  61aba0:	e3560000 	cmp	r6, #0	; 0x0
  61aba4:	0a000003 	beq	61abb8 <_ZN7Vehicle7ReleaseEv+0xec>
  61aba8:	e1a00006 	mov	r0, r6
  61abac:	ebfc7414 	bl	537c04 <_ZN9CarSoundsD1Ev>
  61abb0:	e1a00006 	mov	r0, r6
  61abb4:	ebf5c6aa 	bl	38c664 <_ZdlPv>
  61abb8:	e5946580 	ldr	r6, [r4, #1408]
  61abbc:	e3a03000 	mov	r3, #0	; 0x0
  61abc0:	e584357c 	str	r3, [r4, #1404]
  61abc4:	e1560003 	cmp	r6, r3
  61abc8:	0a000003 	beq	61abdc <_ZN7Vehicle7ReleaseEv+0x110>
  61abcc:	e1a00006 	mov	r0, r6
  61abd0:	ebfc6e68 	bl	536578 <_ZN18CSUpdateParametersD1Ev>
  61abd4:	e1a00006 	mov	r0, r6
  61abd8:	ebf5c6a1 	bl	38c664 <_ZdlPv>
  61abdc:	e59466b0 	ldr	r6, [r4, #1712]
  61abe0:	e3a03000 	mov	r3, #0	; 0x0
  61abe4:	e58436b0 	str	r3, [r4, #1712]
  61abe8:	e1560003 	cmp	r6, r3
  61abec:	e5843580 	str	r3, [r4, #1408]
  61abf0:	0a000007 	beq	61ac14 <_ZN7Vehicle7ReleaseEv+0x148>
  61abf4:	e5963000 	ldr	r3, [r6]
  61abf8:	e3a01001 	mov	r1, #1	; 0x1
  61abfc:	e513800c 	ldr	r8, [r3, #-12]
  61ac00:	e0867008 	add	r7, r6, r8
  61ac04:	e2870004 	add	r0, r7, #4	; 0x4
  61ac08:	ebf5b01a 	bl	386c78 <__aeabi_uwrite8+0x648>
  61ac0c:	e3500000 	cmp	r0, #0	; 0x0
  61ac10:	0a000066 	beq	61adb0 <_ZN7Vehicle7ReleaseEv+0x2e4>
  61ac14:	ebf72af3 	bl	3e57e8 <_ZN16SceneNodeManager11getInstanceEv>
  61ac18:	e5942130 	ldr	r2, [r4, #304]
  61ac1c:	e3520000 	cmp	r2, #0	; 0x0
  61ac20:	0a000003 	beq	61ac34 <_ZN7Vehicle7ReleaseEv+0x168>
  61ac24:	e59f32a4 	ldr	r3, [pc, #676]	; 61aed0 <_ZN7Vehicle7ReleaseEv+0x404>
  61ac28:	e7953003 	ldr	r3, [r5, r3]
  61ac2c:	e5931000 	ldr	r1, [r3]
  61ac30:	ebf72f1f 	bl	3e68b4 <_ZN16SceneNodeManager4dropEiPN6glitch5scene10ISceneNodeE>
  61ac34:	e59430e0 	ldr	r3, [r4, #224]
  61ac38:	e3a02000 	mov	r2, #0	; 0x0
  61ac3c:	e5842130 	str	r2, [r4, #304]
  61ac40:	e1530002 	cmp	r3, r2
  61ac44:	0a000018 	beq	61acac <_ZN7Vehicle7ReleaseEv+0x1e0>
  61ac48:	e1a00004 	mov	r0, r4
  61ac4c:	ebf6c358 	bl	3cb9b4 <_ZNK11LevelObject11hasNodePoolEv>
  61ac50:	e3500000 	cmp	r0, #0	; 0x0
  61ac54:	0a00005e 	beq	61add4 <_ZN7Vehicle7ReleaseEv+0x308>
  61ac58:	e5945024 	ldr	r5, [r4, #36]
  61ac5c:	e3550000 	cmp	r5, #0	; 0x0
  61ac60:	0a00000f 	beq	61aca4 <_ZN7Vehicle7ReleaseEv+0x1d8>
  61ac64:	e5953000 	ldr	r3, [r5]
  61ac68:	e1a0000d 	mov	r0, sp
  61ac6c:	e59410e0 	ldr	r1, [r4, #224]
  61ac70:	e1a0600d 	mov	r6, sp
  61ac74:	e5937070 	ldr	r7, [r3, #112]
  61ac78:	eb005226 	bl	62f518 <_ZN10VehicleTabD0Ev+0x1148>
  61ac7c:	e1a00005 	mov	r0, r5
  61ac80:	e1a0100d 	mov	r1, sp
  61ac84:	e12fff37 	blx	r7
  61ac88:	e59d3000 	ldr	r3, [sp]
  61ac8c:	e3530000 	cmp	r3, #0	; 0x0
  61ac90:	0a000003 	beq	61aca4 <_ZN7Vehicle7ReleaseEv+0x1d8>
  61ac94:	e5932000 	ldr	r2, [r3]
  61ac98:	e512000c 	ldr	r0, [r2, #-12]
  61ac9c:	e0830000 	add	r0, r3, r0
  61aca0:	ebf5ba4d 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  61aca4:	e3a03000 	mov	r3, #0	; 0x0
  61aca8:	e58430e0 	str	r3, [r4, #224]
  61acac:	e59437e8 	ldr	r3, [r4, #2024]
  61acb0:	e5942284 	ldr	r2, [r4, #644]
  61acb4:	e3530000 	cmp	r3, #0	; 0x0
  61acb8:	e5842288 	str	r2, [r4, #648]
  61acbc:	0a000011 	beq	61ad08 <_ZN7Vehicle7ReleaseEv+0x23c>
  61acc0:	e5132004 	ldr	r2, [r3, #-4]
  61acc4:	e3a0002c 	mov	r0, #44	; 0x2c
  61acc8:	e0203290 	mla	r0, r0, r2, r3
  61accc:	e1530000 	cmp	r3, r0
  61acd0:	0a00000a 	beq	61ad00 <_ZN7Vehicle7ReleaseEv+0x234>
  61acd4:	e240102c 	sub	r1, r0, #44	; 0x2c
  61acd8:	e3082ba3 	movw	r2, #35747	; 0x8ba3
  61acdc:	e0633001 	rsb	r3, r3, r1
  61ace0:	e3432a2e 	movt	r2, #14894	; 0x3a2e
  61ace4:	e1a03123 	lsr	r3, r3, #2
  61ace8:	e0020392 	mul	r2, r2, r3
  61acec:	e3e0302b 	mvn	r3, #43	; 0x2b
  61acf0:	e3c22103 	bic	r2, r2, #-1073741824	; 0xc0000000
  61acf4:	e0030293 	mul	r3, r3, r2
  61acf8:	e243302c 	sub	r3, r3, #44	; 0x2c
  61acfc:	e0800003 	add	r0, r0, r3
  61ad00:	e2400008 	sub	r0, r0, #8	; 0x8
  61ad04:	ebf5c658 	bl	38c66c <_ZdaPv>
  61ad08:	e59437dc 	ldr	r3, [r4, #2012]
  61ad0c:	e3a02000 	mov	r2, #0	; 0x0
  61ad10:	e58427e8 	str	r2, [r4, #2024]
  61ad14:	e1530002 	cmp	r3, r2
  61ad18:	0a000011 	beq	61ad64 <_ZN7Vehicle7ReleaseEv+0x298>
  61ad1c:	e5130004 	ldr	r0, [r3, #-4]
  61ad20:	e0800100 	add	r0, r0, r0, lsl #2
  61ad24:	e0830100 	add	r0, r3, r0, lsl #2
  61ad28:	e1530000 	cmp	r3, r0
  61ad2c:	0a00000a 	beq	61ad5c <_ZN7Vehicle7ReleaseEv+0x290>
  61ad30:	e2401014 	sub	r1, r0, #20	; 0x14
  61ad34:	e30c2ccd 	movw	r2, #52429	; 0xcccd
  61ad38:	e0633001 	rsb	r3, r3, r1
  61ad3c:	e3402ccc 	movt	r2, #3276	; 0xccc
  61ad40:	e1a03123 	lsr	r3, r3, #2
  61ad44:	e0020392 	mul	r2, r2, r3
  61ad48:	e3e03013 	mvn	r3, #19	; 0x13
  61ad4c:	e3c22103 	bic	r2, r2, #-1073741824	; 0xc0000000
  61ad50:	e0030293 	mul	r3, r3, r2
  61ad54:	e2433014 	sub	r3, r3, #20	; 0x14
  61ad58:	e0800003 	add	r0, r0, r3
  61ad5c:	e2400008 	sub	r0, r0, #8	; 0x8
  61ad60:	ebf5c641 	bl	38c66c <_ZdaPv>
  61ad64:	e3a02000 	mov	r2, #0	; 0x0
  61ad68:	e5941364 	ldr	r1, [r4, #868]
  61ad6c:	e58427dc 	str	r2, [r4, #2012]
  61ad70:	e594000c 	ldr	r0, [r4, #12]
  61ad74:	ebff10ae 	bl	5df034 <_ZN17GameObjectManager7disableEP11LevelObjectb>
  61ad78:	e1a00004 	mov	r0, r4
  61ad7c:	ebf6bf61 	bl	3cab08 <_ZN11LevelObject7ReleaseEv>
  61ad80:	e59432dc 	ldr	r3, [r4, #732]
  61ad84:	e3530000 	cmp	r3, #0	; 0x0
  61ad88:	da000006 	ble	61ada8 <_ZN7Vehicle7ReleaseEv+0x2dc>
  61ad8c:	e59402e0 	ldr	r0, [r4, #736]
  61ad90:	e3500000 	cmp	r0, #0	; 0x0
  61ad94:	0a000000 	beq	61ad9c <_ZN7Vehicle7ReleaseEv+0x2d0>
  61ad98:	ebf5c633 	bl	38c66c <_ZdaPv>
  61ad9c:	e3a03000 	mov	r3, #0	; 0x0
  61ada0:	e58432dc 	str	r3, [r4, #732]
  61ada4:	e58432e0 	str	r3, [r4, #736]
  61ada8:	e28dd008 	add	sp, sp, #8	; 0x8
  61adac:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  61adb0:	e1a00007 	mov	r0, r7
  61adb4:	e7963008 	ldr	r3, [r6, r8]
  61adb8:	e1a0e00f 	mov	lr, pc
  61adbc:	e593f008 	ldr	pc, [r3, #8]
  61adc0:	e7963008 	ldr	r3, [r6, r8]
  61adc4:	e1a00007 	mov	r0, r7
  61adc8:	e1a0e00f 	mov	lr, pc
  61adcc:	e593f004 	ldr	pc, [r3, #4]
  61add0:	eaffff8f 	b	61ac14 <_ZN7Vehicle7ReleaseEv+0x148>
  61add4:	e59f30f8 	ldr	r3, [pc, #248]	; 61aed4 <_ZN7Vehicle7ReleaseEv+0x408>
  61add8:	e28d6004 	add	r6, sp, #4	; 0x4
  61addc:	e7950003 	ldr	r0, [r5, r3]
  61ade0:	ebf74d04 	bl	3ee1f8 <_ZN5World13GetObjectRootEv>
  61ade4:	e59410e0 	ldr	r1, [r4, #224]
  61ade8:	e1a05000 	mov	r5, r0
  61adec:	e1a00006 	mov	r0, r6
  61adf0:	e5953000 	ldr	r3, [r5]
  61adf4:	e5937074 	ldr	r7, [r3, #116]
  61adf8:	eb0051c6 	bl	62f518 <_ZN10VehicleTabD0Ev+0x1148>
  61adfc:	e1a00005 	mov	r0, r5
  61ae00:	e1a01006 	mov	r1, r6
  61ae04:	e12fff37 	blx	r7
  61ae08:	e59d3004 	ldr	r3, [sp, #4]
  61ae0c:	e3530000 	cmp	r3, #0	; 0x0
  61ae10:	1affff9f 	bne	61ac94 <_ZN7Vehicle7ReleaseEv+0x1c8>
  61ae14:	eaffffa2 	b	61aca4 <_ZN7Vehicle7ReleaseEv+0x1d8>
  61ae18:	e3e01000 	mvn	r1, #0	; 0x0
  61ae1c:	e1a00004 	mov	r0, r4
  61ae20:	ebf6c1f6 	bl	3cb600 <_ZN11LevelObject13showHighlightEi>
  61ae24:	e1a00004 	mov	r0, r4
  61ae28:	e3a01000 	mov	r1, #0	; 0x0
  61ae2c:	e3a02001 	mov	r2, #1	; 0x1
  61ae30:	ebf815b4 	bl	420508 <_ZN11CHudManager16displayOnMinimapEP11LevelObjectbb>
  61ae34:	ebf5d6f4 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  61ae38:	e1a0a000 	mov	sl, r0
  61ae3c:	e5ba90fc 	ldr	r9, [sl, #252]!
  61ae40:	e159000a 	cmp	r9, sl
  61ae44:	05973000 	ldreq	r3, [r7]
  61ae48:	0affff31 	beq	61ab14 <_ZN7Vehicle7ReleaseEv+0x48>
  61ae4c:	e5993008 	ldr	r3, [r9, #8]
  61ae50:	e5997000 	ldr	r7, [r9]
  61ae54:	e1540003 	cmp	r4, r3
  61ae58:	0a000005 	beq	61ae74 <_ZN7Vehicle7ReleaseEv+0x3a8>
  61ae5c:	e15a0007 	cmp	sl, r7
  61ae60:	e1a09007 	mov	r9, r7
  61ae64:	1afffff8 	bne	61ae4c <_ZN7Vehicle7ReleaseEv+0x380>
  61ae68:	e7953006 	ldr	r3, [r5, r6]
  61ae6c:	e5933000 	ldr	r3, [r3]
  61ae70:	eaffff27 	b	61ab14 <_ZN7Vehicle7ReleaseEv+0x48>
  61ae74:	e1a00009 	mov	r0, r9
  61ae78:	eb18816e 	bl	c3b438 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x32fc>
  61ae7c:	e1a00009 	mov	r0, r9
  61ae80:	e3a01000 	mov	r1, #0	; 0x0
  61ae84:	ebf5c53d 	bl	38c380 <_Z10CustomFreePvi>
  61ae88:	eafffff3 	b	61ae5c <_ZN7Vehicle7ReleaseEv+0x390>
  61ae8c:	e1a00008 	mov	r0, r8
  61ae90:	e5983000 	ldr	r3, [r8]
  61ae94:	e1a0e00f 	mov	lr, pc
  61ae98:	e593f1e0 	ldr	pc, [r3, #480]
  61ae9c:	e1a00008 	mov	r0, r8
  61aea0:	e3a01000 	mov	r1, #0	; 0x0
  61aea4:	e5983000 	ldr	r3, [r8]
  61aea8:	e1a0e00f 	mov	lr, pc
  61aeac:	e593f13c 	ldr	pc, [r3, #316]
  61aeb0:	e3a01000 	mov	r1, #0	; 0x0
  61aeb4:	e1a00008 	mov	r0, r8
  61aeb8:	e5881770 	str	r1, [r8, #1904]
  61aebc:	ebfa5b7d 	bl	4b1cb8 <_ZN6Player18setLastUsedVehicleEP7Vehicle>
  61aec0:	eaffff1b 	b	61ab34 <_ZN7Vehicle7ReleaseEv+0x68>
  61aec4:	0086a9bc 	.word	0x0086a9bc
  61aec8:	00003748 	.word	0x00003748
  61aecc:	0000192c 	.word	0x0000192c
  61aed0:	00002298 	.word	0x00002298
  61aed4:	000025b4 	.word	0x000025b4
