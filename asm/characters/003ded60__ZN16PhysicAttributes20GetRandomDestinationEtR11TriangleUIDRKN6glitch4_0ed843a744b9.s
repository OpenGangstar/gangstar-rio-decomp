/* _ZN16PhysicAttributes20GetRandomDestinationEtR11TriangleUIDRKN6glitch4core8vector3dIfEEffb
 * PhysicAttributes::GetRandomDestination(unsigned short, TriangleUID&, glitch::core::vector3d<float> const&, float, float, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 30724
 * Address: 0x003ded60  Size: 0x884
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:PhysicAttributes; source candidate from embedded path
 * Source file candidate: PhysicAttributes.cpp
 * Section: .text
 * Alias symbol indices: 30724
 * Status: analysis listing
 */

003ded60 <_ZN16PhysicAttributes20GetRandomDestinationEtR11TriangleUIDRKN6glitch4core8vector3dIfEEffb>:
  3ded60:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  3ded64:	ed2d8b0a 	vstmdb	sp!, {d8-d12}
  3ded68:	e24dd094 	sub	sp, sp, #148	; 0x94
  3ded6c:	ed9d7a38 	flds	s14, [sp, #224]
  3ded70:	eddd7a39 	flds	s15, [sp, #228]
  3ded74:	ee678a07 	fmuls	s17, s14, s14
  3ded78:	e5dd90e8 	ldrb	r9, [sp, #232]
  3ded7c:	e1a06003 	mov	r6, r3
  3ded80:	e58d0038 	str	r0, [sp, #56]
  3ded84:	e3590000 	cmp	r9, #0	; 0x0
  3ded88:	e59f0364 	ldr	r0, [pc, #868]	; 3df0f4 <_ZN16PhysicAttributes20GetRandomDestinationEtR11TriangleUIDRKN6glitch4core8vector3dIfEEffb+0x394>
  3ded8c:	e58d1024 	str	r1, [sp, #36]
  3ded90:	e08f0000 	add	r0, pc, r0
  3ded94:	e58d201c 	str	r2, [sp, #28]
  3ded98:	e58d0010 	str	r0, [sp, #16]
  3ded9c:	ee679aa7 	fmuls	s19, s15, s15
  3deda0:	eef67a00 	fconsts	s15, #96
  3deda4:	ee387aa9 	fadds	s14, s17, s19
  3deda8:	ee279a27 	fmuls	s18, s14, s15
  3dedac:	1a000116 	bne	3df20c <_ZN16PhysicAttributes20GetRandomDestinationEtR11TriangleUIDRKN6glitch4core8vector3dIfEEffb+0x4ac>
  3dedb0:	e59f1344 	ldr	r1, [pc, #836]	; 3df0fc <_ZN16PhysicAttributes20GetRandomDestinationEtR11TriangleUIDRKN6glitch4core8vector3dIfEEffb+0x39c>
  3dedb4:	e3083e39 	movw	r3, #36409	; 0x8e39
  3dedb8:	e34338e3 	movt	r3, #14563	; 0x38e3
  3dedbc:	e58d9058 	str	r9, [sp, #88]
  3dedc0:	e58d905c 	str	r9, [sp, #92]
  3dedc4:	e7902001 	ldr	r2, [r0, r1]
  3dedc8:	e58d1014 	str	r1, [sp, #20]
  3dedcc:	e58d9060 	str	r9, [sp, #96]
  3dedd0:	e592100c 	ldr	r1, [r2, #12]
  3dedd4:	e5920010 	ldr	r0, [r2, #16]
  3dedd8:	e0610000 	rsb	r0, r1, r0
  3deddc:	e1a02140 	asr	r2, r0, #2
  3dede0:	e0030293 	mul	r3, r3, r2
  3dede4:	e3530000 	cmp	r3, #0	; 0x0
  3dede8:	0a0001f5 	beq	3df5c4 <_ZN16PhysicAttributes20GetRandomDestinationEtR11TriangleUIDRKN6glitch4core8vector3dIfEEffb+0x864>
  3dedec:	ed9faac4 	flds	s20, [pc, #784]
  3dedf0:	eef0aa4a 	fcpys	s21, s20
  3dedf4:	e3062db7 	movw	r2, #28087	; 0x6db7
  3dedf8:	e59f32f8 	ldr	r3, [pc, #760]	; 3df0f8 <_ZN16PhysicAttributes20GetRandomDestinationEtR11TriangleUIDRKN6glitch4core8vector3dIfEEffb+0x398>
  3dedfc:	e34b26db 	movt	r2, #46811	; 0xb6db
  3dee00:	e58d2020 	str	r2, [sp, #32]
  3dee04:	e1a02009 	mov	r2, r9
  3dee08:	e08f3003 	add	r3, pc, r3
  3dee0c:	eeb0ba4a 	fcpys	s22, s20
  3dee10:	e58d3034 	str	r3, [sp, #52]
  3dee14:	e58d902c 	str	r9, [sp, #44]
  3dee18:	e28d3058 	add	r3, sp, #88	; 0x58
  3dee1c:	ed9f8ab9 	flds	s16, [pc, #740]
  3dee20:	e58d3030 	str	r3, [sp, #48]
  3dee24:	e0822182 	add	r2, r2, r2, lsl #3
  3dee28:	e59d4020 	ldr	r4, [sp, #32]
  3dee2c:	e1a02102 	lsl	r2, r2, #2
  3dee30:	e58d200c 	str	r2, [sp, #12]
  3dee34:	e0812002 	add	r2, r1, r2
  3dee38:	e592c00c 	ldr	ip, [r2, #12]
  3dee3c:	e5923008 	ldr	r3, [r2, #8]
  3dee40:	e063c00c 	rsb	ip, r3, ip
  3dee44:	e1a0e14c 	asr	lr, ip, #2
  3dee48:	e00e0e94 	mul	lr, r4, lr
  3dee4c:	e35e0000 	cmp	lr, #0	; 0x0
  3dee50:	0a000076 	beq	3df030 <_ZN16PhysicAttributes20GetRandomDestinationEtR11TriangleUIDRKN6glitch4core8vector3dIfEEffb+0x2d0>
  3dee54:	e3a0e000 	mov	lr, #0	; 0x0
  3dee58:	e28d0064 	add	r0, sp, #100	; 0x64
  3dee5c:	e1a0a00e 	mov	sl, lr
  3dee60:	e58d0018 	str	r0, [sp, #24]
  3dee64:	ea000006 	b	3dee84 <_ZN16PhysicAttributes20GetRandomDestinationEtR11TriangleUIDRKN6glitch4core8vector3dIfEEffb+0x124>
  3dee68:	e59d4020 	ldr	r4, [sp, #32]
  3dee6c:	e1a0014c 	asr	r0, ip, #2
  3dee70:	e28aa001 	add	sl, sl, #1	; 0x1
  3dee74:	e1a0e00a 	mov	lr, sl
  3dee78:	e0000094 	mul	r0, r4, r0
  3dee7c:	e15a0000 	cmp	sl, r0
  3dee80:	2a000065 	bcs	3df01c <_ZN16PhysicAttributes20GetRandomDestinationEtR11TriangleUIDRKN6glitch4core8vector3dIfEEffb+0x2bc>
  3dee84:	e59d4024 	ldr	r4, [sp, #36]
  3dee88:	e7d20004 	ldrb	r0, [r2, r4]
  3dee8c:	e15a0000 	cmp	sl, r0
  3dee90:	1afffff4 	bne	3dee68 <_ZN16PhysicAttributes20GetRandomDestinationEtR11TriangleUIDRKN6glitch4core8vector3dIfEEffb+0x108>
  3dee94:	e1a0828e 	lsl	r8, lr, #5
  3dee98:	e048810e 	sub	r8, r8, lr, lsl #2
  3dee9c:	e0830008 	add	r0, r3, r8
  3deea0:	e793e008 	ldr	lr, [r3, r8]
  3deea4:	e5900004 	ldr	r0, [r0, #4]
  3deea8:	e06e0000 	rsb	r0, lr, r0
  3deeac:	e1b002a0 	lsrs	r0, r0, #5
  3deeb0:	0affffec 	beq	3dee68 <_ZN16PhysicAttributes20GetRandomDestinationEtR11TriangleUIDRKN6glitch4core8vector3dIfEEffb+0x108>
  3deeb4:	e3a04000 	mov	r4, #0	; 0x0
  3deeb8:	e28d3088 	add	r3, sp, #136	; 0x88
  3deebc:	e20ab007 	and	fp, sl, #7	; 0x7
  3deec0:	e58da028 	str	sl, [sp, #40]
  3deec4:	e1a05004 	mov	r5, r4
  3deec8:	e1a0a003 	mov	sl, r3
  3deecc:	ea00001b 	b	3def40 <_ZN16PhysicAttributes20GetRandomDestinationEtR11TriangleUIDRKN6glitch4core8vector3dIfEEffb+0x1e0>
  3deed0:	ee777ac9 	fsubs	s15, s15, s18
  3deed4:	eef07ae7 	fabss	s15, s15
  3deed8:	eeb48ae7 	fcmpes	s16, s15
  3deedc:	eef1fa10 	fmstat
  3deee0:	da000005 	ble	3deefc <_ZN16PhysicAttributes20GetRandomDestinationEtR11TriangleUIDRKN6glitch4core8vector3dIfEEffb+0x19c>
  3deee4:	eeb0aa45 	fcpys	s20, s10
  3deee8:	e59d101c 	ldr	r1, [sp, #28]
  3deeec:	e5817000 	str	r7, [r1]
  3deef0:	eef0aa65 	fcpys	s21, s11
  3deef4:	eeb0ba46 	fcpys	s22, s12
  3deef8:	eeb08a67 	fcpys	s16, s15
  3deefc:	e59dc010 	ldr	ip, [sp, #16]
  3def00:	e2844001 	add	r4, r4, #1	; 0x1
  3def04:	e59d2014 	ldr	r2, [sp, #20]
  3def08:	e2855001 	add	r5, r5, #1	; 0x1
  3def0c:	e59d000c 	ldr	r0, [sp, #12]
  3def10:	e1a04884 	lsl	r4, r4, #17
  3def14:	e79c3002 	ldr	r3, [ip, r2]
  3def18:	e1a048a4 	lsr	r4, r4, #17
  3def1c:	e593100c 	ldr	r1, [r3, #12]
  3def20:	e0812000 	add	r2, r1, r0
  3def24:	e5923008 	ldr	r3, [r2, #8]
  3def28:	e083c008 	add	ip, r3, r8
  3def2c:	e7930008 	ldr	r0, [r3, r8]
  3def30:	e59cc004 	ldr	ip, [ip, #4]
  3def34:	e060000c 	rsb	r0, r0, ip
  3def38:	e15502c0 	cmp	r5, r0, asr #5
  3def3c:	2a00002c 	bcs	3deff4 <_ZN16PhysicAttributes20GetRandomDestinationEtR11TriangleUIDRKN6glitch4core8vector3dIfEEffb+0x294>
  3def40:	e5dd208c 	ldrb	r2, [sp, #140]
  3def44:	e1a0100a 	mov	r1, sl
  3def48:	e5dd308e 	ldrb	r3, [sp, #142]
  3def4c:	e3822001 	orr	r2, r2, #1	; 0x1
  3def50:	e5cd208c 	strb	r2, [sp, #140]
  3def54:	e7c2301b 	bfi	r3, fp, #0, #3
  3def58:	e1dd28bc 	ldrh	r2, [sp, #140]
  3def5c:	e5cd308e 	strb	r3, [sp, #142]
  3def60:	e1dd38be 	ldrh	r3, [sp, #142]
  3def64:	e7cf2094 	bfi	r2, r4, #1, #15
  3def68:	e1cd28bc 	strh	r2, [sp, #140]
  3def6c:	e7cf3199 	bfi	r3, r9, #3, #13
  3def70:	e1cd38be 	strh	r3, [sp, #142]
  3def74:	e59d708c 	ldr	r7, [sp, #140]
  3def78:	e59d0018 	ldr	r0, [sp, #24]
  3def7c:	e58d7088 	str	r7, [sp, #136]
  3def80:	ebffe180 	bl	3d7588 <_ZN16PhysicAttributes12GetTriCenterE11TriangleUID>
  3def84:	eddd5a1a 	flds	s11, [sp, #104]
  3def88:	edd67a01 	flds	s15, [r6, #4]
  3def8c:	ee757ae7 	fsubs	s15, s11, s15
  3def90:	ed9d5a19 	flds	s10, [sp, #100]
  3def94:	edd66a00 	flds	s13, [r6]
  3def98:	ed9d6a1b 	flds	s12, [sp, #108]
  3def9c:	ed967a02 	flds	s14, [r6, #8]
  3defa0:	ee677aa7 	fmuls	s15, s15, s15
  3defa4:	ee756a66 	fsubs	s13, s10, s13
  3defa8:	ee467aa6 	fmacs	s15, s13, s13
  3defac:	ee367a47 	fsubs	s14, s12, s14
  3defb0:	ee477a07 	fmacs	s15, s14, s14
  3defb4:	eef48ae7 	fcmpes	s17, s15
  3defb8:	eef1fa10 	fmstat
  3defbc:	8affffc3 	bhi	3deed0 <_ZN16PhysicAttributes20GetRandomDestinationEtR11TriangleUIDRKN6glitch4core8vector3dIfEEffb+0x170>
  3defc0:	eef49ae7 	fcmpes	s19, s15
  3defc4:	eef1fa10 	fmstat
  3defc8:	baffffc0 	blt	3deed0 <_ZN16PhysicAttributes20GetRandomDestinationEtR11TriangleUIDRKN6glitch4core8vector3dIfEEffb+0x170>
  3defcc:	e59d305c 	ldr	r3, [sp, #92]
  3defd0:	e59d2060 	ldr	r2, [sp, #96]
  3defd4:	e1530002 	cmp	r3, r2
  3defd8:	0a00004b 	beq	3df10c <_ZN16PhysicAttributes20GetRandomDestinationEtR11TriangleUIDRKN6glitch4core8vector3dIfEEffb+0x3ac>
  3defdc:	e3530000 	cmp	r3, #0	; 0x0
  3defe0:	15837000 	strne	r7, [r3]
  3defe4:	159d305c 	ldrne	r3, [sp, #92]
  3defe8:	e2833004 	add	r3, r3, #4	; 0x4
  3defec:	e58d305c 	str	r3, [sp, #92]
  3deff0:	eaffffc1 	b	3deefc <_ZN16PhysicAttributes20GetRandomDestinationEtR11TriangleUIDRKN6glitch4core8vector3dIfEEffb+0x19c>
  3deff4:	e592c00c 	ldr	ip, [r2, #12]
  3deff8:	e59d4020 	ldr	r4, [sp, #32]
  3deffc:	e063c00c 	rsb	ip, r3, ip
  3df000:	e59da028 	ldr	sl, [sp, #40]
  3df004:	e1a0014c 	asr	r0, ip, #2
  3df008:	e28aa001 	add	sl, sl, #1	; 0x1
  3df00c:	e1a0e00a 	mov	lr, sl
  3df010:	e0000094 	mul	r0, r4, r0
  3df014:	e15a0000 	cmp	sl, r0
  3df018:	3affff99 	bcc	3dee84 <_ZN16PhysicAttributes20GetRandomDestinationEtR11TriangleUIDRKN6glitch4core8vector3dIfEEffb+0x124>
  3df01c:	e59d0010 	ldr	r0, [sp, #16]
  3df020:	e59dc014 	ldr	ip, [sp, #20]
  3df024:	e790300c 	ldr	r3, [r0, ip]
  3df028:	e5930010 	ldr	r0, [r3, #16]
  3df02c:	e0610000 	rsb	r0, r1, r0
  3df030:	e3083e39 	movw	r3, #36409	; 0x8e39
  3df034:	e1a02140 	asr	r2, r0, #2
  3df038:	e34338e3 	movt	r3, #14563	; 0x38e3
  3df03c:	e59d402c 	ldr	r4, [sp, #44]
  3df040:	e2899001 	add	r9, r9, #1	; 0x1
  3df044:	e0030293 	mul	r3, r3, r2
  3df048:	e2844001 	add	r4, r4, #1	; 0x1
  3df04c:	e1a09989 	lsl	r9, r9, #19
  3df050:	e58d402c 	str	r4, [sp, #44]
  3df054:	e1a02004 	mov	r2, r4
  3df058:	e1530004 	cmp	r3, r4
  3df05c:	e1a099a9 	lsr	r9, r9, #19
  3df060:	8affff6f 	bhi	3dee24 <_ZN16PhysicAttributes20GetRandomDestinationEtR11TriangleUIDRKN6glitch4core8vector3dIfEEffb+0xc4>
  3df064:	e59d5058 	ldr	r5, [sp, #88]
  3df068:	e59d705c 	ldr	r7, [sp, #92]
  3df06c:	e1550007 	cmp	r5, r7
  3df070:	0a000157 	beq	3df5d4 <_ZN16PhysicAttributes20GetRandomDestinationEtR11TriangleUIDRKN6glitch4core8vector3dIfEEffb+0x874>
  3df074:	e2856004 	add	r6, r5, #4	; 0x4
  3df078:	e1570006 	cmp	r7, r6
  3df07c:	0a00000c 	beq	3df0b4 <_ZN16PhysicAttributes20GetRandomDestinationEtR11TriangleUIDRKN6glitch4core8vector3dIfEEffb+0x354>
  3df080:	e3a04004 	mov	r4, #4	; 0x4
  3df084:	ebfe4917 	bl	3714e8 <_ZN3glf11GlobalsBaseD1Ev-0x60>
  3df088:	e1a01144 	asr	r1, r4, #2
  3df08c:	e2811001 	add	r1, r1, #1	; 0x1
  3df090:	ebfe895d 	bl	38160c <__aeabi_idivmod>
  3df094:	e7953004 	ldr	r3, [r5, r4]
  3df098:	e2844004 	add	r4, r4, #4	; 0x4
  3df09c:	e7952101 	ldr	r2, [r5, r1, lsl #2]
  3df0a0:	e4862004 	str	r2, [r6], #4
  3df0a4:	e1570006 	cmp	r7, r6
  3df0a8:	e7853101 	str	r3, [r5, r1, lsl #2]
  3df0ac:	1afffff4 	bne	3df084 <_ZN16PhysicAttributes20GetRandomDestinationEtR11TriangleUIDRKN6glitch4core8vector3dIfEEffb+0x324>
  3df0b0:	e59d5058 	ldr	r5, [sp, #88]
  3df0b4:	e5953000 	ldr	r3, [r5]
  3df0b8:	e28d1090 	add	r1, sp, #144	; 0x90
  3df0bc:	e59d0038 	ldr	r0, [sp, #56]
  3df0c0:	e521300c 	str	r3, [r1, #-12]!
  3df0c4:	e59d201c 	ldr	r2, [sp, #28]
  3df0c8:	e5823000 	str	r3, [r2]
  3df0cc:	ebffe12d 	bl	3d7588 <_ZN16PhysicAttributes12GetTriCenterE11TriangleUID>
  3df0d0:	e59d0058 	ldr	r0, [sp, #88]
  3df0d4:	e3500000 	cmp	r0, #0	; 0x0
  3df0d8:	0a000001 	beq	3df0e4 <_ZN16PhysicAttributes20GetRandomDestinationEtR11TriangleUIDRKN6glitch4core8vector3dIfEEffb+0x384>
  3df0dc:	e3a01000 	mov	r1, #0	; 0x0
  3df0e0:	ebfeb4a6 	bl	38c380 <_Z10CustomFreePvi>
  3df0e4:	e59d0038 	ldr	r0, [sp, #56]
  3df0e8:	e28dd094 	add	sp, sp, #148	; 0x94
  3df0ec:	ecbd8b0a 	vldmia	sp!, {d8-d12}
  3df0f0:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  3df0f4:	00aa6714 	.word	0x00aa6714
  3df0f8:	0094b094 	.word	0x0094b094
  3df0fc:	00004680 	.word	0x00004680
  3df100:	47bf6800 	.word	0x47bf6800
  3df104:	00000000 	.word	0x00000000
  3df108:	7f7fffff 	.word	0x7f7fffff
  3df10c:	e3a01001 	mov	r1, #1	; 0x1
  3df110:	e59d2034 	ldr	r2, [sp, #52]
  3df114:	e59d0030 	ldr	r0, [sp, #48]
  3df118:	e58d3004 	str	r3, [sp, #4]
  3df11c:	eb00bc2a 	bl	40e1cc <_ZNKSt6vectorI11TriangleUID13GameAllocatorIS0_EE12_M_check_lenEjPKc>
  3df120:	e59d2058 	ldr	r2, [sp, #88]
  3df124:	e59d3004 	ldr	r3, [sp, #4]
  3df128:	e0622003 	rsb	r2, r2, r3
  3df12c:	e1a01142 	asr	r1, r2, #2
  3df130:	e3500000 	cmp	r0, #0	; 0x0
  3df134:	01a0c000 	moveq	ip, r0
  3df138:	058dc03c 	streq	ip, [sp, #60]
  3df13c:	1a000117 	bne	3df5a0 <_ZN16PhysicAttributes20GetRandomDestinationEtR11TriangleUIDRKN6glitch4core8vector3dIfEEffb+0x840>
  3df140:	e08c2101 	add	r2, ip, r1, lsl #2
  3df144:	e3520000 	cmp	r2, #0	; 0x0
  3df148:	178c7101 	strne	r7, [ip, r1, lsl #2]
  3df14c:	e59d0058 	ldr	r0, [sp, #88]
  3df150:	e1530000 	cmp	r3, r0
  3df154:	01a0100c 	moveq	r1, ip
  3df158:	0a00000c 	beq	3df190 <_ZN16PhysicAttributes20GetRandomDestinationEtR11TriangleUIDRKN6glitch4core8vector3dIfEEffb+0x430>
  3df15c:	e2802004 	add	r2, r0, #4	; 0x4
  3df160:	e3a01000 	mov	r1, #0	; 0x0
  3df164:	e0622003 	rsb	r2, r2, r3
  3df168:	e3c22003 	bic	r2, r2, #3	; 0x3
  3df16c:	e282e004 	add	lr, r2, #4	; 0x4
  3df170:	e08c2001 	add	r2, ip, r1
  3df174:	e3520000 	cmp	r2, #0	; 0x0
  3df178:	17902001 	ldrne	r2, [r0, r1]
  3df17c:	178c2001 	strne	r2, [ip, r1]
  3df180:	e2811004 	add	r1, r1, #4	; 0x4
  3df184:	e151000e 	cmp	r1, lr
  3df188:	1afffff8 	bne	3df170 <_ZN16PhysicAttributes20GetRandomDestinationEtR11TriangleUIDRKN6glitch4core8vector3dIfEEffb+0x410>
  3df18c:	e08c1001 	add	r1, ip, r1
  3df190:	e59d005c 	ldr	r0, [sp, #92]
  3df194:	e2817004 	add	r7, r1, #4	; 0x4
  3df198:	e1530000 	cmp	r3, r0
  3df19c:	0a00000d 	beq	3df1d8 <_ZN16PhysicAttributes20GetRandomDestinationEtR11TriangleUIDRKN6glitch4core8vector3dIfEEffb+0x478>
  3df1a0:	e1a02003 	mov	r2, r3
  3df1a4:	e1a01007 	mov	r1, r7
  3df1a8:	e3510000 	cmp	r1, #0	; 0x0
  3df1ac:	1592e000 	ldrne	lr, [r2]
  3df1b0:	e2822004 	add	r2, r2, #4	; 0x4
  3df1b4:	1581e000 	strne	lr, [r1]
  3df1b8:	e1500002 	cmp	r0, r2
  3df1bc:	e2811004 	add	r1, r1, #4	; 0x4
  3df1c0:	1afffff8 	bne	3df1a8 <_ZN16PhysicAttributes20GetRandomDestinationEtR11TriangleUIDRKN6glitch4core8vector3dIfEEffb+0x448>
  3df1c4:	e2833004 	add	r3, r3, #4	; 0x4
  3df1c8:	e0633000 	rsb	r3, r3, r0
  3df1cc:	e3c33003 	bic	r3, r3, #3	; 0x3
  3df1d0:	e2833004 	add	r3, r3, #4	; 0x4
  3df1d4:	e0877003 	add	r7, r7, r3
  3df1d8:	e59d0058 	ldr	r0, [sp, #88]
  3df1dc:	e3500000 	cmp	r0, #0	; 0x0
  3df1e0:	0a000003 	beq	3df1f4 <_ZN16PhysicAttributes20GetRandomDestinationEtR11TriangleUIDRKN6glitch4core8vector3dIfEEffb+0x494>
  3df1e4:	e3a01000 	mov	r1, #0	; 0x0
  3df1e8:	e58dc008 	str	ip, [sp, #8]
  3df1ec:	ebfeb463 	bl	38c380 <_Z10CustomFreePvi>
  3df1f0:	e59dc008 	ldr	ip, [sp, #8]
  3df1f4:	e59d003c 	ldr	r0, [sp, #60]
  3df1f8:	e58d705c 	str	r7, [sp, #92]
  3df1fc:	e08c3000 	add	r3, ip, r0
  3df200:	e58dc058 	str	ip, [sp, #88]
  3df204:	e58d3060 	str	r3, [sp, #96]
  3df208:	eaffff3b 	b	3deefc <_ZN16PhysicAttributes20GetRandomDestinationEtR11TriangleUIDRKN6glitch4core8vector3dIfEEffb+0x19c>
  3df20c:	e51f3118 	ldr	r3, [pc, #-280]	; 3df0fc <_ZN16PhysicAttributes20GetRandomDestinationEtR11TriangleUIDRKN6glitch4core8vector3dIfEEffb+0x39c>
  3df210:	e3082e39 	movw	r2, #36409	; 0x8e39
  3df214:	e34328e3 	movt	r2, #14563	; 0x38e3
  3df218:	e58d3014 	str	r3, [sp, #20]
  3df21c:	e3a03000 	mov	r3, #0	; 0x0
  3df220:	e59d4014 	ldr	r4, [sp, #20]
  3df224:	e58d3058 	str	r3, [sp, #88]
  3df228:	e58d305c 	str	r3, [sp, #92]
  3df22c:	e7901004 	ldr	r1, [r0, r4]
  3df230:	e58d3060 	str	r3, [sp, #96]
  3df234:	e58d3080 	str	r3, [sp, #128]
  3df238:	e5917010 	ldr	r7, [r1, #16]
  3df23c:	e591100c 	ldr	r1, [r1, #12]
  3df240:	e0617007 	rsb	r7, r1, r7
  3df244:	e1a07147 	asr	r7, r7, #2
  3df248:	e0070792 	mul	r7, r2, r7
  3df24c:	e1570003 	cmp	r7, r3
  3df250:	d28d0058 	addle	r0, sp, #88	; 0x58
  3df254:	d58d000c 	strle	r0, [sp, #12]
  3df258:	da000044 	ble	3df370 <_ZN16PhysicAttributes20GetRandomDestinationEtR11TriangleUIDRKN6glitch4core8vector3dIfEEffb+0x610>
  3df25c:	e28d9080 	add	r9, sp, #128	; 0x80
  3df260:	e58d6020 	str	r6, [sp, #32]
  3df264:	e58d9018 	str	r9, [sp, #24]
  3df268:	e28d2058 	add	r2, sp, #88	; 0x58
  3df26c:	e59db024 	ldr	fp, [sp, #36]
  3df270:	e28d804c 	add	r8, sp, #76	; 0x4c
  3df274:	e59d6010 	ldr	r6, [sp, #16]
  3df278:	e28da07c 	add	sl, sp, #124	; 0x7c
  3df27c:	e59d9014 	ldr	r9, [sp, #20]
  3df280:	ed1f8a62 	flds	s16, [pc, #-392]
  3df284:	e58d200c 	str	r2, [sp, #12]
  3df288:	e1a02003 	mov	r2, r3
  3df28c:	e0822182 	add	r2, r2, r2, lsl #3
  3df290:	e0812102 	add	r2, r1, r2, lsl #2
  3df294:	e7d2400b 	ldrb	r4, [r2, fp]
  3df298:	e35400fe 	cmp	r4, #254	; 0xfe
  3df29c:	0a00002b 	beq	3df350 <_ZN16PhysicAttributes20GetRandomDestinationEtR11TriangleUIDRKN6glitch4core8vector3dIfEEffb+0x5f0>
  3df2a0:	ebfe4890 	bl	3714e8 <_ZN3glf11GlobalsBaseD1Ev-0x60>
  3df2a4:	e59d5080 	ldr	r5, [sp, #128]
  3df2a8:	e7962009 	ldr	r2, [r6, r9]
  3df2ac:	e1a03284 	lsl	r3, r4, #5
  3df2b0:	e0851185 	add	r1, r5, r5, lsl #3
  3df2b4:	e0433104 	sub	r3, r3, r4, lsl #2
  3df2b8:	e592200c 	ldr	r2, [r2, #12]
  3df2bc:	e0822101 	add	r2, r2, r1, lsl #2
  3df2c0:	e5922008 	ldr	r2, [r2, #8]
  3df2c4:	e0821003 	add	r1, r2, r3
  3df2c8:	e7923003 	ldr	r3, [r2, r3]
  3df2cc:	e5912004 	ldr	r2, [r1, #4]
  3df2d0:	e0633002 	rsb	r3, r3, r2
  3df2d4:	e1a012c3 	asr	r1, r3, #5
  3df2d8:	ebfe888e 	bl	381518 <__aeabi_uidivmod>
  3df2dc:	e5dd207c 	ldrb	r2, [sp, #124]
  3df2e0:	e5dd307e 	ldrb	r3, [sp, #126]
  3df2e4:	e1a00008 	mov	r0, r8
  3df2e8:	e3822001 	orr	r2, r2, #1	; 0x1
  3df2ec:	e5cd207c 	strb	r2, [sp, #124]
  3df2f0:	e7c23014 	bfi	r3, r4, #0, #3
  3df2f4:	e5cd307e 	strb	r3, [sp, #126]
  3df2f8:	e1dd37bc 	ldrh	r3, [sp, #124]
  3df2fc:	e1dd27be 	ldrh	r2, [sp, #126]
  3df300:	e7cf2195 	bfi	r2, r5, #3, #13
  3df304:	e1cd27be 	strh	r2, [sp, #126]
  3df308:	e7cf3091 	bfi	r3, r1, #1, #15
  3df30c:	e1a0100a 	mov	r1, sl
  3df310:	e1cd37bc 	strh	r3, [sp, #124]
  3df314:	ebffe09b 	bl	3d7588 <_ZN16PhysicAttributes12GetTriCenterE11TriangleUID>
  3df318:	eddd7a13 	flds	s15, [sp, #76]
  3df31c:	eef07ae7 	fabss	s15, s15
  3df320:	ed9d7a14 	flds	s14, [sp, #80]
  3df324:	eef47ac8 	fcmpes	s15, s16
  3df328:	eef1fa10 	fmstat
  3df32c:	5a000006 	bpl	3df34c <_ZN16PhysicAttributes20GetRandomDestinationEtR11TriangleUIDRKN6glitch4core8vector3dIfEEffb+0x5ec>
  3df330:	eeb07ac7 	fabss	s14, s14
  3df334:	e59d000c 	ldr	r0, [sp, #12]
  3df338:	e59d1018 	ldr	r1, [sp, #24]
  3df33c:	eeb47ac8 	fcmpes	s14, s16
  3df340:	eef1fa10 	fmstat
  3df344:	5a000000 	bpl	3df34c <_ZN16PhysicAttributes20GetRandomDestinationEtR11TriangleUIDRKN6glitch4core8vector3dIfEEffb+0x5ec>
  3df348:	eb005a2b 	bl	3f5bfc <_ZNSt6vectorIi13GameAllocatorIiEE9push_backERKi>
  3df34c:	e59d3080 	ldr	r3, [sp, #128]
  3df350:	e2833001 	add	r3, r3, #1	; 0x1
  3df354:	e58d3080 	str	r3, [sp, #128]
  3df358:	e1530007 	cmp	r3, r7
  3df35c:	e1a02003 	mov	r2, r3
  3df360:	b7961009 	ldrlt	r1, [r6, r9]
  3df364:	b591100c 	ldrlt	r1, [r1, #12]
  3df368:	baffffc7 	blt	3df28c <_ZN16PhysicAttributes20GetRandomDestinationEtR11TriangleUIDRKN6glitch4core8vector3dIfEEffb+0x52c>
  3df36c:	e59d6020 	ldr	r6, [sp, #32]
  3df370:	e59d105c 	ldr	r1, [sp, #92]
  3df374:	e59d0058 	ldr	r0, [sp, #88]
  3df378:	eb00620a 	bl	3f7ba8 <_ZSt14random_shuffleIN9__gnu_cxx17__normal_iteratorIPiSt6vectorIi13GameAllocatorIiEEEEEvT_S8_>
  3df37c:	e59d3014 	ldr	r3, [sp, #20]
  3df380:	e59d4010 	ldr	r4, [sp, #16]
  3df384:	e59dc024 	ldr	ip, [sp, #36]
  3df388:	e7942003 	ldr	r2, [r4, r3]
  3df38c:	e59d3058 	ldr	r3, [sp, #88]
  3df390:	e592200c 	ldr	r2, [r2, #12]
  3df394:	e5933000 	ldr	r3, [r3]
  3df398:	e0831183 	add	r1, r3, r3, lsl #3
  3df39c:	e58d3080 	str	r3, [sp, #128]
  3df3a0:	e0823101 	add	r3, r2, r1, lsl #2
  3df3a4:	e7d3700c 	ldrb	r7, [r3, ip]
  3df3a8:	e5930008 	ldr	r0, [r3, #8]
  3df3ac:	e1a03287 	lsl	r3, r7, #5
  3df3b0:	e0433107 	sub	r3, r3, r7, lsl #2
  3df3b4:	e0800003 	add	r0, r0, r3
  3df3b8:	eb005b8b 	bl	3f61ec <_ZNKSt6vectorI8Neighbor13GameAllocatorIS0_EE4sizeEv>
  3df3bc:	e1a08000 	mov	r8, r0
  3df3c0:	ebfe4848 	bl	3714e8 <_ZN3glf11GlobalsBaseD1Ev-0x60>
  3df3c4:	e3580000 	cmp	r8, #0	; 0x0
  3df3c8:	da000053 	ble	3df51c <_ZN16PhysicAttributes20GetRandomDestinationEtR11TriangleUIDRKN6glitch4core8vector3dIfEEffb+0x7bc>
  3df3cc:	e1a01008 	mov	r1, r8
  3df3d0:	ed5fbab5 	flds	s23, [pc, #-724]
  3df3d4:	ebfe888c 	bl	38160c <__aeabi_idivmod>
  3df3d8:	e2077007 	and	r7, r7, #7	; 0x7
  3df3dc:	e28d9040 	add	r9, sp, #64	; 0x40
  3df3e0:	e28da078 	add	sl, sp, #120	; 0x78
  3df3e4:	ed1f8ab9 	flds	s16, [pc, #-740]
  3df3e8:	eeb0ca6b 	fcpys	s24, s23
  3df3ec:	eef0ca6b 	fcpys	s25, s23
  3df3f0:	e1a05001 	mov	r5, r1
  3df3f4:	e088b001 	add	fp, r8, r1
  3df3f8:	ea00000d 	b	3df434 <_ZN16PhysicAttributes20GetRandomDestinationEtR11TriangleUIDRKN6glitch4core8vector3dIfEEffb+0x6d4>
  3df3fc:	eeb0aa4c 	fcpys	s20, s24
  3df400:	eef0aa6b 	fcpys	s21, s23
  3df404:	eeb0ba6c 	fcpys	s22, s25
  3df408:	eef07a48 	fcpys	s15, s16
  3df40c:	e2855001 	add	r5, r5, #1	; 0x1
  3df410:	e1a01008 	mov	r1, r8
  3df414:	e155000b 	cmp	r5, fp
  3df418:	e1a00005 	mov	r0, r5
  3df41c:	eef0ba6a 	fcpys	s23, s21
  3df420:	eeb0ca4a 	fcpys	s24, s20
  3df424:	eef0ca4b 	fcpys	s25, s22
  3df428:	eeb08a67 	fcpys	s16, s15
  3df42c:	0a00003d 	beq	3df528 <_ZN16PhysicAttributes20GetRandomDestinationEtR11TriangleUIDRKN6glitch4core8vector3dIfEEffb+0x7c8>
  3df430:	ebfe8875 	bl	38160c <__aeabi_idivmod>
  3df434:	e5dd2078 	ldrb	r2, [sp, #120]
  3df438:	e1a04881 	lsl	r4, r1, #17
  3df43c:	e5dd307a 	ldrb	r3, [sp, #122]
  3df440:	e1a00009 	mov	r0, r9
  3df444:	e3822001 	orr	r2, r2, #1	; 0x1
  3df448:	e5cd2078 	strb	r2, [sp, #120]
  3df44c:	e1dd27b8 	ldrh	r2, [sp, #120]
  3df450:	e1a048a4 	lsr	r4, r4, #17
  3df454:	e7c23017 	bfi	r3, r7, #0, #3
  3df458:	e5cd307a 	strb	r3, [sp, #122]
  3df45c:	e7cf2094 	bfi	r2, r4, #1, #15
  3df460:	e1dd37ba 	ldrh	r3, [sp, #122]
  3df464:	e1cd27b8 	strh	r2, [sp, #120]
  3df468:	e1a0100a 	mov	r1, sl
  3df46c:	e59d2080 	ldr	r2, [sp, #128]
  3df470:	e7cf3192 	bfi	r3, r2, #3, #13
  3df474:	e1cd37ba 	strh	r3, [sp, #122]
  3df478:	ebffe042 	bl	3d7588 <_ZN16PhysicAttributes12GetTriCenterE11TriangleUID>
  3df47c:	edddaa11 	flds	s21, [sp, #68]
  3df480:	edd67a01 	flds	s15, [r6, #4]
  3df484:	ee7a7ae7 	fsubs	s15, s21, s15
  3df488:	ed9daa10 	flds	s20, [sp, #64]
  3df48c:	edd66a00 	flds	s13, [r6]
  3df490:	ed9dba12 	flds	s22, [sp, #72]
  3df494:	ed967a02 	flds	s14, [r6, #8]
  3df498:	ee677aa7 	fmuls	s15, s15, s15
  3df49c:	ee7a6a66 	fsubs	s13, s20, s13
  3df4a0:	ee467aa6 	fmacs	s15, s13, s13
  3df4a4:	ee3b7a47 	fsubs	s14, s22, s14
  3df4a8:	ee477a07 	fmacs	s15, s14, s14
  3df4ac:	eef48ae7 	fcmpes	s17, s15
  3df4b0:	eef1fa10 	fmstat
  3df4b4:	8a000002 	bhi	3df4c4 <_ZN16PhysicAttributes20GetRandomDestinationEtR11TriangleUIDRKN6glitch4core8vector3dIfEEffb+0x764>
  3df4b8:	eef49ae7 	fcmpes	s19, s15
  3df4bc:	eef1fa10 	fmstat
  3df4c0:	aa00001f 	bge	3df544 <_ZN16PhysicAttributes20GetRandomDestinationEtR11TriangleUIDRKN6glitch4core8vector3dIfEEffb+0x7e4>
  3df4c4:	ee777ac9 	fsubs	s15, s15, s18
  3df4c8:	eef07ae7 	fabss	s15, s15
  3df4cc:	eeb48ae7 	fcmpes	s16, s15
  3df4d0:	eef1fa10 	fmstat
  3df4d4:	daffffc8 	ble	3df3fc <_ZN16PhysicAttributes20GetRandomDestinationEtR11TriangleUIDRKN6glitch4core8vector3dIfEEffb+0x69c>
  3df4d8:	e5dd2070 	ldrb	r2, [sp, #112]
  3df4dc:	e5dd3072 	ldrb	r3, [sp, #114]
  3df4e0:	e3822001 	orr	r2, r2, #1	; 0x1
  3df4e4:	e5cd2070 	strb	r2, [sp, #112]
  3df4e8:	e1dd27b0 	ldrh	r2, [sp, #112]
  3df4ec:	e7c23017 	bfi	r3, r7, #0, #3
  3df4f0:	e5cd3072 	strb	r3, [sp, #114]
  3df4f4:	e7cf2094 	bfi	r2, r4, #1, #15
  3df4f8:	e1dd37b2 	ldrh	r3, [sp, #114]
  3df4fc:	e1cd27b0 	strh	r2, [sp, #112]
  3df500:	e59d2080 	ldr	r2, [sp, #128]
  3df504:	e59d401c 	ldr	r4, [sp, #28]
  3df508:	e7cf3192 	bfi	r3, r2, #3, #13
  3df50c:	e1cd37b2 	strh	r3, [sp, #114]
  3df510:	e59d3070 	ldr	r3, [sp, #112]
  3df514:	e5843000 	str	r3, [r4]
  3df518:	eaffffbb 	b	3df40c <_ZN16PhysicAttributes20GetRandomDestinationEtR11TriangleUIDRKN6glitch4core8vector3dIfEEffb+0x6ac>
  3df51c:	eddfaa2f 	flds	s21, [pc, #188]
  3df520:	eeb0aa6a 	fcpys	s20, s21
  3df524:	eeb0ba6a 	fcpys	s22, s21
  3df528:	e59d000c 	ldr	r0, [sp, #12]
  3df52c:	eb005893 	bl	3f5780 <_ZNSt6vectorIi13GameAllocatorIiEED1Ev>
  3df530:	e59dc038 	ldr	ip, [sp, #56]
  3df534:	ed8caa00 	fsts	s20, [ip]
  3df538:	edccaa01 	fsts	s21, [ip, #4]
  3df53c:	ed8cba02 	fsts	s22, [ip, #8]
  3df540:	eafffee7 	b	3df0e4 <_ZN16PhysicAttributes20GetRandomDestinationEtR11TriangleUIDRKN6glitch4core8vector3dIfEEffb+0x384>
  3df544:	e5dd2074 	ldrb	r2, [sp, #116]
  3df548:	e5dd3076 	ldrb	r3, [sp, #118]
  3df54c:	e3822001 	orr	r2, r2, #1	; 0x1
  3df550:	e5cd2074 	strb	r2, [sp, #116]
  3df554:	e1dd27b4 	ldrh	r2, [sp, #116]
  3df558:	e7c23017 	bfi	r3, r7, #0, #3
  3df55c:	e5cd3076 	strb	r3, [sp, #118]
  3df560:	e7cf2094 	bfi	r2, r4, #1, #15
  3df564:	e1dd37b6 	ldrh	r3, [sp, #118]
  3df568:	e1cd27b4 	strh	r2, [sp, #116]
  3df56c:	e59d2080 	ldr	r2, [sp, #128]
  3df570:	e59d101c 	ldr	r1, [sp, #28]
  3df574:	e7cf3192 	bfi	r3, r2, #3, #13
  3df578:	e1cd37b6 	strh	r3, [sp, #118]
  3df57c:	e59d3074 	ldr	r3, [sp, #116]
  3df580:	e59d000c 	ldr	r0, [sp, #12]
  3df584:	e5813000 	str	r3, [r1]
  3df588:	e59d2038 	ldr	r2, [sp, #56]
  3df58c:	ed82aa00 	fsts	s20, [r2]
  3df590:	edc2aa01 	fsts	s21, [r2, #4]
  3df594:	ed82ba02 	fsts	s22, [r2, #8]
  3df598:	eb005878 	bl	3f5780 <_ZNSt6vectorIi13GameAllocatorIiEED1Ev>
  3df59c:	eafffed0 	b	3df0e4 <_ZN16PhysicAttributes20GetRandomDestinationEtR11TriangleUIDRKN6glitch4core8vector3dIfEEffb+0x384>
  3df5a0:	e1a00100 	lsl	r0, r0, #2
  3df5a4:	e58d1008 	str	r1, [sp, #8]
  3df5a8:	e58d3004 	str	r3, [sp, #4]
  3df5ac:	e58d003c 	str	r0, [sp, #60]
  3df5b0:	ebfeb36c 	bl	38c368 <_Z11CustomAllocj>
  3df5b4:	e59d3004 	ldr	r3, [sp, #4]
  3df5b8:	e59d1008 	ldr	r1, [sp, #8]
  3df5bc:	e1a0c000 	mov	ip, r0
  3df5c0:	eafffede 	b	3df140 <_ZN16PhysicAttributes20GetRandomDestinationEtR11TriangleUIDRKN6glitch4core8vector3dIfEEffb+0x3e0>
  3df5c4:	eddfaa05 	flds	s21, [pc, #20]
  3df5c8:	eeb0ba6a 	fcpys	s22, s21
  3df5cc:	eeb0aa6a 	fcpys	s20, s21
  3df5d0:	eafffea3 	b	3df064 <_ZN16PhysicAttributes20GetRandomDestinationEtR11TriangleUIDRKN6glitch4core8vector3dIfEEffb+0x304>
  3df5d4:	e28d0058 	add	r0, sp, #88	; 0x58
  3df5d8:	eb006125 	bl	3f7a74 <_ZNSt6vectorI11TriangleUID13GameAllocatorIS0_EED1Ev>
  3df5dc:	eaffffd3 	b	3df530 <_ZN16PhysicAttributes20GetRandomDestinationEtR11TriangleUIDRKN6glitch4core8vector3dIfEEffb+0x7d0>
  3df5e0:	00000000 	.word	0x00000000
