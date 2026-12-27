/* _Z22NativeGetDefaultValuesRKN7gameswf12FunctionCallE
 * NativeGetDefaultValues(gameswf::FunctionCall const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29538
 * Address: 0x005acc4c  Size: 0x950
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: free function taking gameswf::FunctionCall
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 29538
 * Status: analysis listing
 */

005acc4c <_Z22NativeGetDefaultValuesRKN7gameswf12FunctionCallE>:
  5acc4c:	e59f2908 	ldr	r2, [pc, #2312]	; 5ad55c <_Z22NativeGetDefaultValuesRKN7gameswf12FunctionCallE+0x910>
  5acc50:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  5acc54:	ed2d8b02 	vstmdb	sp!, {d8}
  5acc58:	e24ddfb3 	sub	sp, sp, #716	; 0x2cc
  5acc5c:	e59f18fc 	ldr	r1, [pc, #2300]	; 5ad560 <_Z22NativeGetDefaultValuesRKN7gameswf12FunctionCallE+0x914>
  5acc60:	e28da0e0 	add	sl, sp, #224	; 0xe0
  5acc64:	e58d201c 	str	r2, [sp, #28]
  5acc68:	e28d5e2b 	add	r5, sp, #688	; 0x2b0
  5acc6c:	e59d801c 	ldr	r8, [sp, #28]
  5acc70:	e08f1001 	add	r1, pc, r1
  5acc74:	e58d100c 	str	r1, [sp, #12]
  5acc78:	e28d40d4 	add	r4, sp, #212	; 0xd4
  5acc7c:	e58d0010 	str	r0, [sp, #16]
  5acc80:	e7911008 	ldr	r1, [r1, r8]
  5acc84:	e5903014 	ldr	r3, [r0, #20]
  5acc88:	e590200c 	ldr	r2, [r0, #12]
  5acc8c:	e5911000 	ldr	r1, [r1]
  5acc90:	e0833083 	add	r3, r3, r3, lsl #1
  5acc94:	e59f98c8 	ldr	r9, [pc, #2248]	; 5ad564 <_Z22NativeGetDefaultValuesRKN7gameswf12FunctionCallE+0x918>
  5acc98:	e59db00c 	ldr	fp, [sp, #12]
  5acc9c:	e58d12c4 	str	r1, [sp, #708]
  5acca0:	e1a03103 	lsl	r3, r3, #2
  5acca4:	e5922000 	ldr	r2, [r2]
  5acca8:	e0821003 	add	r1, r2, r3
  5accac:	e19230d3 	ldrsb	r3, [r2, r3]
  5accb0:	e79b2009 	ldr	r2, [fp, r9]
  5accb4:	e3530005 	cmp	r3, #5	; 0x5
  5accb8:	e3073ae8 	movw	r3, #31464	; 0x7ae8
  5accbc:	e3403001 	movt	r3, #1	; 0x1
  5accc0:	13a06000 	movne	r6, #0	; 0x0
  5accc4:	e5922000 	ldr	r2, [r2]
  5accc8:	05916004 	ldreq	r6, [r1, #4]
  5acccc:	e58d9014 	str	r9, [sp, #20]
  5accd0:	e58da008 	str	sl, [sp, #8]
  5accd4:	e28dafb2 	add	sl, sp, #712	; 0x2c8
  5accd8:	e7923003 	ldr	r3, [r2, r3]
  5accdc:	e58d3018 	str	r3, [sp, #24]
  5acce0:	ebf79012 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  5acce4:	ebfe5610 	bl	54252c <_ZNK12SoundManager18getSfxOptionVolumeEv>
  5acce8:	e5963000 	ldr	r3, [r6]
  5accec:	e59f1874 	ldr	r1, [pc, #2164]	; 5ad568 <_Z22NativeGetDefaultValuesRKN7gameswf12FunctionCallE+0x91c>
  5accf0:	e08f1001 	add	r1, pc, r1
  5accf4:	e593701c 	ldr	r7, [r3, #28]
  5accf8:	ee080a10 	fmsr	s16, r0
  5accfc:	eeb78ac8 	fcvtds	d8, s16
  5acd00:	e1a00005 	mov	r0, r5
  5acd04:	ebffb107 	bl	599128 <_ZN7gameswf7StringIC1EPKc>
  5acd08:	e59db008 	ldr	fp, [sp, #8]
  5acd0c:	e30f1e18 	movw	r1, #65048	; 0xfe18
  5acd10:	e3a03002 	mov	r3, #2	; 0x2
  5acd14:	e34f1fff 	movt	r1, #65535	; 0xffff
  5acd18:	e5cd30d4 	strb	r3, [sp, #212]
  5acd1c:	e3a03000 	mov	r3, #0	; 0x0
  5acd20:	e5cd30d5 	strb	r3, [sp, #213]
  5acd24:	e2843004 	add	r3, r4, #4	; 0x4
  5acd28:	e1a02004 	mov	r2, r4
  5acd2c:	ec598b18 	vmov	r8, r9, d8
  5acd30:	e18a80f1 	strd	r8, [sl, r1]
  5acd34:	e89b0003 	ldm	fp, {r0, r1}
  5acd38:	e8830003 	stm	r3, {r0, r1}
  5acd3c:	e1a01005 	mov	r1, r5
  5acd40:	e1a00006 	mov	r0, r6
  5acd44:	e12fff37 	blx	r7
  5acd48:	e1a00004 	mov	r0, r4
  5acd4c:	eb11aedd 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5acd50:	e5ddc2b0 	ldrb	ip, [sp, #688]
  5acd54:	e6af307c 	sxtb	r3, ip
  5acd58:	e3730001 	cmn	r3, #1	; 0x1
  5acd5c:	0a0001d1 	beq	5ad4a8 <_Z22NativeGetDefaultValuesRKN7gameswf12FunctionCallE+0x85c>
  5acd60:	ebf78ff2 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  5acd64:	e28d5fa7 	add	r5, sp, #668	; 0x29c
  5acd68:	ebfe55f5 	bl	542544 <_ZNK12SoundManager18getVfxOptionVolumeEv>
  5acd6c:	e5963000 	ldr	r3, [r6]
  5acd70:	e59f17f4 	ldr	r1, [pc, #2036]	; 5ad56c <_Z22NativeGetDefaultValuesRKN7gameswf12FunctionCallE+0x920>
  5acd74:	e28d40c8 	add	r4, sp, #200	; 0xc8
  5acd78:	e28dafb2 	add	sl, sp, #712	; 0x2c8
  5acd7c:	e08f1001 	add	r1, pc, r1
  5acd80:	e593701c 	ldr	r7, [r3, #28]
  5acd84:	ee080a10 	fmsr	s16, r0
  5acd88:	eeb78ac8 	fcvtds	d8, s16
  5acd8c:	e1a00005 	mov	r0, r5
  5acd90:	ebffb0e4 	bl	599128 <_ZN7gameswf7StringIC1EPKc>
  5acd94:	e59db008 	ldr	fp, [sp, #8]
  5acd98:	e30f1e18 	movw	r1, #65048	; 0xfe18
  5acd9c:	e3a03002 	mov	r3, #2	; 0x2
  5acda0:	e34f1fff 	movt	r1, #65535	; 0xffff
  5acda4:	e5cd30c8 	strb	r3, [sp, #200]
  5acda8:	e3a03000 	mov	r3, #0	; 0x0
  5acdac:	e5cd30c9 	strb	r3, [sp, #201]
  5acdb0:	e2843004 	add	r3, r4, #4	; 0x4
  5acdb4:	e1a02004 	mov	r2, r4
  5acdb8:	ec598b18 	vmov	r8, r9, d8
  5acdbc:	e18a80f1 	strd	r8, [sl, r1]
  5acdc0:	e89b0003 	ldm	fp, {r0, r1}
  5acdc4:	e8830003 	stm	r3, {r0, r1}
  5acdc8:	e1a01005 	mov	r1, r5
  5acdcc:	e1a00006 	mov	r0, r6
  5acdd0:	e12fff37 	blx	r7
  5acdd4:	e1a00004 	mov	r0, r4
  5acdd8:	eb11aeba 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5acddc:	e5ddc29c 	ldrb	ip, [sp, #668]
  5acde0:	e6af307c 	sxtb	r3, ip
  5acde4:	e3730001 	cmn	r3, #1	; 0x1
  5acde8:	0a0001b2 	beq	5ad4b8 <_Z22NativeGetDefaultValuesRKN7gameswf12FunctionCallE+0x86c>
  5acdec:	ebf78fcf 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  5acdf0:	e28d5fa2 	add	r5, sp, #648	; 0x288
  5acdf4:	ebfe55d8 	bl	54255c <_ZNK12SoundManager20getMusicOptionVolumeEv>
  5acdf8:	e5963000 	ldr	r3, [r6]
  5acdfc:	e59f176c 	ldr	r1, [pc, #1900]	; 5ad570 <_Z22NativeGetDefaultValuesRKN7gameswf12FunctionCallE+0x924>
  5ace00:	e28d40bc 	add	r4, sp, #188	; 0xbc
  5ace04:	e28dafb2 	add	sl, sp, #712	; 0x2c8
  5ace08:	e08f1001 	add	r1, pc, r1
  5ace0c:	e593701c 	ldr	r7, [r3, #28]
  5ace10:	ee080a10 	fmsr	s16, r0
  5ace14:	eeb78ac8 	fcvtds	d8, s16
  5ace18:	e1a00005 	mov	r0, r5
  5ace1c:	ebffb0c1 	bl	599128 <_ZN7gameswf7StringIC1EPKc>
  5ace20:	e59db008 	ldr	fp, [sp, #8]
  5ace24:	e30f1e18 	movw	r1, #65048	; 0xfe18
  5ace28:	e3a03002 	mov	r3, #2	; 0x2
  5ace2c:	e34f1fff 	movt	r1, #65535	; 0xffff
  5ace30:	e5cd30bc 	strb	r3, [sp, #188]
  5ace34:	e3a03000 	mov	r3, #0	; 0x0
  5ace38:	e5cd30bd 	strb	r3, [sp, #189]
  5ace3c:	e2843004 	add	r3, r4, #4	; 0x4
  5ace40:	e1a02004 	mov	r2, r4
  5ace44:	ec598b18 	vmov	r8, r9, d8
  5ace48:	e18a80f1 	strd	r8, [sl, r1]
  5ace4c:	e89b0003 	ldm	fp, {r0, r1}
  5ace50:	e8830003 	stm	r3, {r0, r1}
  5ace54:	e1a01005 	mov	r1, r5
  5ace58:	e1a00006 	mov	r0, r6
  5ace5c:	e12fff37 	blx	r7
  5ace60:	e1a00004 	mov	r0, r4
  5ace64:	eb11ae97 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5ace68:	e5ddc288 	ldrb	ip, [sp, #648]
  5ace6c:	e6af307c 	sxtb	r3, ip
  5ace70:	e3730001 	cmn	r3, #1	; 0x1
  5ace74:	0a000193 	beq	5ad4c8 <_Z22NativeGetDefaultValuesRKN7gameswf12FunctionCallE+0x87c>
  5ace78:	e59d0010 	ldr	r0, [sp, #16]
  5ace7c:	e3075ae8 	movw	r5, #31464	; 0x7ae8
  5ace80:	e3405001 	movt	r5, #1	; 0x1
  5ace84:	e28d70b0 	add	r7, sp, #176	; 0xb0
  5ace88:	e3a04000 	mov	r4, #0	; 0x0
  5ace8c:	e28db0a4 	add	fp, sp, #164	; 0xa4
  5ace90:	e5903014 	ldr	r3, [r0, #20]
  5ace94:	e590200c 	ldr	r2, [r0, #12]
  5ace98:	e2433001 	sub	r3, r3, #1	; 0x1
  5ace9c:	e0833083 	add	r3, r3, r3, lsl #1
  5acea0:	e5922000 	ldr	r2, [r2]
  5acea4:	e1a03103 	lsl	r3, r3, #2
  5acea8:	e0821003 	add	r1, r2, r3
  5aceac:	e19230d3 	ldrsb	r3, [r2, r3]
  5aceb0:	e3530005 	cmp	r3, #5	; 0x5
  5aceb4:	13a0a000 	movne	sl, #0	; 0x0
  5aceb8:	0591a004 	ldreq	sl, [r1, #4]
  5acebc:	e1a0000a 	mov	r0, sl
  5acec0:	ebffb0ee 	bl	599280 <_Z10EraseArrayPN7gameswf7ASArrayE>
  5acec4:	ebf78f99 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  5acec8:	ebfe527d 	bl	5418c4 <_ZNK12SoundManager16getPlaylistCountEv>
  5acecc:	e59d200c 	ldr	r2, [sp, #12]
  5aced0:	e59d1014 	ldr	r1, [sp, #20]
  5aced4:	e7928001 	ldr	r8, [r2, r1]
  5aced8:	e301101e 	movw	r1, #4126	; 0x101e
  5acedc:	e5983000 	ldr	r3, [r8]
  5acee0:	e1a09000 	mov	r9, r0
  5acee4:	e7930005 	ldr	r0, [r3, r5]
  5acee8:	ebfddd96 	bl	524548 <_ZNK13StringManager9getStringEi>
  5aceec:	e5cd40b0 	strb	r4, [sp, #176]
  5acef0:	e5cd40b1 	strb	r4, [sp, #177]
  5acef4:	e1a01000 	mov	r1, r0
  5acef8:	e1a00007 	mov	r0, r7
  5acefc:	eb11b0ea 	bl	a192ac <_ZN7gameswf7ASValue9setStringEPKc>
  5acf00:	e1a01007 	mov	r1, r7
  5acf04:	e1a0000a 	mov	r0, sl
  5acf08:	eb0f4898 	bl	97f170 <_ZN7gameswf7ASArray4pushERKNS_7ASValueE>
  5acf0c:	e1a00007 	mov	r0, r7
  5acf10:	eb11ae6c 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5acf14:	e5983000 	ldr	r3, [r8]
  5acf18:	e301101f 	movw	r1, #4127	; 0x101f
  5acf1c:	e7930005 	ldr	r0, [r3, r5]
  5acf20:	ebfddd88 	bl	524548 <_ZNK13StringManager9getStringEi>
  5acf24:	e5cd40a4 	strb	r4, [sp, #164]
  5acf28:	e5cd40a5 	strb	r4, [sp, #165]
  5acf2c:	e1a01000 	mov	r1, r0
  5acf30:	e1a0000b 	mov	r0, fp
  5acf34:	eb11b0dc 	bl	a192ac <_ZN7gameswf7ASValue9setStringEPKc>
  5acf38:	e1a0000a 	mov	r0, sl
  5acf3c:	e1a0100b 	mov	r1, fp
  5acf40:	eb0f488a 	bl	97f170 <_ZN7gameswf7ASArray4pushERKNS_7ASValueE>
  5acf44:	e1a0000b 	mov	r0, fp
  5acf48:	eb11ae5e 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5acf4c:	e1590004 	cmp	r9, r4
  5acf50:	da00002e 	ble	5ad010 <_Z22NativeGetDefaultValuesRKN7gameswf12FunctionCallE+0x3c4>
  5acf54:	e59f3618 	ldr	r3, [pc, #1560]	; 5ad574 <_Z22NativeGetDefaultValuesRKN7gameswf12FunctionCallE+0x928>
  5acf58:	e28d70e8 	add	r7, sp, #232	; 0xe8
  5acf5c:	e59db00c 	ldr	fp, [sp, #12]
  5acf60:	e28d5098 	add	r5, sp, #152	; 0x98
  5acf64:	e58d6024 	str	r6, [sp, #36]
  5acf68:	e1a08004 	mov	r8, r4
  5acf6c:	e79b2003 	ldr	r2, [fp, r3]
  5acf70:	e59f3600 	ldr	r3, [pc, #1536]	; 5ad578 <_Z22NativeGetDefaultValuesRKN7gameswf12FunctionCallE+0x92c>
  5acf74:	e1a06002 	mov	r6, r2
  5acf78:	e08f3003 	add	r3, pc, r3
  5acf7c:	e58d3020 	str	r3, [sp, #32]
  5acf80:	ea000010 	b	5acfc8 <_Z22NativeGetDefaultValuesRKN7gameswf12FunctionCallE+0x37c>
  5acf84:	e1a02007 	mov	r2, r7
  5acf88:	e1a01004 	mov	r1, r4
  5acf8c:	e1a0000b 	mov	r0, fp
  5acf90:	e2844001 	add	r4, r4, #1	; 0x1
  5acf94:	ebfe524e 	bl	5418d4 <_ZNK12SoundManager15getPlaylistNameEiPc>
  5acf98:	e1a00005 	mov	r0, r5
  5acf9c:	e1a01007 	mov	r1, r7
  5acfa0:	e5cd8098 	strb	r8, [sp, #152]
  5acfa4:	e5cd8099 	strb	r8, [sp, #153]
  5acfa8:	eb11b0bf 	bl	a192ac <_ZN7gameswf7ASValue9setStringEPKc>
  5acfac:	e1a0000a 	mov	r0, sl
  5acfb0:	e1a01005 	mov	r1, r5
  5acfb4:	eb0f486d 	bl	97f170 <_ZN7gameswf7ASArray4pushERKNS_7ASValueE>
  5acfb8:	e1a00005 	mov	r0, r5
  5acfbc:	eb11ae41 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5acfc0:	e1540009 	cmp	r4, r9
  5acfc4:	0a000010 	beq	5ad00c <_Z22NativeGetDefaultValuesRKN7gameswf12FunctionCallE+0x3c0>
  5acfc8:	e596b000 	ldr	fp, [r6]
  5acfcc:	e35b0000 	cmp	fp, #0	; 0x0
  5acfd0:	1affffeb 	bne	5acf84 <_Z22NativeGetDefaultValuesRKN7gameswf12FunctionCallE+0x338>
  5acfd4:	eb0d8dbf 	bl	9106d8 <_ZN3vox9VoxEngine12GetVoxEngineEv>
  5acfd8:	e30021df 	movw	r2, #479	; 0x1df
  5acfdc:	e3a03001 	mov	r3, #1	; 0x1
  5acfe0:	e59d1020 	ldr	r1, [sp, #32]
  5acfe4:	e1a0c000 	mov	ip, r0
  5acfe8:	e3a00f56 	mov	r0, #344	; 0x158
  5acfec:	e58dc004 	str	ip, [sp, #4]
  5acff0:	ebf77cad 	bl	38c2ac <_Z11CustomAllocjPKcii>
  5acff4:	e59dc004 	ldr	ip, [sp, #4]
  5acff8:	e1a0100c 	mov	r1, ip
  5acffc:	e1a0b000 	mov	fp, r0
  5ad000:	ebfe4d82 	bl	540610 <_ZN12SoundManagerC1ERN3vox9VoxEngineE>
  5ad004:	e586b000 	str	fp, [r6]
  5ad008:	eaffffdd 	b	5acf84 <_Z22NativeGetDefaultValuesRKN7gameswf12FunctionCallE+0x338>
  5ad00c:	e59d6024 	ldr	r6, [sp, #36]
  5ad010:	e5963000 	ldr	r3, [r6]
  5ad014:	e28d5f9d 	add	r5, sp, #628	; 0x274
  5ad018:	e59f155c 	ldr	r1, [pc, #1372]	; 5ad57c <_Z22NativeGetDefaultValuesRKN7gameswf12FunctionCallE+0x930>
  5ad01c:	e1a00005 	mov	r0, r5
  5ad020:	e28d408c 	add	r4, sp, #140	; 0x8c
  5ad024:	e28dafb2 	add	sl, sp, #712	; 0x2c8
  5ad028:	e08f1001 	add	r1, pc, r1
  5ad02c:	e593701c 	ldr	r7, [r3, #28]
  5ad030:	ebffb03c 	bl	599128 <_ZN7gameswf7StringIC1EPKc>
  5ad034:	ebf78f3d 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  5ad038:	ebfe5223 	bl	5418cc <_ZNK12SoundManager11getPlaylistEv>
  5ad03c:	e59db008 	ldr	fp, [sp, #8]
  5ad040:	e30f1e18 	movw	r1, #65048	; 0xfe18
  5ad044:	e3a03002 	mov	r3, #2	; 0x2
  5ad048:	e34f1fff 	movt	r1, #65535	; 0xffff
  5ad04c:	e5cd308c 	strb	r3, [sp, #140]
  5ad050:	e3a03000 	mov	r3, #0	; 0x0
  5ad054:	e5cd308d 	strb	r3, [sp, #141]
  5ad058:	e2843004 	add	r3, r4, #4	; 0x4
  5ad05c:	e1a02004 	mov	r2, r4
  5ad060:	e2800002 	add	r0, r0, #2	; 0x2
  5ad064:	ee070a10 	fmsr	s14, r0
  5ad068:	eeb87bc7 	fsitod	d7, s14
  5ad06c:	ec598b17 	vmov	r8, r9, d7
  5ad070:	e18a80f1 	strd	r8, [sl, r1]
  5ad074:	e89b0003 	ldm	fp, {r0, r1}
  5ad078:	e8830003 	stm	r3, {r0, r1}
  5ad07c:	e1a01005 	mov	r1, r5
  5ad080:	e1a00006 	mov	r0, r6
  5ad084:	e12fff37 	blx	r7
  5ad088:	e1a00004 	mov	r0, r4
  5ad08c:	eb11ae0d 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5ad090:	e5ddc274 	ldrb	ip, [sp, #628]
  5ad094:	e6af307c 	sxtb	r3, ip
  5ad098:	e3730001 	cmn	r3, #1	; 0x1
  5ad09c:	0a00010d 	beq	5ad4d8 <_Z22NativeGetDefaultValuesRKN7gameswf12FunctionCallE+0x88c>
  5ad0a0:	ebf78e59 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  5ad0a4:	e5963000 	ldr	r3, [r6]
  5ad0a8:	e59f14d0 	ldr	r1, [pc, #1232]	; 5ad580 <_Z22NativeGetDefaultValuesRKN7gameswf12FunctionCallE+0x934>
  5ad0ac:	e28d5e26 	add	r5, sp, #608	; 0x260
  5ad0b0:	e28d4080 	add	r4, sp, #128	; 0x80
  5ad0b4:	e08f1001 	add	r1, pc, r1
  5ad0b8:	e593701c 	ldr	r7, [r3, #28]
  5ad0bc:	e1a09000 	mov	r9, r0
  5ad0c0:	e1a00005 	mov	r0, r5
  5ad0c4:	ebffb017 	bl	599128 <_ZN7gameswf7StringIC1EPKc>
  5ad0c8:	ed997a17 	flds	s14, [r9, #92]
  5ad0cc:	eeb87bc7 	fsitod	d7, s14
  5ad0d0:	e59d8008 	ldr	r8, [sp, #8]
  5ad0d4:	e30f1e18 	movw	r1, #65048	; 0xfe18
  5ad0d8:	e28dcfb2 	add	ip, sp, #712	; 0x2c8
  5ad0dc:	e3a03002 	mov	r3, #2	; 0x2
  5ad0e0:	e34f1fff 	movt	r1, #65535	; 0xffff
  5ad0e4:	e5cd3080 	strb	r3, [sp, #128]
  5ad0e8:	e3a03000 	mov	r3, #0	; 0x0
  5ad0ec:	e5cd3081 	strb	r3, [sp, #129]
  5ad0f0:	e2843004 	add	r3, r4, #4	; 0x4
  5ad0f4:	e1a02004 	mov	r2, r4
  5ad0f8:	ec5bab17 	vmov	sl, fp, d7
  5ad0fc:	e18ca0f1 	strd	sl, [ip, r1]
  5ad100:	e8980003 	ldm	r8, {r0, r1}
  5ad104:	e8830003 	stm	r3, {r0, r1}
  5ad108:	e1a01005 	mov	r1, r5
  5ad10c:	e1a00006 	mov	r0, r6
  5ad110:	e12fff37 	blx	r7
  5ad114:	e1a00004 	mov	r0, r4
  5ad118:	eb11adea 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5ad11c:	e5dda260 	ldrb	sl, [sp, #608]
  5ad120:	e6af307a 	sxtb	r3, sl
  5ad124:	e3730001 	cmn	r3, #1	; 0x1
  5ad128:	0a0000ee 	beq	5ad4e8 <_Z22NativeGetDefaultValuesRKN7gameswf12FunctionCallE+0x89c>
  5ad12c:	e5963000 	ldr	r3, [r6]
  5ad130:	e28d5f93 	add	r5, sp, #588	; 0x24c
  5ad134:	e59f1448 	ldr	r1, [pc, #1096]	; 5ad584 <_Z22NativeGetDefaultValuesRKN7gameswf12FunctionCallE+0x938>
  5ad138:	e1a00005 	mov	r0, r5
  5ad13c:	e28d4074 	add	r4, sp, #116	; 0x74
  5ad140:	e08f1001 	add	r1, pc, r1
  5ad144:	e593701c 	ldr	r7, [r3, #28]
  5ad148:	ebffaff6 	bl	599128 <_ZN7gameswf7StringIC1EPKc>
  5ad14c:	eef67a00 	fconsts	s15, #96
  5ad150:	ed997a18 	flds	s14, [r9, #96]
  5ad154:	e59d8008 	ldr	r8, [sp, #8]
  5ad158:	e30f1e18 	movw	r1, #65048	; 0xfe18
  5ad15c:	e28dcfb2 	add	ip, sp, #712	; 0x2c8
  5ad160:	e34f1fff 	movt	r1, #65535	; 0xffff
  5ad164:	e3a03002 	mov	r3, #2	; 0x2
  5ad168:	e5cd3074 	strb	r3, [sp, #116]
  5ad16c:	e3a03000 	mov	r3, #0	; 0x0
  5ad170:	e5cd3075 	strb	r3, [sp, #117]
  5ad174:	e2843004 	add	r3, r4, #4	; 0x4
  5ad178:	e1a02004 	mov	r2, r4
  5ad17c:	ee277a27 	fmuls	s14, s14, s15
  5ad180:	eeb77ac7 	fcvtds	d7, s14
  5ad184:	ec5bab17 	vmov	sl, fp, d7
  5ad188:	e18ca0f1 	strd	sl, [ip, r1]
  5ad18c:	e8980003 	ldm	r8, {r0, r1}
  5ad190:	e8830003 	stm	r3, {r0, r1}
  5ad194:	e1a01005 	mov	r1, r5
  5ad198:	e1a00006 	mov	r0, r6
  5ad19c:	e12fff37 	blx	r7
  5ad1a0:	e1a00004 	mov	r0, r4
  5ad1a4:	eb11adc7 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5ad1a8:	e5dda24c 	ldrb	sl, [sp, #588]
  5ad1ac:	e6af307a 	sxtb	r3, sl
  5ad1b0:	e3730001 	cmn	r3, #1	; 0x1
  5ad1b4:	0a0000cf 	beq	5ad4f8 <_Z22NativeGetDefaultValuesRKN7gameswf12FunctionCallE+0x8ac>
  5ad1b8:	e59db010 	ldr	fp, [sp, #16]
  5ad1bc:	e3a04000 	mov	r4, #0	; 0x0
  5ad1c0:	e28d5068 	add	r5, sp, #104	; 0x68
  5ad1c4:	e1a08004 	mov	r8, r4
  5ad1c8:	e59b3014 	ldr	r3, [fp, #20]
  5ad1cc:	e59b200c 	ldr	r2, [fp, #12]
  5ad1d0:	e2433002 	sub	r3, r3, #2	; 0x2
  5ad1d4:	e59db018 	ldr	fp, [sp, #24]
  5ad1d8:	e0833083 	add	r3, r3, r3, lsl #1
  5ad1dc:	e5922000 	ldr	r2, [r2]
  5ad1e0:	e1a03103 	lsl	r3, r3, #2
  5ad1e4:	e0821003 	add	r1, r2, r3
  5ad1e8:	e19230d3 	ldrsb	r3, [r2, r3]
  5ad1ec:	e3530005 	cmp	r3, #5	; 0x5
  5ad1f0:	13a0a000 	movne	sl, #0	; 0x0
  5ad1f4:	0591a004 	ldreq	sl, [r1, #4]
  5ad1f8:	e1a01004 	mov	r1, r4
  5ad1fc:	e1a0000b 	mov	r0, fp
  5ad200:	ebfdd35e 	bl	521f80 <_ZNK13StringManager13getPackStringEi>
  5ad204:	e3a07000 	mov	r7, #0	; 0x0
  5ad208:	e5cd8068 	strb	r8, [sp, #104]
  5ad20c:	e2844001 	add	r4, r4, #1	; 0x1
  5ad210:	e5cd7069 	strb	r7, [sp, #105]
  5ad214:	e1a01000 	mov	r1, r0
  5ad218:	e1a00005 	mov	r0, r5
  5ad21c:	eb11b022 	bl	a192ac <_ZN7gameswf7ASValue9setStringEPKc>
  5ad220:	e1a0000a 	mov	r0, sl
  5ad224:	e1a01005 	mov	r1, r5
  5ad228:	eb0f47d0 	bl	97f170 <_ZN7gameswf7ASArray4pushERKNS_7ASValueE>
  5ad22c:	e1a00005 	mov	r0, r5
  5ad230:	eb11ada4 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5ad234:	e354000a 	cmp	r4, #10	; 0xa
  5ad238:	1affffee 	bne	5ad1f8 <_Z22NativeGetDefaultValuesRKN7gameswf12FunctionCallE+0x5ac>
  5ad23c:	e5963000 	ldr	r3, [r6]
  5ad240:	e28d5f8e 	add	r5, sp, #568	; 0x238
  5ad244:	e59f133c 	ldr	r1, [pc, #828]	; 5ad588 <_Z22NativeGetDefaultValuesRKN7gameswf12FunctionCallE+0x93c>
  5ad248:	e1a00005 	mov	r0, r5
  5ad24c:	e28d405c 	add	r4, sp, #92	; 0x5c
  5ad250:	e08f1001 	add	r1, pc, r1
  5ad254:	e593801c 	ldr	r8, [r3, #28]
  5ad258:	ebffafb2 	bl	599128 <_ZN7gameswf7StringIC1EPKc>
  5ad25c:	e59dc018 	ldr	ip, [sp, #24]
  5ad260:	ed9c7a07 	flds	s14, [ip, #28]
  5ad264:	eeb87bc7 	fsitod	d7, s14
  5ad268:	e30f1e18 	movw	r1, #65048	; 0xfe18
  5ad26c:	e5cd705d 	strb	r7, [sp, #93]
  5ad270:	e28dcfb2 	add	ip, sp, #712	; 0x2c8
  5ad274:	e34f1fff 	movt	r1, #65535	; 0xffff
  5ad278:	e3a03002 	mov	r3, #2	; 0x2
  5ad27c:	e5cd305c 	strb	r3, [sp, #92]
  5ad280:	e2843004 	add	r3, r4, #4	; 0x4
  5ad284:	e1a02004 	mov	r2, r4
  5ad288:	ec5bab17 	vmov	sl, fp, d7
  5ad28c:	e18ca0f1 	strd	sl, [ip, r1]
  5ad290:	e59da008 	ldr	sl, [sp, #8]
  5ad294:	e89a0003 	ldm	sl, {r0, r1}
  5ad298:	e8830003 	stm	r3, {r0, r1}
  5ad29c:	e1a01005 	mov	r1, r5
  5ad2a0:	e1a00006 	mov	r0, r6
  5ad2a4:	e12fff38 	blx	r8
  5ad2a8:	e1a00004 	mov	r0, r4
  5ad2ac:	eb11ad85 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5ad2b0:	e5ddb238 	ldrb	fp, [sp, #568]
  5ad2b4:	e6af307b 	sxtb	r3, fp
  5ad2b8:	e3730001 	cmn	r3, #1	; 0x1
  5ad2bc:	0a000091 	beq	5ad508 <_Z22NativeGetDefaultValuesRKN7gameswf12FunctionCallE+0x8bc>
  5ad2c0:	e5963000 	ldr	r3, [r6]
  5ad2c4:	e28d7f89 	add	r7, sp, #548	; 0x224
  5ad2c8:	e59f12bc 	ldr	r1, [pc, #700]	; 5ad58c <_Z22NativeGetDefaultValuesRKN7gameswf12FunctionCallE+0x940>
  5ad2cc:	e1a00007 	mov	r0, r7
  5ad2d0:	e28d4050 	add	r4, sp, #80	; 0x50
  5ad2d4:	e08f1001 	add	r1, pc, r1
  5ad2d8:	e593501c 	ldr	r5, [r3, #28]
  5ad2dc:	ebffaf91 	bl	599128 <_ZN7gameswf7StringIC1EPKc>
  5ad2e0:	ebfaceed 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  5ad2e4:	e1a01007 	mov	r1, r7
  5ad2e8:	e1a02004 	mov	r2, r4
  5ad2ec:	e3a0c001 	mov	ip, #1	; 0x1
  5ad2f0:	e5903000 	ldr	r3, [r0]
  5ad2f4:	e1a00006 	mov	r0, r6
  5ad2f8:	e5cdc050 	strb	ip, [sp, #80]
  5ad2fc:	e3a0c000 	mov	ip, #0	; 0x0
  5ad300:	e2033001 	and	r3, r3, #1	; 0x1
  5ad304:	e5cdc051 	strb	ip, [sp, #81]
  5ad308:	e5cd3054 	strb	r3, [sp, #84]
  5ad30c:	e12fff35 	blx	r5
  5ad310:	e1a00004 	mov	r0, r4
  5ad314:	eb11ad6b 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5ad318:	e5ddc224 	ldrb	ip, [sp, #548]
  5ad31c:	e6af307c 	sxtb	r3, ip
  5ad320:	e3730001 	cmn	r3, #1	; 0x1
  5ad324:	0a00007b 	beq	5ad518 <_Z22NativeGetDefaultValuesRKN7gameswf12FunctionCallE+0x8cc>
  5ad328:	e5963000 	ldr	r3, [r6]
  5ad32c:	e28d5e21 	add	r5, sp, #528	; 0x210
  5ad330:	e59f1258 	ldr	r1, [pc, #600]	; 5ad590 <_Z22NativeGetDefaultValuesRKN7gameswf12FunctionCallE+0x944>
  5ad334:	e1a00005 	mov	r0, r5
  5ad338:	e28d4044 	add	r4, sp, #68	; 0x44
  5ad33c:	e08f1001 	add	r1, pc, r1
  5ad340:	e593701c 	ldr	r7, [r3, #28]
  5ad344:	ebffaf77 	bl	599128 <_ZN7gameswf7StringIC1EPKc>
  5ad348:	e59d100c 	ldr	r1, [sp, #12]
  5ad34c:	e59d0014 	ldr	r0, [sp, #20]
  5ad350:	e7913000 	ldr	r3, [r1, r0]
  5ad354:	e5930000 	ldr	r0, [r3]
  5ad358:	ebf7c9d2 	bl	39faa8 <_ZNK11Application21GetOrientationSettingEv>
  5ad35c:	e59d8008 	ldr	r8, [sp, #8]
  5ad360:	e30f1e18 	movw	r1, #65048	; 0xfe18
  5ad364:	e28dcfb2 	add	ip, sp, #712	; 0x2c8
  5ad368:	e34f1fff 	movt	r1, #65535	; 0xffff
  5ad36c:	e3a03002 	mov	r3, #2	; 0x2
  5ad370:	e5cd3044 	strb	r3, [sp, #68]
  5ad374:	e3a03000 	mov	r3, #0	; 0x0
  5ad378:	e5cd3045 	strb	r3, [sp, #69]
  5ad37c:	e2843004 	add	r3, r4, #4	; 0x4
  5ad380:	e1a02004 	mov	r2, r4
  5ad384:	ee060a90 	fmsr	s13, r0
  5ad388:	eeb87be6 	fsitod	d7, s13
  5ad38c:	ec5bab17 	vmov	sl, fp, d7
  5ad390:	e18ca0f1 	strd	sl, [ip, r1]
  5ad394:	e8980003 	ldm	r8, {r0, r1}
  5ad398:	e8830003 	stm	r3, {r0, r1}
  5ad39c:	e1a01005 	mov	r1, r5
  5ad3a0:	e1a00006 	mov	r0, r6
  5ad3a4:	e12fff37 	blx	r7
  5ad3a8:	e1a00004 	mov	r0, r4
  5ad3ac:	eb11ad45 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5ad3b0:	e5dda210 	ldrb	sl, [sp, #528]
  5ad3b4:	e6af307a 	sxtb	r3, sl
  5ad3b8:	e3730001 	cmn	r3, #1	; 0x1
  5ad3bc:	0a000059 	beq	5ad528 <_Z22NativeGetDefaultValuesRKN7gameswf12FunctionCallE+0x8dc>
  5ad3c0:	e5963000 	ldr	r3, [r6]
  5ad3c4:	e28d7f7f 	add	r7, sp, #508	; 0x1fc
  5ad3c8:	e59f11c4 	ldr	r1, [pc, #452]	; 5ad594 <_Z22NativeGetDefaultValuesRKN7gameswf12FunctionCallE+0x948>
  5ad3cc:	e1a00007 	mov	r0, r7
  5ad3d0:	e28d4038 	add	r4, sp, #56	; 0x38
  5ad3d4:	e08f1001 	add	r1, pc, r1
  5ad3d8:	e593501c 	ldr	r5, [r3, #28]
  5ad3dc:	ebffaf51 	bl	599128 <_ZN7gameswf7StringIC1EPKc>
  5ad3e0:	e5d930ca 	ldrb	r3, [r9, #202]
  5ad3e4:	e1a01007 	mov	r1, r7
  5ad3e8:	e1a02004 	mov	r2, r4
  5ad3ec:	e3a00001 	mov	r0, #1	; 0x1
  5ad3f0:	e5cd0038 	strb	r0, [sp, #56]
  5ad3f4:	e5cd303c 	strb	r3, [sp, #60]
  5ad3f8:	e1a00006 	mov	r0, r6
  5ad3fc:	e3a03000 	mov	r3, #0	; 0x0
  5ad400:	e5cd3039 	strb	r3, [sp, #57]
  5ad404:	e12fff35 	blx	r5
  5ad408:	e1a00004 	mov	r0, r4
  5ad40c:	eb11ad2d 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5ad410:	e5ddb1fc 	ldrb	fp, [sp, #508]
  5ad414:	e6af307b 	sxtb	r3, fp
  5ad418:	e3730001 	cmn	r3, #1	; 0x1
  5ad41c:	0a000045 	beq	5ad538 <_Z22NativeGetDefaultValuesRKN7gameswf12FunctionCallE+0x8ec>
  5ad420:	e5963000 	ldr	r3, [r6]
  5ad424:	e28d7f7a 	add	r7, sp, #488	; 0x1e8
  5ad428:	e59f1168 	ldr	r1, [pc, #360]	; 5ad598 <_Z22NativeGetDefaultValuesRKN7gameswf12FunctionCallE+0x94c>
  5ad42c:	e1a00007 	mov	r0, r7
  5ad430:	e28d402c 	add	r4, sp, #44	; 0x2c
  5ad434:	e08f1001 	add	r1, pc, r1
  5ad438:	e593501c 	ldr	r5, [r3, #28]
  5ad43c:	ebffaf39 	bl	599128 <_ZN7gameswf7StringIC1EPKc>
  5ad440:	e5d930cb 	ldrb	r3, [r9, #203]
  5ad444:	e1a01007 	mov	r1, r7
  5ad448:	e1a02004 	mov	r2, r4
  5ad44c:	e1a00006 	mov	r0, r6
  5ad450:	e5cd3030 	strb	r3, [sp, #48]
  5ad454:	e3a03001 	mov	r3, #1	; 0x1
  5ad458:	e5cd302c 	strb	r3, [sp, #44]
  5ad45c:	e3a03000 	mov	r3, #0	; 0x0
  5ad460:	e5cd302d 	strb	r3, [sp, #45]
  5ad464:	e12fff35 	blx	r5
  5ad468:	e1a00004 	mov	r0, r4
  5ad46c:	eb11ad15 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5ad470:	e5ddc1e8 	ldrb	ip, [sp, #488]
  5ad474:	e6af307c 	sxtb	r3, ip
  5ad478:	e3730001 	cmn	r3, #1	; 0x1
  5ad47c:	0a000031 	beq	5ad548 <_Z22NativeGetDefaultValuesRKN7gameswf12FunctionCallE+0x8fc>
  5ad480:	e59d100c 	ldr	r1, [sp, #12]
  5ad484:	e59d001c 	ldr	r0, [sp, #28]
  5ad488:	e59d22c4 	ldr	r2, [sp, #708]
  5ad48c:	e7913000 	ldr	r3, [r1, r0]
  5ad490:	e5933000 	ldr	r3, [r3]
  5ad494:	e1520003 	cmp	r2, r3
  5ad498:	1a00002e 	bne	5ad558 <_Z22NativeGetDefaultValuesRKN7gameswf12FunctionCallE+0x90c>
  5ad49c:	e28ddfb3 	add	sp, sp, #716	; 0x2cc
  5ad4a0:	ecbd8b02 	vldmia	sp!, {d8}
  5ad4a4:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  5ad4a8:	e59d02bc 	ldr	r0, [sp, #700]
  5ad4ac:	e59d12b8 	ldr	r1, [sp, #696]
  5ad4b0:	eb0f65c3 	bl	986bc4 <_ZN7gameswf13free_internalEPvj>
  5ad4b4:	eafffe29 	b	5acd60 <_Z22NativeGetDefaultValuesRKN7gameswf12FunctionCallE+0x114>
  5ad4b8:	e59d02a8 	ldr	r0, [sp, #680]
  5ad4bc:	e59d12a4 	ldr	r1, [sp, #676]
  5ad4c0:	eb0f65bf 	bl	986bc4 <_ZN7gameswf13free_internalEPvj>
  5ad4c4:	eafffe48 	b	5acdec <_Z22NativeGetDefaultValuesRKN7gameswf12FunctionCallE+0x1a0>
  5ad4c8:	e59d0294 	ldr	r0, [sp, #660]
  5ad4cc:	e59d1290 	ldr	r1, [sp, #656]
  5ad4d0:	eb0f65bb 	bl	986bc4 <_ZN7gameswf13free_internalEPvj>
  5ad4d4:	eafffe67 	b	5ace78 <_Z22NativeGetDefaultValuesRKN7gameswf12FunctionCallE+0x22c>
  5ad4d8:	e59d0280 	ldr	r0, [sp, #640]
  5ad4dc:	e59d127c 	ldr	r1, [sp, #636]
  5ad4e0:	eb0f65b7 	bl	986bc4 <_ZN7gameswf13free_internalEPvj>
  5ad4e4:	eafffeed 	b	5ad0a0 <_Z22NativeGetDefaultValuesRKN7gameswf12FunctionCallE+0x454>
  5ad4e8:	e59d026c 	ldr	r0, [sp, #620]
  5ad4ec:	e59d1268 	ldr	r1, [sp, #616]
  5ad4f0:	eb0f65b3 	bl	986bc4 <_ZN7gameswf13free_internalEPvj>
  5ad4f4:	eaffff0c 	b	5ad12c <_Z22NativeGetDefaultValuesRKN7gameswf12FunctionCallE+0x4e0>
  5ad4f8:	e59d0258 	ldr	r0, [sp, #600]
  5ad4fc:	e59d1254 	ldr	r1, [sp, #596]
  5ad500:	eb0f65af 	bl	986bc4 <_ZN7gameswf13free_internalEPvj>
  5ad504:	eaffff2b 	b	5ad1b8 <_Z22NativeGetDefaultValuesRKN7gameswf12FunctionCallE+0x56c>
  5ad508:	e59d0244 	ldr	r0, [sp, #580]
  5ad50c:	e59d1240 	ldr	r1, [sp, #576]
  5ad510:	eb0f65ab 	bl	986bc4 <_ZN7gameswf13free_internalEPvj>
  5ad514:	eaffff69 	b	5ad2c0 <_Z22NativeGetDefaultValuesRKN7gameswf12FunctionCallE+0x674>
  5ad518:	e59d0230 	ldr	r0, [sp, #560]
  5ad51c:	e59d122c 	ldr	r1, [sp, #556]
  5ad520:	eb0f65a7 	bl	986bc4 <_ZN7gameswf13free_internalEPvj>
  5ad524:	eaffff7f 	b	5ad328 <_Z22NativeGetDefaultValuesRKN7gameswf12FunctionCallE+0x6dc>
  5ad528:	e59d021c 	ldr	r0, [sp, #540]
  5ad52c:	e59d1218 	ldr	r1, [sp, #536]
  5ad530:	eb0f65a3 	bl	986bc4 <_ZN7gameswf13free_internalEPvj>
  5ad534:	eaffffa1 	b	5ad3c0 <_Z22NativeGetDefaultValuesRKN7gameswf12FunctionCallE+0x774>
  5ad538:	e59d0208 	ldr	r0, [sp, #520]
  5ad53c:	e59d1204 	ldr	r1, [sp, #516]
  5ad540:	eb0f659f 	bl	986bc4 <_ZN7gameswf13free_internalEPvj>
  5ad544:	eaffffb5 	b	5ad420 <_Z22NativeGetDefaultValuesRKN7gameswf12FunctionCallE+0x7d4>
  5ad548:	e59d01f4 	ldr	r0, [sp, #500]
  5ad54c:	e59d11f0 	ldr	r1, [sp, #496]
  5ad550:	eb0f659b 	bl	986bc4 <_ZN7gameswf13free_internalEPvj>
  5ad554:	eaffffc9 	b	5ad480 <_Z22NativeGetDefaultValuesRKN7gameswf12FunctionCallE+0x834>
  5ad558:	ebf70d33 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  5ad55c:	00004038 	.word	0x00004038
  5ad560:	008d8834 	.word	0x008d8834
  5ad564:	000047e0 	.word	0x000047e0
  5ad568:	007a33fc 	.word	0x007a33fc
  5ad56c:	007a337c 	.word	0x007a337c
  5ad570:	007a32fc 	.word	0x007a32fc
  5ad574:	00001ad4 	.word	0x00001ad4
  5ad578:	0077cfc0 	.word	0x0077cfc0
  5ad57c:	007a30e8 	.word	0x007a30e8
  5ad580:	007a3074 	.word	0x007a3074
  5ad584:	007a3004 	.word	0x007a3004
  5ad588:	007a2f08 	.word	0x007a2f08
  5ad58c:	007a2ea0 	.word	0x007a2ea0
  5ad590:	007a2e4c 	.word	0x007a2e4c
  5ad594:	007a2dc8 	.word	0x007a2dc8
  5ad598:	007a2d78 	.word	0x007a2d78
