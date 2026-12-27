/* _ZN3GPS13_retrievePathERKN6glitch4core8vector3dIfEERSt6vectorIS3_13GameAllocatorIS3_EEb
 * GPS::_retrievePath(glitch::core::vector3d<float> const&, std::vector<glitch::core::vector3d<float>, GameAllocator<glitch::core::vector3d<float> > >&, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 31789
 * Address: 0x0042bc68  Size: 0x484
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:GPS; source candidate from embedded path
 * Source file candidate: GPS.cpp
 * Section: .text
 * Alias symbol indices: 31789
 * Status: analysis listing
 */

0042bc68 <_ZN3GPS13_retrievePathERKN6glitch4core8vector3dIfEERSt6vectorIS3_13GameAllocatorIS3_EEb>:
  42bc68:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  42bc6c:	ed2d8b04 	vstmdb	sp!, {d8-d9}
  42bc70:	e1a07000 	mov	r7, r0
  42bc74:	e24dd064 	sub	sp, sp, #100	; 0x64
  42bc78:	e1a05003 	mov	r5, r3
  42bc7c:	e1a06001 	mov	r6, r1
  42bc80:	e1a04002 	mov	r4, r2
  42bc84:	eb001346 	bl	4309a4 <_ZN3GPS23_updatePhysicAttributesEv>
  42bc88:	e5973000 	ldr	r3, [r7]
  42bc8c:	e59f83e8 	ldr	r8, [pc, #1000]	; 42c07c <_ZN3GPS13_retrievePathERKN6glitch4core8vector3dIfEERSt6vectorIS3_13GameAllocatorIS3_EEb+0x414>
  42bc90:	e3530000 	cmp	r3, #0	; 0x0
  42bc94:	e08f8008 	add	r8, pc, r8
  42bc98:	0a0000ab 	beq	42bf4c <_ZN3GPS13_retrievePathERKN6glitch4core8vector3dIfEERSt6vectorIS3_13GameAllocatorIS3_EEb+0x2e4>
  42bc9c:	e3e02000 	mvn	r2, #0	; 0x0
  42bca0:	e5832054 	str	r2, [r3, #84]
  42bca4:	e59f33d4 	ldr	r3, [pc, #980]	; 42c080 <_ZN3GPS13_retrievePathERKN6glitch4core8vector3dIfEERSt6vectorIS3_13GameAllocatorIS3_EEb+0x418>
  42bca8:	edd67a01 	flds	s15, [r6, #4]
  42bcac:	edcd7a15 	fsts	s15, [sp, #84]
  42bcb0:	edd67a00 	flds	s15, [r6]
  42bcb4:	edcd7a14 	fsts	s15, [sp, #80]
  42bcb8:	eddf7aed 	flds	s15, [pc, #948]
  42bcbc:	e7983003 	ldr	r3, [r8, r3]
  42bcc0:	edcd7a16 	fsts	s15, [sp, #88]
  42bcc4:	e3a0ac01 	mov	sl, #256	; 0x100
  42bcc8:	e3a0b000 	mov	fp, #0	; 0x0
  42bccc:	e2255001 	eor	r5, r5, #1	; 0x1
  42bcd0:	e593c000 	ldr	ip, [r3]
  42bcd4:	e30038b8 	movw	r3, #2232	; 0x8b8
  42bcd8:	e18c00d3 	ldrd	r0, [ip, r3]
  42bcdc:	e000200a 	and	r2, r0, sl
  42bce0:	e001300b 	and	r3, r1, fp
  42bce4:	e3520c01 	cmp	r2, #256	; 0x100
  42bce8:	0a0000e7 	beq	42c08c <_ZN3GPS13_retrievePathERKN6glitch4core8vector3dIfEERSt6vectorIS3_13GameAllocatorIS3_EEb+0x424>
  42bcec:	e3a06000 	mov	r6, #0	; 0x0
  42bcf0:	e5970000 	ldr	r0, [r7]
  42bcf4:	e1a03006 	mov	r3, r6
  42bcf8:	e1a01006 	mov	r1, r6
  42bcfc:	e3a02001 	mov	r2, #1	; 0x1
  42bd00:	e58dc000 	str	ip, [sp]
  42bd04:	e58d5018 	str	r5, [sp, #24]
  42bd08:	e28dc050 	add	ip, sp, #80	; 0x50
  42bd0c:	e98d1040 	stmib	sp, {r6, ip}
  42bd10:	e3a0cf7d 	mov	ip, #500	; 0x1f4
  42bd14:	e58d600c 	str	r6, [sp, #12]
  42bd18:	e58dc01c 	str	ip, [sp, #28]
  42bd1c:	e58d6010 	str	r6, [sp, #16]
  42bd20:	e58d6014 	str	r6, [sp, #20]
  42bd24:	ebfec339 	bl	3dca10 <_ZN16PhysicAttributes19ComputeShortestPathEiiPKN6glitch4core8vector3dIfEEP11LevelObjectP11TriangleUIDS5_S7_S9_bbi>
  42bd28:	e5970000 	ldr	r0, [r7]
  42bd2c:	e3e03000 	mvn	r3, #0	; 0x0
  42bd30:	e58d305c 	str	r3, [sp, #92]
  42bd34:	e5905058 	ldr	r5, [r0, #88]
  42bd38:	e0855003 	add	r5, r5, r3
  42bd3c:	e1550006 	cmp	r5, r6
  42bd40:	ca000086 	bgt	42bf60 <_ZN3GPS13_retrievePathERKN6glitch4core8vector3dIfEERSt6vectorIS3_13GameAllocatorIS3_EEb+0x2f8>
  42bd44:	e5943000 	ldr	r3, [r4]
  42bd48:	e1550006 	cmp	r5, r6
  42bd4c:	e5843004 	str	r3, [r4, #4]
  42bd50:	ba00007f 	blt	42bf54 <_ZN3GPS13_retrievePathERKN6glitch4core8vector3dIfEERSt6vectorIS3_13GameAllocatorIS3_EEb+0x2ec>
  42bd54:	e59f3328 	ldr	r3, [pc, #808]	; 42c084 <_ZN3GPS13_retrievePathERKN6glitch4core8vector3dIfEERSt6vectorIS3_13GameAllocatorIS3_EEb+0x41c>
  42bd58:	e30a1aab 	movw	r1, #43691	; 0xaaab
  42bd5c:	e3421aaa 	movt	r1, #10922	; 0x2aaa
  42bd60:	e28d2044 	add	r2, sp, #68	; 0x44
  42bd64:	e08f3003 	add	r3, pc, r3
  42bd68:	e58d102c 	str	r1, [sp, #44]
  42bd6c:	e58d3030 	str	r3, [sp, #48]
  42bd70:	e28db038 	add	fp, sp, #56	; 0x38
  42bd74:	e58d2028 	str	r2, [sp, #40]
  42bd78:	e3a09001 	mov	r9, #1	; 0x1
  42bd7c:	ed9f8abd 	flds	s16, [pc, #756]
  42bd80:	e1a0a006 	mov	sl, r6
  42bd84:	ea000009 	b	42bdb0 <_ZN3GPS13_retrievePathERKN6glitch4core8vector3dIfEERSt6vectorIS3_13GameAllocatorIS3_EEb+0x148>
  42bd88:	e3560000 	cmp	r6, #0	; 0x0
  42bd8c:	1dc68a00 	fstsne	s17, [r6]
  42bd90:	1d869a01 	fstsne	s18, [r6, #4]
  42bd94:	1d868a02 	fstsne	s16, [r6, #8]
  42bd98:	15946004 	ldrne	r6, [r4, #4]
  42bd9c:	e286600c 	add	r6, r6, #12	; 0xc
  42bda0:	e5846004 	str	r6, [r4, #4]
  42bda4:	e2455001 	sub	r5, r5, #1	; 0x1
  42bda8:	e155000a 	cmp	r5, sl
  42bdac:	ba000068 	blt	42bf54 <_ZN3GPS13_retrievePathERKN6glitch4core8vector3dIfEERSt6vectorIS3_13GameAllocatorIS3_EEb+0x2ec>
  42bdb0:	e5971000 	ldr	r1, [r7]
  42bdb4:	e1a0000b 	mov	r0, fp
  42bdb8:	e1a02005 	mov	r2, r5
  42bdbc:	e59d3028 	ldr	r3, [sp, #40]
  42bdc0:	ed8d8a11 	fsts	s16, [sp, #68]
  42bdc4:	ed8d8a12 	fsts	s16, [sp, #72]
  42bdc8:	ed8d8a13 	fsts	s16, [sp, #76]
  42bdcc:	e58d9000 	str	r9, [sp]
  42bdd0:	ebfeca98 	bl	3de838 <_ZN16PhysicAttributes10GetPathPosEiN6glitch4core8vector3dIfEEb>
  42bdd4:	e9940140 	ldmib	r4, {r6, r8}
  42bdd8:	eddd8a0e 	flds	s17, [sp, #56]
  42bddc:	ed9d9a0f 	flds	s18, [sp, #60]
  42bde0:	e1560008 	cmp	r6, r8
  42bde4:	1affffe7 	bne	42bd88 <_ZN3GPS13_retrievePathERKN6glitch4core8vector3dIfEERSt6vectorIS3_13GameAllocatorIS3_EEb+0x120>
  42bde8:	e59d2030 	ldr	r2, [sp, #48]
  42bdec:	e1a00004 	mov	r0, r4
  42bdf0:	e1a01009 	mov	r1, r9
  42bdf4:	ebff8139 	bl	40c2e0 <_ZNKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS3_EE12_M_check_lenEjPKc>
  42bdf8:	e5942000 	ldr	r2, [r4]
  42bdfc:	e0622006 	rsb	r2, r2, r6
  42be00:	e1a02142 	asr	r2, r2, #2
  42be04:	e0823102 	add	r3, r2, r2, lsl #2
  42be08:	e0833203 	add	r3, r3, r3, lsl #4
  42be0c:	e0833403 	add	r3, r3, r3, lsl #8
  42be10:	e0833803 	add	r3, r3, r3, lsl #16
  42be14:	e0823083 	add	r3, r2, r3, lsl #1
  42be18:	e3500000 	cmp	r0, #0	; 0x0
  42be1c:	058d0034 	streq	r0, [sp, #52]
  42be20:	01a0c000 	moveq	ip, r0
  42be24:	1a0000a8 	bne	42c0cc <_ZN3GPS13_retrievePathERKN6glitch4core8vector3dIfEERSt6vectorIS3_13GameAllocatorIS3_EEb+0x464>
  42be28:	e0833083 	add	r3, r3, r3, lsl #1
  42be2c:	e09c2103 	adds	r2, ip, r3, lsl #2
  42be30:	1e181a90 	fmrsne	r1, s17
  42be34:	178c1103 	strne	r1, [ip, r3, lsl #2]
  42be38:	1d829a01 	fstsne	s18, [r2, #4]
  42be3c:	1d828a02 	fstsne	s16, [r2, #8]
  42be40:	e5941000 	ldr	r1, [r4]
  42be44:	e1560001 	cmp	r6, r1
  42be48:	01a0800c 	moveq	r8, ip
  42be4c:	0a000016 	beq	42beac <_ZN3GPS13_retrievePathERKN6glitch4core8vector3dIfEERSt6vectorIS3_13GameAllocatorIS3_EEb+0x244>
  42be50:	e1a02001 	mov	r2, r1
  42be54:	e1a0300c 	mov	r3, ip
  42be58:	e3530000 	cmp	r3, #0	; 0x0
  42be5c:	0a000005 	beq	42be78 <_ZN3GPS13_retrievePathERKN6glitch4core8vector3dIfEERSt6vectorIS3_13GameAllocatorIS3_EEb+0x210>
  42be60:	edd27a00 	flds	s15, [r2]
  42be64:	edc37a00 	fsts	s15, [r3]
  42be68:	edd27a01 	flds	s15, [r2, #4]
  42be6c:	edc37a01 	fsts	s15, [r3, #4]
  42be70:	edd27a02 	flds	s15, [r2, #8]
  42be74:	edc37a02 	fsts	s15, [r3, #8]
  42be78:	e282200c 	add	r2, r2, #12	; 0xc
  42be7c:	e283300c 	add	r3, r3, #12	; 0xc
  42be80:	e1580002 	cmp	r8, r2
  42be84:	1afffff3 	bne	42be58 <_ZN3GPS13_retrievePathERKN6glitch4core8vector3dIfEERSt6vectorIS3_13GameAllocatorIS3_EEb+0x1f0>
  42be88:	e281100c 	add	r1, r1, #12	; 0xc
  42be8c:	e59d202c 	ldr	r2, [sp, #44]
  42be90:	e0618008 	rsb	r8, r1, r8
  42be94:	e1a08128 	lsr	r8, r8, #2
  42be98:	e0080892 	mul	r8, r2, r8
  42be9c:	e3c88103 	bic	r8, r8, #-1073741824	; 0xc0000000
  42bea0:	e2888001 	add	r8, r8, #1	; 0x1
  42bea4:	e0888088 	add	r8, r8, r8, lsl #1
  42bea8:	e08c8108 	add	r8, ip, r8, lsl #2
  42beac:	e5941004 	ldr	r1, [r4, #4]
  42beb0:	e288800c 	add	r8, r8, #12	; 0xc
  42beb4:	e1560001 	cmp	r6, r1
  42beb8:	0a000016 	beq	42bf18 <_ZN3GPS13_retrievePathERKN6glitch4core8vector3dIfEERSt6vectorIS3_13GameAllocatorIS3_EEb+0x2b0>
  42bebc:	e1a02006 	mov	r2, r6
  42bec0:	e1a03008 	mov	r3, r8
  42bec4:	e3530000 	cmp	r3, #0	; 0x0
  42bec8:	0a000005 	beq	42bee4 <_ZN3GPS13_retrievePathERKN6glitch4core8vector3dIfEERSt6vectorIS3_13GameAllocatorIS3_EEb+0x27c>
  42becc:	edd27a00 	flds	s15, [r2]
  42bed0:	edc37a00 	fsts	s15, [r3]
  42bed4:	edd27a01 	flds	s15, [r2, #4]
  42bed8:	edc37a01 	fsts	s15, [r3, #4]
  42bedc:	edd27a02 	flds	s15, [r2, #8]
  42bee0:	edc37a02 	fsts	s15, [r3, #8]
  42bee4:	e282200c 	add	r2, r2, #12	; 0xc
  42bee8:	e283300c 	add	r3, r3, #12	; 0xc
  42beec:	e1510002 	cmp	r1, r2
  42bef0:	1afffff3 	bne	42bec4 <_ZN3GPS13_retrievePathERKN6glitch4core8vector3dIfEERSt6vectorIS3_13GameAllocatorIS3_EEb+0x25c>
  42bef4:	e286600c 	add	r6, r6, #12	; 0xc
  42bef8:	e0663001 	rsb	r3, r6, r1
  42befc:	e59d102c 	ldr	r1, [sp, #44]
  42bf00:	e1a03123 	lsr	r3, r3, #2
  42bf04:	e0030391 	mul	r3, r1, r3
  42bf08:	e3c33103 	bic	r3, r3, #-1073741824	; 0xc0000000
  42bf0c:	e2833001 	add	r3, r3, #1	; 0x1
  42bf10:	e0833083 	add	r3, r3, r3, lsl #1
  42bf14:	e0888103 	add	r8, r8, r3, lsl #2
  42bf18:	e5940000 	ldr	r0, [r4]
  42bf1c:	e3500000 	cmp	r0, #0	; 0x0
  42bf20:	0a000003 	beq	42bf34 <_ZN3GPS13_retrievePathERKN6glitch4core8vector3dIfEERSt6vectorIS3_13GameAllocatorIS3_EEb+0x2cc>
  42bf24:	e3a01000 	mov	r1, #0	; 0x0
  42bf28:	e58dc024 	str	ip, [sp, #36]
  42bf2c:	ebfd8113 	bl	38c380 <_Z10CustomFreePvi>
  42bf30:	e59dc024 	ldr	ip, [sp, #36]
  42bf34:	e59d2034 	ldr	r2, [sp, #52]
  42bf38:	e5848004 	str	r8, [r4, #4]
  42bf3c:	e08c3002 	add	r3, ip, r2
  42bf40:	e584c000 	str	ip, [r4]
  42bf44:	e5843008 	str	r3, [r4, #8]
  42bf48:	eaffff95 	b	42bda4 <_ZN3GPS13_retrievePathERKN6glitch4core8vector3dIfEERSt6vectorIS3_13GameAllocatorIS3_EEb+0x13c>
  42bf4c:	e1a00007 	mov	r0, r7
  42bf50:	eb00117c 	bl	430548 <_ZN3GPS5cleanEv>
  42bf54:	e28dd064 	add	sp, sp, #100	; 0x64
  42bf58:	ecbd8b04 	vldmia	sp!, {d8-d9}
  42bf5c:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  42bf60:	e28da05c 	add	sl, sp, #92	; 0x5c
  42bf64:	e1a01006 	mov	r1, r6
  42bf68:	e1a0200a 	mov	r2, sl
  42bf6c:	e59f9114 	ldr	r9, [pc, #276]	; 42c088 <_ZN3GPS13_retrievePathERKN6glitch4core8vector3dIfEERSt6vectorIS3_13GameAllocatorIS3_EEb+0x420>
  42bf70:	ebfec992 	bl	3de5c0 <_ZN16PhysicAttributes18GetPathPosTriangleEiR11TriangleUID>
  42bf74:	e3500000 	cmp	r0, #0	; 0x0
  42bf78:	0a00001c 	beq	42bff0 <_ZN3GPS13_retrievePathERKN6glitch4core8vector3dIfEERSt6vectorIS3_13GameAllocatorIS3_EEb+0x388>
  42bf7c:	e1dd15be 	ldrh	r1, [sp, #94]
  42bf80:	e7982009 	ldr	r2, [r8, r9]
  42bf84:	e5dd305e 	ldrb	r3, [sp, #94]
  42bf88:	e1a011a1 	lsr	r1, r1, #3
  42bf8c:	e592200c 	ldr	r2, [r2, #12]
  42bf90:	e2033007 	and	r3, r3, #7	; 0x7
  42bf94:	e0811181 	add	r1, r1, r1, lsl #3
  42bf98:	e7d20101 	ldrb	r0, [r2, r1, lsl #2]
  42bf9c:	e0822101 	add	r2, r2, r1, lsl #2
  42bfa0:	e1530000 	cmp	r3, r0
  42bfa4:	0a000011 	beq	42bff0 <_ZN3GPS13_retrievePathERKN6glitch4core8vector3dIfEERSt6vectorIS3_13GameAllocatorIS3_EEb+0x388>
  42bfa8:	e5d21004 	ldrb	r1, [r2, #4]
  42bfac:	e1530001 	cmp	r3, r1
  42bfb0:	0a00000e 	beq	42bff0 <_ZN3GPS13_retrievePathERKN6glitch4core8vector3dIfEERSt6vectorIS3_13GameAllocatorIS3_EEb+0x388>
  42bfb4:	e5d21005 	ldrb	r1, [r2, #5]
  42bfb8:	e1530001 	cmp	r3, r1
  42bfbc:	0a00000b 	beq	42bff0 <_ZN3GPS13_retrievePathERKN6glitch4core8vector3dIfEERSt6vectorIS3_13GameAllocatorIS3_EEb+0x388>
  42bfc0:	e5d22001 	ldrb	r2, [r2, #1]
  42bfc4:	e1530002 	cmp	r3, r2
  42bfc8:	0a000008 	beq	42bff0 <_ZN3GPS13_retrievePathERKN6glitch4core8vector3dIfEERSt6vectorIS3_13GameAllocatorIS3_EEb+0x388>
  42bfcc:	e2866001 	add	r6, r6, #1	; 0x1
  42bfd0:	e1550006 	cmp	r5, r6
  42bfd4:	daffff5a 	ble	42bd44 <_ZN3GPS13_retrievePathERKN6glitch4core8vector3dIfEERSt6vectorIS3_13GameAllocatorIS3_EEb+0xdc>
  42bfd8:	e5970000 	ldr	r0, [r7]
  42bfdc:	e1a01006 	mov	r1, r6
  42bfe0:	e1a0200a 	mov	r2, sl
  42bfe4:	ebfec975 	bl	3de5c0 <_ZN16PhysicAttributes18GetPathPosTriangleEiR11TriangleUID>
  42bfe8:	e3500000 	cmp	r0, #0	; 0x0
  42bfec:	1affffe2 	bne	42bf7c <_ZN3GPS13_retrievePathERKN6glitch4core8vector3dIfEERSt6vectorIS3_13GameAllocatorIS3_EEb+0x314>
  42bff0:	e1550006 	cmp	r5, r6
  42bff4:	daffff52 	ble	42bd44 <_ZN3GPS13_retrievePathERKN6glitch4core8vector3dIfEERSt6vectorIS3_13GameAllocatorIS3_EEb+0xdc>
  42bff8:	e59f9088 	ldr	r9, [pc, #136]	; 42c088 <_ZN3GPS13_retrievePathERKN6glitch4core8vector3dIfEERSt6vectorIS3_13GameAllocatorIS3_EEb+0x420>
  42bffc:	e1a01005 	mov	r1, r5
  42c000:	e5970000 	ldr	r0, [r7]
  42c004:	e1a0200a 	mov	r2, sl
  42c008:	ebfec96c 	bl	3de5c0 <_ZN16PhysicAttributes18GetPathPosTriangleEiR11TriangleUID>
  42c00c:	e3500000 	cmp	r0, #0	; 0x0
  42c010:	0affff4b 	beq	42bd44 <_ZN3GPS13_retrievePathERKN6glitch4core8vector3dIfEERSt6vectorIS3_13GameAllocatorIS3_EEb+0xdc>
  42c014:	e1dd15be 	ldrh	r1, [sp, #94]
  42c018:	e7982009 	ldr	r2, [r8, r9]
  42c01c:	e5dd305e 	ldrb	r3, [sp, #94]
  42c020:	e1a011a1 	lsr	r1, r1, #3
  42c024:	e592200c 	ldr	r2, [r2, #12]
  42c028:	e2033007 	and	r3, r3, #7	; 0x7
  42c02c:	e0811181 	add	r1, r1, r1, lsl #3
  42c030:	e7d20101 	ldrb	r0, [r2, r1, lsl #2]
  42c034:	e0822101 	add	r2, r2, r1, lsl #2
  42c038:	e1530000 	cmp	r3, r0
  42c03c:	0affff40 	beq	42bd44 <_ZN3GPS13_retrievePathERKN6glitch4core8vector3dIfEERSt6vectorIS3_13GameAllocatorIS3_EEb+0xdc>
  42c040:	e5d21004 	ldrb	r1, [r2, #4]
  42c044:	e1530001 	cmp	r3, r1
  42c048:	0affff3d 	beq	42bd44 <_ZN3GPS13_retrievePathERKN6glitch4core8vector3dIfEERSt6vectorIS3_13GameAllocatorIS3_EEb+0xdc>
  42c04c:	e5d21005 	ldrb	r1, [r2, #5]
  42c050:	e1530001 	cmp	r3, r1
  42c054:	0affff3a 	beq	42bd44 <_ZN3GPS13_retrievePathERKN6glitch4core8vector3dIfEERSt6vectorIS3_13GameAllocatorIS3_EEb+0xdc>
  42c058:	e5d22001 	ldrb	r2, [r2, #1]
  42c05c:	e1530002 	cmp	r3, r2
  42c060:	0affff37 	beq	42bd44 <_ZN3GPS13_retrievePathERKN6glitch4core8vector3dIfEERSt6vectorIS3_13GameAllocatorIS3_EEb+0xdc>
  42c064:	e2455001 	sub	r5, r5, #1	; 0x1
  42c068:	e1550006 	cmp	r5, r6
  42c06c:	0affff34 	beq	42bd44 <_ZN3GPS13_retrievePathERKN6glitch4core8vector3dIfEERSt6vectorIS3_13GameAllocatorIS3_EEb+0xdc>
  42c070:	eaffffe1 	b	42bffc <_ZN3GPS13_retrievePathERKN6glitch4core8vector3dIfEERSt6vectorIS3_13GameAllocatorIS3_EEb+0x394>
  42c074:	497423f0 	.word	0x497423f0
  42c078:	00000000 	.word	0x00000000
  42c07c:	00a59810 	.word	0x00a59810
  42c080:	00003748 	.word	0x00003748
  42c084:	008fe138 	.word	0x008fe138
  42c088:	00004680 	.word	0x00004680
  42c08c:	e3530000 	cmp	r3, #0	; 0x0
  42c090:	1affff15 	bne	42bcec <_ZN3GPS13_retrievePathERKN6glitch4core8vector3dIfEERSt6vectorIS3_13GameAllocatorIS3_EEb+0x84>
  42c094:	e3a0a502 	mov	sl, #8388608	; 0x800000
  42c098:	e3a0b000 	mov	fp, #0	; 0x0
  42c09c:	e000200a 	and	r2, r0, sl
  42c0a0:	e001300b 	and	r3, r1, fp
  42c0a4:	e3520502 	cmp	r2, #8388608	; 0x800000
  42c0a8:	1affff0f 	bne	42bcec <_ZN3GPS13_retrievePathERKN6glitch4core8vector3dIfEERSt6vectorIS3_13GameAllocatorIS3_EEb+0x84>
  42c0ac:	e3530000 	cmp	r3, #0	; 0x0
  42c0b0:	1affff0d 	bne	42bcec <_ZN3GPS13_retrievePathERKN6glitch4core8vector3dIfEERSt6vectorIS3_13GameAllocatorIS3_EEb+0x84>
  42c0b4:	e1a0000c 	mov	r0, ip
  42c0b8:	e59c3000 	ldr	r3, [ip]
  42c0bc:	e1a0e00f 	mov	lr, pc
  42c0c0:	e593f140 	ldr	pc, [r3, #320]
  42c0c4:	e1a0c000 	mov	ip, r0
  42c0c8:	eaffff07 	b	42bcec <_ZN3GPS13_retrievePathERKN6glitch4core8vector3dIfEERSt6vectorIS3_13GameAllocatorIS3_EEb+0x84>
  42c0cc:	e0800080 	add	r0, r0, r0, lsl #1
  42c0d0:	e58d3024 	str	r3, [sp, #36]
  42c0d4:	e1a00100 	lsl	r0, r0, #2
  42c0d8:	e58d0034 	str	r0, [sp, #52]
  42c0dc:	ebfd80a1 	bl	38c368 <_Z11CustomAllocj>
  42c0e0:	e59d3024 	ldr	r3, [sp, #36]
  42c0e4:	e1a0c000 	mov	ip, r0
  42c0e8:	eaffff4e 	b	42be28 <_ZN3GPS13_retrievePathERKN6glitch4core8vector3dIfEERSt6vectorIS3_13GameAllocatorIS3_EEb+0x1c0>
