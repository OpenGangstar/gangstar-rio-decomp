/* _ZN8BehaviorC1ERKN4Data8BehaviorE
 * Behavior::Behavior(Data::Behavior const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 20246
 * Address: 0x0044ed90  Size: 0x3f0
 * Instruction mode: ARM
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:Behavior; source candidate from embedded path
 * Source file candidate: Behavior.cpp
 * Section: .text
 * Alias symbol indices: 20246
 * Status: analysis listing
 */

0044ed90 <_ZN8BehaviorC1ERKN4Data8BehaviorE>:
  44ed90:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  44ed94:	e59f93a8 	ldr	r9, [pc, #936]	; 44f144 <_ZN8BehaviorC1ERKN4Data8BehaviorE+0x3b4>
  44ed98:	e59f33a8 	ldr	r3, [pc, #936]	; 44f148 <_ZN8BehaviorC1ERKN4Data8BehaviorE+0x3b8>
  44ed9c:	e1a04001 	mov	r4, r1
  44eda0:	e08f9009 	add	r9, pc, r9
  44eda4:	e3a02000 	mov	r2, #0	; 0x0
  44eda8:	e1a06000 	mov	r6, r0
  44edac:	e5802028 	str	r2, [r0, #40]
  44edb0:	e7993003 	ldr	r3, [r9, r3]
  44edb4:	e3e01000 	mvn	r1, #0	; 0x0
  44edb8:	e5802000 	str	r2, [r0]
  44edbc:	e24dd008 	sub	sp, sp, #8	; 0x8
  44edc0:	e5801024 	str	r1, [r0, #36]
  44edc4:	e283300c 	add	r3, r3, #12	; 0xc
  44edc8:	e5802004 	str	r2, [r0, #4]
  44edcc:	e5803038 	str	r3, [r0, #56]
  44edd0:	e5802018 	str	r2, [r0, #24]
  44edd4:	e580201c 	str	r2, [r0, #28]
  44edd8:	e5802020 	str	r2, [r0, #32]
  44eddc:	e5940018 	ldr	r0, [r4, #24]
  44ede0:	e1500002 	cmp	r0, r2
  44ede4:	0a000003 	beq	44edf8 <_ZN8BehaviorC1ERKN4Data8BehaviorE+0x68>
  44ede8:	e594301c 	ldr	r3, [r4, #28]
  44edec:	e5933000 	ldr	r3, [r3]
  44edf0:	e1530002 	cmp	r3, r2
  44edf4:	1a0000b3 	bne	44f0c8 <_ZN8BehaviorC1ERKN4Data8BehaviorE+0x338>
  44edf8:	e5940020 	ldr	r0, [r4, #32]
  44edfc:	e3500000 	cmp	r0, #0	; 0x0
  44ee00:	0a000003 	beq	44ee14 <_ZN8BehaviorC1ERKN4Data8BehaviorE+0x84>
  44ee04:	e5943024 	ldr	r3, [r4, #36]
  44ee08:	e5933000 	ldr	r3, [r3]
  44ee0c:	e3530000 	cmp	r3, #0	; 0x0
  44ee10:	1a0000a0 	bne	44f098 <_ZN8BehaviorC1ERKN4Data8BehaviorE+0x308>
  44ee14:	e2863008 	add	r3, r6, #8	; 0x8
  44ee18:	e3a02000 	mov	r2, #0	; 0x0
  44ee1c:	e5862008 	str	r2, [r6, #8]
  44ee20:	e5832004 	str	r2, [r3, #4]
  44ee24:	e594c00c 	ldr	ip, [r4, #12]
  44ee28:	e15c0002 	cmp	ip, r2
  44ee2c:	0a000010 	beq	44ee74 <_ZN8BehaviorC1ERKN4Data8BehaviorE+0xe4>
  44ee30:	e1a03002 	mov	r3, r2
  44ee34:	e0822082 	add	r2, r2, r2, lsl #1
  44ee38:	e5941010 	ldr	r1, [r4, #16]
  44ee3c:	e2833001 	add	r3, r3, #1	; 0x1
  44ee40:	e0811182 	add	r1, r1, r2, lsl #3
  44ee44:	e1a02003 	mov	r2, r3
  44ee48:	e5910004 	ldr	r0, [r1, #4]
  44ee4c:	e3700001 	cmn	r0, #1	; 0x1
  44ee50:	0a000005 	beq	44ee6c <_ZN8BehaviorC1ERKN4Data8BehaviorE+0xdc>
  44ee54:	e5911014 	ldr	r1, [r1, #20]
  44ee58:	e2811002 	add	r1, r1, #2	; 0x2
  44ee5c:	e7960101 	ldr	r0, [r6, r1, lsl #2]
  44ee60:	e2800001 	add	r0, r0, #1	; 0x1
  44ee64:	e7860101 	str	r0, [r6, r1, lsl #2]
  44ee68:	e594c00c 	ldr	ip, [r4, #12]
  44ee6c:	e153000c 	cmp	r3, ip
  44ee70:	3affffef 	bcc	44ee34 <_ZN8BehaviorC1ERKN4Data8BehaviorE+0xa4>
  44ee74:	e2862010 	add	r2, r6, #16	; 0x10
  44ee78:	e3a03000 	mov	r3, #0	; 0x0
  44ee7c:	e5863010 	str	r3, [r6, #16]
  44ee80:	e5823004 	str	r3, [r2, #4]
  44ee84:	e5960008 	ldr	r0, [r6, #8]
  44ee88:	e58d3004 	str	r3, [sp, #4]
  44ee8c:	e1500003 	cmp	r0, r3
  44ee90:	e58d3000 	str	r3, [sp]
  44ee94:	1a000077 	bne	44f078 <_ZN8BehaviorC1ERKN4Data8BehaviorE+0x2e8>
  44ee98:	e596000c 	ldr	r0, [r6, #12]
  44ee9c:	e3500000 	cmp	r0, #0	; 0x0
  44eea0:	1a00006c 	bne	44f058 <_ZN8BehaviorC1ERKN4Data8BehaviorE+0x2c8>
  44eea4:	e594e00c 	ldr	lr, [r4, #12]
  44eea8:	e35e0000 	cmp	lr, #0	; 0x0
  44eeac:	0a000032 	beq	44ef7c <_ZN8BehaviorC1ERKN4Data8BehaviorE+0x1ec>
  44eeb0:	e59fa294 	ldr	sl, [pc, #660]	; 44f14c <_ZN8BehaviorC1ERKN4Data8BehaviorE+0x3bc>
  44eeb4:	e3a05000 	mov	r5, #0	; 0x0
  44eeb8:	e1a07005 	mov	r7, r5
  44eebc:	e08fa00a 	add	sl, pc, sl
  44eec0:	e0855085 	add	r5, r5, r5, lsl #1
  44eec4:	e594c010 	ldr	ip, [r4, #16]
  44eec8:	e1a0100a 	mov	r1, sl
  44eecc:	e3a02048 	mov	r2, #72	; 0x48
  44eed0:	e1a05185 	lsl	r5, r5, #3
  44eed4:	e3a03001 	mov	r3, #1	; 0x1
  44eed8:	e08cc005 	add	ip, ip, r5
  44eedc:	e3a00014 	mov	r0, #20	; 0x14
  44eee0:	e59cc004 	ldr	ip, [ip, #4]
  44eee4:	e37c0001 	cmn	ip, #1	; 0x1
  44eee8:	0a00001f 	beq	44ef6c <_ZN8BehaviorC1ERKN4Data8BehaviorE+0x1dc>
  44eeec:	ebfcf4ee 	bl	38c2ac <_Z11CustomAllocjPKcii>
  44eef0:	e1a08000 	mov	r8, r0
  44eef4:	eb000121 	bl	44f380 <_ZN8Behavior5ChildC1Ev>
  44eef8:	e5943010 	ldr	r3, [r4, #16]
  44eefc:	e28d1008 	add	r1, sp, #8	; 0x8
  44ef00:	e0833005 	add	r3, r3, r5
  44ef04:	e5933014 	ldr	r3, [r3, #20]
  44ef08:	e2832004 	add	r2, r3, #4	; 0x4
  44ef0c:	e0813103 	add	r3, r1, r3, lsl #2
  44ef10:	e7960102 	ldr	r0, [r6, r2, lsl #2]
  44ef14:	e5132008 	ldr	r2, [r3, #-8]
  44ef18:	e2821001 	add	r1, r2, #1	; 0x1
  44ef1c:	e7808102 	str	r8, [r0, r2, lsl #2]
  44ef20:	e5942010 	ldr	r2, [r4, #16]
  44ef24:	e5031008 	str	r1, [r3, #-8]
  44ef28:	e0823005 	add	r3, r2, r5
  44ef2c:	e5933004 	ldr	r3, [r3, #4]
  44ef30:	e5883000 	str	r3, [r8]
  44ef34:	e5943010 	ldr	r3, [r4, #16]
  44ef38:	e0833005 	add	r3, r3, r5
  44ef3c:	e5933010 	ldr	r3, [r3, #16]
  44ef40:	e5883004 	str	r3, [r8, #4]
  44ef44:	e5943010 	ldr	r3, [r4, #16]
  44ef48:	e0833005 	add	r3, r3, r5
  44ef4c:	e5930008 	ldr	r0, [r3, #8]
  44ef50:	e3500000 	cmp	r0, #0	; 0x0
  44ef54:	0a000003 	beq	44ef68 <_ZN8BehaviorC1ERKN4Data8BehaviorE+0x1d8>
  44ef58:	e593300c 	ldr	r3, [r3, #12]
  44ef5c:	e5933000 	ldr	r3, [r3]
  44ef60:	e3530000 	cmp	r3, #0	; 0x0
  44ef64:	1a00001f 	bne	44efe8 <_ZN8BehaviorC1ERKN4Data8BehaviorE+0x258>
  44ef68:	e594e00c 	ldr	lr, [r4, #12]
  44ef6c:	e2877001 	add	r7, r7, #1	; 0x1
  44ef70:	e157000e 	cmp	r7, lr
  44ef74:	e1a05007 	mov	r5, r7
  44ef78:	3affffd0 	bcc	44eec0 <_ZN8BehaviorC1ERKN4Data8BehaviorE+0x130>
  44ef7c:	e5943028 	ldr	r3, [r4, #40]
  44ef80:	e59f11c8 	ldr	r1, [pc, #456]	; 44f150 <_ZN8BehaviorC1ERKN4Data8BehaviorE+0x3c0>
  44ef84:	e586302c 	str	r3, [r6, #44]
  44ef88:	e08f1001 	add	r1, pc, r1
  44ef8c:	e5943030 	ldr	r3, [r4, #48]
  44ef90:	e5863030 	str	r3, [r6, #48]
  44ef94:	e594302c 	ldr	r3, [r4, #44]
  44ef98:	e5863034 	str	r3, [r6, #52]
  44ef9c:	e5943004 	ldr	r3, [r4, #4]
  44efa0:	e5863024 	str	r3, [r6, #36]
  44efa4:	e5945008 	ldr	r5, [r4, #8]
  44efa8:	e1a00005 	mov	r0, r5
  44efac:	e515700c 	ldr	r7, [r5, #-12]
  44efb0:	e3570006 	cmp	r7, #6	; 0x6
  44efb4:	31a02007 	movcc	r2, r7
  44efb8:	23a02006 	movcs	r2, #6	; 0x6
  44efbc:	ebfc8754 	bl	370d14 <_ZN3glf11GlobalsBaseD1Ev-0x834>
  44efc0:	e3500000 	cmp	r0, #0	; 0x0
  44efc4:	1a000014 	bne	44f01c <_ZN8BehaviorC1ERKN4Data8BehaviorE+0x28c>
  44efc8:	e3570006 	cmp	r7, #6	; 0x6
  44efcc:	1a000012 	bne	44f01c <_ZN8BehaviorC1ERKN4Data8BehaviorE+0x28c>
  44efd0:	e59f317c 	ldr	r3, [pc, #380]	; 44f154 <_ZN8BehaviorC1ERKN4Data8BehaviorE+0x3c4>
  44efd4:	e7993003 	ldr	r3, [r9, r3]
  44efd8:	e5836000 	str	r6, [r3]
  44efdc:	e1a00006 	mov	r0, r6
  44efe0:	e28dd008 	add	sp, sp, #8	; 0x8
  44efe4:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  44efe8:	e1a0100a 	mov	r1, sl
  44efec:	e3a0204f 	mov	r2, #79	; 0x4f
  44eff0:	e3a03002 	mov	r3, #2	; 0x2
  44eff4:	e1a00100 	lsl	r0, r0, #2
  44eff8:	ebfcf4ab 	bl	38c2ac <_Z11CustomAllocjPKcii>
  44effc:	e588000c 	str	r0, [r8, #12]
  44f000:	e5943010 	ldr	r3, [r4, #16]
  44f004:	e0835005 	add	r5, r3, r5
  44f008:	e5952008 	ldr	r2, [r5, #8]
  44f00c:	e595100c 	ldr	r1, [r5, #12]
  44f010:	e1a02102 	lsl	r2, r2, #2
  44f014:	ebfc87e6 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  44f018:	eaffffd2 	b	44ef68 <_ZN8BehaviorC1ERKN4Data8BehaviorE+0x1d8>
  44f01c:	e59f1134 	ldr	r1, [pc, #308]	; 44f158 <_ZN8BehaviorC1ERKN4Data8BehaviorE+0x3c8>
  44f020:	e3570003 	cmp	r7, #3	; 0x3
  44f024:	31a02007 	movcc	r2, r7
  44f028:	23a02003 	movcs	r2, #3	; 0x3
  44f02c:	e1a00005 	mov	r0, r5
  44f030:	e08f1001 	add	r1, pc, r1
  44f034:	ebfc8736 	bl	370d14 <_ZN3glf11GlobalsBaseD1Ev-0x834>
  44f038:	e3500000 	cmp	r0, #0	; 0x0
  44f03c:	1a00002d 	bne	44f0f8 <_ZN8BehaviorC1ERKN4Data8BehaviorE+0x368>
  44f040:	e3570003 	cmp	r7, #3	; 0x3
  44f044:	1a00002b 	bne	44f0f8 <_ZN8BehaviorC1ERKN4Data8BehaviorE+0x368>
  44f048:	e59f310c 	ldr	r3, [pc, #268]	; 44f15c <_ZN8BehaviorC1ERKN4Data8BehaviorE+0x3cc>
  44f04c:	e7993003 	ldr	r3, [r9, r3]
  44f050:	e5836000 	str	r6, [r3]
  44f054:	eaffffe0 	b	44efdc <_ZN8BehaviorC1ERKN4Data8BehaviorE+0x24c>
  44f058:	e59f1100 	ldr	r1, [pc, #256]	; 44f160 <_ZN8BehaviorC1ERKN4Data8BehaviorE+0x3d0>
  44f05c:	e1a00100 	lsl	r0, r0, #2
  44f060:	e3a02041 	mov	r2, #65	; 0x41
  44f064:	e3a03002 	mov	r3, #2	; 0x2
  44f068:	e08f1001 	add	r1, pc, r1
  44f06c:	ebfcf48e 	bl	38c2ac <_Z11CustomAllocjPKcii>
  44f070:	e5860014 	str	r0, [r6, #20]
  44f074:	eaffff8a 	b	44eea4 <_ZN8BehaviorC1ERKN4Data8BehaviorE+0x114>
  44f078:	e59f10e4 	ldr	r1, [pc, #228]	; 44f164 <_ZN8BehaviorC1ERKN4Data8BehaviorE+0x3d4>
  44f07c:	e1a00100 	lsl	r0, r0, #2
  44f080:	e3a02041 	mov	r2, #65	; 0x41
  44f084:	e3a03002 	mov	r3, #2	; 0x2
  44f088:	e08f1001 	add	r1, pc, r1
  44f08c:	ebfcf486 	bl	38c2ac <_Z11CustomAllocjPKcii>
  44f090:	e5860010 	str	r0, [r6, #16]
  44f094:	eaffff7f 	b	44ee98 <_ZN8BehaviorC1ERKN4Data8BehaviorE+0x108>
  44f098:	e59f10c8 	ldr	r1, [pc, #200]	; 44f168 <_ZN8BehaviorC1ERKN4Data8BehaviorE+0x3d8>
  44f09c:	e3a02028 	mov	r2, #40	; 0x28
  44f0a0:	e3a03002 	mov	r3, #2	; 0x2
  44f0a4:	e1a00100 	lsl	r0, r0, #2
  44f0a8:	e08f1001 	add	r1, pc, r1
  44f0ac:	ebfcf47e 	bl	38c2ac <_Z11CustomAllocjPKcii>
  44f0b0:	e5860004 	str	r0, [r6, #4]
  44f0b4:	e5942020 	ldr	r2, [r4, #32]
  44f0b8:	e5941024 	ldr	r1, [r4, #36]
  44f0bc:	e1a02102 	lsl	r2, r2, #2
  44f0c0:	ebfc87bb 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  44f0c4:	eaffff52 	b	44ee14 <_ZN8BehaviorC1ERKN4Data8BehaviorE+0x84>
  44f0c8:	e59f109c 	ldr	r1, [pc, #156]	; 44f16c <_ZN8BehaviorC1ERKN4Data8BehaviorE+0x3dc>
  44f0cc:	e3a02023 	mov	r2, #35	; 0x23
  44f0d0:	e3a03002 	mov	r3, #2	; 0x2
  44f0d4:	e1a00100 	lsl	r0, r0, #2
  44f0d8:	e08f1001 	add	r1, pc, r1
  44f0dc:	ebfcf472 	bl	38c2ac <_Z11CustomAllocjPKcii>
  44f0e0:	e5860000 	str	r0, [r6]
  44f0e4:	e5942018 	ldr	r2, [r4, #24]
  44f0e8:	e594101c 	ldr	r1, [r4, #28]
  44f0ec:	e1a02102 	lsl	r2, r2, #2
  44f0f0:	ebfc87af 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  44f0f4:	eaffff3f 	b	44edf8 <_ZN8BehaviorC1ERKN4Data8BehaviorE+0x68>
  44f0f8:	e59f1070 	ldr	r1, [pc, #112]	; 44f170 <_ZN8BehaviorC1ERKN4Data8BehaviorE+0x3e0>
  44f0fc:	e2844008 	add	r4, r4, #8	; 0x8
  44f100:	e1a00004 	mov	r0, r4
  44f104:	e08f1001 	add	r1, pc, r1
  44f108:	eb000e48 	bl	452a30 <_ZSteqIcSt11char_traitsIcE13GameAllocatorIcEEbRKSbIT_T0_T1_EPKS4_>
  44f10c:	e3500000 	cmp	r0, #0	; 0x0
  44f110:	159f305c 	ldrne	r3, [pc, #92]	; 44f174 <_ZN8BehaviorC1ERKN4Data8BehaviorE+0x3e4>
  44f114:	17993003 	ldrne	r3, [r9, r3]
  44f118:	15836000 	strne	r6, [r3]
  44f11c:	1affffae 	bne	44efdc <_ZN8BehaviorC1ERKN4Data8BehaviorE+0x24c>
  44f120:	e59f1050 	ldr	r1, [pc, #80]	; 44f178 <_ZN8BehaviorC1ERKN4Data8BehaviorE+0x3e8>
  44f124:	e1a00004 	mov	r0, r4
  44f128:	e08f1001 	add	r1, pc, r1
  44f12c:	eb000e3f 	bl	452a30 <_ZSteqIcSt11char_traitsIcE13GameAllocatorIcEEbRKSbIT_T0_T1_EPKS4_>
  44f130:	e3500000 	cmp	r0, #0	; 0x0
  44f134:	159f3040 	ldrne	r3, [pc, #64]	; 44f17c <_ZN8BehaviorC1ERKN4Data8BehaviorE+0x3ec>
  44f138:	17993003 	ldrne	r3, [r9, r3]
  44f13c:	15836000 	strne	r6, [r3]
  44f140:	eaffffa5 	b	44efdc <_ZN8BehaviorC1ERKN4Data8BehaviorE+0x24c>
  44f144:	00a36704 	.word	0x00a36704
  44f148:	000041b8 	.word	0x000041b8
  44f14c:	008e7e30 	.word	0x008e7e30
  44f150:	00904e44 	.word	0x00904e44
  44f154:	00002d50 	.word	0x00002d50
  44f158:	008e7d00 	.word	0x008e7d00
  44f15c:	00000d30 	.word	0x00000d30
  44f160:	008e7c84 	.word	0x008e7c84
  44f164:	008e7c64 	.word	0x008e7c64
  44f168:	008e7c44 	.word	0x008e7c44
  44f16c:	008e7c14 	.word	0x008e7c14
  44f170:	008dc538 	.word	0x008dc538
  44f174:	000005f8 	.word	0x000005f8
  44f178:	008e7c0c 	.word	0x008e7c0c
  44f17c:	00000f28 	.word	0x00000f28
