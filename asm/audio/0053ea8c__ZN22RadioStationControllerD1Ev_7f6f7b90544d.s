/* _ZN22RadioStationControllerD1Ev
 * RadioStationController::~RadioStationController()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 1472
 * Address: 0x0053ea8c  Size: 0x498
 * Instruction mode: ARM
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:RadioStationController; source candidate from embedded path
 * Source file candidate: RadioStationController.cpp
 * Section: .text
 * Alias symbol indices: 1472
 * Status: analysis listing
 */

0053ea8c <_ZN22RadioStationControllerD1Ev>:
  53ea8c:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  53ea90:	e5903038 	ldr	r3, [r0, #56]
  53ea94:	e24dd01c 	sub	sp, sp, #28	; 0x1c
  53ea98:	e59f147c 	ldr	r1, [pc, #1148]	; 53ef1c <_ZN22RadioStationControllerD1Ev+0x490>
  53ea9c:	e3530000 	cmp	r3, #0	; 0x0
  53eaa0:	e1a08000 	mov	r8, r0
  53eaa4:	e08f1001 	add	r1, pc, r1
  53eaa8:	e58d1010 	str	r1, [sp, #16]
  53eaac:	da000030 	ble	53eb74 <_ZN22RadioStationControllerD1Ev+0xe8>
  53eab0:	e3a0a000 	mov	sl, #0	; 0x0
  53eab4:	e59fc464 	ldr	ip, [pc, #1124]	; 53ef20 <_ZN22RadioStationControllerD1Ev+0x494>
  53eab8:	e1a0200a 	mov	r2, sl
  53eabc:	e598b02c 	ldr	fp, [r8, #44]
  53eac0:	e1a09282 	lsl	r9, r2, #5
  53eac4:	e08bb009 	add	fp, fp, r9
  53eac8:	e59b300c 	ldr	r3, [fp, #12]
  53eacc:	e59b6010 	ldr	r6, [fp, #16]
  53ead0:	e1530006 	cmp	r3, r6
  53ead4:	0a000008 	beq	53eafc <_ZN22RadioStationControllerD1Ev+0x70>
  53ead8:	e59d1010 	ldr	r1, [sp, #16]
  53eadc:	e1a04003 	mov	r4, r3
  53eae0:	e791700c 	ldr	r7, [r1, ip]
  53eae4:	e4945004 	ldr	r5, [r4], #4
  53eae8:	e245500c 	sub	r5, r5, #12	; 0xc
  53eaec:	e1550007 	cmp	r5, r7
  53eaf0:	1a0000bb 	bne	53ede4 <_ZN22RadioStationControllerD1Ev+0x358>
  53eaf4:	e1560004 	cmp	r6, r4
  53eaf8:	1afffff9 	bne	53eae4 <_ZN22RadioStationControllerD1Ev+0x58>
  53eafc:	e58b3010 	str	r3, [fp, #16]
  53eb00:	e598302c 	ldr	r3, [r8, #44]
  53eb04:	e083b009 	add	fp, r3, r9
  53eb08:	e7939009 	ldr	r9, [r3, r9]
  53eb0c:	e59b6004 	ldr	r6, [fp, #4]
  53eb10:	e1590006 	cmp	r9, r6
  53eb14:	0a000008 	beq	53eb3c <_ZN22RadioStationControllerD1Ev+0xb0>
  53eb18:	e59d3010 	ldr	r3, [sp, #16]
  53eb1c:	e1a04009 	mov	r4, r9
  53eb20:	e793700c 	ldr	r7, [r3, ip]
  53eb24:	e4945004 	ldr	r5, [r4], #4
  53eb28:	e245500c 	sub	r5, r5, #12	; 0xc
  53eb2c:	e1570005 	cmp	r7, r5
  53eb30:	1a0000bd 	bne	53ee2c <_ZN22RadioStationControllerD1Ev+0x3a0>
  53eb34:	e1560004 	cmp	r6, r4
  53eb38:	1afffff9 	bne	53eb24 <_ZN22RadioStationControllerD1Ev+0x98>
  53eb3c:	e58b9004 	str	r9, [fp, #4]
  53eb40:	e2822001 	add	r2, r2, #1	; 0x1
  53eb44:	e5983020 	ldr	r3, [r8, #32]
  53eb48:	e083100a 	add	r1, r3, sl
  53eb4c:	e793300a 	ldr	r3, [r3, sl]
  53eb50:	e5813004 	str	r3, [r1, #4]
  53eb54:	e5983020 	ldr	r3, [r8, #32]
  53eb58:	e083300a 	add	r3, r3, sl
  53eb5c:	e28aa018 	add	sl, sl, #24	; 0x18
  53eb60:	e593100c 	ldr	r1, [r3, #12]
  53eb64:	e5831010 	str	r1, [r3, #16]
  53eb68:	e5983038 	ldr	r3, [r8, #56]
  53eb6c:	e1530002 	cmp	r3, r2
  53eb70:	caffffd1 	bgt	53eabc <_ZN22RadioStationControllerD1Ev+0x30>
  53eb74:	e598102c 	ldr	r1, [r8, #44]
  53eb78:	e58d1014 	str	r1, [sp, #20]
  53eb7c:	e598b030 	ldr	fp, [r8, #48]
  53eb80:	e151000b 	cmp	r1, fp
  53eb84:	0a000028 	beq	53ec2c <_ZN22RadioStationControllerD1Ev+0x1a0>
  53eb88:	e59f3390 	ldr	r3, [pc, #912]	; 53ef20 <_ZN22RadioStationControllerD1Ev+0x494>
  53eb8c:	e1a0a001 	mov	sl, r1
  53eb90:	e59d2010 	ldr	r2, [sp, #16]
  53eb94:	e7925003 	ldr	r5, [r2, r3]
  53eb98:	e59a4018 	ldr	r4, [sl, #24]
  53eb9c:	e244400c 	sub	r4, r4, #12	; 0xc
  53eba0:	e1540005 	cmp	r4, r5
  53eba4:	1a0000d3 	bne	53eef8 <_ZN22RadioStationControllerD1Ev+0x46c>
  53eba8:	e59a400c 	ldr	r4, [sl, #12]
  53ebac:	e28a900c 	add	r9, sl, #12	; 0xc
  53ebb0:	e59a7010 	ldr	r7, [sl, #16]
  53ebb4:	e1540007 	cmp	r4, r7
  53ebb8:	0a000005 	beq	53ebd4 <_ZN22RadioStationControllerD1Ev+0x148>
  53ebbc:	e4946004 	ldr	r6, [r4], #4
  53ebc0:	e246600c 	sub	r6, r6, #12	; 0xc
  53ebc4:	e1560005 	cmp	r6, r5
  53ebc8:	1a0000a6 	bne	53ee68 <_ZN22RadioStationControllerD1Ev+0x3dc>
  53ebcc:	e1570004 	cmp	r7, r4
  53ebd0:	1afffff9 	bne	53ebbc <_ZN22RadioStationControllerD1Ev+0x130>
  53ebd4:	e5990000 	ldr	r0, [r9]
  53ebd8:	e3500000 	cmp	r0, #0	; 0x0
  53ebdc:	0a000001 	beq	53ebe8 <_ZN22RadioStationControllerD1Ev+0x15c>
  53ebe0:	e3a01000 	mov	r1, #0	; 0x0
  53ebe4:	ebf935e5 	bl	38c380 <_Z10CustomFreePvi>
  53ebe8:	e89a0090 	ldm	sl, {r4, r7}
  53ebec:	e1540007 	cmp	r4, r7
  53ebf0:	0a000005 	beq	53ec0c <_ZN22RadioStationControllerD1Ev+0x180>
  53ebf4:	e4946004 	ldr	r6, [r4], #4
  53ebf8:	e246600c 	sub	r6, r6, #12	; 0xc
  53ebfc:	e1560005 	cmp	r6, r5
  53ec00:	1a0000a1 	bne	53ee8c <_ZN22RadioStationControllerD1Ev+0x400>
  53ec04:	e1570004 	cmp	r7, r4
  53ec08:	1afffff9 	bne	53ebf4 <_ZN22RadioStationControllerD1Ev+0x168>
  53ec0c:	e59a0000 	ldr	r0, [sl]
  53ec10:	e3500000 	cmp	r0, #0	; 0x0
  53ec14:	0a000001 	beq	53ec20 <_ZN22RadioStationControllerD1Ev+0x194>
  53ec18:	e3a01000 	mov	r1, #0	; 0x0
  53ec1c:	ebf935d7 	bl	38c380 <_Z10CustomFreePvi>
  53ec20:	e28aa020 	add	sl, sl, #32	; 0x20
  53ec24:	e15b000a 	cmp	fp, sl
  53ec28:	1affffda 	bne	53eb98 <_ZN22RadioStationControllerD1Ev+0x10c>
  53ec2c:	e5986020 	ldr	r6, [r8, #32]
  53ec30:	e5985024 	ldr	r5, [r8, #36]
  53ec34:	e59d3014 	ldr	r3, [sp, #20]
  53ec38:	e1560005 	cmp	r6, r5
  53ec3c:	e5883030 	str	r3, [r8, #48]
  53ec40:	0a00000f 	beq	53ec84 <_ZN22RadioStationControllerD1Ev+0x1f8>
  53ec44:	e1a04006 	mov	r4, r6
  53ec48:	e594300c 	ldr	r3, [r4, #12]
  53ec4c:	e3a01000 	mov	r1, #0	; 0x0
  53ec50:	e1530001 	cmp	r3, r1
  53ec54:	e1a00003 	mov	r0, r3
  53ec58:	0a000000 	beq	53ec60 <_ZN22RadioStationControllerD1Ev+0x1d4>
  53ec5c:	ebf935c7 	bl	38c380 <_Z10CustomFreePvi>
  53ec60:	e5943000 	ldr	r3, [r4]
  53ec64:	e3a01000 	mov	r1, #0	; 0x0
  53ec68:	e2844018 	add	r4, r4, #24	; 0x18
  53ec6c:	e1530001 	cmp	r3, r1
  53ec70:	e1a00003 	mov	r0, r3
  53ec74:	0a000000 	beq	53ec7c <_ZN22RadioStationControllerD1Ev+0x1f0>
  53ec78:	ebf935c0 	bl	38c380 <_Z10CustomFreePvi>
  53ec7c:	e1550004 	cmp	r5, r4
  53ec80:	1afffff0 	bne	53ec48 <_ZN22RadioStationControllerD1Ev+0x1bc>
  53ec84:	e598301c 	ldr	r3, [r8, #28]
  53ec88:	e5886024 	str	r6, [r8, #36]
  53ec8c:	e3530000 	cmp	r3, #0	; 0x0
  53ec90:	da00001e 	ble	53ed10 <_ZN22RadioStationControllerD1Ev+0x284>
  53ec94:	e3a04000 	mov	r4, #0	; 0x0
  53ec98:	e59fb280 	ldr	fp, [pc, #640]	; 53ef20 <_ZN22RadioStationControllerD1Ev+0x494>
  53ec9c:	e1a05004 	mov	r5, r4
  53eca0:	e5986010 	ldr	r6, [r8, #16]
  53eca4:	e3a0000d 	mov	r0, #13	; 0xd
  53eca8:	e1a0a104 	lsl	sl, r4, #2
  53ecac:	e7963104 	ldr	r3, [r6, r4, lsl #2]
  53ecb0:	e243300c 	sub	r3, r3, #12	; 0xc
  53ecb4:	e5932008 	ldr	r2, [r3, #8]
  53ecb8:	e3520000 	cmp	r2, #0	; 0x0
  53ecbc:	da00000c 	ble	53ecf4 <_ZN22RadioStationControllerD1Ev+0x268>
  53ecc0:	ebf935a8 	bl	38c368 <_Z11CustomAllocj>
  53ecc4:	e59d1010 	ldr	r1, [sp, #16]
  53ecc8:	e791300b 	ldr	r3, [r1, fp]
  53eccc:	e5805004 	str	r5, [r0, #4]
  53ecd0:	e1a07000 	mov	r7, r0
  53ecd4:	e5805008 	str	r5, [r0, #8]
  53ecd8:	e7969104 	ldr	r9, [r6, r4, lsl #2]
  53ecdc:	e249900c 	sub	r9, r9, #12	; 0xc
  53ece0:	e1590003 	cmp	r9, r3
  53ece4:	1a00007a 	bne	53eed4 <_ZN22RadioStationControllerD1Ev+0x448>
  53ece8:	e1a03007 	mov	r3, r7
  53ecec:	e287700c 	add	r7, r7, #12	; 0xc
  53ecf0:	e786700a 	str	r7, [r6, sl]
  53ecf4:	e5c3500c 	strb	r5, [r3, #12]
  53ecf8:	e2844001 	add	r4, r4, #1	; 0x1
  53ecfc:	e5835008 	str	r5, [r3, #8]
  53ed00:	e5835000 	str	r5, [r3]
  53ed04:	e598301c 	ldr	r3, [r8, #28]
  53ed08:	e1530004 	cmp	r3, r4
  53ed0c:	caffffe3 	bgt	53eca0 <_ZN22RadioStationControllerD1Ev+0x214>
  53ed10:	e598a010 	ldr	sl, [r8, #16]
  53ed14:	e5986014 	ldr	r6, [r8, #20]
  53ed18:	e15a0006 	cmp	sl, r6
  53ed1c:	0a000009 	beq	53ed48 <_ZN22RadioStationControllerD1Ev+0x2bc>
  53ed20:	e59f31f8 	ldr	r3, [pc, #504]	; 53ef20 <_ZN22RadioStationControllerD1Ev+0x494>
  53ed24:	e1a0400a 	mov	r4, sl
  53ed28:	e59d2010 	ldr	r2, [sp, #16]
  53ed2c:	e7927003 	ldr	r7, [r2, r3]
  53ed30:	e4945004 	ldr	r5, [r4], #4
  53ed34:	e245500c 	sub	r5, r5, #12	; 0xc
  53ed38:	e1550007 	cmp	r5, r7
  53ed3c:	1a00005b 	bne	53eeb0 <_ZN22RadioStationControllerD1Ev+0x424>
  53ed40:	e1560004 	cmp	r6, r4
  53ed44:	1afffff9 	bne	53ed30 <_ZN22RadioStationControllerD1Ev+0x2a4>
  53ed48:	e5983004 	ldr	r3, [r8, #4]
  53ed4c:	e288002c 	add	r0, r8, #44	; 0x2c
  53ed50:	e588a014 	str	sl, [r8, #20]
  53ed54:	e5883008 	str	r3, [r8, #8]
  53ed58:	eb002737 	bl	548a3c <_ZNSt6vectorIN7Structs12RadioStationE13GameAllocatorIS1_EED1Ev>
  53ed5c:	e5984020 	ldr	r4, [r8, #32]
  53ed60:	e5985024 	ldr	r5, [r8, #36]
  53ed64:	e1540005 	cmp	r4, r5
  53ed68:	0a00000e 	beq	53eda8 <_ZN22RadioStationControllerD1Ev+0x31c>
  53ed6c:	e594300c 	ldr	r3, [r4, #12]
  53ed70:	e3a01000 	mov	r1, #0	; 0x0
  53ed74:	e1530001 	cmp	r3, r1
  53ed78:	e1a00003 	mov	r0, r3
  53ed7c:	0a000000 	beq	53ed84 <_ZN22RadioStationControllerD1Ev+0x2f8>
  53ed80:	ebf9357e 	bl	38c380 <_Z10CustomFreePvi>
  53ed84:	e5943000 	ldr	r3, [r4]
  53ed88:	e3a01000 	mov	r1, #0	; 0x0
  53ed8c:	e2844018 	add	r4, r4, #24	; 0x18
  53ed90:	e1530001 	cmp	r3, r1
  53ed94:	e1a00003 	mov	r0, r3
  53ed98:	0a000000 	beq	53eda0 <_ZN22RadioStationControllerD1Ev+0x314>
  53ed9c:	ebf93577 	bl	38c380 <_Z10CustomFreePvi>
  53eda0:	e1550004 	cmp	r5, r4
  53eda4:	1afffff0 	bne	53ed6c <_ZN22RadioStationControllerD1Ev+0x2e0>
  53eda8:	e5980020 	ldr	r0, [r8, #32]
  53edac:	e3500000 	cmp	r0, #0	; 0x0
  53edb0:	0a000001 	beq	53edbc <_ZN22RadioStationControllerD1Ev+0x330>
  53edb4:	e3a01000 	mov	r1, #0	; 0x0
  53edb8:	ebf93570 	bl	38c380 <_Z10CustomFreePvi>
  53edbc:	e2880010 	add	r0, r8, #16	; 0x10
  53edc0:	ebfadbe4 	bl	3f5d58 <_ZNSt6vectorISbIcSt11char_traitsIcE13GameAllocatorIcEES2_IS4_EED1Ev>
  53edc4:	e5980004 	ldr	r0, [r8, #4]
  53edc8:	e3500000 	cmp	r0, #0	; 0x0
  53edcc:	0a000001 	beq	53edd8 <_ZN22RadioStationControllerD1Ev+0x34c>
  53edd0:	e3a01000 	mov	r1, #0	; 0x0
  53edd4:	ebf93569 	bl	38c380 <_Z10CustomFreePvi>
  53edd8:	e1a00008 	mov	r0, r8
  53eddc:	e28dd01c 	add	sp, sp, #28	; 0x1c
  53ede0:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  53ede4:	e3e01000 	mvn	r1, #0	; 0x0
  53ede8:	e2850008 	add	r0, r5, #8	; 0x8
  53edec:	e58d2008 	str	r2, [sp, #8]
  53edf0:	e58d300c 	str	r3, [sp, #12]
  53edf4:	e58dc004 	str	ip, [sp, #4]
  53edf8:	eb1d1438 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  53edfc:	e59d2008 	ldr	r2, [sp, #8]
  53ee00:	e59d300c 	ldr	r3, [sp, #12]
  53ee04:	e59dc004 	ldr	ip, [sp, #4]
  53ee08:	e3500000 	cmp	r0, #0	; 0x0
  53ee0c:	caffff38 	bgt	53eaf4 <_ZN22RadioStationControllerD1Ev+0x68>
  53ee10:	e1a00005 	mov	r0, r5
  53ee14:	e3a01000 	mov	r1, #0	; 0x0
  53ee18:	ebf93558 	bl	38c380 <_Z10CustomFreePvi>
  53ee1c:	e59dc004 	ldr	ip, [sp, #4]
  53ee20:	e59d300c 	ldr	r3, [sp, #12]
  53ee24:	e59d2008 	ldr	r2, [sp, #8]
  53ee28:	eaffff31 	b	53eaf4 <_ZN22RadioStationControllerD1Ev+0x68>
  53ee2c:	e3e01000 	mvn	r1, #0	; 0x0
  53ee30:	e2850008 	add	r0, r5, #8	; 0x8
  53ee34:	e58d2008 	str	r2, [sp, #8]
  53ee38:	e58dc004 	str	ip, [sp, #4]
  53ee3c:	eb1d1427 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  53ee40:	e59d2008 	ldr	r2, [sp, #8]
  53ee44:	e59dc004 	ldr	ip, [sp, #4]
  53ee48:	e3500000 	cmp	r0, #0	; 0x0
  53ee4c:	caffff38 	bgt	53eb34 <_ZN22RadioStationControllerD1Ev+0xa8>
  53ee50:	e1a00005 	mov	r0, r5
  53ee54:	e3a01000 	mov	r1, #0	; 0x0
  53ee58:	ebf93548 	bl	38c380 <_Z10CustomFreePvi>
  53ee5c:	e59dc004 	ldr	ip, [sp, #4]
  53ee60:	e59d2008 	ldr	r2, [sp, #8]
  53ee64:	eaffff32 	b	53eb34 <_ZN22RadioStationControllerD1Ev+0xa8>
  53ee68:	e3e01000 	mvn	r1, #0	; 0x0
  53ee6c:	e2860008 	add	r0, r6, #8	; 0x8
  53ee70:	eb1d141a 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  53ee74:	e3500000 	cmp	r0, #0	; 0x0
  53ee78:	caffff53 	bgt	53ebcc <_ZN22RadioStationControllerD1Ev+0x140>
  53ee7c:	e1a00006 	mov	r0, r6
  53ee80:	e3a01000 	mov	r1, #0	; 0x0
  53ee84:	ebf9353d 	bl	38c380 <_Z10CustomFreePvi>
  53ee88:	eaffff4f 	b	53ebcc <_ZN22RadioStationControllerD1Ev+0x140>
  53ee8c:	e3e01000 	mvn	r1, #0	; 0x0
  53ee90:	e2860008 	add	r0, r6, #8	; 0x8
  53ee94:	eb1d1411 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  53ee98:	e3500000 	cmp	r0, #0	; 0x0
  53ee9c:	caffff58 	bgt	53ec04 <_ZN22RadioStationControllerD1Ev+0x178>
  53eea0:	e1a00006 	mov	r0, r6
  53eea4:	e3a01000 	mov	r1, #0	; 0x0
  53eea8:	ebf93534 	bl	38c380 <_Z10CustomFreePvi>
  53eeac:	eaffff54 	b	53ec04 <_ZN22RadioStationControllerD1Ev+0x178>
  53eeb0:	e3e01000 	mvn	r1, #0	; 0x0
  53eeb4:	e2850008 	add	r0, r5, #8	; 0x8
  53eeb8:	eb1d1408 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  53eebc:	e3500000 	cmp	r0, #0	; 0x0
  53eec0:	caffff9e 	bgt	53ed40 <_ZN22RadioStationControllerD1Ev+0x2b4>
  53eec4:	e1a00005 	mov	r0, r5
  53eec8:	e3a01000 	mov	r1, #0	; 0x0
  53eecc:	ebf9352b 	bl	38c380 <_Z10CustomFreePvi>
  53eed0:	eaffff9a 	b	53ed40 <_ZN22RadioStationControllerD1Ev+0x2b4>
  53eed4:	e3e01000 	mvn	r1, #0	; 0x0
  53eed8:	e2890008 	add	r0, r9, #8	; 0x8
  53eedc:	eb1d13ff 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  53eee0:	e3500000 	cmp	r0, #0	; 0x0
  53eee4:	caffff7f 	bgt	53ece8 <_ZN22RadioStationControllerD1Ev+0x25c>
  53eee8:	e1a00009 	mov	r0, r9
  53eeec:	e1a01005 	mov	r1, r5
  53eef0:	ebf93522 	bl	38c380 <_Z10CustomFreePvi>
  53eef4:	eaffff7b 	b	53ece8 <_ZN22RadioStationControllerD1Ev+0x25c>
  53eef8:	e2840008 	add	r0, r4, #8	; 0x8
  53eefc:	e3e01000 	mvn	r1, #0	; 0x0
  53ef00:	eb1d13f6 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  53ef04:	e3500000 	cmp	r0, #0	; 0x0
  53ef08:	caffff26 	bgt	53eba8 <_ZN22RadioStationControllerD1Ev+0x11c>
  53ef0c:	e1a00004 	mov	r0, r4
  53ef10:	e3a01000 	mov	r1, #0	; 0x0
  53ef14:	ebf93519 	bl	38c380 <_Z10CustomFreePvi>
  53ef18:	eaffff22 	b	53eba8 <_ZN22RadioStationControllerD1Ev+0x11c>
  53ef1c:	00946a00 	.word	0x00946a00
  53ef20:	000041b8 	.word	0x000041b8
