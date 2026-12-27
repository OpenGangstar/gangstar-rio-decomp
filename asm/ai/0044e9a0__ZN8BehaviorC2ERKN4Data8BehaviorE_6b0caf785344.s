/* _ZN8BehaviorC2ERKN4Data8BehaviorE
 * Behavior::Behavior(Data::Behavior const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5064
 * Address: 0x0044e9a0  Size: 0x3f0
 * Instruction mode: ARM
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:Behavior; source candidate from embedded path
 * Source file candidate: Behavior.cpp
 * Section: .text
 * Alias symbol indices: 5064
 * Status: analysis listing
 */

0044e9a0 <_ZN8BehaviorC2ERKN4Data8BehaviorE>:
  44e9a0:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  44e9a4:	e59f93a8 	ldr	r9, [pc, #936]	; 44ed54 <_ZN8BehaviorC2ERKN4Data8BehaviorE+0x3b4>
  44e9a8:	e59f33a8 	ldr	r3, [pc, #936]	; 44ed58 <_ZN8BehaviorC2ERKN4Data8BehaviorE+0x3b8>
  44e9ac:	e1a04001 	mov	r4, r1
  44e9b0:	e08f9009 	add	r9, pc, r9
  44e9b4:	e3a02000 	mov	r2, #0	; 0x0
  44e9b8:	e1a06000 	mov	r6, r0
  44e9bc:	e5802028 	str	r2, [r0, #40]
  44e9c0:	e7993003 	ldr	r3, [r9, r3]
  44e9c4:	e3e01000 	mvn	r1, #0	; 0x0
  44e9c8:	e5802000 	str	r2, [r0]
  44e9cc:	e24dd008 	sub	sp, sp, #8	; 0x8
  44e9d0:	e5801024 	str	r1, [r0, #36]
  44e9d4:	e283300c 	add	r3, r3, #12	; 0xc
  44e9d8:	e5802004 	str	r2, [r0, #4]
  44e9dc:	e5803038 	str	r3, [r0, #56]
  44e9e0:	e5802018 	str	r2, [r0, #24]
  44e9e4:	e580201c 	str	r2, [r0, #28]
  44e9e8:	e5802020 	str	r2, [r0, #32]
  44e9ec:	e5940018 	ldr	r0, [r4, #24]
  44e9f0:	e1500002 	cmp	r0, r2
  44e9f4:	0a000003 	beq	44ea08 <_ZN8BehaviorC2ERKN4Data8BehaviorE+0x68>
  44e9f8:	e594301c 	ldr	r3, [r4, #28]
  44e9fc:	e5933000 	ldr	r3, [r3]
  44ea00:	e1530002 	cmp	r3, r2
  44ea04:	1a0000b3 	bne	44ecd8 <_ZN8BehaviorC2ERKN4Data8BehaviorE+0x338>
  44ea08:	e5940020 	ldr	r0, [r4, #32]
  44ea0c:	e3500000 	cmp	r0, #0	; 0x0
  44ea10:	0a000003 	beq	44ea24 <_ZN8BehaviorC2ERKN4Data8BehaviorE+0x84>
  44ea14:	e5943024 	ldr	r3, [r4, #36]
  44ea18:	e5933000 	ldr	r3, [r3]
  44ea1c:	e3530000 	cmp	r3, #0	; 0x0
  44ea20:	1a0000a0 	bne	44eca8 <_ZN8BehaviorC2ERKN4Data8BehaviorE+0x308>
  44ea24:	e2863008 	add	r3, r6, #8	; 0x8
  44ea28:	e3a02000 	mov	r2, #0	; 0x0
  44ea2c:	e5862008 	str	r2, [r6, #8]
  44ea30:	e5832004 	str	r2, [r3, #4]
  44ea34:	e594c00c 	ldr	ip, [r4, #12]
  44ea38:	e15c0002 	cmp	ip, r2
  44ea3c:	0a000010 	beq	44ea84 <_ZN8BehaviorC2ERKN4Data8BehaviorE+0xe4>
  44ea40:	e1a03002 	mov	r3, r2
  44ea44:	e0822082 	add	r2, r2, r2, lsl #1
  44ea48:	e5941010 	ldr	r1, [r4, #16]
  44ea4c:	e2833001 	add	r3, r3, #1	; 0x1
  44ea50:	e0811182 	add	r1, r1, r2, lsl #3
  44ea54:	e1a02003 	mov	r2, r3
  44ea58:	e5910004 	ldr	r0, [r1, #4]
  44ea5c:	e3700001 	cmn	r0, #1	; 0x1
  44ea60:	0a000005 	beq	44ea7c <_ZN8BehaviorC2ERKN4Data8BehaviorE+0xdc>
  44ea64:	e5911014 	ldr	r1, [r1, #20]
  44ea68:	e2811002 	add	r1, r1, #2	; 0x2
  44ea6c:	e7960101 	ldr	r0, [r6, r1, lsl #2]
  44ea70:	e2800001 	add	r0, r0, #1	; 0x1
  44ea74:	e7860101 	str	r0, [r6, r1, lsl #2]
  44ea78:	e594c00c 	ldr	ip, [r4, #12]
  44ea7c:	e153000c 	cmp	r3, ip
  44ea80:	3affffef 	bcc	44ea44 <_ZN8BehaviorC2ERKN4Data8BehaviorE+0xa4>
  44ea84:	e2862010 	add	r2, r6, #16	; 0x10
  44ea88:	e3a03000 	mov	r3, #0	; 0x0
  44ea8c:	e5863010 	str	r3, [r6, #16]
  44ea90:	e5823004 	str	r3, [r2, #4]
  44ea94:	e5960008 	ldr	r0, [r6, #8]
  44ea98:	e58d3004 	str	r3, [sp, #4]
  44ea9c:	e1500003 	cmp	r0, r3
  44eaa0:	e58d3000 	str	r3, [sp]
  44eaa4:	1a000077 	bne	44ec88 <_ZN8BehaviorC2ERKN4Data8BehaviorE+0x2e8>
  44eaa8:	e596000c 	ldr	r0, [r6, #12]
  44eaac:	e3500000 	cmp	r0, #0	; 0x0
  44eab0:	1a00006c 	bne	44ec68 <_ZN8BehaviorC2ERKN4Data8BehaviorE+0x2c8>
  44eab4:	e594e00c 	ldr	lr, [r4, #12]
  44eab8:	e35e0000 	cmp	lr, #0	; 0x0
  44eabc:	0a000032 	beq	44eb8c <_ZN8BehaviorC2ERKN4Data8BehaviorE+0x1ec>
  44eac0:	e59fa294 	ldr	sl, [pc, #660]	; 44ed5c <_ZN8BehaviorC2ERKN4Data8BehaviorE+0x3bc>
  44eac4:	e3a05000 	mov	r5, #0	; 0x0
  44eac8:	e1a07005 	mov	r7, r5
  44eacc:	e08fa00a 	add	sl, pc, sl
  44ead0:	e0855085 	add	r5, r5, r5, lsl #1
  44ead4:	e594c010 	ldr	ip, [r4, #16]
  44ead8:	e1a0100a 	mov	r1, sl
  44eadc:	e3a02048 	mov	r2, #72	; 0x48
  44eae0:	e1a05185 	lsl	r5, r5, #3
  44eae4:	e3a03001 	mov	r3, #1	; 0x1
  44eae8:	e08cc005 	add	ip, ip, r5
  44eaec:	e3a00014 	mov	r0, #20	; 0x14
  44eaf0:	e59cc004 	ldr	ip, [ip, #4]
  44eaf4:	e37c0001 	cmn	ip, #1	; 0x1
  44eaf8:	0a00001f 	beq	44eb7c <_ZN8BehaviorC2ERKN4Data8BehaviorE+0x1dc>
  44eafc:	ebfcf5ea 	bl	38c2ac <_Z11CustomAllocjPKcii>
  44eb00:	e1a08000 	mov	r8, r0
  44eb04:	eb00021d 	bl	44f380 <_ZN8Behavior5ChildC1Ev>
  44eb08:	e5943010 	ldr	r3, [r4, #16]
  44eb0c:	e28d1008 	add	r1, sp, #8	; 0x8
  44eb10:	e0833005 	add	r3, r3, r5
  44eb14:	e5933014 	ldr	r3, [r3, #20]
  44eb18:	e2832004 	add	r2, r3, #4	; 0x4
  44eb1c:	e0813103 	add	r3, r1, r3, lsl #2
  44eb20:	e7960102 	ldr	r0, [r6, r2, lsl #2]
  44eb24:	e5132008 	ldr	r2, [r3, #-8]
  44eb28:	e2821001 	add	r1, r2, #1	; 0x1
  44eb2c:	e7808102 	str	r8, [r0, r2, lsl #2]
  44eb30:	e5942010 	ldr	r2, [r4, #16]
  44eb34:	e5031008 	str	r1, [r3, #-8]
  44eb38:	e0823005 	add	r3, r2, r5
  44eb3c:	e5933004 	ldr	r3, [r3, #4]
  44eb40:	e5883000 	str	r3, [r8]
  44eb44:	e5943010 	ldr	r3, [r4, #16]
  44eb48:	e0833005 	add	r3, r3, r5
  44eb4c:	e5933010 	ldr	r3, [r3, #16]
  44eb50:	e5883004 	str	r3, [r8, #4]
  44eb54:	e5943010 	ldr	r3, [r4, #16]
  44eb58:	e0833005 	add	r3, r3, r5
  44eb5c:	e5930008 	ldr	r0, [r3, #8]
  44eb60:	e3500000 	cmp	r0, #0	; 0x0
  44eb64:	0a000003 	beq	44eb78 <_ZN8BehaviorC2ERKN4Data8BehaviorE+0x1d8>
  44eb68:	e593300c 	ldr	r3, [r3, #12]
  44eb6c:	e5933000 	ldr	r3, [r3]
  44eb70:	e3530000 	cmp	r3, #0	; 0x0
  44eb74:	1a00001f 	bne	44ebf8 <_ZN8BehaviorC2ERKN4Data8BehaviorE+0x258>
  44eb78:	e594e00c 	ldr	lr, [r4, #12]
  44eb7c:	e2877001 	add	r7, r7, #1	; 0x1
  44eb80:	e157000e 	cmp	r7, lr
  44eb84:	e1a05007 	mov	r5, r7
  44eb88:	3affffd0 	bcc	44ead0 <_ZN8BehaviorC2ERKN4Data8BehaviorE+0x130>
  44eb8c:	e5943028 	ldr	r3, [r4, #40]
  44eb90:	e59f11c8 	ldr	r1, [pc, #456]	; 44ed60 <_ZN8BehaviorC2ERKN4Data8BehaviorE+0x3c0>
  44eb94:	e586302c 	str	r3, [r6, #44]
  44eb98:	e08f1001 	add	r1, pc, r1
  44eb9c:	e5943030 	ldr	r3, [r4, #48]
  44eba0:	e5863030 	str	r3, [r6, #48]
  44eba4:	e594302c 	ldr	r3, [r4, #44]
  44eba8:	e5863034 	str	r3, [r6, #52]
  44ebac:	e5943004 	ldr	r3, [r4, #4]
  44ebb0:	e5863024 	str	r3, [r6, #36]
  44ebb4:	e5945008 	ldr	r5, [r4, #8]
  44ebb8:	e1a00005 	mov	r0, r5
  44ebbc:	e515700c 	ldr	r7, [r5, #-12]
  44ebc0:	e3570006 	cmp	r7, #6	; 0x6
  44ebc4:	31a02007 	movcc	r2, r7
  44ebc8:	23a02006 	movcs	r2, #6	; 0x6
  44ebcc:	ebfc8850 	bl	370d14 <_ZN3glf11GlobalsBaseD1Ev-0x834>
  44ebd0:	e3500000 	cmp	r0, #0	; 0x0
  44ebd4:	1a000014 	bne	44ec2c <_ZN8BehaviorC2ERKN4Data8BehaviorE+0x28c>
  44ebd8:	e3570006 	cmp	r7, #6	; 0x6
  44ebdc:	1a000012 	bne	44ec2c <_ZN8BehaviorC2ERKN4Data8BehaviorE+0x28c>
  44ebe0:	e59f317c 	ldr	r3, [pc, #380]	; 44ed64 <_ZN8BehaviorC2ERKN4Data8BehaviorE+0x3c4>
  44ebe4:	e7993003 	ldr	r3, [r9, r3]
  44ebe8:	e5836000 	str	r6, [r3]
  44ebec:	e1a00006 	mov	r0, r6
  44ebf0:	e28dd008 	add	sp, sp, #8	; 0x8
  44ebf4:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  44ebf8:	e1a0100a 	mov	r1, sl
  44ebfc:	e3a0204f 	mov	r2, #79	; 0x4f
  44ec00:	e3a03002 	mov	r3, #2	; 0x2
  44ec04:	e1a00100 	lsl	r0, r0, #2
  44ec08:	ebfcf5a7 	bl	38c2ac <_Z11CustomAllocjPKcii>
  44ec0c:	e588000c 	str	r0, [r8, #12]
  44ec10:	e5943010 	ldr	r3, [r4, #16]
  44ec14:	e0835005 	add	r5, r3, r5
  44ec18:	e5952008 	ldr	r2, [r5, #8]
  44ec1c:	e595100c 	ldr	r1, [r5, #12]
  44ec20:	e1a02102 	lsl	r2, r2, #2
  44ec24:	ebfc88e2 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  44ec28:	eaffffd2 	b	44eb78 <_ZN8BehaviorC2ERKN4Data8BehaviorE+0x1d8>
  44ec2c:	e59f1134 	ldr	r1, [pc, #308]	; 44ed68 <_ZN8BehaviorC2ERKN4Data8BehaviorE+0x3c8>
  44ec30:	e3570003 	cmp	r7, #3	; 0x3
  44ec34:	31a02007 	movcc	r2, r7
  44ec38:	23a02003 	movcs	r2, #3	; 0x3
  44ec3c:	e1a00005 	mov	r0, r5
  44ec40:	e08f1001 	add	r1, pc, r1
  44ec44:	ebfc8832 	bl	370d14 <_ZN3glf11GlobalsBaseD1Ev-0x834>
  44ec48:	e3500000 	cmp	r0, #0	; 0x0
  44ec4c:	1a00002d 	bne	44ed08 <_ZN8BehaviorC2ERKN4Data8BehaviorE+0x368>
  44ec50:	e3570003 	cmp	r7, #3	; 0x3
  44ec54:	1a00002b 	bne	44ed08 <_ZN8BehaviorC2ERKN4Data8BehaviorE+0x368>
  44ec58:	e59f310c 	ldr	r3, [pc, #268]	; 44ed6c <_ZN8BehaviorC2ERKN4Data8BehaviorE+0x3cc>
  44ec5c:	e7993003 	ldr	r3, [r9, r3]
  44ec60:	e5836000 	str	r6, [r3]
  44ec64:	eaffffe0 	b	44ebec <_ZN8BehaviorC2ERKN4Data8BehaviorE+0x24c>
  44ec68:	e59f1100 	ldr	r1, [pc, #256]	; 44ed70 <_ZN8BehaviorC2ERKN4Data8BehaviorE+0x3d0>
  44ec6c:	e1a00100 	lsl	r0, r0, #2
  44ec70:	e3a02041 	mov	r2, #65	; 0x41
  44ec74:	e3a03002 	mov	r3, #2	; 0x2
  44ec78:	e08f1001 	add	r1, pc, r1
  44ec7c:	ebfcf58a 	bl	38c2ac <_Z11CustomAllocjPKcii>
  44ec80:	e5860014 	str	r0, [r6, #20]
  44ec84:	eaffff8a 	b	44eab4 <_ZN8BehaviorC2ERKN4Data8BehaviorE+0x114>
  44ec88:	e59f10e4 	ldr	r1, [pc, #228]	; 44ed74 <_ZN8BehaviorC2ERKN4Data8BehaviorE+0x3d4>
  44ec8c:	e1a00100 	lsl	r0, r0, #2
  44ec90:	e3a02041 	mov	r2, #65	; 0x41
  44ec94:	e3a03002 	mov	r3, #2	; 0x2
  44ec98:	e08f1001 	add	r1, pc, r1
  44ec9c:	ebfcf582 	bl	38c2ac <_Z11CustomAllocjPKcii>
  44eca0:	e5860010 	str	r0, [r6, #16]
  44eca4:	eaffff7f 	b	44eaa8 <_ZN8BehaviorC2ERKN4Data8BehaviorE+0x108>
  44eca8:	e59f10c8 	ldr	r1, [pc, #200]	; 44ed78 <_ZN8BehaviorC2ERKN4Data8BehaviorE+0x3d8>
  44ecac:	e3a02028 	mov	r2, #40	; 0x28
  44ecb0:	e3a03002 	mov	r3, #2	; 0x2
  44ecb4:	e1a00100 	lsl	r0, r0, #2
  44ecb8:	e08f1001 	add	r1, pc, r1
  44ecbc:	ebfcf57a 	bl	38c2ac <_Z11CustomAllocjPKcii>
  44ecc0:	e5860004 	str	r0, [r6, #4]
  44ecc4:	e5942020 	ldr	r2, [r4, #32]
  44ecc8:	e5941024 	ldr	r1, [r4, #36]
  44eccc:	e1a02102 	lsl	r2, r2, #2
  44ecd0:	ebfc88b7 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  44ecd4:	eaffff52 	b	44ea24 <_ZN8BehaviorC2ERKN4Data8BehaviorE+0x84>
  44ecd8:	e59f109c 	ldr	r1, [pc, #156]	; 44ed7c <_ZN8BehaviorC2ERKN4Data8BehaviorE+0x3dc>
  44ecdc:	e3a02023 	mov	r2, #35	; 0x23
  44ece0:	e3a03002 	mov	r3, #2	; 0x2
  44ece4:	e1a00100 	lsl	r0, r0, #2
  44ece8:	e08f1001 	add	r1, pc, r1
  44ecec:	ebfcf56e 	bl	38c2ac <_Z11CustomAllocjPKcii>
  44ecf0:	e5860000 	str	r0, [r6]
  44ecf4:	e5942018 	ldr	r2, [r4, #24]
  44ecf8:	e594101c 	ldr	r1, [r4, #28]
  44ecfc:	e1a02102 	lsl	r2, r2, #2
  44ed00:	ebfc88ab 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  44ed04:	eaffff3f 	b	44ea08 <_ZN8BehaviorC2ERKN4Data8BehaviorE+0x68>
  44ed08:	e59f1070 	ldr	r1, [pc, #112]	; 44ed80 <_ZN8BehaviorC2ERKN4Data8BehaviorE+0x3e0>
  44ed0c:	e2844008 	add	r4, r4, #8	; 0x8
  44ed10:	e1a00004 	mov	r0, r4
  44ed14:	e08f1001 	add	r1, pc, r1
  44ed18:	eb000f44 	bl	452a30 <_ZSteqIcSt11char_traitsIcE13GameAllocatorIcEEbRKSbIT_T0_T1_EPKS4_>
  44ed1c:	e3500000 	cmp	r0, #0	; 0x0
  44ed20:	159f305c 	ldrne	r3, [pc, #92]	; 44ed84 <_ZN8BehaviorC2ERKN4Data8BehaviorE+0x3e4>
  44ed24:	17993003 	ldrne	r3, [r9, r3]
  44ed28:	15836000 	strne	r6, [r3]
  44ed2c:	1affffae 	bne	44ebec <_ZN8BehaviorC2ERKN4Data8BehaviorE+0x24c>
  44ed30:	e59f1050 	ldr	r1, [pc, #80]	; 44ed88 <_ZN8BehaviorC2ERKN4Data8BehaviorE+0x3e8>
  44ed34:	e1a00004 	mov	r0, r4
  44ed38:	e08f1001 	add	r1, pc, r1
  44ed3c:	eb000f3b 	bl	452a30 <_ZSteqIcSt11char_traitsIcE13GameAllocatorIcEEbRKSbIT_T0_T1_EPKS4_>
  44ed40:	e3500000 	cmp	r0, #0	; 0x0
  44ed44:	159f3040 	ldrne	r3, [pc, #64]	; 44ed8c <_ZN8BehaviorC2ERKN4Data8BehaviorE+0x3ec>
  44ed48:	17993003 	ldrne	r3, [r9, r3]
  44ed4c:	15836000 	strne	r6, [r3]
  44ed50:	eaffffa5 	b	44ebec <_ZN8BehaviorC2ERKN4Data8BehaviorE+0x24c>
  44ed54:	00a36af4 	.word	0x00a36af4
  44ed58:	000041b8 	.word	0x000041b8
  44ed5c:	008e8220 	.word	0x008e8220
  44ed60:	00905234 	.word	0x00905234
  44ed64:	00002d50 	.word	0x00002d50
  44ed68:	008e80f0 	.word	0x008e80f0
  44ed6c:	00000d30 	.word	0x00000d30
  44ed70:	008e8074 	.word	0x008e8074
  44ed74:	008e8054 	.word	0x008e8054
  44ed78:	008e8034 	.word	0x008e8034
  44ed7c:	008e8004 	.word	0x008e8004
  44ed80:	008dc928 	.word	0x008dc928
  44ed84:	000005f8 	.word	0x000005f8
  44ed88:	008e7ffc 	.word	0x008e7ffc
  44ed8c:	00000f28 	.word	0x00000f28
