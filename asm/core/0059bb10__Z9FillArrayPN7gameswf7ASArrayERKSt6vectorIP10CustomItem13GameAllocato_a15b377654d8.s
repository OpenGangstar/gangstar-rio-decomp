/* _Z9FillArrayPN7gameswf7ASArrayERKSt6vectorIP10CustomItem13GameAllocatorIS4_EE
 * FillArray(gameswf::ASArray*, std::vector<CustomItem*, GameAllocator<CustomItem*> > const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 686
 * Address: 0x0059bb10  Size: 0xee4
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:FillArray
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 686
 * Status: analysis listing
 */

0059bb10 <_Z9FillArrayPN7gameswf7ASArrayERKSt6vectorIP10CustomItem13GameAllocatorIS4_EE>:
  59bb10:	e59f2e90 	ldr	r2, [pc, #3728]	; 59c9a8 <_Z9FillArrayPN7gameswf7ASArrayERKSt6vectorIP10CustomItem13GameAllocatorIS4_EE+0xe98>
  59bb14:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  59bb18:	e59f3e8c 	ldr	r3, [pc, #3724]	; 59c9ac <_Z9FillArrayPN7gameswf7ASArrayERKSt6vectorIP10CustomItem13GameAllocatorIS4_EE+0xe9c>
  59bb1c:	e24ddf91 	sub	sp, sp, #580	; 0x244
  59bb20:	e08f2002 	add	r2, pc, r2
  59bb24:	e59fae84 	ldr	sl, [pc, #3716]	; 59c9b0 <_Z9FillArrayPN7gameswf7ASArrayERKSt6vectorIP10CustomItem13GameAllocatorIS4_EE+0xea0>
  59bb28:	e3a05000 	mov	r5, #0	; 0x0
  59bb2c:	e58d2014 	str	r2, [sp, #20]
  59bb30:	e59db014 	ldr	fp, [sp, #20]
  59bb34:	e58d3034 	str	r3, [sp, #52]
  59bb38:	e7923003 	ldr	r3, [r2, r3]
  59bb3c:	e59f2e70 	ldr	r2, [pc, #3696]	; 59c9b4 <_Z9FillArrayPN7gameswf7ASArrayERKSt6vectorIP10CustomItem13GameAllocatorIS4_EE+0xea4>
  59bb40:	e58d1018 	str	r1, [sp, #24]
  59bb44:	e5933000 	ldr	r3, [r3]
  59bb48:	e79b2002 	ldr	r2, [fp, r2]
  59bb4c:	e58d001c 	str	r0, [sp, #28]
  59bb50:	e58d323c 	str	r3, [sp, #572]
  59bb54:	e5922000 	ldr	r2, [r2]
  59bb58:	e58da020 	str	sl, [sp, #32]
  59bb5c:	e58d200c 	str	r2, [sp, #12]
  59bb60:	ebfff5c6 	bl	599280 <_Z10EraseArrayPN7gameswf7ASArrayE>
  59bb64:	e59f3e4c 	ldr	r3, [pc, #3660]	; 59c9b8 <_Z9FillArrayPN7gameswf7ASArrayERKSt6vectorIP10CustomItem13GameAllocatorIS4_EE+0xea8>
  59bb68:	e59dc018 	ldr	ip, [sp, #24]
  59bb6c:	e08f3003 	add	r3, pc, r3
  59bb70:	e58d3024 	str	r3, [sp, #36]
  59bb74:	e59f3e40 	ldr	r3, [pc, #3648]	; 59c9bc <_Z9FillArrayPN7gameswf7ASArrayERKSt6vectorIP10CustomItem13GameAllocatorIS4_EE+0xeac>
  59bb78:	e1a0b00c 	mov	fp, ip
  59bb7c:	e08f3003 	add	r3, pc, r3
  59bb80:	e58d3028 	str	r3, [sp, #40]
  59bb84:	e59f3e34 	ldr	r3, [pc, #3636]	; 59c9c0 <_Z9FillArrayPN7gameswf7ASArrayERKSt6vectorIP10CustomItem13GameAllocatorIS4_EE+0xeb0>
  59bb88:	e08f3003 	add	r3, pc, r3
  59bb8c:	e58d302c 	str	r3, [sp, #44]
  59bb90:	e59f3e2c 	ldr	r3, [pc, #3628]	; 59c9c4 <_Z9FillArrayPN7gameswf7ASArrayERKSt6vectorIP10CustomItem13GameAllocatorIS4_EE+0xeb4>
  59bb94:	e59c6000 	ldr	r6, [ip]
  59bb98:	e08f3003 	add	r3, pc, r3
  59bb9c:	e58d3030 	str	r3, [sp, #48]
  59bba0:	e59b2004 	ldr	r2, [fp, #4]
  59bba4:	e0863005 	add	r3, r6, r5
  59bba8:	e1520003 	cmp	r2, r3
  59bbac:	0a00030d 	beq	59c7e8 <_Z9FillArrayPN7gameswf7ASArrayERKSt6vectorIP10CustomItem13GameAllocatorIS4_EE+0xcd8>
  59bbb0:	e3a01000 	mov	r1, #0	; 0x0
  59bbb4:	e3a0003c 	mov	r0, #60	; 0x3c
  59bbb8:	eb0fac28 	bl	986c60 <_ZnwjN7gameswf7MemHintE>
  59bbbc:	e3a01000 	mov	r1, #0	; 0x0
  59bbc0:	e1a04000 	mov	r4, r0
  59bbc4:	eb10bbb7 	bl	9caaa8 <_ZN7gameswf8ASObjectC1EPNS_6PlayerE>
  59bbc8:	e3540000 	cmp	r4, #0	; 0x0
  59bbcc:	e3a03005 	mov	r3, #5	; 0x5
  59bbd0:	e58d4100 	str	r4, [sp, #256]
  59bbd4:	e5cd30fc 	strb	r3, [sp, #252]
  59bbd8:	e3a03000 	mov	r3, #0	; 0x0
  59bbdc:	e5cd30fd 	strb	r3, [sp, #253]
  59bbe0:	0a000001 	beq	59bbec <_Z9FillArrayPN7gameswf7ASArrayERKSt6vectorIP10CustomItem13GameAllocatorIS4_EE+0xdc>
  59bbe4:	e1a00004 	mov	r0, r4
  59bbe8:	eb0fb82a 	bl	989c98 <_ZNK7gameswf10RefCounted6addRefEv>
  59bbec:	e59d1014 	ldr	r1, [sp, #20]
  59bbf0:	e3073ae8 	movw	r3, #31464	; 0x7ae8
  59bbf4:	e59d0020 	ldr	r0, [sp, #32]
  59bbf8:	e3403001 	movt	r3, #1	; 0x1
  59bbfc:	e594c000 	ldr	ip, [r4]
  59bc00:	e28d8f8a 	add	r8, sp, #552	; 0x228
  59bc04:	e28d70f0 	add	r7, sp, #240	; 0xf0
  59bc08:	e7912000 	ldr	r2, [r1, r0]
  59bc0c:	e1a00008 	mov	r0, r8
  59bc10:	e3a01002 	mov	r1, #2	; 0x2
  59bc14:	e59c901c 	ldr	r9, [ip, #28]
  59bc18:	e5922000 	ldr	r2, [r2]
  59bc1c:	e7923003 	ldr	r3, [r2, r3]
  59bc20:	e58d3004 	str	r3, [sp, #4]
  59bc24:	e3a03001 	mov	r3, #1	; 0x1
  59bc28:	e5cd3228 	strb	r3, [sp, #552]
  59bc2c:	e3a03000 	mov	r3, #0	; 0x0
  59bc30:	e5cd3229 	strb	r3, [sp, #553]
  59bc34:	eb0fac7b 	bl	986e28 <_ZN7gameswf6String6resizeEi>
  59bc38:	e5dd2228 	ldrb	r2, [sp, #552]
  59bc3c:	e3a01003 	mov	r1, #3	; 0x3
  59bc40:	e6af3072 	sxtb	r3, r2
  59bc44:	e59d2024 	ldr	r2, [sp, #36]
  59bc48:	e3730001 	cmn	r3, #1	; 0x1
  59bc4c:	e28d3f42 	add	r3, sp, #264	; 0x108
  59bc50:	12880001 	addne	r0, r8, #1	; 0x1
  59bc54:	e58d3000 	str	r3, [sp]
  59bc58:	059d0234 	ldreq	r0, [sp, #564]
  59bc5c:	eb0fb9d3 	bl	98a3b0 <_ZN7gameswf8Strcpy_sEPcjPKc>
  59bc60:	e59d3238 	ldr	r3, [sp, #568]
  59bc64:	e3e02000 	mvn	r2, #0	; 0x0
  59bc68:	e30f1ec8 	movw	r1, #65224	; 0xfec8
  59bc6c:	e7d73012 	bfi	r3, r2, #0, #24
  59bc70:	e58d3238 	str	r3, [sp, #568]
  59bc74:	e28dcd09 	add	ip, sp, #576	; 0x240
  59bc78:	e34f1fff 	movt	r1, #65535	; 0xffff
  59bc7c:	e1a03c23 	lsr	r3, r3, #24
  59bc80:	e1a02007 	mov	r2, r7
  59bc84:	e7c0301f 	bfc	r3, #0, #1
  59bc88:	e5cd323b 	strb	r3, [sp, #571]
  59bc8c:	e7960005 	ldr	r0, [r6, r5]
  59bc90:	ed907a03 	flds	s14, [r0, #12]
  59bc94:	eeb87bc7 	fsitod	d7, s14
  59bc98:	e3a00002 	mov	r0, #2	; 0x2
  59bc9c:	e5cd00f0 	strb	r0, [sp, #240]
  59bca0:	e3a00000 	mov	r0, #0	; 0x0
  59bca4:	e5cd00f1 	strb	r0, [sp, #241]
  59bca8:	e2873004 	add	r3, r7, #4	; 0x4
  59bcac:	ec5bab17 	vmov	sl, fp, d7
  59bcb0:	e18ca0f1 	strd	sl, [ip, r1]
  59bcb4:	e59da000 	ldr	sl, [sp]
  59bcb8:	e89a0003 	ldm	sl, {r0, r1}
  59bcbc:	e8830003 	stm	r3, {r0, r1}
  59bcc0:	e1a01008 	mov	r1, r8
  59bcc4:	e1a00004 	mov	r0, r4
  59bcc8:	e12fff39 	blx	r9
  59bccc:	e1a00007 	mov	r0, r7
  59bcd0:	eb11f2fc 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  59bcd4:	e5ddb228 	ldrb	fp, [sp, #552]
  59bcd8:	e6af307b 	sxtb	r3, fp
  59bcdc:	e3730001 	cmn	r3, #1	; 0x1
  59bce0:	0a000327 	beq	59c984 <_Z9FillArrayPN7gameswf7ASArrayERKSt6vectorIP10CustomItem13GameAllocatorIS4_EE+0xe74>
  59bce4:	e5943000 	ldr	r3, [r4]
  59bce8:	e28d8f85 	add	r8, sp, #532	; 0x214
  59bcec:	e1a00008 	mov	r0, r8
  59bcf0:	e3a01004 	mov	r1, #4	; 0x4
  59bcf4:	e28d70e4 	add	r7, sp, #228	; 0xe4
  59bcf8:	e593a01c 	ldr	sl, [r3, #28]
  59bcfc:	e3a03001 	mov	r3, #1	; 0x1
  59bd00:	e5cd3214 	strb	r3, [sp, #532]
  59bd04:	e3a03000 	mov	r3, #0	; 0x0
  59bd08:	e5cd3215 	strb	r3, [sp, #533]
  59bd0c:	eb0fac45 	bl	986e28 <_ZN7gameswf6String6resizeEi>
  59bd10:	e5ddc214 	ldrb	ip, [sp, #532]
  59bd14:	e3a01005 	mov	r1, #5	; 0x5
  59bd18:	e59d2028 	ldr	r2, [sp, #40]
  59bd1c:	e6af307c 	sxtb	r3, ip
  59bd20:	e3730001 	cmn	r3, #1	; 0x1
  59bd24:	12880001 	addne	r0, r8, #1	; 0x1
  59bd28:	059d0220 	ldreq	r0, [sp, #544]
  59bd2c:	eb0fb99f 	bl	98a3b0 <_ZN7gameswf8Strcpy_sEPcjPKc>
  59bd30:	e59d3224 	ldr	r3, [sp, #548]
  59bd34:	e3e02000 	mvn	r2, #0	; 0x0
  59bd38:	e59d0004 	ldr	r0, [sp, #4]
  59bd3c:	e7d73012 	bfi	r3, r2, #0, #24
  59bd40:	e58d3224 	str	r3, [sp, #548]
  59bd44:	e1a03c23 	lsr	r3, r3, #24
  59bd48:	e7c0301f 	bfc	r3, #0, #1
  59bd4c:	e5cd3227 	strb	r3, [sp, #551]
  59bd50:	e7963005 	ldr	r3, [r6, r5]
  59bd54:	e5931004 	ldr	r1, [r3, #4]
  59bd58:	ebfe21fa 	bl	524548 <_ZNK13StringManager9getStringEi>
  59bd5c:	e3a03000 	mov	r3, #0	; 0x0
  59bd60:	e5cd30e5 	strb	r3, [sp, #229]
  59bd64:	e5cd30e4 	strb	r3, [sp, #228]
  59bd68:	e1a01000 	mov	r1, r0
  59bd6c:	e1a00007 	mov	r0, r7
  59bd70:	eb11f54d 	bl	a192ac <_ZN7gameswf7ASValue9setStringEPKc>
  59bd74:	e1a01008 	mov	r1, r8
  59bd78:	e1a02007 	mov	r2, r7
  59bd7c:	e1a00004 	mov	r0, r4
  59bd80:	e12fff3a 	blx	sl
  59bd84:	e1a00007 	mov	r0, r7
  59bd88:	eb11f2ce 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  59bd8c:	e5dd0214 	ldrb	r0, [sp, #532]
  59bd90:	e6af3070 	sxtb	r3, r0
  59bd94:	e3730001 	cmn	r3, #1	; 0x1
  59bd98:	0a0002f5 	beq	59c974 <_Z9FillArrayPN7gameswf7ASArrayERKSt6vectorIP10CustomItem13GameAllocatorIS4_EE+0xe64>
  59bd9c:	e5943000 	ldr	r3, [r4]
  59bda0:	e28d8c02 	add	r8, sp, #512	; 0x200
  59bda4:	e1a00008 	mov	r0, r8
  59bda8:	e3a01005 	mov	r1, #5	; 0x5
  59bdac:	e28d70d8 	add	r7, sp, #216	; 0xd8
  59bdb0:	e593a01c 	ldr	sl, [r3, #28]
  59bdb4:	e3a03001 	mov	r3, #1	; 0x1
  59bdb8:	e5cd3200 	strb	r3, [sp, #512]
  59bdbc:	e3a03000 	mov	r3, #0	; 0x0
  59bdc0:	e5cd3201 	strb	r3, [sp, #513]
  59bdc4:	eb0fac17 	bl	986e28 <_ZN7gameswf6String6resizeEi>
  59bdc8:	e5dd1200 	ldrb	r1, [sp, #512]
  59bdcc:	e59d202c 	ldr	r2, [sp, #44]
  59bdd0:	e6af3071 	sxtb	r3, r1
  59bdd4:	e3a01006 	mov	r1, #6	; 0x6
  59bdd8:	e3730001 	cmn	r3, #1	; 0x1
  59bddc:	12880001 	addne	r0, r8, #1	; 0x1
  59bde0:	059d020c 	ldreq	r0, [sp, #524]
  59bde4:	eb0fb971 	bl	98a3b0 <_ZN7gameswf8Strcpy_sEPcjPKc>
  59bde8:	e59d1210 	ldr	r1, [sp, #528]
  59bdec:	e3e02000 	mvn	r2, #0	; 0x0
  59bdf0:	e3a03001 	mov	r3, #1	; 0x1
  59bdf4:	e7d71012 	bfi	r1, r2, #0, #24
  59bdf8:	e58d1210 	str	r1, [sp, #528]
  59bdfc:	e3a02000 	mov	r2, #0	; 0x0
  59be00:	e59d0004 	ldr	r0, [sp, #4]
  59be04:	e1a01c21 	lsr	r1, r1, #24
  59be08:	e7c0101f 	bfc	r1, #0, #1
  59be0c:	e5cd1213 	strb	r1, [sp, #531]
  59be10:	e7961005 	ldr	r1, [r6, r5]
  59be14:	e5911008 	ldr	r1, [r1, #8]
  59be18:	ebfe2279 	bl	524804 <_ZNK13StringManager12formatAmountEibb>
  59be1c:	e3a03000 	mov	r3, #0	; 0x0
  59be20:	e5cd30d9 	strb	r3, [sp, #217]
  59be24:	e5cd30d8 	strb	r3, [sp, #216]
  59be28:	e1a01000 	mov	r1, r0
  59be2c:	e1a00007 	mov	r0, r7
  59be30:	eb11f51d 	bl	a192ac <_ZN7gameswf7ASValue9setStringEPKc>
  59be34:	e1a02007 	mov	r2, r7
  59be38:	e1a01008 	mov	r1, r8
  59be3c:	e1a00004 	mov	r0, r4
  59be40:	e12fff3a 	blx	sl
  59be44:	e1a00007 	mov	r0, r7
  59be48:	eb11f29e 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  59be4c:	e5dd2200 	ldrb	r2, [sp, #512]
  59be50:	e6af3072 	sxtb	r3, r2
  59be54:	e3730001 	cmn	r3, #1	; 0x1
  59be58:	0a0002c1 	beq	59c964 <_Z9FillArrayPN7gameswf7ASArrayERKSt6vectorIP10CustomItem13GameAllocatorIS4_EE+0xe54>
  59be5c:	e5943000 	ldr	r3, [r4]
  59be60:	e28d8f7b 	add	r8, sp, #492	; 0x1ec
  59be64:	e1a00008 	mov	r0, r8
  59be68:	e3a0100a 	mov	r1, #10	; 0xa
  59be6c:	e28d70cc 	add	r7, sp, #204	; 0xcc
  59be70:	e593901c 	ldr	r9, [r3, #28]
  59be74:	e3a03001 	mov	r3, #1	; 0x1
  59be78:	e5cd31ec 	strb	r3, [sp, #492]
  59be7c:	e3a03000 	mov	r3, #0	; 0x0
  59be80:	e5cd31ed 	strb	r3, [sp, #493]
  59be84:	eb0fabe7 	bl	986e28 <_ZN7gameswf6String6resizeEi>
  59be88:	e5dda1ec 	ldrb	sl, [sp, #492]
  59be8c:	e3a0100b 	mov	r1, #11	; 0xb
  59be90:	e59d2030 	ldr	r2, [sp, #48]
  59be94:	e6af307a 	sxtb	r3, sl
  59be98:	e3730001 	cmn	r3, #1	; 0x1
  59be9c:	12880001 	addne	r0, r8, #1	; 0x1
  59bea0:	059d01f8 	ldreq	r0, [sp, #504]
  59bea4:	eb0fb941 	bl	98a3b0 <_ZN7gameswf8Strcpy_sEPcjPKc>
  59bea8:	e59d31fc 	ldr	r3, [sp, #508]
  59beac:	e3e02000 	mvn	r2, #0	; 0x0
  59beb0:	e30f1ec8 	movw	r1, #65224	; 0xfec8
  59beb4:	e7d73012 	bfi	r3, r2, #0, #24
  59beb8:	e58d31fc 	str	r3, [sp, #508]
  59bebc:	e28dcd09 	add	ip, sp, #576	; 0x240
  59bec0:	e34f1fff 	movt	r1, #65535	; 0xffff
  59bec4:	e1a03c23 	lsr	r3, r3, #24
  59bec8:	e1a02007 	mov	r2, r7
  59becc:	e7c0301f 	bfc	r3, #0, #1
  59bed0:	e5cd31ff 	strb	r3, [sp, #511]
  59bed4:	e7960005 	ldr	r0, [r6, r5]
  59bed8:	ed907a02 	flds	s14, [r0, #8]
  59bedc:	eeb87bc7 	fsitod	d7, s14
  59bee0:	e3a00002 	mov	r0, #2	; 0x2
  59bee4:	e5cd00cc 	strb	r0, [sp, #204]
  59bee8:	e3a00000 	mov	r0, #0	; 0x0
  59beec:	e5cd00cd 	strb	r0, [sp, #205]
  59bef0:	e2873004 	add	r3, r7, #4	; 0x4
  59bef4:	ec5bab17 	vmov	sl, fp, d7
  59bef8:	e18ca0f1 	strd	sl, [ip, r1]
  59befc:	e59da000 	ldr	sl, [sp]
  59bf00:	e89a0003 	ldm	sl, {r0, r1}
  59bf04:	e8830003 	stm	r3, {r0, r1}
  59bf08:	e1a01008 	mov	r1, r8
  59bf0c:	e1a00004 	mov	r0, r4
  59bf10:	e12fff39 	blx	r9
  59bf14:	e1a00007 	mov	r0, r7
  59bf18:	eb11f26a 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  59bf1c:	e5ddb1ec 	ldrb	fp, [sp, #492]
  59bf20:	e6af307b 	sxtb	r3, fp
  59bf24:	e3730001 	cmn	r3, #1	; 0x1
  59bf28:	0a000289 	beq	59c954 <_Z9FillArrayPN7gameswf7ASArrayERKSt6vectorIP10CustomItem13GameAllocatorIS4_EE+0xe44>
  59bf2c:	e5943000 	ldr	r3, [r4]
  59bf30:	e28d7f76 	add	r7, sp, #472	; 0x1d8
  59bf34:	e1a00007 	mov	r0, r7
  59bf38:	e3a01008 	mov	r1, #8	; 0x8
  59bf3c:	e28d80c0 	add	r8, sp, #192	; 0xc0
  59bf40:	e593a01c 	ldr	sl, [r3, #28]
  59bf44:	e3a03001 	mov	r3, #1	; 0x1
  59bf48:	e5cd31d8 	strb	r3, [sp, #472]
  59bf4c:	e3a03000 	mov	r3, #0	; 0x0
  59bf50:	e5cd31d9 	strb	r3, [sp, #473]
  59bf54:	eb0fabb3 	bl	986e28 <_ZN7gameswf6String6resizeEi>
  59bf58:	e5ddc1d8 	ldrb	ip, [sp, #472]
  59bf5c:	e3a01009 	mov	r1, #9	; 0x9
  59bf60:	e59f2a60 	ldr	r2, [pc, #2656]	; 59c9c8 <_Z9FillArrayPN7gameswf7ASArrayERKSt6vectorIP10CustomItem13GameAllocatorIS4_EE+0xeb8>
  59bf64:	e6af307c 	sxtb	r3, ip
  59bf68:	e08f2002 	add	r2, pc, r2
  59bf6c:	e3730001 	cmn	r3, #1	; 0x1
  59bf70:	12870001 	addne	r0, r7, #1	; 0x1
  59bf74:	059d01e4 	ldreq	r0, [sp, #484]
  59bf78:	eb0fb90c 	bl	98a3b0 <_ZN7gameswf8Strcpy_sEPcjPKc>
  59bf7c:	e59d31e8 	ldr	r3, [sp, #488]
  59bf80:	e3e02000 	mvn	r2, #0	; 0x0
  59bf84:	e59d100c 	ldr	r1, [sp, #12]
  59bf88:	e7d73012 	bfi	r3, r2, #0, #24
  59bf8c:	e58d31e8 	str	r3, [sp, #488]
  59bf90:	e1a03c23 	lsr	r3, r3, #24
  59bf94:	e7c0301f 	bfc	r3, #0, #1
  59bf98:	e5cd31eb 	strb	r3, [sp, #491]
  59bf9c:	e7963005 	ldr	r3, [r6, r5]
  59bfa0:	e1a00003 	mov	r0, r3
  59bfa4:	e5933000 	ldr	r3, [r3]
  59bfa8:	e1a0e00f 	mov	lr, pc
  59bfac:	e593f00c 	ldr	pc, [r3, #12]
  59bfb0:	e1a01007 	mov	r1, r7
  59bfb4:	e1a02008 	mov	r2, r8
  59bfb8:	e3a03001 	mov	r3, #1	; 0x1
  59bfbc:	e5cd30c0 	strb	r3, [sp, #192]
  59bfc0:	e3a03000 	mov	r3, #0	; 0x0
  59bfc4:	e5cd30c1 	strb	r3, [sp, #193]
  59bfc8:	e5cd00c4 	strb	r0, [sp, #196]
  59bfcc:	e1a00004 	mov	r0, r4
  59bfd0:	e12fff3a 	blx	sl
  59bfd4:	e1a00008 	mov	r0, r8
  59bfd8:	eb11f23a 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  59bfdc:	e5dd01d8 	ldrb	r0, [sp, #472]
  59bfe0:	e6af3070 	sxtb	r3, r0
  59bfe4:	e3730001 	cmn	r3, #1	; 0x1
  59bfe8:	0a000255 	beq	59c944 <_Z9FillArrayPN7gameswf7ASArrayERKSt6vectorIP10CustomItem13GameAllocatorIS4_EE+0xe34>
  59bfec:	e5943000 	ldr	r3, [r4]
  59bff0:	e28d8f71 	add	r8, sp, #452	; 0x1c4
  59bff4:	e1a00008 	mov	r0, r8
  59bff8:	e3a0100a 	mov	r1, #10	; 0xa
  59bffc:	e28d70b4 	add	r7, sp, #180	; 0xb4
  59c000:	e593a01c 	ldr	sl, [r3, #28]
  59c004:	e3a03001 	mov	r3, #1	; 0x1
  59c008:	e5cd31c4 	strb	r3, [sp, #452]
  59c00c:	e3a03000 	mov	r3, #0	; 0x0
  59c010:	e5cd31c5 	strb	r3, [sp, #453]
  59c014:	eb0fab83 	bl	986e28 <_ZN7gameswf6String6resizeEi>
  59c018:	e5dd11c4 	ldrb	r1, [sp, #452]
  59c01c:	e59f29a8 	ldr	r2, [pc, #2472]	; 59c9cc <_Z9FillArrayPN7gameswf7ASArrayERKSt6vectorIP10CustomItem13GameAllocatorIS4_EE+0xebc>
  59c020:	e6af3071 	sxtb	r3, r1
  59c024:	e08f2002 	add	r2, pc, r2
  59c028:	e3730001 	cmn	r3, #1	; 0x1
  59c02c:	e3a0100b 	mov	r1, #11	; 0xb
  59c030:	12880001 	addne	r0, r8, #1	; 0x1
  59c034:	059d01d0 	ldreq	r0, [sp, #464]
  59c038:	eb0fb8dc 	bl	98a3b0 <_ZN7gameswf8Strcpy_sEPcjPKc>
  59c03c:	e59d11d4 	ldr	r1, [sp, #468]
  59c040:	e3e02000 	mvn	r2, #0	; 0x0
  59c044:	e3a03001 	mov	r3, #1	; 0x1
  59c048:	e7d71012 	bfi	r1, r2, #0, #24
  59c04c:	e58d11d4 	str	r1, [sp, #468]
  59c050:	e3a02000 	mov	r2, #0	; 0x0
  59c054:	e59d0004 	ldr	r0, [sp, #4]
  59c058:	e1a01c21 	lsr	r1, r1, #24
  59c05c:	e7c0101f 	bfc	r1, #0, #1
  59c060:	e5cd11d7 	strb	r1, [sp, #471]
  59c064:	e7961005 	ldr	r1, [r6, r5]
  59c068:	e5911008 	ldr	r1, [r1, #8]
  59c06c:	ebfe21e4 	bl	524804 <_ZNK13StringManager12formatAmountEibb>
  59c070:	e3a03000 	mov	r3, #0	; 0x0
  59c074:	e5cd30b5 	strb	r3, [sp, #181]
  59c078:	e5cd30b4 	strb	r3, [sp, #180]
  59c07c:	e1a01000 	mov	r1, r0
  59c080:	e1a00007 	mov	r0, r7
  59c084:	eb11f488 	bl	a192ac <_ZN7gameswf7ASValue9setStringEPKc>
  59c088:	e1a02007 	mov	r2, r7
  59c08c:	e1a01008 	mov	r1, r8
  59c090:	e1a00004 	mov	r0, r4
  59c094:	e12fff3a 	blx	sl
  59c098:	e1a00007 	mov	r0, r7
  59c09c:	eb11f209 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  59c0a0:	e5dd21c4 	ldrb	r2, [sp, #452]
  59c0a4:	e6af3072 	sxtb	r3, r2
  59c0a8:	e3730001 	cmn	r3, #1	; 0x1
  59c0ac:	0a000220 	beq	59c934 <_Z9FillArrayPN7gameswf7ASArrayERKSt6vectorIP10CustomItem13GameAllocatorIS4_EE+0xe24>
  59c0b0:	e5943000 	ldr	r3, [r4]
  59c0b4:	e28d7e1b 	add	r7, sp, #432	; 0x1b0
  59c0b8:	e1a00007 	mov	r0, r7
  59c0bc:	e3a0100a 	mov	r1, #10	; 0xa
  59c0c0:	e28d80a8 	add	r8, sp, #168	; 0xa8
  59c0c4:	e593a01c 	ldr	sl, [r3, #28]
  59c0c8:	e3a03001 	mov	r3, #1	; 0x1
  59c0cc:	e5cd31b0 	strb	r3, [sp, #432]
  59c0d0:	e3a03000 	mov	r3, #0	; 0x0
  59c0d4:	e5cd31b1 	strb	r3, [sp, #433]
  59c0d8:	eb0fab52 	bl	986e28 <_ZN7gameswf6String6resizeEi>
  59c0dc:	e5ddb1b0 	ldrb	fp, [sp, #432]
  59c0e0:	e3a0100b 	mov	r1, #11	; 0xb
  59c0e4:	e59f28e4 	ldr	r2, [pc, #2276]	; 59c9d0 <_Z9FillArrayPN7gameswf7ASArrayERKSt6vectorIP10CustomItem13GameAllocatorIS4_EE+0xec0>
  59c0e8:	e6af307b 	sxtb	r3, fp
  59c0ec:	e08f2002 	add	r2, pc, r2
  59c0f0:	e3730001 	cmn	r3, #1	; 0x1
  59c0f4:	12870001 	addne	r0, r7, #1	; 0x1
  59c0f8:	059d01bc 	ldreq	r0, [sp, #444]
  59c0fc:	eb0fb8ab 	bl	98a3b0 <_ZN7gameswf8Strcpy_sEPcjPKc>
  59c100:	e59d31c0 	ldr	r3, [sp, #448]
  59c104:	e3e02000 	mvn	r2, #0	; 0x0
  59c108:	e59d100c 	ldr	r1, [sp, #12]
  59c10c:	e7d73012 	bfi	r3, r2, #0, #24
  59c110:	e58d31c0 	str	r3, [sp, #448]
  59c114:	e1a03c23 	lsr	r3, r3, #24
  59c118:	e7c0301f 	bfc	r3, #0, #1
  59c11c:	e5cd31c3 	strb	r3, [sp, #451]
  59c120:	e7963005 	ldr	r3, [r6, r5]
  59c124:	e1a00003 	mov	r0, r3
  59c128:	e5933000 	ldr	r3, [r3]
  59c12c:	e1a0e00f 	mov	lr, pc
  59c130:	e593f018 	ldr	pc, [r3, #24]
  59c134:	e1a01007 	mov	r1, r7
  59c138:	e1a02008 	mov	r2, r8
  59c13c:	e3a03001 	mov	r3, #1	; 0x1
  59c140:	e5cd30a8 	strb	r3, [sp, #168]
  59c144:	e3a03000 	mov	r3, #0	; 0x0
  59c148:	e5cd30a9 	strb	r3, [sp, #169]
  59c14c:	e5cd00ac 	strb	r0, [sp, #172]
  59c150:	e1a00004 	mov	r0, r4
  59c154:	e12fff3a 	blx	sl
  59c158:	e1a00008 	mov	r0, r8
  59c15c:	eb11f1d9 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  59c160:	e5ddc1b0 	ldrb	ip, [sp, #432]
  59c164:	e6af307c 	sxtb	r3, ip
  59c168:	e3730001 	cmn	r3, #1	; 0x1
  59c16c:	0a0001ec 	beq	59c924 <_Z9FillArrayPN7gameswf7ASArrayERKSt6vectorIP10CustomItem13GameAllocatorIS4_EE+0xe14>
  59c170:	e59d000c 	ldr	r0, [sp, #12]
  59c174:	e590367c 	ldr	r3, [r0, #1660]
  59c178:	e3530000 	cmp	r3, #0	; 0x0
  59c17c:	ba0001a2 	blt	59c80c <_Z9FillArrayPN7gameswf7ASArrayERKSt6vectorIP10CustomItem13GameAllocatorIS4_EE+0xcfc>
  59c180:	e5943000 	ldr	r3, [r4]
  59c184:	e28d7f62 	add	r7, sp, #392	; 0x188
  59c188:	e1a00007 	mov	r0, r7
  59c18c:	e3a01005 	mov	r1, #5	; 0x5
  59c190:	e28d8090 	add	r8, sp, #144	; 0x90
  59c194:	e593a01c 	ldr	sl, [r3, #28]
  59c198:	e3a03001 	mov	r3, #1	; 0x1
  59c19c:	e5cd3188 	strb	r3, [sp, #392]
  59c1a0:	e3a03000 	mov	r3, #0	; 0x0
  59c1a4:	e5cd3189 	strb	r3, [sp, #393]
  59c1a8:	eb0fab1e 	bl	986e28 <_ZN7gameswf6String6resizeEi>
  59c1ac:	e5ddb188 	ldrb	fp, [sp, #392]
  59c1b0:	e3a01006 	mov	r1, #6	; 0x6
  59c1b4:	e59f2818 	ldr	r2, [pc, #2072]	; 59c9d4 <_Z9FillArrayPN7gameswf7ASArrayERKSt6vectorIP10CustomItem13GameAllocatorIS4_EE+0xec4>
  59c1b8:	e6af307b 	sxtb	r3, fp
  59c1bc:	e08f2002 	add	r2, pc, r2
  59c1c0:	e3730001 	cmn	r3, #1	; 0x1
  59c1c4:	12870001 	addne	r0, r7, #1	; 0x1
  59c1c8:	059d0194 	ldreq	r0, [sp, #404]
  59c1cc:	eb0fb877 	bl	98a3b0 <_ZN7gameswf8Strcpy_sEPcjPKc>
  59c1d0:	e59d3198 	ldr	r3, [sp, #408]
  59c1d4:	e3e02000 	mvn	r2, #0	; 0x0
  59c1d8:	e59d100c 	ldr	r1, [sp, #12]
  59c1dc:	e7d73012 	bfi	r3, r2, #0, #24
  59c1e0:	e58d3198 	str	r3, [sp, #408]
  59c1e4:	e1a03c23 	lsr	r3, r3, #24
  59c1e8:	e7c0301f 	bfc	r3, #0, #1
  59c1ec:	e5cd319b 	strb	r3, [sp, #411]
  59c1f0:	e7963005 	ldr	r3, [r6, r5]
  59c1f4:	e1a00003 	mov	r0, r3
  59c1f8:	e5933000 	ldr	r3, [r3]
  59c1fc:	e1a0e00f 	mov	lr, pc
  59c200:	e593f024 	ldr	pc, [r3, #36]
  59c204:	e1a01007 	mov	r1, r7
  59c208:	e1a02008 	mov	r2, r8
  59c20c:	e3a03001 	mov	r3, #1	; 0x1
  59c210:	e5cd3090 	strb	r3, [sp, #144]
  59c214:	e3a03000 	mov	r3, #0	; 0x0
  59c218:	e5cd3091 	strb	r3, [sp, #145]
  59c21c:	e5cd0094 	strb	r0, [sp, #148]
  59c220:	e1a00004 	mov	r0, r4
  59c224:	e12fff3a 	blx	sl
  59c228:	e1a00008 	mov	r0, r8
  59c22c:	eb11f1a5 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  59c230:	e5ddc188 	ldrb	ip, [sp, #392]
  59c234:	e6af307c 	sxtb	r3, ip
  59c238:	e3730001 	cmn	r3, #1	; 0x1
  59c23c:	0a0001d4 	beq	59c994 <_Z9FillArrayPN7gameswf7ASArrayERKSt6vectorIP10CustomItem13GameAllocatorIS4_EE+0xe84>
  59c240:	e5943000 	ldr	r3, [r4]
  59c244:	e28d7f5d 	add	r7, sp, #372	; 0x174
  59c248:	e1a00007 	mov	r0, r7
  59c24c:	e3a01008 	mov	r1, #8	; 0x8
  59c250:	e28d8084 	add	r8, sp, #132	; 0x84
  59c254:	e593a01c 	ldr	sl, [r3, #28]
  59c258:	e3a03001 	mov	r3, #1	; 0x1
  59c25c:	e5cd3174 	strb	r3, [sp, #372]
  59c260:	e3a03000 	mov	r3, #0	; 0x0
  59c264:	e5cd3175 	strb	r3, [sp, #373]
  59c268:	eb0faaee 	bl	986e28 <_ZN7gameswf6String6resizeEi>
  59c26c:	e5dd0174 	ldrb	r0, [sp, #372]
  59c270:	e3a01009 	mov	r1, #9	; 0x9
  59c274:	e59f275c 	ldr	r2, [pc, #1884]	; 59c9d8 <_Z9FillArrayPN7gameswf7ASArrayERKSt6vectorIP10CustomItem13GameAllocatorIS4_EE+0xec8>
  59c278:	e6af3070 	sxtb	r3, r0
  59c27c:	e08f2002 	add	r2, pc, r2
  59c280:	e3730001 	cmn	r3, #1	; 0x1
  59c284:	12870001 	addne	r0, r7, #1	; 0x1
  59c288:	059d0180 	ldreq	r0, [sp, #384]
  59c28c:	eb0fb847 	bl	98a3b0 <_ZN7gameswf8Strcpy_sEPcjPKc>
  59c290:	e59d3184 	ldr	r3, [sp, #388]
  59c294:	e3e02000 	mvn	r2, #0	; 0x0
  59c298:	e59d100c 	ldr	r1, [sp, #12]
  59c29c:	e7d73012 	bfi	r3, r2, #0, #24
  59c2a0:	e58d3184 	str	r3, [sp, #388]
  59c2a4:	e1a03c23 	lsr	r3, r3, #24
  59c2a8:	e7c0301f 	bfc	r3, #0, #1
  59c2ac:	e5cd3187 	strb	r3, [sp, #391]
  59c2b0:	e7963005 	ldr	r3, [r6, r5]
  59c2b4:	e1a00003 	mov	r0, r3
  59c2b8:	e5933000 	ldr	r3, [r3]
  59c2bc:	e1a0e00f 	mov	lr, pc
  59c2c0:	e593f000 	ldr	pc, [r3]
  59c2c4:	e1a01007 	mov	r1, r7
  59c2c8:	e1a02008 	mov	r2, r8
  59c2cc:	e3a03001 	mov	r3, #1	; 0x1
  59c2d0:	e5cd3084 	strb	r3, [sp, #132]
  59c2d4:	e3a03000 	mov	r3, #0	; 0x0
  59c2d8:	e5cd3085 	strb	r3, [sp, #133]
  59c2dc:	e5cd0088 	strb	r0, [sp, #136]
  59c2e0:	e1a00004 	mov	r0, r4
  59c2e4:	e12fff3a 	blx	sl
  59c2e8:	e1a00008 	mov	r0, r8
  59c2ec:	eb11f175 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  59c2f0:	e5dd1174 	ldrb	r1, [sp, #372]
  59c2f4:	e6af3071 	sxtb	r3, r1
  59c2f8:	e3730001 	cmn	r3, #1	; 0x1
  59c2fc:	0a000174 	beq	59c8d4 <_Z9FillArrayPN7gameswf7ASArrayERKSt6vectorIP10CustomItem13GameAllocatorIS4_EE+0xdc4>
  59c300:	e5943000 	ldr	r3, [r4]
  59c304:	e28d8e16 	add	r8, sp, #352	; 0x160
  59c308:	e1a00008 	mov	r0, r8
  59c30c:	e3a01006 	mov	r1, #6	; 0x6
  59c310:	e28d7078 	add	r7, sp, #120	; 0x78
  59c314:	e593901c 	ldr	r9, [r3, #28]
  59c318:	e3a03001 	mov	r3, #1	; 0x1
  59c31c:	e5cd3160 	strb	r3, [sp, #352]
  59c320:	e3a03000 	mov	r3, #0	; 0x0
  59c324:	e5cd3161 	strb	r3, [sp, #353]
  59c328:	eb0faabe 	bl	986e28 <_ZN7gameswf6String6resizeEi>
  59c32c:	e5dd2160 	ldrb	r2, [sp, #352]
  59c330:	e3a01007 	mov	r1, #7	; 0x7
  59c334:	e6af3072 	sxtb	r3, r2
  59c338:	e59f269c 	ldr	r2, [pc, #1692]	; 59c9dc <_Z9FillArrayPN7gameswf7ASArrayERKSt6vectorIP10CustomItem13GameAllocatorIS4_EE+0xecc>
  59c33c:	e3730001 	cmn	r3, #1	; 0x1
  59c340:	12880001 	addne	r0, r8, #1	; 0x1
  59c344:	e08f2002 	add	r2, pc, r2
  59c348:	059d016c 	ldreq	r0, [sp, #364]
  59c34c:	eb0fb817 	bl	98a3b0 <_ZN7gameswf8Strcpy_sEPcjPKc>
  59c350:	e59d3170 	ldr	r3, [sp, #368]
  59c354:	e3e02000 	mvn	r2, #0	; 0x0
  59c358:	e30f1ec8 	movw	r1, #65224	; 0xfec8
  59c35c:	e7d73012 	bfi	r3, r2, #0, #24
  59c360:	e58d3170 	str	r3, [sp, #368]
  59c364:	e28dcd09 	add	ip, sp, #576	; 0x240
  59c368:	e34f1fff 	movt	r1, #65535	; 0xffff
  59c36c:	e1a03c23 	lsr	r3, r3, #24
  59c370:	e1a02007 	mov	r2, r7
  59c374:	e7c0301f 	bfc	r3, #0, #1
  59c378:	e5cd3173 	strb	r3, [sp, #371]
  59c37c:	e7960005 	ldr	r0, [r6, r5]
  59c380:	ed907a05 	flds	s14, [r0, #20]
  59c384:	eeb87bc7 	fsitod	d7, s14
  59c388:	e3a00002 	mov	r0, #2	; 0x2
  59c38c:	e5cd0078 	strb	r0, [sp, #120]
  59c390:	e3a00000 	mov	r0, #0	; 0x0
  59c394:	e5cd0079 	strb	r0, [sp, #121]
  59c398:	e2873004 	add	r3, r7, #4	; 0x4
  59c39c:	ec5bab17 	vmov	sl, fp, d7
  59c3a0:	e18ca0f1 	strd	sl, [ip, r1]
  59c3a4:	e59da000 	ldr	sl, [sp]
  59c3a8:	e89a0003 	ldm	sl, {r0, r1}
  59c3ac:	e8830003 	stm	r3, {r0, r1}
  59c3b0:	e1a01008 	mov	r1, r8
  59c3b4:	e1a00004 	mov	r0, r4
  59c3b8:	e12fff39 	blx	r9
  59c3bc:	e1a00007 	mov	r0, r7
  59c3c0:	eb11f140 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  59c3c4:	e5ddb160 	ldrb	fp, [sp, #352]
  59c3c8:	e6af307b 	sxtb	r3, fp
  59c3cc:	e3730001 	cmn	r3, #1	; 0x1
  59c3d0:	0a00013b 	beq	59c8c4 <_Z9FillArrayPN7gameswf7ASArrayERKSt6vectorIP10CustomItem13GameAllocatorIS4_EE+0xdb4>
  59c3d4:	e3a01000 	mov	r1, #0	; 0x0
  59c3d8:	e3a00060 	mov	r0, #96	; 0x60
  59c3dc:	eb0faa1f 	bl	986c60 <_ZnwjN7gameswf7MemHintE>
  59c3e0:	e3a01000 	mov	r1, #0	; 0x0
  59c3e4:	e1a07000 	mov	r7, r0
  59c3e8:	eb0f89a4 	bl	97ea80 <_ZN7gameswf7ASArrayC1EPNS_6PlayerE>
  59c3ec:	e796c005 	ldr	ip, [r6, r5]
  59c3f0:	e5973054 	ldr	r3, [r7, #84]
  59c3f4:	e28cb040 	add	fp, ip, #64	; 0x40
  59c3f8:	e3530000 	cmp	r3, #0	; 0x0
  59c3fc:	e58dc008 	str	ip, [sp, #8]
  59c400:	da000011 	ble	59c44c <_Z9FillArrayPN7gameswf7ASArrayERKSt6vectorIP10CustomItem13GameAllocatorIS4_EE+0x93c>
  59c404:	e3a0a000 	mov	sl, #0	; 0x0
  59c408:	e3a01000 	mov	r1, #0	; 0x0
  59c40c:	e3a0000c 	mov	r0, #12	; 0xc
  59c410:	eb0faa12 	bl	986c60 <_ZnwjN7gameswf7MemHintE>
  59c414:	e1a08000 	mov	r8, r0
  59c418:	e1a01000 	mov	r1, r0
  59c41c:	e1a00007 	mov	r0, r7
  59c420:	e5c8a000 	strb	sl, [r8]
  59c424:	e5c8a001 	strb	sl, [r8, #1]
  59c428:	eb0f8b8b 	bl	97f25c <_ZN7gameswf7ASArray3popEPNS_7ASValueE>
  59c42c:	e1a00008 	mov	r0, r8
  59c430:	eb11f124 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  59c434:	e1a00008 	mov	r0, r8
  59c438:	e3a01000 	mov	r1, #0	; 0x0
  59c43c:	eb0fa9e0 	bl	986bc4 <_ZN7gameswf13free_internalEPvj>
  59c440:	e5973054 	ldr	r3, [r7, #84]
  59c444:	e3530000 	cmp	r3, #0	; 0x0
  59c448:	caffffee 	bgt	59c408 <_Z9FillArrayPN7gameswf7ASArrayERKSt6vectorIP10CustomItem13GameAllocatorIS4_EE+0x8f8>
  59c44c:	e59d0008 	ldr	r0, [sp, #8]
  59c450:	e28da03c 	add	sl, sp, #60	; 0x3c
  59c454:	e30f9ec8 	movw	r9, #65224	; 0xfec8
  59c458:	e28a3004 	add	r3, sl, #4	; 0x4
  59c45c:	e34f9fff 	movt	r9, #65535	; 0xffff
  59c460:	e5908040 	ldr	r8, [r0, #64]
  59c464:	e58d5008 	str	r5, [sp, #8]
  59c468:	e58d6010 	str	r6, [sp, #16]
  59c46c:	e1a06003 	mov	r6, r3
  59c470:	e59d5000 	ldr	r5, [sp]
  59c474:	ea00000f 	b	59c4b8 <_Z9FillArrayPN7gameswf7ASArrayERKSt6vectorIP10CustomItem13GameAllocatorIS4_EE+0x9a8>
  59c478:	ecb87a01 	fldmias	r8!, {s14}
  59c47c:	eeb87bc7 	fsitod	d7, s14
  59c480:	e3a01002 	mov	r1, #2	; 0x2
  59c484:	e3a02000 	mov	r2, #0	; 0x0
  59c488:	e5cd103c 	strb	r1, [sp, #60]
  59c48c:	e5cd203d 	strb	r2, [sp, #61]
  59c490:	e28d2d09 	add	r2, sp, #576	; 0x240
  59c494:	ec510b17 	vmov	r0, r1, d7
  59c498:	e18200f9 	strd	r0, [r2, r9]
  59c49c:	e8950003 	ldm	r5, {r0, r1}
  59c4a0:	e8860003 	stm	r6, {r0, r1}
  59c4a4:	e1a00007 	mov	r0, r7
  59c4a8:	e1a0100a 	mov	r1, sl
  59c4ac:	eb0f8b2f 	bl	97f170 <_ZN7gameswf7ASArray4pushERKNS_7ASValueE>
  59c4b0:	e1a0000a 	mov	r0, sl
  59c4b4:	eb11f103 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  59c4b8:	e59b3004 	ldr	r3, [fp, #4]
  59c4bc:	e1530008 	cmp	r3, r8
  59c4c0:	1affffec 	bne	59c478 <_Z9FillArrayPN7gameswf7ASArrayERKSt6vectorIP10CustomItem13GameAllocatorIS4_EE+0x968>
  59c4c4:	e5943000 	ldr	r3, [r4]
  59c4c8:	e28d8f53 	add	r8, sp, #332	; 0x14c
  59c4cc:	e1a00008 	mov	r0, r8
  59c4d0:	e3a01005 	mov	r1, #5	; 0x5
  59c4d4:	e59d5008 	ldr	r5, [sp, #8]
  59c4d8:	e593901c 	ldr	r9, [r3, #28]
  59c4dc:	e3a03001 	mov	r3, #1	; 0x1
  59c4e0:	e59d6010 	ldr	r6, [sp, #16]
  59c4e4:	e5cd314c 	strb	r3, [sp, #332]
  59c4e8:	e3a03000 	mov	r3, #0	; 0x0
  59c4ec:	e5cd314d 	strb	r3, [sp, #333]
  59c4f0:	eb0faa4c 	bl	986e28 <_ZN7gameswf6String6resizeEi>
  59c4f4:	e5dda14c 	ldrb	sl, [sp, #332]
  59c4f8:	e3a01006 	mov	r1, #6	; 0x6
  59c4fc:	e59f24dc 	ldr	r2, [pc, #1244]	; 59c9e0 <_Z9FillArrayPN7gameswf7ASArrayERKSt6vectorIP10CustomItem13GameAllocatorIS4_EE+0xed0>
  59c500:	e6af307a 	sxtb	r3, sl
  59c504:	e08f2002 	add	r2, pc, r2
  59c508:	e3730001 	cmn	r3, #1	; 0x1
  59c50c:	e28da06c 	add	sl, sp, #108	; 0x6c
  59c510:	12880001 	addne	r0, r8, #1	; 0x1
  59c514:	059d0158 	ldreq	r0, [sp, #344]
  59c518:	eb0fb7a4 	bl	98a3b0 <_ZN7gameswf8Strcpy_sEPcjPKc>
  59c51c:	e59d315c 	ldr	r3, [sp, #348]
  59c520:	e3e02000 	mvn	r2, #0	; 0x0
  59c524:	e1a00007 	mov	r0, r7
  59c528:	e7d73012 	bfi	r3, r2, #0, #24
  59c52c:	e58d315c 	str	r3, [sp, #348]
  59c530:	e3a02005 	mov	r2, #5	; 0x5
  59c534:	e58d7070 	str	r7, [sp, #112]
  59c538:	e1a03c23 	lsr	r3, r3, #24
  59c53c:	e5cd206c 	strb	r2, [sp, #108]
  59c540:	e7c0301f 	bfc	r3, #0, #1
  59c544:	e5cd315f 	strb	r3, [sp, #351]
  59c548:	e3a03000 	mov	r3, #0	; 0x0
  59c54c:	e5cd306d 	strb	r3, [sp, #109]
  59c550:	eb0fb5d0 	bl	989c98 <_ZNK7gameswf10RefCounted6addRefEv>
  59c554:	e1a01008 	mov	r1, r8
  59c558:	e1a0200a 	mov	r2, sl
  59c55c:	e1a00004 	mov	r0, r4
  59c560:	e12fff39 	blx	r9
  59c564:	e1a0000a 	mov	r0, sl
  59c568:	eb11f0d6 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  59c56c:	e5ddb14c 	ldrb	fp, [sp, #332]
  59c570:	e6af307b 	sxtb	r3, fp
  59c574:	e3730001 	cmn	r3, #1	; 0x1
  59c578:	0a0000e5 	beq	59c914 <_Z9FillArrayPN7gameswf7ASArrayERKSt6vectorIP10CustomItem13GameAllocatorIS4_EE+0xe04>
  59c57c:	e5943000 	ldr	r3, [r4]
  59c580:	e28d8f4e 	add	r8, sp, #312	; 0x138
  59c584:	e1a00008 	mov	r0, r8
  59c588:	e3a01003 	mov	r1, #3	; 0x3
  59c58c:	e28d7060 	add	r7, sp, #96	; 0x60
  59c590:	e593a01c 	ldr	sl, [r3, #28]
  59c594:	e3a03001 	mov	r3, #1	; 0x1
  59c598:	e5cd3138 	strb	r3, [sp, #312]
  59c59c:	e3a03000 	mov	r3, #0	; 0x0
  59c5a0:	e5cd3139 	strb	r3, [sp, #313]
  59c5a4:	eb0faa1f 	bl	986e28 <_ZN7gameswf6String6resizeEi>
  59c5a8:	e5dd3138 	ldrb	r3, [sp, #312]
  59c5ac:	e3a01004 	mov	r1, #4	; 0x4
  59c5b0:	e59f242c 	ldr	r2, [pc, #1068]	; 59c9e4 <_Z9FillArrayPN7gameswf7ASArrayERKSt6vectorIP10CustomItem13GameAllocatorIS4_EE+0xed4>
  59c5b4:	e35300ff 	cmp	r3, #255	; 0xff
  59c5b8:	12880001 	addne	r0, r8, #1	; 0x1
  59c5bc:	e08f2002 	add	r2, pc, r2
  59c5c0:	059d0144 	ldreq	r0, [sp, #324]
  59c5c4:	eb0fb779 	bl	98a3b0 <_ZN7gameswf8Strcpy_sEPcjPKc>
  59c5c8:	e59d3148 	ldr	r3, [sp, #328]
  59c5cc:	e3e02000 	mvn	r2, #0	; 0x0
  59c5d0:	e7d73012 	bfi	r3, r2, #0, #24
  59c5d4:	e58d3148 	str	r3, [sp, #328]
  59c5d8:	e1a03c23 	lsr	r3, r3, #24
  59c5dc:	e7c0301f 	bfc	r3, #0, #1
  59c5e0:	e5cd314b 	strb	r3, [sp, #331]
  59c5e4:	e7960005 	ldr	r0, [r6, r5]
  59c5e8:	ebfc7617 	bl	4b9e4c <_ZNK8ShopItem14getDescriptionEv>
  59c5ec:	e1a01000 	mov	r1, r0
  59c5f0:	e59d0004 	ldr	r0, [sp, #4]
  59c5f4:	ebfe1fd3 	bl	524548 <_ZNK13StringManager9getStringEi>
  59c5f8:	e3a03000 	mov	r3, #0	; 0x0
  59c5fc:	e5cd3061 	strb	r3, [sp, #97]
  59c600:	e5cd3060 	strb	r3, [sp, #96]
  59c604:	e1a01000 	mov	r1, r0
  59c608:	e1a00007 	mov	r0, r7
  59c60c:	eb11f326 	bl	a192ac <_ZN7gameswf7ASValue9setStringEPKc>
  59c610:	e1a01008 	mov	r1, r8
  59c614:	e1a02007 	mov	r2, r7
  59c618:	e1a00004 	mov	r0, r4
  59c61c:	e12fff3a 	blx	sl
  59c620:	e1a00007 	mov	r0, r7
  59c624:	eb11f0a7 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  59c628:	e5dd3138 	ldrb	r3, [sp, #312]
  59c62c:	e35300ff 	cmp	r3, #255	; 0xff
  59c630:	0a0000b3 	beq	59c904 <_Z9FillArrayPN7gameswf7ASArrayERKSt6vectorIP10CustomItem13GameAllocatorIS4_EE+0xdf4>
  59c634:	e5943000 	ldr	r3, [r4]
  59c638:	e28d8f49 	add	r8, sp, #292	; 0x124
  59c63c:	e1a00008 	mov	r0, r8
  59c640:	e3a01007 	mov	r1, #7	; 0x7
  59c644:	e28d7054 	add	r7, sp, #84	; 0x54
  59c648:	e593901c 	ldr	r9, [r3, #28]
  59c64c:	e3a03001 	mov	r3, #1	; 0x1
  59c650:	e5cd3124 	strb	r3, [sp, #292]
  59c654:	e3a03000 	mov	r3, #0	; 0x0
  59c658:	e5cd3125 	strb	r3, [sp, #293]
  59c65c:	eb0fa9f1 	bl	986e28 <_ZN7gameswf6String6resizeEi>
  59c660:	e5dd3124 	ldrb	r3, [sp, #292]
  59c664:	e3a01008 	mov	r1, #8	; 0x8
  59c668:	e59f2378 	ldr	r2, [pc, #888]	; 59c9e8 <_Z9FillArrayPN7gameswf7ASArrayERKSt6vectorIP10CustomItem13GameAllocatorIS4_EE+0xed8>
  59c66c:	e35300ff 	cmp	r3, #255	; 0xff
  59c670:	12880001 	addne	r0, r8, #1	; 0x1
  59c674:	e08f2002 	add	r2, pc, r2
  59c678:	059d0130 	ldreq	r0, [sp, #304]
  59c67c:	eb0fb74b 	bl	98a3b0 <_ZN7gameswf8Strcpy_sEPcjPKc>
  59c680:	e59d3134 	ldr	r3, [sp, #308]
  59c684:	e3e02000 	mvn	r2, #0	; 0x0
  59c688:	e7d73012 	bfi	r3, r2, #0, #24
  59c68c:	e58d3134 	str	r3, [sp, #308]
  59c690:	e1a03c23 	lsr	r3, r3, #24
  59c694:	e7c0301f 	bfc	r3, #0, #1
  59c698:	e5cd3137 	strb	r3, [sp, #311]
  59c69c:	ebfb11fe 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  59c6a0:	e7963005 	ldr	r3, [r6, r5]
  59c6a4:	e5931004 	ldr	r1, [r3, #4]
  59c6a8:	ebfb1d4a 	bl	463bd8 <_ZNK12StoryManager28GetLevelThatUnlockCustomItemEi>
  59c6ac:	e30f1ec8 	movw	r1, #65224	; 0xfec8
  59c6b0:	e28dcd09 	add	ip, sp, #576	; 0x240
  59c6b4:	e34f1fff 	movt	r1, #65535	; 0xffff
  59c6b8:	e3a03002 	mov	r3, #2	; 0x2
  59c6bc:	e5cd3054 	strb	r3, [sp, #84]
  59c6c0:	e3a03000 	mov	r3, #0	; 0x0
  59c6c4:	e5cd3055 	strb	r3, [sp, #85]
  59c6c8:	e2873004 	add	r3, r7, #4	; 0x4
  59c6cc:	e1a02007 	mov	r2, r7
  59c6d0:	e2800001 	add	r0, r0, #1	; 0x1
  59c6d4:	ee070a10 	fmsr	s14, r0
  59c6d8:	eeb87bc7 	fsitod	d7, s14
  59c6dc:	ec5bab17 	vmov	sl, fp, d7
  59c6e0:	e18ca0f1 	strd	sl, [ip, r1]
  59c6e4:	e59da000 	ldr	sl, [sp]
  59c6e8:	e89a0003 	ldm	sl, {r0, r1}
  59c6ec:	e8830003 	stm	r3, {r0, r1}
  59c6f0:	e1a01008 	mov	r1, r8
  59c6f4:	e1a00004 	mov	r0, r4
  59c6f8:	e12fff39 	blx	r9
  59c6fc:	e1a00007 	mov	r0, r7
  59c700:	eb11f070 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  59c704:	e5dd3124 	ldrb	r3, [sp, #292]
  59c708:	e35300ff 	cmp	r3, #255	; 0xff
  59c70c:	0a000078 	beq	59c8f4 <_Z9FillArrayPN7gameswf7ASArrayERKSt6vectorIP10CustomItem13GameAllocatorIS4_EE+0xde4>
  59c710:	e5943000 	ldr	r3, [r4]
  59c714:	e28d7e11 	add	r7, sp, #272	; 0x110
  59c718:	e1a00007 	mov	r0, r7
  59c71c:	e3a0100b 	mov	r1, #11	; 0xb
  59c720:	e28d8048 	add	r8, sp, #72	; 0x48
  59c724:	e593a01c 	ldr	sl, [r3, #28]
  59c728:	e3a03001 	mov	r3, #1	; 0x1
  59c72c:	e5cd3110 	strb	r3, [sp, #272]
  59c730:	e3a03000 	mov	r3, #0	; 0x0
  59c734:	e5cd3111 	strb	r3, [sp, #273]
  59c738:	eb0fa9ba 	bl	986e28 <_ZN7gameswf6String6resizeEi>
  59c73c:	e5dd3110 	ldrb	r3, [sp, #272]
  59c740:	e3a0100c 	mov	r1, #12	; 0xc
  59c744:	e59f22a0 	ldr	r2, [pc, #672]	; 59c9ec <_Z9FillArrayPN7gameswf7ASArrayERKSt6vectorIP10CustomItem13GameAllocatorIS4_EE+0xedc>
  59c748:	e35300ff 	cmp	r3, #255	; 0xff
  59c74c:	12870001 	addne	r0, r7, #1	; 0x1
  59c750:	e08f2002 	add	r2, pc, r2
  59c754:	059d011c 	ldreq	r0, [sp, #284]
  59c758:	eb0fb714 	bl	98a3b0 <_ZN7gameswf8Strcpy_sEPcjPKc>
  59c75c:	e59d3120 	ldr	r3, [sp, #288]
  59c760:	e3e02000 	mvn	r2, #0	; 0x0
  59c764:	e1a01007 	mov	r1, r7
  59c768:	e7d73012 	bfi	r3, r2, #0, #24
  59c76c:	e58d3120 	str	r3, [sp, #288]
  59c770:	e1a02008 	mov	r2, r8
  59c774:	e3a0c001 	mov	ip, #1	; 0x1
  59c778:	e1a03c23 	lsr	r3, r3, #24
  59c77c:	e1a00004 	mov	r0, r4
  59c780:	e7c0301f 	bfc	r3, #0, #1
  59c784:	e5cd3123 	strb	r3, [sp, #291]
  59c788:	e7963005 	ldr	r3, [r6, r5]
  59c78c:	e5d33028 	ldrb	r3, [r3, #40]
  59c790:	e5cdc048 	strb	ip, [sp, #72]
  59c794:	e3a0c000 	mov	ip, #0	; 0x0
  59c798:	e5cdc049 	strb	ip, [sp, #73]
  59c79c:	e5cd304c 	strb	r3, [sp, #76]
  59c7a0:	e12fff3a 	blx	sl
  59c7a4:	e1a00008 	mov	r0, r8
  59c7a8:	eb11f046 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  59c7ac:	e5dd3110 	ldrb	r3, [sp, #272]
  59c7b0:	e35300ff 	cmp	r3, #255	; 0xff
  59c7b4:	0a00004a 	beq	59c8e4 <_Z9FillArrayPN7gameswf7ASArrayERKSt6vectorIP10CustomItem13GameAllocatorIS4_EE+0xdd4>
  59c7b8:	e28d40fc 	add	r4, sp, #252	; 0xfc
  59c7bc:	e59d001c 	ldr	r0, [sp, #28]
  59c7c0:	e1a01004 	mov	r1, r4
  59c7c4:	e2855004 	add	r5, r5, #4	; 0x4
  59c7c8:	eb0f8a68 	bl	97f170 <_ZN7gameswf7ASArray4pushERKNS_7ASValueE>
  59c7cc:	e1a00004 	mov	r0, r4
  59c7d0:	eb11f03c 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  59c7d4:	e59db018 	ldr	fp, [sp, #24]
  59c7d8:	e0863005 	add	r3, r6, r5
  59c7dc:	e59b2004 	ldr	r2, [fp, #4]
  59c7e0:	e1520003 	cmp	r2, r3
  59c7e4:	1afffcf1 	bne	59bbb0 <_Z9FillArrayPN7gameswf7ASArrayERKSt6vectorIP10CustomItem13GameAllocatorIS4_EE+0xa0>
  59c7e8:	e59d0014 	ldr	r0, [sp, #20]
  59c7ec:	e59dc034 	ldr	ip, [sp, #52]
  59c7f0:	e59d223c 	ldr	r2, [sp, #572]
  59c7f4:	e790300c 	ldr	r3, [r0, ip]
  59c7f8:	e5933000 	ldr	r3, [r3]
  59c7fc:	e1520003 	cmp	r2, r3
  59c800:	1a000067 	bne	59c9a4 <_Z9FillArrayPN7gameswf7ASArrayERKSt6vectorIP10CustomItem13GameAllocatorIS4_EE+0xe94>
  59c804:	e28ddf91 	add	sp, sp, #580	; 0x244
  59c808:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  59c80c:	e5943000 	ldr	r3, [r4]
  59c810:	e28d7f67 	add	r7, sp, #412	; 0x19c
  59c814:	e1a00007 	mov	r0, r7
  59c818:	e3a01005 	mov	r1, #5	; 0x5
  59c81c:	e28d809c 	add	r8, sp, #156	; 0x9c
  59c820:	e593a01c 	ldr	sl, [r3, #28]
  59c824:	e3a03001 	mov	r3, #1	; 0x1
  59c828:	e5cd319c 	strb	r3, [sp, #412]
  59c82c:	e3a03000 	mov	r3, #0	; 0x0
  59c830:	e5cd319d 	strb	r3, [sp, #413]
  59c834:	eb0fa97b 	bl	986e28 <_ZN7gameswf6String6resizeEi>
  59c838:	e5dd119c 	ldrb	r1, [sp, #412]
  59c83c:	e59f21ac 	ldr	r2, [pc, #428]	; 59c9f0 <_Z9FillArrayPN7gameswf7ASArrayERKSt6vectorIP10CustomItem13GameAllocatorIS4_EE+0xee0>
  59c840:	e6af3071 	sxtb	r3, r1
  59c844:	e08f2002 	add	r2, pc, r2
  59c848:	e3730001 	cmn	r3, #1	; 0x1
  59c84c:	e3a01006 	mov	r1, #6	; 0x6
  59c850:	12870001 	addne	r0, r7, #1	; 0x1
  59c854:	059d01a8 	ldreq	r0, [sp, #424]
  59c858:	eb0fb6d4 	bl	98a3b0 <_ZN7gameswf8Strcpy_sEPcjPKc>
  59c85c:	e59d31ac 	ldr	r3, [sp, #428]
  59c860:	e3e02000 	mvn	r2, #0	; 0x0
  59c864:	e1a01007 	mov	r1, r7
  59c868:	e7d73012 	bfi	r3, r2, #0, #24
  59c86c:	e58d31ac 	str	r3, [sp, #428]
  59c870:	e3a02000 	mov	r2, #0	; 0x0
  59c874:	e1a00004 	mov	r0, r4
  59c878:	e1a03c23 	lsr	r3, r3, #24
  59c87c:	e5cd20a0 	strb	r2, [sp, #160]
  59c880:	e5cd209d 	strb	r2, [sp, #157]
  59c884:	e7c0301f 	bfc	r3, #0, #1
  59c888:	e1a02008 	mov	r2, r8
  59c88c:	e5cd31af 	strb	r3, [sp, #431]
  59c890:	e3a03001 	mov	r3, #1	; 0x1
  59c894:	e5cd309c 	strb	r3, [sp, #156]
  59c898:	e12fff3a 	blx	sl
  59c89c:	e1a00008 	mov	r0, r8
  59c8a0:	eb11f008 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  59c8a4:	e5dd219c 	ldrb	r2, [sp, #412]
  59c8a8:	e6af3072 	sxtb	r3, r2
  59c8ac:	e3730001 	cmn	r3, #1	; 0x1
  59c8b0:	1afffe62 	bne	59c240 <_Z9FillArrayPN7gameswf7ASArrayERKSt6vectorIP10CustomItem13GameAllocatorIS4_EE+0x730>
  59c8b4:	e59d01a8 	ldr	r0, [sp, #424]
  59c8b8:	e59d11a4 	ldr	r1, [sp, #420]
  59c8bc:	eb0fa8c0 	bl	986bc4 <_ZN7gameswf13free_internalEPvj>
  59c8c0:	eafffe5e 	b	59c240 <_Z9FillArrayPN7gameswf7ASArrayERKSt6vectorIP10CustomItem13GameAllocatorIS4_EE+0x730>
  59c8c4:	e59d016c 	ldr	r0, [sp, #364]
  59c8c8:	e59d1168 	ldr	r1, [sp, #360]
  59c8cc:	eb0fa8bc 	bl	986bc4 <_ZN7gameswf13free_internalEPvj>
  59c8d0:	eafffebf 	b	59c3d4 <_Z9FillArrayPN7gameswf7ASArrayERKSt6vectorIP10CustomItem13GameAllocatorIS4_EE+0x8c4>
  59c8d4:	e59d0180 	ldr	r0, [sp, #384]
  59c8d8:	e59d117c 	ldr	r1, [sp, #380]
  59c8dc:	eb0fa8b8 	bl	986bc4 <_ZN7gameswf13free_internalEPvj>
  59c8e0:	eafffe86 	b	59c300 <_Z9FillArrayPN7gameswf7ASArrayERKSt6vectorIP10CustomItem13GameAllocatorIS4_EE+0x7f0>
  59c8e4:	e59d011c 	ldr	r0, [sp, #284]
  59c8e8:	e59d1118 	ldr	r1, [sp, #280]
  59c8ec:	eb0fa8b4 	bl	986bc4 <_ZN7gameswf13free_internalEPvj>
  59c8f0:	eaffffb0 	b	59c7b8 <_Z9FillArrayPN7gameswf7ASArrayERKSt6vectorIP10CustomItem13GameAllocatorIS4_EE+0xca8>
  59c8f4:	e59d0130 	ldr	r0, [sp, #304]
  59c8f8:	e59d112c 	ldr	r1, [sp, #300]
  59c8fc:	eb0fa8b0 	bl	986bc4 <_ZN7gameswf13free_internalEPvj>
  59c900:	eaffff82 	b	59c710 <_Z9FillArrayPN7gameswf7ASArrayERKSt6vectorIP10CustomItem13GameAllocatorIS4_EE+0xc00>
  59c904:	e59d0144 	ldr	r0, [sp, #324]
  59c908:	e59d1140 	ldr	r1, [sp, #320]
  59c90c:	eb0fa8ac 	bl	986bc4 <_ZN7gameswf13free_internalEPvj>
  59c910:	eaffff47 	b	59c634 <_Z9FillArrayPN7gameswf7ASArrayERKSt6vectorIP10CustomItem13GameAllocatorIS4_EE+0xb24>
  59c914:	e59d0158 	ldr	r0, [sp, #344]
  59c918:	e59d1154 	ldr	r1, [sp, #340]
  59c91c:	eb0fa8a8 	bl	986bc4 <_ZN7gameswf13free_internalEPvj>
  59c920:	eaffff15 	b	59c57c <_Z9FillArrayPN7gameswf7ASArrayERKSt6vectorIP10CustomItem13GameAllocatorIS4_EE+0xa6c>
  59c924:	e59d01bc 	ldr	r0, [sp, #444]
  59c928:	e59d11b8 	ldr	r1, [sp, #440]
  59c92c:	eb0fa8a4 	bl	986bc4 <_ZN7gameswf13free_internalEPvj>
  59c930:	eafffe0e 	b	59c170 <_Z9FillArrayPN7gameswf7ASArrayERKSt6vectorIP10CustomItem13GameAllocatorIS4_EE+0x660>
  59c934:	e59d01d0 	ldr	r0, [sp, #464]
  59c938:	e59d11cc 	ldr	r1, [sp, #460]
  59c93c:	eb0fa8a0 	bl	986bc4 <_ZN7gameswf13free_internalEPvj>
  59c940:	eafffdda 	b	59c0b0 <_Z9FillArrayPN7gameswf7ASArrayERKSt6vectorIP10CustomItem13GameAllocatorIS4_EE+0x5a0>
  59c944:	e59d01e4 	ldr	r0, [sp, #484]
  59c948:	e59d11e0 	ldr	r1, [sp, #480]
  59c94c:	eb0fa89c 	bl	986bc4 <_ZN7gameswf13free_internalEPvj>
  59c950:	eafffda5 	b	59bfec <_Z9FillArrayPN7gameswf7ASArrayERKSt6vectorIP10CustomItem13GameAllocatorIS4_EE+0x4dc>
  59c954:	e59d01f8 	ldr	r0, [sp, #504]
  59c958:	e59d11f4 	ldr	r1, [sp, #500]
  59c95c:	eb0fa898 	bl	986bc4 <_ZN7gameswf13free_internalEPvj>
  59c960:	eafffd71 	b	59bf2c <_Z9FillArrayPN7gameswf7ASArrayERKSt6vectorIP10CustomItem13GameAllocatorIS4_EE+0x41c>
  59c964:	e59d020c 	ldr	r0, [sp, #524]
  59c968:	e59d1208 	ldr	r1, [sp, #520]
  59c96c:	eb0fa894 	bl	986bc4 <_ZN7gameswf13free_internalEPvj>
  59c970:	eafffd39 	b	59be5c <_Z9FillArrayPN7gameswf7ASArrayERKSt6vectorIP10CustomItem13GameAllocatorIS4_EE+0x34c>
  59c974:	e59d0220 	ldr	r0, [sp, #544]
  59c978:	e59d121c 	ldr	r1, [sp, #540]
  59c97c:	eb0fa890 	bl	986bc4 <_ZN7gameswf13free_internalEPvj>
  59c980:	eafffd05 	b	59bd9c <_Z9FillArrayPN7gameswf7ASArrayERKSt6vectorIP10CustomItem13GameAllocatorIS4_EE+0x28c>
  59c984:	e59d0234 	ldr	r0, [sp, #564]
  59c988:	e59d1230 	ldr	r1, [sp, #560]
  59c98c:	eb0fa88c 	bl	986bc4 <_ZN7gameswf13free_internalEPvj>
  59c990:	eafffcd3 	b	59bce4 <_Z9FillArrayPN7gameswf7ASArrayERKSt6vectorIP10CustomItem13GameAllocatorIS4_EE+0x1d4>
  59c994:	e59d0194 	ldr	r0, [sp, #404]
  59c998:	e59d1190 	ldr	r1, [sp, #400]
  59c99c:	eb0fa888 	bl	986bc4 <_ZN7gameswf13free_internalEPvj>
  59c9a0:	eafffe26 	b	59c240 <_Z9FillArrayPN7gameswf7ASArrayERKSt6vectorIP10CustomItem13GameAllocatorIS4_EE+0x730>
  59c9a4:	ebf75020 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  59c9a8:	008e9984 	.word	0x008e9984
  59c9ac:	00004038 	.word	0x00004038
  59c9b0:	000047e0 	.word	0x000047e0
  59c9b4:	00003748 	.word	0x00003748
  59c9b8:	0081115c 	.word	0x0081115c
  59c9bc:	00810a84 	.word	0x00810a84
  59c9c0:	007b4070 	.word	0x007b4070
  59c9c4:	007b4068 	.word	0x007b4068
  59c9c8:	007b3ca4 	.word	0x007b3ca4
  59c9cc:	007b3bf4 	.word	0x007b3bf4
  59c9d0:	007b3b38 	.word	0x007b3b38
  59c9d4:	007b3a74 	.word	0x007b3a74
  59c9d8:	007b39bc 	.word	0x007b39bc
  59c9dc:	007b3900 	.word	0x007b3900
  59c9e0:	007b3748 	.word	0x007b3748
  59c9e4:	007c57a0 	.word	0x007c57a0
  59c9e8:	007b35e0 	.word	0x007b35e0
  59c9ec:	007b350c 	.word	0x007b350c
  59c9f0:	007b33ec 	.word	0x007b33ec
