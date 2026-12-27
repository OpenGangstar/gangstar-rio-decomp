/* _ZN9Character8meleeHitEv
 * Character::meleeHit()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23426
 * Address: 0x0057ce3c  Size: 0x42c
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 23426
 * Status: analysis listing
 */

0057ce3c <_ZN9Character8meleeHitEv>:
  57ce3c:	e92d43f0 	push	{r4, r5, r6, r7, r8, r9, lr}
  57ce40:	e24dd024 	sub	sp, sp, #36	; 0x24
  57ce44:	e5903000 	ldr	r3, [r0]
  57ce48:	e1a04000 	mov	r4, r0
  57ce4c:	e1a0e00f 	mov	lr, pc
  57ce50:	e593f144 	ldr	pc, [r3, #324]
  57ce54:	e59f53f0 	ldr	r5, [pc, #1008]	; 57d24c <_ZN9Character8meleeHitEv+0x410>
  57ce58:	e08f5005 	add	r5, pc, r5
  57ce5c:	e3500000 	cmp	r0, #0	; 0x0
  57ce60:	0a000003 	beq	57ce74 <_ZN9Character8meleeHitEv+0x38>
  57ce64:	e1a00004 	mov	r0, r4
  57ce68:	eb000343 	bl	57db7c <_ZN9Character10meleeResetEv>
  57ce6c:	e28dd024 	add	sp, sp, #36	; 0x24
  57ce70:	e8bd83f0 	pop	{r4, r5, r6, r7, r8, r9, pc}
  57ce74:	e1a00004 	mov	r0, r4
  57ce78:	ebffb7a1 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  57ce7c:	e3500000 	cmp	r0, #0	; 0x0
  57ce80:	1a00009b 	bne	57d0f4 <_ZN9Character8meleeHitEv+0x2b8>
  57ce84:	e284006c 	add	r0, r4, #108	; 0x6c
  57ce88:	e3a01077 	mov	r1, #119	; 0x77
  57ce8c:	ebfd413b 	bl	4cd380 <_ZNK17CharacterAnimator22isCurrentMainAnimationEi>
  57ce90:	e3500000 	cmp	r0, #0	; 0x0
  57ce94:	1a000092 	bne	57d0e4 <_ZN9Character8meleeHitEv+0x2a8>
  57ce98:	e59425f0 	ldr	r2, [r4, #1520]
  57ce9c:	e3520000 	cmp	r2, #0	; 0x0
  57cea0:	da000005 	ble	57cebc <_ZN9Character8meleeHitEv+0x80>
  57cea4:	e59435f4 	ldr	r3, [r4, #1524]
  57cea8:	e3730001 	cmn	r3, #1	; 0x1
  57ceac:	02422001 	subeq	r2, r2, #1	; 0x1
  57ceb0:	03a03000 	moveq	r3, #0	; 0x0
  57ceb4:	058425f0 	streq	r2, [r4, #1520]
  57ceb8:	058435f4 	streq	r3, [r4, #1524]
  57cebc:	e59f738c 	ldr	r7, [pc, #908]	; 57d250 <_ZN9Character8meleeHitEv+0x414>
  57cec0:	e7956007 	ldr	r6, [r5, r7]
  57cec4:	e5960000 	ldr	r0, [r6]
  57cec8:	e3500000 	cmp	r0, #0	; 0x0
  57cecc:	0a0000c7 	beq	57d1f0 <_ZN9Character8meleeHitEv+0x3b4>
  57ced0:	e594c5f4 	ldr	ip, [r4, #1524]
  57ced4:	e2846070 	add	r6, r4, #112	; 0x70
  57ced8:	e1a01006 	mov	r1, r6
  57cedc:	e3a02077 	mov	r2, #119	; 0x77
  57cee0:	e1a03006 	mov	r3, r6
  57cee4:	e28cc07e 	add	ip, ip, #126	; 0x7e
  57cee8:	e58dc000 	str	ip, [sp]
  57ceec:	eb01a307 	bl	5e5b10 <_ZNK16AnimationManager15switchAnimationERN4Data12AnimationSetEiRKS1_i>
  57cef0:	e7957007 	ldr	r7, [r5, r7]
  57cef4:	e5970000 	ldr	r0, [r7]
  57cef8:	e3500000 	cmp	r0, #0	; 0x0
  57cefc:	0a0000ae 	beq	57d1bc <_ZN9Character8meleeHitEv+0x380>
  57cf00:	e1a01006 	mov	r1, r6
  57cf04:	e3a02077 	mov	r2, #119	; 0x77
  57cf08:	eb01a7d1 	bl	5e6e54 <_ZNK16AnimationManager12getAnimationERKN4Data12AnimationSetEi>
  57cf0c:	e3500000 	cmp	r0, #0	; 0x0
  57cf10:	daffffd5 	ble	57ce6c <_ZN9Character8meleeHitEv+0x30>
  57cf14:	e59fc338 	ldr	ip, [pc, #824]	; 57d254 <_ZN9Character8meleeHitEv+0x418>
  57cf18:	e3a03001 	mov	r3, #1	; 0x1
  57cf1c:	e3a06000 	mov	r6, #0	; 0x0
  57cf20:	e3a01077 	mov	r1, #119	; 0x77
  57cf24:	e3a025fe 	mov	r2, #1065353216	; 0x3f800000
  57cf28:	e1a00004 	mov	r0, r4
  57cf2c:	e795c00c 	ldr	ip, [r5, ip]
  57cf30:	e58d6004 	str	r6, [sp, #4]
  57cf34:	e58dc000 	str	ip, [sp]
  57cf38:	ebffe8d0 	bl	577280 <_ZN9Character12setAnimationEifiPFbPS_N16AnimationManager4ClipEEb>
  57cf3c:	e1a00004 	mov	r0, r4
  57cf40:	e1a02006 	mov	r2, r6
  57cf44:	e3a01077 	mov	r1, #119	; 0x77
  57cf48:	ebffa5dc 	bl	5666c0 <_ZN9Character21setAnimationToMonitorEib>
  57cf4c:	e5943000 	ldr	r3, [r4]
  57cf50:	e1a00004 	mov	r0, r4
  57cf54:	e1a0e00f 	mov	lr, pc
  57cf58:	e593f164 	ldr	pc, [r3, #356]
  57cf5c:	e1500006 	cmp	r0, r6
  57cf60:	0a000006 	beq	57cf80 <_ZN9Character8meleeHitEv+0x144>
  57cf64:	e5943000 	ldr	r3, [r4]
  57cf68:	e1a00004 	mov	r0, r4
  57cf6c:	e1a0e00f 	mov	lr, pc
  57cf70:	e593f164 	ldr	pc, [r3, #356]
  57cf74:	e5903050 	ldr	r3, [r0, #80]
  57cf78:	e3530050 	cmp	r3, #80	; 0x50
  57cf7c:	0a000076 	beq	57d15c <_ZN9Character8meleeHitEv+0x320>
  57cf80:	e5943960 	ldr	r3, [r4, #2400]
  57cf84:	e3530000 	cmp	r3, #0	; 0x0
  57cf88:	0affffb7 	beq	57ce6c <_ZN9Character8meleeHitEv+0x30>
  57cf8c:	e1a00004 	mov	r0, r4
  57cf90:	e3a01000 	mov	r1, #0	; 0x0
  57cf94:	ebffb168 	bl	56953c <_ZNK9Character14isInMeleeRangeEP11LevelObject>
  57cf98:	e3500000 	cmp	r0, #0	; 0x0
  57cf9c:	0affffb2 	beq	57ce6c <_ZN9Character8meleeHitEv+0x30>
  57cfa0:	e5943960 	ldr	r3, [r4, #2400]
  57cfa4:	e3530000 	cmp	r3, #0	; 0x0
  57cfa8:	0a00000a 	beq	57cfd8 <_ZN9Character8meleeHitEv+0x19c>
  57cfac:	e593204c 	ldr	r2, [r3, #76]
  57cfb0:	e3a06002 	mov	r6, #2	; 0x2
  57cfb4:	e3a07000 	mov	r7, #0	; 0x0
  57cfb8:	e1c281d8 	ldrd	r8, [r2, #24]
  57cfbc:	e0080006 	and	r0, r8, r6
  57cfc0:	e0091007 	and	r1, r9, r7
  57cfc4:	e1902001 	orrs	r2, r0, r1
  57cfc8:	0a000002 	beq	57cfd8 <_ZN9Character8meleeHitEv+0x19c>
  57cfcc:	e5d32554 	ldrb	r2, [r3, #1364]
  57cfd0:	e3520000 	cmp	r2, #0	; 0x0
  57cfd4:	1a000050 	bne	57d11c <_ZN9Character8meleeHitEv+0x2e0>
  57cfd8:	e5943000 	ldr	r3, [r4]
  57cfdc:	e1a00004 	mov	r0, r4
  57cfe0:	e1a0e00f 	mov	lr, pc
  57cfe4:	e593f188 	ldr	pc, [r3, #392]
  57cfe8:	e59435f4 	ldr	r3, [r4, #1524]
  57cfec:	e3530002 	cmp	r3, #2	; 0x2
  57cff0:	0a00008b 	beq	57d224 <_ZN9Character8meleeHitEv+0x3e8>
  57cff4:	e5945960 	ldr	r5, [r4, #2400]
  57cff8:	e1a00004 	mov	r0, r4
  57cffc:	e5943000 	ldr	r3, [r4]
  57d000:	e5952000 	ldr	r2, [r5]
  57d004:	e59260d0 	ldr	r6, [r2, #208]
  57d008:	e1a0e00f 	mov	lr, pc
  57d00c:	e593f164 	ldr	pc, [r3, #356]
  57d010:	e5943000 	ldr	r3, [r4]
  57d014:	e1a02000 	mov	r2, r0
  57d018:	e1a00004 	mov	r0, r4
  57d01c:	e59210e4 	ldr	r1, [r2, #228]
  57d020:	e59280e8 	ldr	r8, [r2, #232]
  57d024:	e0888001 	add	r8, r8, r1
  57d028:	e1a0e00f 	mov	lr, pc
  57d02c:	e593f164 	ldr	pc, [r3, #356]
  57d030:	e5943000 	ldr	r3, [r4]
  57d034:	e2688000 	rsb	r8, r8, #0	; 0x0
  57d038:	e59070e0 	ldr	r7, [r0, #224]
  57d03c:	e1a00004 	mov	r0, r4
  57d040:	e1a0e00f 	mov	lr, pc
  57d044:	e593f164 	ldr	pc, [r3, #356]
  57d048:	e1a01008 	mov	r1, r8
  57d04c:	e1a02007 	mov	r2, r7
  57d050:	e1a03004 	mov	r3, r4
  57d054:	e590c050 	ldr	ip, [r0, #80]
  57d058:	e1a00005 	mov	r0, r5
  57d05c:	e58dc000 	str	ip, [sp]
  57d060:	e12fff36 	blx	r6
  57d064:	e59435f4 	ldr	r3, [r4, #1524]
  57d068:	e1a00004 	mov	r0, r4
  57d06c:	e3530002 	cmp	r3, #2	; 0x2
  57d070:	03a03000 	moveq	r3, #0	; 0x0
  57d074:	058435f0 	streq	r3, [r4, #1520]
  57d078:	e5943000 	ldr	r3, [r4]
  57d07c:	e1a0e00f 	mov	lr, pc
  57d080:	e593f164 	ldr	pc, [r3, #356]
  57d084:	e3500000 	cmp	r0, #0	; 0x0
  57d088:	0affff77 	beq	57ce6c <_ZN9Character8meleeHitEv+0x30>
  57d08c:	e5943000 	ldr	r3, [r4]
  57d090:	e1a00004 	mov	r0, r4
  57d094:	e1a0e00f 	mov	lr, pc
  57d098:	e593f164 	ldr	pc, [r3, #356]
  57d09c:	e5903050 	ldr	r3, [r0, #80]
  57d0a0:	e3530050 	cmp	r3, #80	; 0x50
  57d0a4:	1affff70 	bne	57ce6c <_ZN9Character8meleeHitEv+0x30>
  57d0a8:	e5943960 	ldr	r3, [r4, #2400]
  57d0ac:	e3a01000 	mov	r1, #0	; 0x0
  57d0b0:	e3a00002 	mov	r0, #2	; 0x2
  57d0b4:	e593304c 	ldr	r3, [r3, #76]
  57d0b8:	e1c361d8 	ldrd	r6, [r3, #24]
  57d0bc:	e0062000 	and	r2, r6, r0
  57d0c0:	e0073001 	and	r3, r7, r1
  57d0c4:	e1921003 	orrs	r1, r2, r3
  57d0c8:	0affff67 	beq	57ce6c <_ZN9Character8meleeHitEv+0x30>
  57d0cc:	e5943000 	ldr	r3, [r4]
  57d0d0:	e1a00004 	mov	r0, r4
  57d0d4:	e1a0e00f 	mov	lr, pc
  57d0d8:	e593f164 	ldr	pc, [r3, #356]
  57d0dc:	ebfb3638 	bl	44a9c4 <_ZN6Weapon27startChainsawBloodParticlesEv>
  57d0e0:	eaffff61 	b	57ce6c <_ZN9Character8meleeHitEv+0x30>
  57d0e4:	e5d4347e 	ldrb	r3, [r4, #1150]
  57d0e8:	e3530000 	cmp	r3, #0	; 0x0
  57d0ec:	0affff5e 	beq	57ce6c <_ZN9Character8meleeHitEv+0x30>
  57d0f0:	eaffff68 	b	57ce98 <_ZN9Character8meleeHitEv+0x5c>
  57d0f4:	e59f215c 	ldr	r2, [pc, #348]	; 57d258 <_ZN9Character8meleeHitEv+0x41c>
  57d0f8:	e3073af4 	movw	r3, #31476	; 0x7af4
  57d0fc:	e3403001 	movt	r3, #1	; 0x1
  57d100:	e7952002 	ldr	r2, [r5, r2]
  57d104:	e5922000 	ldr	r2, [r2]
  57d108:	e7920003 	ldr	r0, [r2, r3]
  57d10c:	ebfb0596 	bl	43e76c <_ZNK15CControlManager8isLockedEv>
  57d110:	e3500000 	cmp	r0, #0	; 0x0
  57d114:	0affff5a 	beq	57ce84 <_ZN9Character8meleeHitEv+0x48>
  57d118:	eaffff51 	b	57ce64 <_ZN9Character8meleeHitEv+0x28>
  57d11c:	e1a00003 	mov	r0, r3
  57d120:	e3a01001 	mov	r1, #1	; 0x1
  57d124:	e5933000 	ldr	r3, [r3]
  57d128:	e28d5008 	add	r5, sp, #8	; 0x8
  57d12c:	e1a0e00f 	mov	lr, pc
  57d130:	e593f150 	ldr	pc, [r3, #336]
  57d134:	e5946960 	ldr	r6, [r4, #2400]
  57d138:	e1a00005 	mov	r0, r5
  57d13c:	e1a01004 	mov	r1, r4
  57d140:	e5943000 	ldr	r3, [r4]
  57d144:	e1a0e00f 	mov	lr, pc
  57d148:	e593f06c 	ldr	pc, [r3, #108]
  57d14c:	e1a00006 	mov	r0, r6
  57d150:	e1a01005 	mov	r1, r5
  57d154:	ebffcd8a 	bl	570784 <_ZN9Character18setTurnTowardPointERKN6glitch4core8vector3dIfEE>
  57d158:	eaffff9e 	b	57cfd8 <_ZN9Character8meleeHitEv+0x19c>
  57d15c:	e5943000 	ldr	r3, [r4]
  57d160:	e1a00004 	mov	r0, r4
  57d164:	e1a0e00f 	mov	lr, pc
  57d168:	e593f164 	ldr	pc, [r3, #356]
  57d16c:	e28d5014 	add	r5, sp, #20	; 0x14
  57d170:	ebfb36a6 	bl	44ac10 <_ZN6Weapon27startChainsawSmokeParticlesEv>
  57d174:	e5943000 	ldr	r3, [r4]
  57d178:	e1a00004 	mov	r0, r4
  57d17c:	e1a0e00f 	mov	lr, pc
  57d180:	e593f164 	ldr	pc, [r3, #356]
  57d184:	e59f10d0 	ldr	r1, [pc, #208]	; 57d25c <_ZN9Character8meleeHitEv+0x420>
  57d188:	e28d201c 	add	r2, sp, #28	; 0x1c
  57d18c:	e08f1001 	add	r1, pc, r1
  57d190:	e1a06000 	mov	r6, r0
  57d194:	e1a00005 	mov	r0, r5
  57d198:	ebf9dfaa 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  57d19c:	e1a00006 	mov	r0, r6
  57d1a0:	e1a01005 	mov	r1, r5
  57d1a4:	ebfb256f 	bl	446768 <_ZN6Weapon14changeVxnStateERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  57d1a8:	e59d0014 	ldr	r0, [sp, #20]
  57d1ac:	e28d1018 	add	r1, sp, #24	; 0x18
  57d1b0:	e240000c 	sub	r0, r0, #12	; 0xc
  57d1b4:	ebfa1fa9 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  57d1b8:	eaffff70 	b	57cf80 <_ZN9Character8meleeHitEv+0x144>
  57d1bc:	e59f109c 	ldr	r1, [pc, #156]	; 57d260 <_ZN9Character8meleeHitEv+0x424>
  57d1c0:	e3a020c0 	mov	r2, #192	; 0xc0
  57d1c4:	e3a03001 	mov	r3, #1	; 0x1
  57d1c8:	e3a0004c 	mov	r0, #76	; 0x4c
  57d1cc:	e08f1001 	add	r1, pc, r1
  57d1d0:	ebf83c35 	bl	38c2ac <_Z11CustomAllocjPKcii>
  57d1d4:	e1a08000 	mov	r8, r0
  57d1d8:	eb01a1b6 	bl	5e58b8 <_ZN16AnimationManagerC1Ev>
  57d1dc:	e1a00008 	mov	r0, r8
  57d1e0:	e5878000 	str	r8, [r7]
  57d1e4:	eb01a204 	bl	5e59fc <_ZN16AnimationManager4initEv>
  57d1e8:	e5970000 	ldr	r0, [r7]
  57d1ec:	eaffff43 	b	57cf00 <_ZN9Character8meleeHitEv+0xc4>
  57d1f0:	e59f106c 	ldr	r1, [pc, #108]	; 57d264 <_ZN9Character8meleeHitEv+0x428>
  57d1f4:	e3a020c0 	mov	r2, #192	; 0xc0
  57d1f8:	e3a03001 	mov	r3, #1	; 0x1
  57d1fc:	e3a0004c 	mov	r0, #76	; 0x4c
  57d200:	e08f1001 	add	r1, pc, r1
  57d204:	ebf83c28 	bl	38c2ac <_Z11CustomAllocjPKcii>
  57d208:	e1a08000 	mov	r8, r0
  57d20c:	eb01a1a9 	bl	5e58b8 <_ZN16AnimationManagerC1Ev>
  57d210:	e1a00008 	mov	r0, r8
  57d214:	e5868000 	str	r8, [r6]
  57d218:	eb01a1f7 	bl	5e59fc <_ZN16AnimationManager4initEv>
  57d21c:	e5960000 	ldr	r0, [r6]
  57d220:	eaffff2a 	b	57ced0 <_ZN9Character8meleeHitEv+0x94>
  57d224:	e5943000 	ldr	r3, [r4]
  57d228:	e1a00004 	mov	r0, r4
  57d22c:	e1a0e00f 	mov	lr, pc
  57d230:	e593f164 	ldr	pc, [r3, #356]
  57d234:	ebfb3330 	bl	449efc <_ZNK6Weapon11hasMeleeAOEEv>
  57d238:	e3500000 	cmp	r0, #0	; 0x0
  57d23c:	0affff6c 	beq	57cff4 <_ZN9Character8meleeHitEv+0x1b8>
  57d240:	e1a00004 	mov	r0, r4
  57d244:	ebfffea3 	bl	57ccd8 <_ZN9Character9AOEDamageEv>
  57d248:	eaffff85 	b	57d064 <_ZN9Character8meleeHitEv+0x228>
  57d24c:	0090864c 	.word	0x0090864c
  57d250:	00004638 	.word	0x00004638
  57d254:	00004004 	.word	0x00004004
  57d258:	000047e0 	.word	0x000047e0
  57d25c:	007d1708 	.word	0x007d1708
  57d260:	007b982c 	.word	0x007b982c
  57d264:	007b97f8 	.word	0x007b97f8
