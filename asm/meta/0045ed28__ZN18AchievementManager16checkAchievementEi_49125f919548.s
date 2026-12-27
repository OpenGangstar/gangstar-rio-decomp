/* _ZN18AchievementManager16checkAchievementEi
 * AchievementManager::checkAchievement(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2944
 * Address: 0x0045ed28  Size: 0xdf4
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:AchievementManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 2944
 * Status: analysis listing
 */

0045ed28 <_ZN18AchievementManager16checkAchievementEi>:
  45ed28:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  45ed2c:	e59f5d80 	ldr	r5, [pc, #3456]	; 45fab4 <_ZN18AchievementManager16checkAchievementEi+0xd8c>
  45ed30:	e59f3d80 	ldr	r3, [pc, #3456]	; 45fab8 <_ZN18AchievementManager16checkAchievementEi+0xd90>
  45ed34:	e0816101 	add	r6, r1, r1, lsl #2
  45ed38:	e08f5005 	add	r5, pc, r5
  45ed3c:	e24ddfc9 	sub	sp, sp, #804	; 0x324
  45ed40:	e1a08000 	mov	r8, r0
  45ed44:	e7953003 	ldr	r3, [r5, r3]
  45ed48:	e5934000 	ldr	r4, [r3]
  45ed4c:	e0847186 	add	r7, r4, r6, lsl #3
  45ed50:	e1a01007 	mov	r1, r7
  45ed54:	ebfffdad 	bl	45e410 <_ZN18AchievementManager8evaluateERNS_11AchievementE>
  45ed58:	e3500000 	cmp	r0, #0	; 0x0
  45ed5c:	0a0002f6 	beq	45f93c <_ZN18AchievementManager16checkAchievementEi+0xc14>
  45ed60:	e5973024 	ldr	r3, [r7, #36]
  45ed64:	e3130002 	tst	r3, #2	; 0x2
  45ed68:	1a0002f3 	bne	45f93c <_ZN18AchievementManager16checkAchievementEi+0xc14>
  45ed6c:	e3833002 	orr	r3, r3, #2	; 0x2
  45ed70:	e3a02001 	mov	r2, #1	; 0x1
  45ed74:	e5873024 	str	r3, [r7, #36]
  45ed78:	e1a00008 	mov	r0, r8
  45ed7c:	e1a01007 	mov	r1, r7
  45ed80:	eb000365 	bl	45fb1c <_ZN18AchievementManager23addCompletedAchievementEPNS_11AchievementEb>
  45ed84:	e7942186 	ldr	r2, [r4, r6, lsl #3]
  45ed88:	e3520002 	cmp	r2, #2	; 0x2
  45ed8c:	83e03000 	mvnhi	r3, #0	; 0x0
  45ed90:	858d301c 	strhi	r3, [sp, #28]
  45ed94:	9a0002ec 	bls	45f94c <_ZN18AchievementManager16checkAchievementEi+0xc24>
  45ed98:	eb1f47a0 	bl	c30c20 <_ZN4glot15TrackingManager11GetInstanceEv>
  45ed9c:	e28d3024 	add	r3, sp, #36	; 0x24
  45eda0:	e58d3008 	str	r3, [sp, #8]
  45eda4:	e1a06000 	mov	r6, r0
  45eda8:	e1a00003 	mov	r0, r3
  45edac:	e597301c 	ldr	r3, [r7, #28]
  45edb0:	e58d3018 	str	r3, [sp, #24]
  45edb4:	e59f3d00 	ldr	r3, [pc, #3328]	; 45fabc <_ZN18AchievementManager16checkAchievementEi+0xd94>
  45edb8:	e7953003 	ldr	r3, [r5, r3]
  45edbc:	e5933000 	ldr	r3, [r3]
  45edc0:	e593367c 	ldr	r3, [r3, #1660]
  45edc4:	e58d3014 	str	r3, [sp, #20]
  45edc8:	e30233da 	movw	r3, #9178	; 0x23da
  45edcc:	e58d3314 	str	r3, [sp, #788]
  45edd0:	eb0103fd 	bl	49fdcc <_ZN6glitch5scene10CBatchMeshI14SSegmentExtPtr23ExtraDataHandlingPolicyE6SBatchaSERKS5_+0x232c>
  45edd4:	e596305c 	ldr	r3, [r6, #92]
  45edd8:	e286c058 	add	ip, r6, #88	; 0x58
  45eddc:	e1a0000c 	mov	r0, ip
  45ede0:	e3530000 	cmp	r3, #0	; 0x0
  45ede4:	0a000007 	beq	45ee08 <_ZN18AchievementManager16checkAchievementEi+0xe0>
  45ede8:	e59d1314 	ldr	r1, [sp, #788]
  45edec:	e5932010 	ldr	r2, [r3, #16]
  45edf0:	e1520001 	cmp	r2, r1
  45edf4:	a1a00003 	movge	r0, r3
  45edf8:	b593300c 	ldrlt	r3, [r3, #12]
  45edfc:	a5933008 	ldrge	r3, [r3, #8]
  45ee00:	e3530000 	cmp	r3, #0	; 0x0
  45ee04:	1afffff8 	bne	45edec <_ZN18AchievementManager16checkAchievementEi+0xc4>
  45ee08:	e15c0000 	cmp	ip, r0
  45ee0c:	0a0002cc 	beq	45f944 <_ZN18AchievementManager16checkAchievementEi+0xc1c>
  45ee10:	e5903010 	ldr	r3, [r0, #16]
  45ee14:	e59d2314 	ldr	r2, [sp, #788]
  45ee18:	e1520003 	cmp	r2, r3
  45ee1c:	ba0002c8 	blt	45f944 <_ZN18AchievementManager16checkAchievementEi+0xc1c>
  45ee20:	e15c0000 	cmp	ip, r0
  45ee24:	0a0002f3 	beq	45f9f8 <_ZN18AchievementManager16checkAchievementEi+0xcd0>
  45ee28:	e28d1fc5 	add	r1, sp, #788	; 0x314
  45ee2c:	e2860054 	add	r0, r6, #84	; 0x54
  45ee30:	ebfe994c 	bl	405368 <_ZNSt3mapIiPN4slim7XmlNodeESt4lessIiESaISt4pairIKiS2_EEEixERS6_>
  45ee34:	e28d3e2f 	add	r3, sp, #752	; 0x2f0
  45ee38:	e58d3004 	str	r3, [sp, #4]
  45ee3c:	e28d3e29 	add	r3, sp, #656	; 0x290
  45ee40:	e58d300c 	str	r3, [sp, #12]
  45ee44:	e3a01007 	mov	r1, #7	; 0x7
  45ee48:	e28dbd0b 	add	fp, sp, #704	; 0x2c0
  45ee4c:	e28d9e2b 	add	r9, sp, #688	; 0x2b0
  45ee50:	e28dae2a 	add	sl, sp, #672	; 0x2a0
  45ee54:	e28d4e2e 	add	r4, sp, #736	; 0x2e0
  45ee58:	e5900000 	ldr	r0, [r0]
  45ee5c:	e58d0010 	str	r0, [sp, #16]
  45ee60:	e59d0004 	ldr	r0, [sp, #4]
  45ee64:	eb18fb75 	bl	a9dc40 <_ZN4Json5ValueC1ENS_9ValueTypeE>
  45ee68:	e59f1c50 	ldr	r1, [pc, #3152]	; 45fac0 <_ZN18AchievementManager16checkAchievementEi+0xd98>
  45ee6c:	e59d0004 	ldr	r0, [sp, #4]
  45ee70:	e08f1001 	add	r1, pc, r1
  45ee74:	e59d8010 	ldr	r8, [sp, #16]
  45ee78:	eb19040d 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  45ee7c:	e59d1314 	ldr	r1, [sp, #788]
  45ee80:	e1a03000 	mov	r3, r0
  45ee84:	e1a0000b 	mov	r0, fp
  45ee88:	e58d3000 	str	r3, [sp]
  45ee8c:	eb18fb9f 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  45ee90:	e59d3000 	ldr	r3, [sp]
  45ee94:	e1a0100b 	mov	r1, fp
  45ee98:	e1a00003 	mov	r0, r3
  45ee9c:	eb18ff99 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  45eea0:	e1a0000b 	mov	r0, fp
  45eea4:	eb18fee6 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  45eea8:	e59f1c14 	ldr	r1, [pc, #3092]	; 45fac4 <_ZN18AchievementManager16checkAchievementEi+0xd9c>
  45eeac:	e59d0004 	ldr	r0, [sp, #4]
  45eeb0:	e08f1001 	add	r1, pc, r1
  45eeb4:	eb1903fe 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  45eeb8:	e59f1c08 	ldr	r1, [pc, #3080]	; 45fac8 <_ZN18AchievementManager16checkAchievementEi+0xda0>
  45eebc:	e08f1001 	add	r1, pc, r1
  45eec0:	e1a0b000 	mov	fp, r0
  45eec4:	e1a00009 	mov	r0, r9
  45eec8:	eb18fbe4 	bl	a9de60 <_ZN4Json5ValueC1EPKc>
  45eecc:	e1a01009 	mov	r1, r9
  45eed0:	e1a0000b 	mov	r0, fp
  45eed4:	eb18ff8b 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  45eed8:	e1a00009 	mov	r0, r9
  45eedc:	eb18fed8 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  45eee0:	e59f1be4 	ldr	r1, [pc, #3044]	; 45facc <_ZN18AchievementManager16checkAchievementEi+0xda4>
  45eee4:	e59d0004 	ldr	r0, [sp, #4]
  45eee8:	e08f1001 	add	r1, pc, r1
  45eeec:	eb1903f0 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  45eef0:	e59f1bd8 	ldr	r1, [pc, #3032]	; 45fad0 <_ZN18AchievementManager16checkAchievementEi+0xda8>
  45eef4:	e08f1001 	add	r1, pc, r1
  45eef8:	e1a09000 	mov	r9, r0
  45eefc:	e1a0000a 	mov	r0, sl
  45ef00:	eb18fbd6 	bl	a9de60 <_ZN4Json5ValueC1EPKc>
  45ef04:	e1a0100a 	mov	r1, sl
  45ef08:	e1a00009 	mov	r0, r9
  45ef0c:	eb18ff7d 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  45ef10:	e1a0000a 	mov	r0, sl
  45ef14:	eb18feca 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  45ef18:	e3a01007 	mov	r1, #7	; 0x7
  45ef1c:	e1a00004 	mov	r0, r4
  45ef20:	eb18fb46 	bl	a9dc40 <_ZN4Json5ValueC1ENS_9ValueTypeE>
  45ef24:	e59f1ba8 	ldr	r1, [pc, #2984]	; 45fad4 <_ZN18AchievementManager16checkAchievementEi+0xdac>
  45ef28:	e1a00004 	mov	r0, r4
  45ef2c:	e08f1001 	add	r1, pc, r1
  45ef30:	eb1903df 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  45ef34:	e2861098 	add	r1, r6, #152	; 0x98
  45ef38:	e1a0a000 	mov	sl, r0
  45ef3c:	e59d000c 	ldr	r0, [sp, #12]
  45ef40:	eb18fca0 	bl	a9e1c8 <_ZN4Json5ValueC1ERKSs>
  45ef44:	e1a0000a 	mov	r0, sl
  45ef48:	e59d100c 	ldr	r1, [sp, #12]
  45ef4c:	eb18ff6d 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  45ef50:	e59d000c 	ldr	r0, [sp, #12]
  45ef54:	eb18feba 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  45ef58:	e5b8a01c 	ldr	sl, [r8, #28]!
  45ef5c:	e15a0008 	cmp	sl, r8
  45ef60:	0a000025 	beq	45effc <_ZN18AchievementManager16checkAchievementEi+0x2d4>
  45ef64:	e59a3008 	ldr	r3, [sl, #8]
  45ef68:	e3530000 	cmp	r3, #0	; 0x0
  45ef6c:	0a00000c 	beq	45efa4 <_ZN18AchievementManager16checkAchievementEi+0x27c>
  45ef70:	e5931004 	ldr	r1, [r3, #4]
  45ef74:	e1a00004 	mov	r0, r4
  45ef78:	eb1903cd 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  45ef7c:	e28d9d0a 	add	r9, sp, #640	; 0x280
  45ef80:	e59d101c 	ldr	r1, [sp, #28]
  45ef84:	e1a0b000 	mov	fp, r0
  45ef88:	e1a00009 	mov	r0, r9
  45ef8c:	eb18fb5f 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  45ef90:	e1a0000b 	mov	r0, fp
  45ef94:	e1a01009 	mov	r1, r9
  45ef98:	eb18ff5a 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  45ef9c:	e1a00009 	mov	r0, r9
  45efa0:	eb18fea7 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  45efa4:	e15a0008 	cmp	sl, r8
  45efa8:	0a000013 	beq	45effc <_ZN18AchievementManager16checkAchievementEi+0x2d4>
  45efac:	e59aa000 	ldr	sl, [sl]
  45efb0:	e158000a 	cmp	r8, sl
  45efb4:	01a0a008 	moveq	sl, r8
  45efb8:	0a00000f 	beq	45effc <_ZN18AchievementManager16checkAchievementEi+0x2d4>
  45efbc:	e59a3008 	ldr	r3, [sl, #8]
  45efc0:	e3530000 	cmp	r3, #0	; 0x0
  45efc4:	0a00000c 	beq	45effc <_ZN18AchievementManager16checkAchievementEi+0x2d4>
  45efc8:	e5931004 	ldr	r1, [r3, #4]
  45efcc:	e1a00004 	mov	r0, r4
  45efd0:	eb1903b7 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  45efd4:	e28d9e27 	add	r9, sp, #624	; 0x270
  45efd8:	e59d1018 	ldr	r1, [sp, #24]
  45efdc:	e1a0b000 	mov	fp, r0
  45efe0:	e1a00009 	mov	r0, r9
  45efe4:	eb18fb49 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  45efe8:	e1a0000b 	mov	r0, fp
  45efec:	e1a01009 	mov	r1, r9
  45eff0:	eb18ff44 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  45eff4:	e1a00009 	mov	r0, r9
  45eff8:	eb18fe91 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  45effc:	e158000a 	cmp	r8, sl
  45f000:	0a00027a 	beq	45f9f0 <_ZN18AchievementManager16checkAchievementEi+0xcc8>
  45f004:	e59aa000 	ldr	sl, [sl]
  45f008:	e158000a 	cmp	r8, sl
  45f00c:	0a000277 	beq	45f9f0 <_ZN18AchievementManager16checkAchievementEi+0xcc8>
  45f010:	e59a3008 	ldr	r3, [sl, #8]
  45f014:	e3530000 	cmp	r3, #0	; 0x0
  45f018:	0a00000d 	beq	45f054 <_ZN18AchievementManager16checkAchievementEi+0x32c>
  45f01c:	e5931004 	ldr	r1, [r3, #4]
  45f020:	e1a00004 	mov	r0, r4
  45f024:	eb1903a2 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  45f028:	e59d3014 	ldr	r3, [sp, #20]
  45f02c:	e28d9e26 	add	r9, sp, #608	; 0x260
  45f030:	e2831001 	add	r1, r3, #1	; 0x1
  45f034:	e1a0b000 	mov	fp, r0
  45f038:	e1a00009 	mov	r0, r9
  45f03c:	eb18fb33 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  45f040:	e1a0000b 	mov	r0, fp
  45f044:	e1a01009 	mov	r1, r9
  45f048:	eb18ff2e 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  45f04c:	e1a00009 	mov	r0, r9
  45f050:	eb18fe7b 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  45f054:	e158000a 	cmp	r8, sl
  45f058:	0a000262 	beq	45f9e8 <_ZN18AchievementManager16checkAchievementEi+0xcc0>
  45f05c:	e59aa000 	ldr	sl, [sl]
  45f060:	e158000a 	cmp	r8, sl
  45f064:	0a00025f 	beq	45f9e8 <_ZN18AchievementManager16checkAchievementEi+0xcc0>
  45f068:	e59a3008 	ldr	r3, [sl, #8]
  45f06c:	e3530000 	cmp	r3, #0	; 0x0
  45f070:	0a00000c 	beq	45f0a8 <_ZN18AchievementManager16checkAchievementEi+0x380>
  45f074:	e5931004 	ldr	r1, [r3, #4]
  45f078:	e1a00004 	mov	r0, r4
  45f07c:	eb19038c 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  45f080:	e28d9e25 	add	r9, sp, #592	; 0x250
  45f084:	e3a01000 	mov	r1, #0	; 0x0
  45f088:	e1a0b000 	mov	fp, r0
  45f08c:	e1a00009 	mov	r0, r9
  45f090:	eb18fb1e 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  45f094:	e1a0000b 	mov	r0, fp
  45f098:	e1a01009 	mov	r1, r9
  45f09c:	eb18ff19 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  45f0a0:	e1a00009 	mov	r0, r9
  45f0a4:	eb18fe66 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  45f0a8:	e158000a 	cmp	r8, sl
  45f0ac:	0a00024b 	beq	45f9e0 <_ZN18AchievementManager16checkAchievementEi+0xcb8>
  45f0b0:	e59aa000 	ldr	sl, [sl]
  45f0b4:	e158000a 	cmp	r8, sl
  45f0b8:	0a000248 	beq	45f9e0 <_ZN18AchievementManager16checkAchievementEi+0xcb8>
  45f0bc:	e59a3008 	ldr	r3, [sl, #8]
  45f0c0:	e3530000 	cmp	r3, #0	; 0x0
  45f0c4:	0a00000c 	beq	45f0fc <_ZN18AchievementManager16checkAchievementEi+0x3d4>
  45f0c8:	e5931004 	ldr	r1, [r3, #4]
  45f0cc:	e1a00004 	mov	r0, r4
  45f0d0:	eb190377 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  45f0d4:	e28d9d09 	add	r9, sp, #576	; 0x240
  45f0d8:	e3a01000 	mov	r1, #0	; 0x0
  45f0dc:	e1a0b000 	mov	fp, r0
  45f0e0:	e1a00009 	mov	r0, r9
  45f0e4:	eb18fb09 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  45f0e8:	e1a0000b 	mov	r0, fp
  45f0ec:	e1a01009 	mov	r1, r9
  45f0f0:	eb18ff04 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  45f0f4:	e1a00009 	mov	r0, r9
  45f0f8:	eb18fe51 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  45f0fc:	e158000a 	cmp	r8, sl
  45f100:	0a000234 	beq	45f9d8 <_ZN18AchievementManager16checkAchievementEi+0xcb0>
  45f104:	e59aa000 	ldr	sl, [sl]
  45f108:	e158000a 	cmp	r8, sl
  45f10c:	0a000231 	beq	45f9d8 <_ZN18AchievementManager16checkAchievementEi+0xcb0>
  45f110:	e59a3008 	ldr	r3, [sl, #8]
  45f114:	e3530000 	cmp	r3, #0	; 0x0
  45f118:	0a00000c 	beq	45f150 <_ZN18AchievementManager16checkAchievementEi+0x428>
  45f11c:	e5931004 	ldr	r1, [r3, #4]
  45f120:	e1a00004 	mov	r0, r4
  45f124:	eb190362 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  45f128:	e28d9e23 	add	r9, sp, #560	; 0x230
  45f12c:	e3a01000 	mov	r1, #0	; 0x0
  45f130:	e1a0b000 	mov	fp, r0
  45f134:	e1a00009 	mov	r0, r9
  45f138:	eb18faf4 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  45f13c:	e1a0000b 	mov	r0, fp
  45f140:	e1a01009 	mov	r1, r9
  45f144:	eb18feef 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  45f148:	e1a00009 	mov	r0, r9
  45f14c:	eb18fe3c 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  45f150:	e158000a 	cmp	r8, sl
  45f154:	0a00021d 	beq	45f9d0 <_ZN18AchievementManager16checkAchievementEi+0xca8>
  45f158:	e59aa000 	ldr	sl, [sl]
  45f15c:	e158000a 	cmp	r8, sl
  45f160:	0a00021a 	beq	45f9d0 <_ZN18AchievementManager16checkAchievementEi+0xca8>
  45f164:	e59a3008 	ldr	r3, [sl, #8]
  45f168:	e3530000 	cmp	r3, #0	; 0x0
  45f16c:	0a00000c 	beq	45f1a4 <_ZN18AchievementManager16checkAchievementEi+0x47c>
  45f170:	e5931004 	ldr	r1, [r3, #4]
  45f174:	e1a00004 	mov	r0, r4
  45f178:	eb19034d 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  45f17c:	e28d9e22 	add	r9, sp, #544	; 0x220
  45f180:	e3a01000 	mov	r1, #0	; 0x0
  45f184:	e1a0b000 	mov	fp, r0
  45f188:	e1a00009 	mov	r0, r9
  45f18c:	eb18fadf 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  45f190:	e1a0000b 	mov	r0, fp
  45f194:	e1a01009 	mov	r1, r9
  45f198:	eb18feda 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  45f19c:	e1a00009 	mov	r0, r9
  45f1a0:	eb18fe27 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  45f1a4:	e158000a 	cmp	r8, sl
  45f1a8:	0a000206 	beq	45f9c8 <_ZN18AchievementManager16checkAchievementEi+0xca0>
  45f1ac:	e59aa000 	ldr	sl, [sl]
  45f1b0:	e158000a 	cmp	r8, sl
  45f1b4:	0a000203 	beq	45f9c8 <_ZN18AchievementManager16checkAchievementEi+0xca0>
  45f1b8:	e59a3008 	ldr	r3, [sl, #8]
  45f1bc:	e3530000 	cmp	r3, #0	; 0x0
  45f1c0:	0a00000c 	beq	45f1f8 <_ZN18AchievementManager16checkAchievementEi+0x4d0>
  45f1c4:	e5931004 	ldr	r1, [r3, #4]
  45f1c8:	e1a00004 	mov	r0, r4
  45f1cc:	eb190338 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  45f1d0:	e28d9e21 	add	r9, sp, #528	; 0x210
  45f1d4:	e3a01000 	mov	r1, #0	; 0x0
  45f1d8:	e1a0b000 	mov	fp, r0
  45f1dc:	e1a00009 	mov	r0, r9
  45f1e0:	eb18faca 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  45f1e4:	e1a0000b 	mov	r0, fp
  45f1e8:	e1a01009 	mov	r1, r9
  45f1ec:	eb18fec5 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  45f1f0:	e1a00009 	mov	r0, r9
  45f1f4:	eb18fe12 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  45f1f8:	e158000a 	cmp	r8, sl
  45f1fc:	0a0001ef 	beq	45f9c0 <_ZN18AchievementManager16checkAchievementEi+0xc98>
  45f200:	e59aa000 	ldr	sl, [sl]
  45f204:	e158000a 	cmp	r8, sl
  45f208:	0a0001ec 	beq	45f9c0 <_ZN18AchievementManager16checkAchievementEi+0xc98>
  45f20c:	e59a3008 	ldr	r3, [sl, #8]
  45f210:	e3530000 	cmp	r3, #0	; 0x0
  45f214:	0a00000c 	beq	45f24c <_ZN18AchievementManager16checkAchievementEi+0x524>
  45f218:	e5931004 	ldr	r1, [r3, #4]
  45f21c:	e1a00004 	mov	r0, r4
  45f220:	eb190323 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  45f224:	e28d9c02 	add	r9, sp, #512	; 0x200
  45f228:	e3a01000 	mov	r1, #0	; 0x0
  45f22c:	e1a0b000 	mov	fp, r0
  45f230:	e1a00009 	mov	r0, r9
  45f234:	eb18fab5 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  45f238:	e1a0000b 	mov	r0, fp
  45f23c:	e1a01009 	mov	r1, r9
  45f240:	eb18feb0 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  45f244:	e1a00009 	mov	r0, r9
  45f248:	eb18fdfd 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  45f24c:	e158000a 	cmp	r8, sl
  45f250:	0a0001d8 	beq	45f9b8 <_ZN18AchievementManager16checkAchievementEi+0xc90>
  45f254:	e59aa000 	ldr	sl, [sl]
  45f258:	e158000a 	cmp	r8, sl
  45f25c:	0a0001d5 	beq	45f9b8 <_ZN18AchievementManager16checkAchievementEi+0xc90>
  45f260:	e59a3008 	ldr	r3, [sl, #8]
  45f264:	e3530000 	cmp	r3, #0	; 0x0
  45f268:	0a00000c 	beq	45f2a0 <_ZN18AchievementManager16checkAchievementEi+0x578>
  45f26c:	e5931004 	ldr	r1, [r3, #4]
  45f270:	e1a00004 	mov	r0, r4
  45f274:	eb19030e 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  45f278:	e28d9e1f 	add	r9, sp, #496	; 0x1f0
  45f27c:	e3a01000 	mov	r1, #0	; 0x0
  45f280:	e1a0b000 	mov	fp, r0
  45f284:	e1a00009 	mov	r0, r9
  45f288:	eb18faa0 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  45f28c:	e1a0000b 	mov	r0, fp
  45f290:	e1a01009 	mov	r1, r9
  45f294:	eb18fe9b 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  45f298:	e1a00009 	mov	r0, r9
  45f29c:	eb18fde8 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  45f2a0:	e158000a 	cmp	r8, sl
  45f2a4:	0a0001c1 	beq	45f9b0 <_ZN18AchievementManager16checkAchievementEi+0xc88>
  45f2a8:	e59aa000 	ldr	sl, [sl]
  45f2ac:	e158000a 	cmp	r8, sl
  45f2b0:	0a0001be 	beq	45f9b0 <_ZN18AchievementManager16checkAchievementEi+0xc88>
  45f2b4:	e59a3008 	ldr	r3, [sl, #8]
  45f2b8:	e3530000 	cmp	r3, #0	; 0x0
  45f2bc:	0a00000c 	beq	45f2f4 <_ZN18AchievementManager16checkAchievementEi+0x5cc>
  45f2c0:	e5931004 	ldr	r1, [r3, #4]
  45f2c4:	e1a00004 	mov	r0, r4
  45f2c8:	eb1902f9 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  45f2cc:	e28d9e1e 	add	r9, sp, #480	; 0x1e0
  45f2d0:	e3a01000 	mov	r1, #0	; 0x0
  45f2d4:	e1a0b000 	mov	fp, r0
  45f2d8:	e1a00009 	mov	r0, r9
  45f2dc:	eb18fa8b 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  45f2e0:	e1a0000b 	mov	r0, fp
  45f2e4:	e1a01009 	mov	r1, r9
  45f2e8:	eb18fe86 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  45f2ec:	e1a00009 	mov	r0, r9
  45f2f0:	eb18fdd3 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  45f2f4:	e158000a 	cmp	r8, sl
  45f2f8:	0a0001aa 	beq	45f9a8 <_ZN18AchievementManager16checkAchievementEi+0xc80>
  45f2fc:	e59aa000 	ldr	sl, [sl]
  45f300:	e158000a 	cmp	r8, sl
  45f304:	0a0001a7 	beq	45f9a8 <_ZN18AchievementManager16checkAchievementEi+0xc80>
  45f308:	e59a3008 	ldr	r3, [sl, #8]
  45f30c:	e3530000 	cmp	r3, #0	; 0x0
  45f310:	0a00000c 	beq	45f348 <_ZN18AchievementManager16checkAchievementEi+0x620>
  45f314:	e5931004 	ldr	r1, [r3, #4]
  45f318:	e1a00004 	mov	r0, r4
  45f31c:	eb1902e4 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  45f320:	e28d9e1d 	add	r9, sp, #464	; 0x1d0
  45f324:	e3a01000 	mov	r1, #0	; 0x0
  45f328:	e1a0b000 	mov	fp, r0
  45f32c:	e1a00009 	mov	r0, r9
  45f330:	eb18fa76 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  45f334:	e1a0000b 	mov	r0, fp
  45f338:	e1a01009 	mov	r1, r9
  45f33c:	eb18fe71 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  45f340:	e1a00009 	mov	r0, r9
  45f344:	eb18fdbe 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  45f348:	e158000a 	cmp	r8, sl
  45f34c:	0a000193 	beq	45f9a0 <_ZN18AchievementManager16checkAchievementEi+0xc78>
  45f350:	e59aa000 	ldr	sl, [sl]
  45f354:	e158000a 	cmp	r8, sl
  45f358:	0a000190 	beq	45f9a0 <_ZN18AchievementManager16checkAchievementEi+0xc78>
  45f35c:	e59a3008 	ldr	r3, [sl, #8]
  45f360:	e3530000 	cmp	r3, #0	; 0x0
  45f364:	0a00000c 	beq	45f39c <_ZN18AchievementManager16checkAchievementEi+0x674>
  45f368:	e5931004 	ldr	r1, [r3, #4]
  45f36c:	e1a00004 	mov	r0, r4
  45f370:	eb1902cf 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  45f374:	e28d9d07 	add	r9, sp, #448	; 0x1c0
  45f378:	e3a01000 	mov	r1, #0	; 0x0
  45f37c:	e1a0b000 	mov	fp, r0
  45f380:	e1a00009 	mov	r0, r9
  45f384:	eb18fa61 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  45f388:	e1a0000b 	mov	r0, fp
  45f38c:	e1a01009 	mov	r1, r9
  45f390:	eb18fe5c 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  45f394:	e1a00009 	mov	r0, r9
  45f398:	eb18fda9 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  45f39c:	e158000a 	cmp	r8, sl
  45f3a0:	0a00017c 	beq	45f998 <_ZN18AchievementManager16checkAchievementEi+0xc70>
  45f3a4:	e59aa000 	ldr	sl, [sl]
  45f3a8:	e158000a 	cmp	r8, sl
  45f3ac:	0a000179 	beq	45f998 <_ZN18AchievementManager16checkAchievementEi+0xc70>
  45f3b0:	e59a3008 	ldr	r3, [sl, #8]
  45f3b4:	e3530000 	cmp	r3, #0	; 0x0
  45f3b8:	0a00000c 	beq	45f3f0 <_ZN18AchievementManager16checkAchievementEi+0x6c8>
  45f3bc:	e5931004 	ldr	r1, [r3, #4]
  45f3c0:	e1a00004 	mov	r0, r4
  45f3c4:	eb1902ba 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  45f3c8:	e28d9e1b 	add	r9, sp, #432	; 0x1b0
  45f3cc:	e3a01000 	mov	r1, #0	; 0x0
  45f3d0:	e1a0b000 	mov	fp, r0
  45f3d4:	e1a00009 	mov	r0, r9
  45f3d8:	eb18fa4c 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  45f3dc:	e1a0000b 	mov	r0, fp
  45f3e0:	e1a01009 	mov	r1, r9
  45f3e4:	eb18fe47 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  45f3e8:	e1a00009 	mov	r0, r9
  45f3ec:	eb18fd94 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  45f3f0:	e158000a 	cmp	r8, sl
  45f3f4:	0a000165 	beq	45f990 <_ZN18AchievementManager16checkAchievementEi+0xc68>
  45f3f8:	e59aa000 	ldr	sl, [sl]
  45f3fc:	e158000a 	cmp	r8, sl
  45f400:	0a000162 	beq	45f990 <_ZN18AchievementManager16checkAchievementEi+0xc68>
  45f404:	e59a3008 	ldr	r3, [sl, #8]
  45f408:	e3530000 	cmp	r3, #0	; 0x0
  45f40c:	0a00000c 	beq	45f444 <_ZN18AchievementManager16checkAchievementEi+0x71c>
  45f410:	e5931004 	ldr	r1, [r3, #4]
  45f414:	e1a00004 	mov	r0, r4
  45f418:	eb1902a5 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  45f41c:	e28d9e1a 	add	r9, sp, #416	; 0x1a0
  45f420:	e3a01000 	mov	r1, #0	; 0x0
  45f424:	e1a0b000 	mov	fp, r0
  45f428:	e1a00009 	mov	r0, r9
  45f42c:	eb18fa37 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  45f430:	e1a0000b 	mov	r0, fp
  45f434:	e1a01009 	mov	r1, r9
  45f438:	eb18fe32 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  45f43c:	e1a00009 	mov	r0, r9
  45f440:	eb18fd7f 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  45f444:	e158000a 	cmp	r8, sl
  45f448:	0a00014e 	beq	45f988 <_ZN18AchievementManager16checkAchievementEi+0xc60>
  45f44c:	e59aa000 	ldr	sl, [sl]
  45f450:	e158000a 	cmp	r8, sl
  45f454:	0a00014b 	beq	45f988 <_ZN18AchievementManager16checkAchievementEi+0xc60>
  45f458:	e59a3008 	ldr	r3, [sl, #8]
  45f45c:	e3530000 	cmp	r3, #0	; 0x0
  45f460:	0a00000c 	beq	45f498 <_ZN18AchievementManager16checkAchievementEi+0x770>
  45f464:	e5931004 	ldr	r1, [r3, #4]
  45f468:	e1a00004 	mov	r0, r4
  45f46c:	eb190290 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  45f470:	e28d9e19 	add	r9, sp, #400	; 0x190
  45f474:	e3a01000 	mov	r1, #0	; 0x0
  45f478:	e1a0b000 	mov	fp, r0
  45f47c:	e1a00009 	mov	r0, r9
  45f480:	eb18fa22 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  45f484:	e1a0000b 	mov	r0, fp
  45f488:	e1a01009 	mov	r1, r9
  45f48c:	eb18fe1d 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  45f490:	e1a00009 	mov	r0, r9
  45f494:	eb18fd6a 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  45f498:	e158000a 	cmp	r8, sl
  45f49c:	0a000137 	beq	45f980 <_ZN18AchievementManager16checkAchievementEi+0xc58>
  45f4a0:	e59aa000 	ldr	sl, [sl]
  45f4a4:	e158000a 	cmp	r8, sl
  45f4a8:	0a000134 	beq	45f980 <_ZN18AchievementManager16checkAchievementEi+0xc58>
  45f4ac:	e59a3008 	ldr	r3, [sl, #8]
  45f4b0:	e3530000 	cmp	r3, #0	; 0x0
  45f4b4:	0a00000c 	beq	45f4ec <_ZN18AchievementManager16checkAchievementEi+0x7c4>
  45f4b8:	e5931004 	ldr	r1, [r3, #4]
  45f4bc:	e1a00004 	mov	r0, r4
  45f4c0:	eb19027b 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  45f4c4:	e28d9d06 	add	r9, sp, #384	; 0x180
  45f4c8:	e3a01000 	mov	r1, #0	; 0x0
  45f4cc:	e1a0b000 	mov	fp, r0
  45f4d0:	e1a00009 	mov	r0, r9
  45f4d4:	eb18fa0d 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  45f4d8:	e1a0000b 	mov	r0, fp
  45f4dc:	e1a01009 	mov	r1, r9
  45f4e0:	eb18fe08 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  45f4e4:	e1a00009 	mov	r0, r9
  45f4e8:	eb18fd55 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  45f4ec:	e158000a 	cmp	r8, sl
  45f4f0:	0a000120 	beq	45f978 <_ZN18AchievementManager16checkAchievementEi+0xc50>
  45f4f4:	e59aa000 	ldr	sl, [sl]
  45f4f8:	e158000a 	cmp	r8, sl
  45f4fc:	0a00011d 	beq	45f978 <_ZN18AchievementManager16checkAchievementEi+0xc50>
  45f500:	e59a3008 	ldr	r3, [sl, #8]
  45f504:	e3530000 	cmp	r3, #0	; 0x0
  45f508:	0a00000c 	beq	45f540 <_ZN18AchievementManager16checkAchievementEi+0x818>
  45f50c:	e5931004 	ldr	r1, [r3, #4]
  45f510:	e1a00004 	mov	r0, r4
  45f514:	eb190266 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  45f518:	e28d9e17 	add	r9, sp, #368	; 0x170
  45f51c:	e3a01000 	mov	r1, #0	; 0x0
  45f520:	e1a0b000 	mov	fp, r0
  45f524:	e1a00009 	mov	r0, r9
  45f528:	eb18f9f8 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  45f52c:	e1a0000b 	mov	r0, fp
  45f530:	e1a01009 	mov	r1, r9
  45f534:	eb18fdf3 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  45f538:	e1a00009 	mov	r0, r9
  45f53c:	eb18fd40 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  45f540:	e158000a 	cmp	r8, sl
  45f544:	0a000109 	beq	45f970 <_ZN18AchievementManager16checkAchievementEi+0xc48>
  45f548:	e59aa000 	ldr	sl, [sl]
  45f54c:	e158000a 	cmp	r8, sl
  45f550:	0a000106 	beq	45f970 <_ZN18AchievementManager16checkAchievementEi+0xc48>
  45f554:	e59a3008 	ldr	r3, [sl, #8]
  45f558:	e3530000 	cmp	r3, #0	; 0x0
  45f55c:	0a00000c 	beq	45f594 <_ZN18AchievementManager16checkAchievementEi+0x86c>
  45f560:	e5931004 	ldr	r1, [r3, #4]
  45f564:	e1a00004 	mov	r0, r4
  45f568:	eb190251 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  45f56c:	e28d9e16 	add	r9, sp, #352	; 0x160
  45f570:	e3a01000 	mov	r1, #0	; 0x0
  45f574:	e1a0b000 	mov	fp, r0
  45f578:	e1a00009 	mov	r0, r9
  45f57c:	eb18f9e3 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  45f580:	e1a0000b 	mov	r0, fp
  45f584:	e1a01009 	mov	r1, r9
  45f588:	eb18fdde 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  45f58c:	e1a00009 	mov	r0, r9
  45f590:	eb18fd2b 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  45f594:	e158000a 	cmp	r8, sl
  45f598:	0a000012 	beq	45f5e8 <_ZN18AchievementManager16checkAchievementEi+0x8c0>
  45f59c:	e59a3000 	ldr	r3, [sl]
  45f5a0:	e1580003 	cmp	r8, r3
  45f5a4:	0a00000f 	beq	45f5e8 <_ZN18AchievementManager16checkAchievementEi+0x8c0>
  45f5a8:	e5933008 	ldr	r3, [r3, #8]
  45f5ac:	e3530000 	cmp	r3, #0	; 0x0
  45f5b0:	0a00000c 	beq	45f5e8 <_ZN18AchievementManager16checkAchievementEi+0x8c0>
  45f5b4:	e5931004 	ldr	r1, [r3, #4]
  45f5b8:	e1a00004 	mov	r0, r4
  45f5bc:	eb19023c 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  45f5c0:	e28d8e15 	add	r8, sp, #336	; 0x150
  45f5c4:	e3a01000 	mov	r1, #0	; 0x0
  45f5c8:	e1a0a000 	mov	sl, r0
  45f5cc:	e1a00008 	mov	r0, r8
  45f5d0:	eb18f9ce 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  45f5d4:	e1a0000a 	mov	r0, sl
  45f5d8:	e1a01008 	mov	r1, r8
  45f5dc:	eb18fdc9 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  45f5e0:	e1a00008 	mov	r0, r8
  45f5e4:	eb18fd16 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  45f5e8:	e59f14e8 	ldr	r1, [pc, #1256]	; 45fad8 <_ZN18AchievementManager16checkAchievementEi+0xdb0>
  45f5ec:	e3a08000 	mov	r8, #0	; 0x0
  45f5f0:	e59d0004 	ldr	r0, [sp, #4]
  45f5f4:	e08f1001 	add	r1, pc, r1
  45f5f8:	eb19022d 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  45f5fc:	e1a01004 	mov	r1, r4
  45f600:	eb18fdc0 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  45f604:	e99d000a 	ldmib	sp, {r1, r3}
  45f608:	e2830008 	add	r0, r3, #8	; 0x8
  45f60c:	eb191d14 	bl	aa6a64 <_ZN4JsonlsERSoRKNS_5ValueE>
  45f610:	e3a0000c 	mov	r0, #12	; 0xc
  45f614:	ebfcb410 	bl	38c65c <_Znwj>
  45f618:	e59f24bc 	ldr	r2, [pc, #1212]	; 45fadc <_ZN18AchievementManager16checkAchievementEi+0xdb4>
  45f61c:	e59f14bc 	ldr	r1, [pc, #1212]	; 45fae0 <_ZN18AchievementManager16checkAchievementEi+0xdb8>
  45f620:	e7952002 	ldr	r2, [r5, r2]
  45f624:	e08f1001 	add	r1, pc, r1
  45f628:	e282200c 	add	r2, r2, #12	; 0xc
  45f62c:	e1a03000 	mov	r3, r0
  45f630:	e59d0010 	ldr	r0, [sp, #16]
  45f634:	e5838000 	str	r8, [r3]
  45f638:	e5838004 	str	r8, [r3, #4]
  45f63c:	e5832008 	str	r2, [r3, #8]
  45f640:	e58d3310 	str	r3, [sp, #784]
  45f644:	eb183d39 	bl	a6eb30 <_ZNK4slim7XmlNode13findAttributeEPKc>
  45f648:	e59f1494 	ldr	r1, [pc, #1172]	; 45fae4 <_ZN18AchievementManager16checkAchievementEi+0xdbc>
  45f64c:	e08f1001 	add	r1, pc, r1
  45f650:	e590a004 	ldr	sl, [r0, #4]
  45f654:	e1a0000a 	mov	r0, sl
  45f658:	ebfc44f6 	bl	370a38 <_ZN3glf11GlobalsBaseD1Ev-0xb10>
  45f65c:	e1500008 	cmp	r0, r8
  45f660:	0a0000be 	beq	45f960 <_ZN18AchievementManager16checkAchievementEi+0xc38>
  45f664:	e59f147c 	ldr	r1, [pc, #1148]	; 45fae8 <_ZN18AchievementManager16checkAchievementEi+0xdc0>
  45f668:	e1a0000a 	mov	r0, sl
  45f66c:	e08f1001 	add	r1, pc, r1
  45f670:	ebfc44f0 	bl	370a38 <_ZN3glf11GlobalsBaseD1Ev-0xb10>
  45f674:	e1500008 	cmp	r0, r8
  45f678:	0a0000b8 	beq	45f960 <_ZN18AchievementManager16checkAchievementEi+0xc38>
  45f67c:	e59d3310 	ldr	r3, [sp, #784]
  45f680:	e5838004 	str	r8, [r3, #4]
  45f684:	e59d3310 	ldr	r3, [sp, #784]
  45f688:	e59d2314 	ldr	r2, [sp, #788]
  45f68c:	e5832000 	str	r2, [r3]
  45f690:	e59d3310 	ldr	r3, [sp, #784]
  45f694:	e5933004 	ldr	r3, [r3, #4]
  45f698:	e3530002 	cmp	r3, #2	; 0x2
  45f69c:	0a0000d8 	beq	45fa04 <_ZN18AchievementManager16checkAchievementEi+0xcdc>
  45f6a0:	e5d63120 	ldrb	r3, [r6, #288]
  45f6a4:	e3530000 	cmp	r3, #0	; 0x0
  45f6a8:	0a000071 	beq	45f874 <_ZN18AchievementManager16checkAchievementEi+0xb4c>
  45f6ac:	e28d8e2d 	add	r8, sp, #720	; 0x2d0
  45f6b0:	e3a01000 	mov	r1, #0	; 0x0
  45f6b4:	e1a00008 	mov	r0, r8
  45f6b8:	e28dbe13 	add	fp, sp, #304	; 0x130
  45f6bc:	eb18f95f 	bl	a9dc40 <_ZN4Json5ValueC1ENS_9ValueTypeE>
  45f6c0:	e59f1424 	ldr	r1, [pc, #1060]	; 45faec <_ZN18AchievementManager16checkAchievementEi+0xdc4>
  45f6c4:	e1a00008 	mov	r0, r8
  45f6c8:	e28d9e12 	add	r9, sp, #288	; 0x120
  45f6cc:	e08f1001 	add	r1, pc, r1
  45f6d0:	e28dae11 	add	sl, sp, #272	; 0x110
  45f6d4:	eb1901f6 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  45f6d8:	e28d3c01 	add	r3, sp, #256	; 0x100
  45f6dc:	e58d300c 	str	r3, [sp, #12]
  45f6e0:	e28d30f0 	add	r3, sp, #240	; 0xf0
  45f6e4:	e58d3010 	str	r3, [sp, #16]
  45f6e8:	e28d30e0 	add	r3, sp, #224	; 0xe0
  45f6ec:	e58d3014 	str	r3, [sp, #20]
  45f6f0:	e59d3310 	ldr	r3, [sp, #784]
  45f6f4:	e5931004 	ldr	r1, [r3, #4]
  45f6f8:	e1a02000 	mov	r2, r0
  45f6fc:	e1a0000b 	mov	r0, fp
  45f700:	e58d2000 	str	r2, [sp]
  45f704:	eb18f981 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  45f708:	e59d2000 	ldr	r2, [sp]
  45f70c:	e1a0100b 	mov	r1, fp
  45f710:	e1a00002 	mov	r0, r2
  45f714:	eb18fd7b 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  45f718:	e1a0000b 	mov	r0, fp
  45f71c:	eb18fcc8 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  45f720:	e59f13c8 	ldr	r1, [pc, #968]	; 45faf0 <_ZN18AchievementManager16checkAchievementEi+0xdc8>
  45f724:	e1a00008 	mov	r0, r8
  45f728:	e08f1001 	add	r1, pc, r1
  45f72c:	eb1901e0 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  45f730:	e59d1004 	ldr	r1, [sp, #4]
  45f734:	eb18fd73 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  45f738:	e59f13b4 	ldr	r1, [pc, #948]	; 45faf4 <_ZN18AchievementManager16checkAchievementEi+0xdcc>
  45f73c:	e1a00008 	mov	r0, r8
  45f740:	e08f1001 	add	r1, pc, r1
  45f744:	eb1901da 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  45f748:	e59f33a8 	ldr	r3, [pc, #936]	; 45faf8 <_ZN18AchievementManager16checkAchievementEi+0xdd0>
  45f74c:	e7953003 	ldr	r3, [r5, r3]
  45f750:	e5931000 	ldr	r1, [r3]
  45f754:	e1a0b000 	mov	fp, r0
  45f758:	e1a00009 	mov	r0, r9
  45f75c:	eb18f96b 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  45f760:	e1a01009 	mov	r1, r9
  45f764:	e1a0000b 	mov	r0, fp
  45f768:	eb18fd66 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  45f76c:	e1a00009 	mov	r0, r9
  45f770:	eb18fcb3 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  45f774:	e59f1380 	ldr	r1, [pc, #896]	; 45fafc <_ZN18AchievementManager16checkAchievementEi+0xdd4>
  45f778:	e1a00008 	mov	r0, r8
  45f77c:	e08f1001 	add	r1, pc, r1
  45f780:	eb1901cb 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  45f784:	e596108c 	ldr	r1, [r6, #140]
  45f788:	e1a05000 	mov	r5, r0
  45f78c:	e1a0000a 	mov	r0, sl
  45f790:	eb18f95e 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  45f794:	e1a0100a 	mov	r1, sl
  45f798:	e1a00005 	mov	r0, r5
  45f79c:	eb18fd59 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  45f7a0:	e1a0000a 	mov	r0, sl
  45f7a4:	eb18fca6 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  45f7a8:	e59f1350 	ldr	r1, [pc, #848]	; 45fb00 <_ZN18AchievementManager16checkAchievementEi+0xdd8>
  45f7ac:	e1a00008 	mov	r0, r8
  45f7b0:	e08f1001 	add	r1, pc, r1
  45f7b4:	eb1901be 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  45f7b8:	e1a05000 	mov	r5, r0
  45f7bc:	e2860008 	add	r0, r6, #8	; 0x8
  45f7c0:	ebfe9753 	bl	405514 <_ZNKSt6vectorIPN4glot7MessageESaIS2_EE4sizeEv>
  45f7c4:	e1a01000 	mov	r1, r0
  45f7c8:	e59d000c 	ldr	r0, [sp, #12]
  45f7cc:	eb18f94f 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  45f7d0:	e59d100c 	ldr	r1, [sp, #12]
  45f7d4:	e1a00005 	mov	r0, r5
  45f7d8:	eb18fd4a 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  45f7dc:	e59d000c 	ldr	r0, [sp, #12]
  45f7e0:	eb18fc97 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  45f7e4:	e59f1318 	ldr	r1, [pc, #792]	; 45fb04 <_ZN18AchievementManager16checkAchievementEi+0xddc>
  45f7e8:	e1a00008 	mov	r0, r8
  45f7ec:	e08f1001 	add	r1, pc, r1
  45f7f0:	eb1901af 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  45f7f4:	e1a05000 	mov	r5, r0
  45f7f8:	e2860014 	add	r0, r6, #20	; 0x14
  45f7fc:	ebfe9744 	bl	405514 <_ZNKSt6vectorIPN4glot7MessageESaIS2_EE4sizeEv>
  45f800:	e1a01000 	mov	r1, r0
  45f804:	e59d0010 	ldr	r0, [sp, #16]
  45f808:	eb18f940 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  45f80c:	e59d1010 	ldr	r1, [sp, #16]
  45f810:	e1a00005 	mov	r0, r5
  45f814:	eb18fd3b 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  45f818:	e59d0010 	ldr	r0, [sp, #16]
  45f81c:	eb18fc88 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  45f820:	e59f12e0 	ldr	r1, [pc, #736]	; 45fb08 <_ZN18AchievementManager16checkAchievementEi+0xde0>
  45f824:	e1a00008 	mov	r0, r8
  45f828:	e08f1001 	add	r1, pc, r1
  45f82c:	eb1901a0 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  45f830:	e1a05000 	mov	r5, r0
  45f834:	e2860020 	add	r0, r6, #32	; 0x20
  45f838:	ebfe973a 	bl	405528 <_ZNKSt5queueIPN4glot14CollectedEventESt5dequeIS2_SaIS2_EEE4sizeEv>
  45f83c:	e1a01000 	mov	r1, r0
  45f840:	e59d0014 	ldr	r0, [sp, #20]
  45f844:	eb18f931 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  45f848:	e59d1014 	ldr	r1, [sp, #20]
  45f84c:	e1a00005 	mov	r0, r5
  45f850:	eb18fd2c 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  45f854:	e59d0014 	ldr	r0, [sp, #20]
  45f858:	eb18fc79 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  45f85c:	e1a00006 	mov	r0, r6
  45f860:	e1a01008 	mov	r1, r8
  45f864:	e3a02001 	mov	r2, #1	; 0x1
  45f868:	eb1f4503 	bl	c30c7c <_ZN4glot15TrackingManager7GlotLogERN4Json5ValueEi>
  45f86c:	e1a00008 	mov	r0, r8
  45f870:	eb18fc73 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  45f874:	e59d3008 	ldr	r3, [sp, #8]
  45f878:	e28d0fc2 	add	r0, sp, #776	; 0x308
  45f87c:	e59d8310 	ldr	r8, [sp, #784]
  45f880:	e2865048 	add	r5, r6, #72	; 0x48
  45f884:	e283100c 	add	r1, r3, #12	; 0xc
  45f888:	eb202e22 	bl	c6b118 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x32fdc>
  45f88c:	e59da308 	ldr	sl, [sp, #776]
  45f890:	e2888008 	add	r8, r8, #8	; 0x8
  45f894:	e1a0000a 	mov	r0, sl
  45f898:	ebfc4331 	bl	370564 <_ZN3glf11GlobalsBaseD1Ev-0xfe4>
  45f89c:	e1a0100a 	mov	r1, sl
  45f8a0:	e1a02000 	mov	r2, r0
  45f8a4:	e1a00008 	mov	r0, r8
  45f8a8:	eb204136 	bl	c6fd88 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x37c4c>
  45f8ac:	e59d0308 	ldr	r0, [sp, #776]
  45f8b0:	e28d1fc6 	add	r1, sp, #792	; 0x318
  45f8b4:	e240000c 	sub	r0, r0, #12	; 0xc
  45f8b8:	eb2039ae 	bl	c6df78 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e3c>
  45f8bc:	e1a00005 	mov	r0, r5
  45f8c0:	eb125c31 	bl	8f698c <_ZN4glwt5Mutex4LockEv>
  45f8c4:	e5962040 	ldr	r2, [r6, #64]
  45f8c8:	e5963038 	ldr	r3, [r6, #56]
  45f8cc:	e2422004 	sub	r2, r2, #4	; 0x4
  45f8d0:	e1530002 	cmp	r3, r2
  45f8d4:	0a000072 	beq	45faa4 <_ZN18AchievementManager16checkAchievementEi+0xd7c>
  45f8d8:	e3530000 	cmp	r3, #0	; 0x0
  45f8dc:	159d2310 	ldrne	r2, [sp, #784]
  45f8e0:	15832000 	strne	r2, [r3]
  45f8e4:	15963038 	ldrne	r3, [r6, #56]
  45f8e8:	e2833004 	add	r3, r3, #4	; 0x4
  45f8ec:	e5863038 	str	r3, [r6, #56]
  45f8f0:	e1a00005 	mov	r0, r5
  45f8f4:	eb125c28 	bl	8f699c <_ZN4glwt5Mutex6UnlockEv>
  45f8f8:	e1a00004 	mov	r0, r4
  45f8fc:	eb18fc50 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  45f900:	e59d0004 	ldr	r0, [sp, #4]
  45f904:	eb18fc4e 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  45f908:	e59d0008 	ldr	r0, [sp, #8]
  45f90c:	eb2027d3 	bl	c69860 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x31724>
  45f910:	e28d4c03 	add	r4, sp, #768	; 0x300
  45f914:	e5970020 	ldr	r0, [r7, #32]
  45f918:	ebfff7f3 	bl	45d8ec <_Z12uploadTrophyi>
  45f91c:	e1a00004 	mov	r0, r4
  45f920:	ebffdef6 	bl	457500 <_ZN8SaveGameC1Ev>
  45f924:	ebfff2a8 	bl	45c3cc <_ZN8SaveGame18GetDefaultFilenameEv>
  45f928:	e1a01000 	mov	r1, r0
  45f92c:	e1a00004 	mov	r0, r4
  45f930:	ebffdf4c 	bl	457668 <_ZN8SaveGame13SampleAndSaveEPKc>
  45f934:	e1a00004 	mov	r0, r4
  45f938:	ebffdf0b 	bl	45756c <_ZN8SaveGameD1Ev>
  45f93c:	e28ddfc9 	add	sp, sp, #804	; 0x324
  45f940:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  45f944:	e1a0000c 	mov	r0, ip
  45f948:	eafffd34 	b	45ee20 <_ZN18AchievementManager16checkAchievementEi+0xf8>
  45f94c:	e59f31b8 	ldr	r3, [pc, #440]	; 45fb0c <_ZN18AchievementManager16checkAchievementEi+0xde4>
  45f950:	e08f3003 	add	r3, pc, r3
  45f954:	e7933102 	ldr	r3, [r3, r2, lsl #2]
  45f958:	e58d301c 	str	r3, [sp, #28]
  45f95c:	eafffd0d 	b	45ed98 <_ZN18AchievementManager16checkAchievementEi+0x70>
  45f960:	e59d3310 	ldr	r3, [sp, #784]
  45f964:	e3a02002 	mov	r2, #2	; 0x2
  45f968:	e5832004 	str	r2, [r3, #4]
  45f96c:	eaffff44 	b	45f684 <_ZN18AchievementManager16checkAchievementEi+0x95c>
  45f970:	e1a0a008 	mov	sl, r8
  45f974:	eaffff06 	b	45f594 <_ZN18AchievementManager16checkAchievementEi+0x86c>
  45f978:	e1a0a008 	mov	sl, r8
  45f97c:	eafffeef 	b	45f540 <_ZN18AchievementManager16checkAchievementEi+0x818>
  45f980:	e1a0a008 	mov	sl, r8
  45f984:	eafffed8 	b	45f4ec <_ZN18AchievementManager16checkAchievementEi+0x7c4>
  45f988:	e1a0a008 	mov	sl, r8
  45f98c:	eafffec1 	b	45f498 <_ZN18AchievementManager16checkAchievementEi+0x770>
  45f990:	e1a0a008 	mov	sl, r8
  45f994:	eafffeaa 	b	45f444 <_ZN18AchievementManager16checkAchievementEi+0x71c>
  45f998:	e1a0a008 	mov	sl, r8
  45f99c:	eafffe93 	b	45f3f0 <_ZN18AchievementManager16checkAchievementEi+0x6c8>
  45f9a0:	e1a0a008 	mov	sl, r8
  45f9a4:	eafffe7c 	b	45f39c <_ZN18AchievementManager16checkAchievementEi+0x674>
  45f9a8:	e1a0a008 	mov	sl, r8
  45f9ac:	eafffe65 	b	45f348 <_ZN18AchievementManager16checkAchievementEi+0x620>
  45f9b0:	e1a0a008 	mov	sl, r8
  45f9b4:	eafffe4e 	b	45f2f4 <_ZN18AchievementManager16checkAchievementEi+0x5cc>
  45f9b8:	e1a0a008 	mov	sl, r8
  45f9bc:	eafffe37 	b	45f2a0 <_ZN18AchievementManager16checkAchievementEi+0x578>
  45f9c0:	e1a0a008 	mov	sl, r8
  45f9c4:	eafffe20 	b	45f24c <_ZN18AchievementManager16checkAchievementEi+0x524>
  45f9c8:	e1a0a008 	mov	sl, r8
  45f9cc:	eafffe09 	b	45f1f8 <_ZN18AchievementManager16checkAchievementEi+0x4d0>
  45f9d0:	e1a0a008 	mov	sl, r8
  45f9d4:	eafffdf2 	b	45f1a4 <_ZN18AchievementManager16checkAchievementEi+0x47c>
  45f9d8:	e1a0a008 	mov	sl, r8
  45f9dc:	eafffddb 	b	45f150 <_ZN18AchievementManager16checkAchievementEi+0x428>
  45f9e0:	e1a0a008 	mov	sl, r8
  45f9e4:	eafffdc4 	b	45f0fc <_ZN18AchievementManager16checkAchievementEi+0x3d4>
  45f9e8:	e1a0a008 	mov	sl, r8
  45f9ec:	eafffdad 	b	45f0a8 <_ZN18AchievementManager16checkAchievementEi+0x380>
  45f9f0:	e1a0a008 	mov	sl, r8
  45f9f4:	eafffd96 	b	45f054 <_ZN18AchievementManager16checkAchievementEi+0x32c>
  45f9f8:	e59d0008 	ldr	r0, [sp, #8]
  45f9fc:	eb202797 	bl	c69860 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x31724>
  45fa00:	eaffffc2 	b	45f910 <_ZN18AchievementManager16checkAchievementEi+0xbe8>
  45fa04:	e59f1104 	ldr	r1, [pc, #260]	; 45fb10 <_ZN18AchievementManager16checkAchievementEi+0xde8>
  45fa08:	e1a00004 	mov	r0, r4
  45fa0c:	e28dad05 	add	sl, sp, #320	; 0x140
  45fa10:	e28d8fc3 	add	r8, sp, #780	; 0x30c
  45fa14:	e08f1001 	add	r1, pc, r1
  45fa18:	eb190125 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  45fa1c:	e3a01000 	mov	r1, #0	; 0x0
  45fa20:	e1a09000 	mov	r9, r0
  45fa24:	e1a0000a 	mov	r0, sl
  45fa28:	eb18f8b8 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  45fa2c:	e1a0100a 	mov	r1, sl
  45fa30:	e1a00009 	mov	r0, r9
  45fa34:	eb18fcb3 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  45fa38:	e1a0000a 	mov	r0, sl
  45fa3c:	eb18fc00 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  45fa40:	e59f10cc 	ldr	r1, [pc, #204]	; 45fb14 <_ZN18AchievementManager16checkAchievementEi+0xdec>
  45fa44:	e59d0004 	ldr	r0, [sp, #4]
  45fa48:	e08f1001 	add	r1, pc, r1
  45fa4c:	eb190118 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  45fa50:	e1a01004 	mov	r1, r4
  45fa54:	eb18fcab 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  45fa58:	e59f10b8 	ldr	r1, [pc, #184]	; 45fb18 <_ZN18AchievementManager16checkAchievementEi+0xdf0>
  45fa5c:	e28d2fc7 	add	r2, sp, #796	; 0x31c
  45fa60:	e1a00008 	mov	r0, r8
  45fa64:	e08f1001 	add	r1, pc, r1
  45fa68:	eb203bab 	bl	c6e91c <_ZN4glot18TrackingConnection8sendDataEbPKc+0x367e0>
  45fa6c:	e59d3008 	ldr	r3, [sp, #8]
  45fa70:	e1a01008 	mov	r1, r8
  45fa74:	e283000c 	add	r0, r3, #12	; 0xc
  45fa78:	eb201da7 	bl	c6711c <_ZN4glot18TrackingConnection8sendDataEbPKc+0x2efe0>
  45fa7c:	e1a00008 	mov	r0, r8
  45fa80:	eb203c7b 	bl	c6ec74 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x36b38>
  45fa84:	e59d3008 	ldr	r3, [sp, #8]
  45fa88:	e3a01000 	mov	r1, #0	; 0x0
  45fa8c:	e2830034 	add	r0, r3, #52	; 0x34
  45fa90:	eb1fa33f 	bl	c48794 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x10658>
  45fa94:	e99d000a 	ldmib	sp, {r1, r3}
  45fa98:	e2830008 	add	r0, r3, #8	; 0x8
  45fa9c:	eb191bf0 	bl	aa6a64 <_ZN4JsonlsERSoRKNS_5ValueE>
  45faa0:	eafffefe 	b	45f6a0 <_ZN18AchievementManager16checkAchievementEi+0x978>
  45faa4:	e2860020 	add	r0, r6, #32	; 0x20
  45faa8:	e28d1e31 	add	r1, sp, #784	; 0x310
  45faac:	ebfec116 	bl	40ff0c <_ZNSt5dequeIPN4glot14CollectedEventESaIS2_EE16_M_push_back_auxERKS2_>
  45fab0:	eaffff8e 	b	45f8f0 <_ZN18AchievementManager16checkAchievementEi+0xbc8>
  45fab4:	00a2676c 	.word	0x00a2676c
  45fab8:	00003c14 	.word	0x00003c14
  45fabc:	00003748 	.word	0x00003748
  45fac0:	00954188 	.word	0x00954188
  45fac4:	00905fc4 	.word	0x00905fc4
  45fac8:	008cb470 	.word	0x008cb470
  45facc:	008cb454 	.word	0x008cb454
  45fad0:	008cb450 	.word	0x008cb450
  45fad4:	00931814 	.word	0x00931814
  45fad8:	0093e9c4 	.word	0x0093e9c4
  45fadc:	00004b4c 	.word	0x00004b4c
  45fae0:	008cad34 	.word	0x008cad34
  45fae4:	00931558 	.word	0x00931558
  45fae8:	008cacf8 	.word	0x008cacf8
  45faec:	008caca8 	.word	0x008caca8
  45faf0:	0094f508 	.word	0x0094f508
  45faf4:	008cac40 	.word	0x008cac40
  45faf8:	000012c8 	.word	0x000012c8
  45fafc:	008cac10 	.word	0x008cac10
  45fb00:	008cabec 	.word	0x008cabec
  45fb04:	008cabc8 	.word	0x008cabc8
  45fb08:	008caba8 	.word	0x008caba8
  45fb0c:	008db2b4 	.word	0x008db2b4
  45fb10:	008ca958 	.word	0x008ca958
  45fb14:	0093e570 	.word	0x0093e570
  45fb18:	00914a80 	.word	0x00914a80
