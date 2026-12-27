/* _ZNK19CharacterSFXManager7playSFXEP9Characteri
 * CharacterSFXManager::playSFX(Character*, int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 3016
 * Address: 0x0053cd08  Size: 0x844
 * Instruction mode: ARM
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:CharacterSFXManager; source candidate from embedded path
 * Source file candidate: CharacterSFXManager.cpp
 * Section: .text
 * Alias symbol indices: 3016
 * Status: analysis listing
 */

0053cd08 <_ZNK19CharacterSFXManager7playSFXEP9Characteri>:
  53cd08:	e92d43f0 	push	{r4, r5, r6, r7, r8, r9, lr}
  53cd0c:	e59f4674 	ldr	r4, [pc, #1652]	; 53d388 <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0x680>
  53cd10:	e59f3674 	ldr	r3, [pc, #1652]	; 53d38c <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0x684>
  53cd14:	e24dd06c 	sub	sp, sp, #108	; 0x6c
  53cd18:	e08f4004 	add	r4, pc, r4
  53cd1c:	e2526000 	subs	r6, r2, #0	; 0x0
  53cd20:	e1a07000 	mov	r7, r0
  53cd24:	e1a05001 	mov	r5, r1
  53cd28:	e7943003 	ldr	r3, [r4, r3]
  53cd2c:	e283300c 	add	r3, r3, #12	; 0xc
  53cd30:	e58d3054 	str	r3, [sp, #84]
  53cd34:	1a00003f 	bne	53ce38 <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0x130>
  53cd38:	e5913000 	ldr	r3, [r1]
  53cd3c:	e1a00001 	mov	r0, r1
  53cd40:	e1a0e00f 	mov	lr, pc
  53cd44:	e593f140 	ldr	pc, [r3, #320]
  53cd48:	e3500000 	cmp	r0, #0	; 0x0
  53cd4c:	0a00000f 	beq	53cd90 <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0x88>
  53cd50:	e5953000 	ldr	r3, [r5]
  53cd54:	e1a00005 	mov	r0, r5
  53cd58:	e1a0e00f 	mov	lr, pc
  53cd5c:	e593f140 	ldr	pc, [r3, #320]
  53cd60:	e59f3628 	ldr	r3, [pc, #1576]	; 53d390 <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0x688>
  53cd64:	e7943003 	ldr	r3, [r4, r3]
  53cd68:	e5933010 	ldr	r3, [r3, #16]
  53cd6c:	e5902050 	ldr	r2, [r0, #80]
  53cd70:	e1a01302 	lsl	r1, r2, #6
  53cd74:	e0411182 	sub	r1, r1, r2, lsl #3
  53cd78:	e0833001 	add	r3, r3, r1
  53cd7c:	e5933010 	ldr	r3, [r3, #16]
  53cd80:	e3530005 	cmp	r3, #5	; 0x5
  53cd84:	0a000105 	beq	53d1a0 <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0x498>
  53cd88:	e3520005 	cmp	r2, #5	; 0x5
  53cd8c:	0a000103 	beq	53d1a0 <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0x498>
  53cd90:	e59f15fc 	ldr	r1, [pc, #1532]	; 53d394 <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0x68c>
  53cd94:	e1a00007 	mov	r0, r7
  53cd98:	e59588fc 	ldr	r8, [r5, #2300]
  53cd9c:	e08f1001 	add	r1, pc, r1
  53cda0:	eb0001e9 	bl	53d54c <_ZNK19CharacterSFXManager11getSoundSetEPKc>
  53cda4:	e1500008 	cmp	r0, r8
  53cda8:	0a0000b6 	beq	53d088 <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0x380>
  53cdac:	e59d3054 	ldr	r3, [sp, #84]
  53cdb0:	e513200c 	ldr	r2, [r3, #-12]
  53cdb4:	e3520000 	cmp	r2, #0	; 0x0
  53cdb8:	0a00008f 	beq	53cffc <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0x2f4>
  53cdbc:	e246600b 	sub	r6, r6, #11	; 0xb
  53cdc0:	e356001a 	cmp	r6, #26	; 0x1a
  53cdc4:	908ff106 	addls	pc, pc, r6, lsl #2
  53cdc8:	ea000065 	b	53cf64 <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0x25c>
  53cdcc:	ea000047 	b	53cef0 <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0x1e8>
  53cdd0:	ea000046 	b	53cef0 <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0x1e8>
  53cdd4:	ea000062 	b	53cf64 <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0x25c>
  53cdd8:	ea000061 	b	53cf64 <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0x25c>
  53cddc:	ea000060 	b	53cf64 <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0x25c>
  53cde0:	ea00005f 	b	53cf64 <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0x25c>
  53cde4:	ea00005e 	b	53cf64 <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0x25c>
  53cde8:	ea00005d 	b	53cf64 <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0x25c>
  53cdec:	ea00005c 	b	53cf64 <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0x25c>
  53cdf0:	ea00005b 	b	53cf64 <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0x25c>
  53cdf4:	ea00003d 	b	53cef0 <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0x1e8>
  53cdf8:	ea000059 	b	53cf64 <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0x25c>
  53cdfc:	ea000058 	b	53cf64 <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0x25c>
  53ce00:	ea000057 	b	53cf64 <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0x25c>
  53ce04:	ea000056 	b	53cf64 <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0x25c>
  53ce08:	ea000055 	b	53cf64 <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0x25c>
  53ce0c:	ea000054 	b	53cf64 <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0x25c>
  53ce10:	ea000053 	b	53cf64 <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0x25c>
  53ce14:	ea000052 	b	53cf64 <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0x25c>
  53ce18:	ea000051 	b	53cf64 <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0x25c>
  53ce1c:	ea000050 	b	53cf64 <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0x25c>
  53ce20:	ea00004f 	b	53cf64 <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0x25c>
  53ce24:	ea00004e 	b	53cf64 <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0x25c>
  53ce28:	ea00004d 	b	53cf64 <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0x25c>
  53ce2c:	ea00004c 	b	53cf64 <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0x25c>
  53ce30:	ea00004b 	b	53cf64 <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0x25c>
  53ce34:	ea000015 	b	53ce90 <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0x188>
  53ce38:	e3560004 	cmp	r6, #4	; 0x4
  53ce3c:	1affffd3 	bne	53cd90 <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0x88>
  53ce40:	e591383c 	ldr	r3, [r1, #2108]
  53ce44:	e3530000 	cmp	r3, #0	; 0x0
  53ce48:	0affffd0 	beq	53cd90 <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0x88>
  53ce4c:	e59f253c 	ldr	r2, [pc, #1340]	; 53d390 <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0x688>
  53ce50:	e5933050 	ldr	r3, [r3, #80]
  53ce54:	e7941002 	ldr	r1, [r4, r2]
  53ce58:	e1a02303 	lsl	r2, r3, #6
  53ce5c:	e5911010 	ldr	r1, [r1, #16]
  53ce60:	e0422183 	sub	r2, r2, r3, lsl #3
  53ce64:	e0812002 	add	r2, r1, r2
  53ce68:	e5922010 	ldr	r2, [r2, #16]
  53ce6c:	e3520004 	cmp	r2, #4	; 0x4
  53ce70:	03a06003 	moveq	r6, #3	; 0x3
  53ce74:	0affffc5 	beq	53cd90 <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0x88>
  53ce78:	e3520005 	cmp	r2, #5	; 0x5
  53ce7c:	0a000001 	beq	53ce88 <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0x180>
  53ce80:	e3530005 	cmp	r3, #5	; 0x5
  53ce84:	1affffc1 	bne	53cd90 <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0x88>
  53ce88:	e3a06002 	mov	r6, #2	; 0x2
  53ce8c:	eaffffbf 	b	53cd90 <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0x88>
  53ce90:	e5952960 	ldr	r2, [r5, #2400]
  53ce94:	e3520000 	cmp	r2, #0	; 0x0
  53ce98:	0a0001a9 	beq	53d544 <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0x83c>
  53ce9c:	e592104c 	ldr	r1, [r2, #76]
  53cea0:	e3a06002 	mov	r6, #2	; 0x2
  53cea4:	e3a07000 	mov	r7, #0	; 0x0
  53cea8:	e1c181d8 	ldrd	r8, [r1, #24]
  53ceac:	e0080006 	and	r0, r8, r6
  53ceb0:	e0091007 	and	r1, r9, r7
  53ceb4:	e1901001 	orrs	r1, r0, r1
  53ceb8:	0a0000ba 	beq	53d1a8 <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0x4a0>
  53cebc:	e5921884 	ldr	r1, [r2, #2180]
  53cec0:	e3510000 	cmp	r1, #0	; 0x0
  53cec4:	0a0000b7 	beq	53d1a8 <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0x4a0>
  53cec8:	e30018b8 	movw	r1, #2232	; 0x8b8
  53cecc:	e3a06c01 	mov	r6, #256	; 0x100
  53ced0:	e3a07000 	mov	r7, #0	; 0x0
  53ced4:	e18280d1 	ldrd	r8, [r2, r1]
  53ced8:	e0080006 	and	r0, r8, r6
  53cedc:	e0091007 	and	r1, r9, r7
  53cee0:	e3500c01 	cmp	r0, #256	; 0x100
  53cee4:	1a0000e2 	bne	53d274 <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0x56c>
  53cee8:	e3510000 	cmp	r1, #0	; 0x0
  53ceec:	1a0000e0 	bne	53d274 <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0x56c>
  53cef0:	e59f34a0 	ldr	r3, [pc, #1184]	; 53d398 <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0x690>
  53cef4:	e3076abc 	movw	r6, #31420	; 0x7abc
  53cef8:	e3406001 	movt	r6, #1	; 0x1
  53cefc:	e7948003 	ldr	r8, [r4, r3]
  53cf00:	e5983000 	ldr	r3, [r8]
  53cf04:	e7933006 	ldr	r3, [r3, r6]
  53cf08:	e593301c 	ldr	r3, [r3, #28]
  53cf0c:	e1a00003 	mov	r0, r3
  53cf10:	e5933000 	ldr	r3, [r3]
  53cf14:	e1a0e00f 	mov	lr, pc
  53cf18:	e593f010 	ldr	pc, [r3, #16]
  53cf1c:	e59f3478 	ldr	r3, [pc, #1144]	; 53d39c <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0x694>
  53cf20:	e7947003 	ldr	r7, [r4, r3]
  53cf24:	e5973000 	ldr	r3, [r7]
  53cf28:	e2833d4e 	add	r3, r3, #4992	; 0x1380
  53cf2c:	e2833008 	add	r3, r3, #8	; 0x8
  53cf30:	e1530000 	cmp	r3, r0
  53cf34:	859d0054 	ldrhi	r0, [sp, #84]
  53cf38:	83a04000 	movhi	r4, #0	; 0x0
  53cf3c:	8240000c 	subhi	r0, r0, #12	; 0xc
  53cf40:	8a00004b 	bhi	53d074 <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0x36c>
  53cf44:	e5983000 	ldr	r3, [r8]
  53cf48:	e7933006 	ldr	r3, [r3, r6]
  53cf4c:	e593301c 	ldr	r3, [r3, #28]
  53cf50:	e1a00003 	mov	r0, r3
  53cf54:	e5933000 	ldr	r3, [r3]
  53cf58:	e1a0e00f 	mov	lr, pc
  53cf5c:	e593f010 	ldr	pc, [r3, #16]
  53cf60:	e5870000 	str	r0, [r7]
  53cf64:	e5d53742 	ldrb	r3, [r5, #1858]
  53cf68:	e3530000 	cmp	r3, #0	; 0x0
  53cf6c:	0a000067 	beq	53d110 <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0x408>
  53cf70:	ebf94f6e 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  53cf74:	e28d7044 	add	r7, sp, #68	; 0x44
  53cf78:	e1a01005 	mov	r1, r5
  53cf7c:	e5953000 	ldr	r3, [r5]
  53cf80:	e59d8054 	ldr	r8, [sp, #84]
  53cf84:	e1a04000 	mov	r4, r0
  53cf88:	e1a00007 	mov	r0, r7
  53cf8c:	e1a0e00f 	mov	lr, pc
  53cf90:	e593f06c 	ldr	pc, [r3, #108]
  53cf94:	eb0015cf 	bl	5426d8 <_ZN12SoundManager11isSuspendedEv>
  53cf98:	e2505000 	subs	r5, r0, #0	; 0x0
  53cf9c:	1a00007b 	bne	53d190 <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0x488>
  53cfa0:	eef77a00 	fconsts	s15, #112
  53cfa4:	e28d6018 	add	r6, sp, #24	; 0x18
  53cfa8:	e3a0c001 	mov	ip, #1	; 0x1
  53cfac:	e1a02008 	mov	r2, r8
  53cfb0:	e5c4c13c 	strb	ip, [r4, #316]
  53cfb4:	e1a03007 	mov	r3, r7
  53cfb8:	e1a00006 	mov	r0, r6
  53cfbc:	e1a01004 	mov	r1, r4
  53cfc0:	ed9f7aef 	flds	s14, [pc, #956]
  53cfc4:	e58dc00c 	str	ip, [sp, #12]
  53cfc8:	ed8d7a02 	fsts	s14, [sp, #8]
  53cfcc:	e58d5000 	str	r5, [sp]
  53cfd0:	e58d5014 	str	r5, [sp, #20]
  53cfd4:	edcd7a04 	fsts	s15, [sp, #16]
  53cfd8:	edcd7a01 	fsts	s15, [sp, #4]
  53cfdc:	eb001016 	bl	54103c <_ZN12SoundManager6playExEPKcPKN6glitch4core8vector3dIfEEbffbfPFvRN3vox13EmitterHandleEPvNS8_18EmitterExternStateEE>
  53cfe0:	e5c4513c 	strb	r5, [r4, #316]
  53cfe4:	e1a00006 	mov	r0, r6
  53cfe8:	e3a04001 	mov	r4, #1	; 0x1
  53cfec:	eb0f6e01 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  53cff0:	e59d0054 	ldr	r0, [sp, #84]
  53cff4:	e240000c 	sub	r0, r0, #12	; 0xc
  53cff8:	ea00001d 	b	53d074 <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0x36c>
  53cffc:	e28d0050 	add	r0, sp, #80	; 0x50
  53d000:	e1a03006 	mov	r3, r6
  53d004:	e1a01007 	mov	r1, r7
  53d008:	e59528fc 	ldr	r2, [r5, #2300]
  53d00c:	ebfffc96 	bl	53c26c <_ZNK19CharacterSFXManager12getRandomSFXEii>
  53d010:	e59d0054 	ldr	r0, [sp, #84]
  53d014:	e59d3050 	ldr	r3, [sp, #80]
  53d018:	e1500003 	cmp	r0, r3
  53d01c:	0a00000b 	beq	53d050 <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0x348>
  53d020:	e28d705c 	add	r7, sp, #92	; 0x5c
  53d024:	e243000c 	sub	r0, r3, #12	; 0xc
  53d028:	e1a01007 	mov	r1, r7
  53d02c:	e28d2058 	add	r2, sp, #88	; 0x58
  53d030:	ebfb201a 	bl	4050a0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep7_M_grabERKS2_S6_>
  53d034:	e1a01007 	mov	r1, r7
  53d038:	e1a08000 	mov	r8, r0
  53d03c:	e59d0054 	ldr	r0, [sp, #84]
  53d040:	e240000c 	sub	r0, r0, #12	; 0xc
  53d044:	ebfb2005 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  53d048:	e59d0050 	ldr	r0, [sp, #80]
  53d04c:	e58d8054 	str	r8, [sp, #84]
  53d050:	e240000c 	sub	r0, r0, #12	; 0xc
  53d054:	e28d1064 	add	r1, sp, #100	; 0x64
  53d058:	ebfb2000 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  53d05c:	e59d3054 	ldr	r3, [sp, #84]
  53d060:	e243000c 	sub	r0, r3, #12	; 0xc
  53d064:	e513200c 	ldr	r2, [r3, #-12]
  53d068:	e3520000 	cmp	r2, #0	; 0x0
  53d06c:	1affff52 	bne	53cdbc <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0xb4>
  53d070:	e1a04002 	mov	r4, r2
  53d074:	e28d1060 	add	r1, sp, #96	; 0x60
  53d078:	ebfb1ff8 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  53d07c:	e1a00004 	mov	r0, r4
  53d080:	e28dd06c 	add	sp, sp, #108	; 0x6c
  53d084:	e8bd83f0 	pop	{r4, r5, r6, r7, r8, r9, pc}
  53d088:	e59f3310 	ldr	r3, [pc, #784]	; 53d3a0 <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0x698>
  53d08c:	e7943003 	ldr	r3, [r4, r3]
  53d090:	e5933000 	ldr	r3, [r3]
  53d094:	e593367c 	ldr	r3, [r3, #1660]
  53d098:	e3730001 	cmn	r3, #1	; 0x1
  53d09c:	0a000044 	beq	53d1b4 <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0x4ac>
  53d0a0:	e3530006 	cmp	r3, #6	; 0x6
  53d0a4:	da000021 	ble	53d130 <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0x428>
  53d0a8:	e353000e 	cmp	r3, #14	; 0xe
  53d0ac:	ca000058 	bgt	53d214 <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0x50c>
  53d0b0:	e2463002 	sub	r3, r6, #2	; 0x2
  53d0b4:	e3530013 	cmp	r3, #19	; 0x13
  53d0b8:	908ff103 	addls	pc, pc, r3, lsl #2
  53d0bc:	eaffff3a 	b	53cdac <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0xa4>
  53d0c0:	ea000106 	b	53d4e0 <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0x7d8>
  53d0c4:	ea000100 	b	53d4cc <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0x7c4>
  53d0c8:	ea000118 	b	53d530 <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0x828>
  53d0cc:	ea000112 	b	53d51c <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0x814>
  53d0d0:	eaffff35 	b	53cdac <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0xa4>
  53d0d4:	eaffff34 	b	53cdac <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0xa4>
  53d0d8:	eaffff33 	b	53cdac <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0xa4>
  53d0dc:	eaffff32 	b	53cdac <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0xa4>
  53d0e0:	ea000108 	b	53d508 <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0x800>
  53d0e4:	eaffff30 	b	53cdac <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0xa4>
  53d0e8:	eaffff2f 	b	53cdac <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0xa4>
  53d0ec:	eaffff2e 	b	53cdac <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0xa4>
  53d0f0:	eaffff2d 	b	53cdac <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0xa4>
  53d0f4:	eaffff2c 	b	53cdac <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0xa4>
  53d0f8:	eaffff2b 	b	53cdac <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0xa4>
  53d0fc:	ea0000fc 	b	53d4f4 <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0x7ec>
  53d100:	eaffff29 	b	53cdac <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0xa4>
  53d104:	eaffff28 	b	53cdac <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0xa4>
  53d108:	eaffff27 	b	53cdac <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0xa4>
  53d10c:	ea0000cb 	b	53d440 <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0x738>
  53d110:	e59f328c 	ldr	r3, [pc, #652]	; 53d3a4 <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0x69c>
  53d114:	e7943003 	ldr	r3, [r4, r3]
  53d118:	e5d33000 	ldrb	r3, [r3]
  53d11c:	e3530000 	cmp	r3, #0	; 0x0
  53d120:	0affff92 	beq	53cf70 <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0x268>
  53d124:	e1a00005 	mov	r0, r5
  53d128:	eb00b6f5 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  53d12c:	eaffff8f 	b	53cf70 <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0x268>
  53d130:	e2463002 	sub	r3, r6, #2	; 0x2
  53d134:	e3530013 	cmp	r3, #19	; 0x13
  53d138:	908ff103 	addls	pc, pc, r3, lsl #2
  53d13c:	eaffff1a 	b	53cdac <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0xa4>
  53d140:	ea00006c 	b	53d2f8 <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0x5f0>
  53d144:	ea000066 	b	53d2e4 <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0x5dc>
  53d148:	ea000060 	b	53d2d0 <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0x5c8>
  53d14c:	ea00005a 	b	53d2bc <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0x5b4>
  53d150:	eaffff15 	b	53cdac <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0xa4>
  53d154:	eaffff14 	b	53cdac <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0xa4>
  53d158:	eaffff13 	b	53cdac <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0xa4>
  53d15c:	eaffff12 	b	53cdac <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0xa4>
  53d160:	ea000050 	b	53d2a8 <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0x5a0>
  53d164:	eaffff10 	b	53cdac <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0xa4>
  53d168:	eaffff0f 	b	53cdac <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0xa4>
  53d16c:	eaffff0e 	b	53cdac <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0xa4>
  53d170:	eaffff0d 	b	53cdac <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0xa4>
  53d174:	eaffff0c 	b	53cdac <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0xa4>
  53d178:	eaffff0b 	b	53cdac <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0xa4>
  53d17c:	ea000044 	b	53d294 <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0x58c>
  53d180:	eaffff09 	b	53cdac <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0xa4>
  53d184:	eaffff08 	b	53cdac <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0xa4>
  53d188:	eaffff07 	b	53cdac <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0xa4>
  53d18c:	ea00003b 	b	53d280 <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0x578>
  53d190:	e28d6018 	add	r6, sp, #24	; 0x18
  53d194:	e1a00006 	mov	r0, r6
  53d198:	ebff8c1c 	bl	520210 <_ZN3vox13EmitterHandleC1Ev>
  53d19c:	eaffff90 	b	53cfe4 <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0x2dc>
  53d1a0:	e3a06001 	mov	r6, #1	; 0x1
  53d1a4:	eafffef9 	b	53cd90 <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0x88>
  53d1a8:	e243000c 	sub	r0, r3, #12	; 0xc
  53d1ac:	e1a04001 	mov	r4, r1
  53d1b0:	eaffffaf 	b	53d074 <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0x36c>
  53d1b4:	e2463002 	sub	r3, r6, #2	; 0x2
  53d1b8:	e3530013 	cmp	r3, #19	; 0x13
  53d1bc:	908ff103 	addls	pc, pc, r3, lsl #2
  53d1c0:	eafffef9 	b	53cdac <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0xa4>
  53d1c4:	ea000093 	b	53d418 <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0x710>
  53d1c8:	ea000068 	b	53d370 <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0x668>
  53d1cc:	ea000062 	b	53d35c <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0x654>
  53d1d0:	ea00005c 	b	53d348 <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0x640>
  53d1d4:	eafffef4 	b	53cdac <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0xa4>
  53d1d8:	eafffef3 	b	53cdac <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0xa4>
  53d1dc:	eafffef2 	b	53cdac <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0xa4>
  53d1e0:	eafffef1 	b	53cdac <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0xa4>
  53d1e4:	ea000052 	b	53d334 <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0x62c>
  53d1e8:	eafffeef 	b	53cdac <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0xa4>
  53d1ec:	eafffeee 	b	53cdac <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0xa4>
  53d1f0:	eafffeed 	b	53cdac <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0xa4>
  53d1f4:	eafffeec 	b	53cdac <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0xa4>
  53d1f8:	eafffeeb 	b	53cdac <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0xa4>
  53d1fc:	eafffeea 	b	53cdac <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0xa4>
  53d200:	ea000046 	b	53d320 <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0x618>
  53d204:	eafffee8 	b	53cdac <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0xa4>
  53d208:	eafffee7 	b	53cdac <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0xa4>
  53d20c:	eafffee6 	b	53cdac <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0xa4>
  53d210:	ea00003d 	b	53d30c <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0x604>
  53d214:	e2463002 	sub	r3, r6, #2	; 0x2
  53d218:	e3530013 	cmp	r3, #19	; 0x13
  53d21c:	908ff103 	addls	pc, pc, r3, lsl #2
  53d220:	eafffee1 	b	53cdac <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0xa4>
  53d224:	ea000080 	b	53d42c <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0x724>
  53d228:	ea000098 	b	53d490 <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0x788>
  53d22c:	ea000092 	b	53d47c <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0x774>
  53d230:	ea00008c 	b	53d468 <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0x760>
  53d234:	eafffedc 	b	53cdac <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0xa4>
  53d238:	eafffedb 	b	53cdac <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0xa4>
  53d23c:	eafffeda 	b	53cdac <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0xa4>
  53d240:	eafffed9 	b	53cdac <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0xa4>
  53d244:	ea000082 	b	53d454 <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0x74c>
  53d248:	eafffed7 	b	53cdac <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0xa4>
  53d24c:	eafffed6 	b	53cdac <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0xa4>
  53d250:	eafffed5 	b	53cdac <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0xa4>
  53d254:	eafffed4 	b	53cdac <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0xa4>
  53d258:	eafffed3 	b	53cdac <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0xa4>
  53d25c:	eafffed2 	b	53cdac <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0xa4>
  53d260:	ea000094 	b	53d4b8 <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0x7b0>
  53d264:	eafffed0 	b	53cdac <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0xa4>
  53d268:	eafffecf 	b	53cdac <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0xa4>
  53d26c:	eafffece 	b	53cdac <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0xa4>
  53d270:	ea00008b 	b	53d4a4 <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0x79c>
  53d274:	e243000c 	sub	r0, r3, #12	; 0xc
  53d278:	e3a04000 	mov	r4, #0	; 0x0
  53d27c:	eaffff7c 	b	53d074 <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0x36c>
  53d280:	e59f1120 	ldr	r1, [pc, #288]	; 53d3a8 <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0x6a0>
  53d284:	e28d0054 	add	r0, sp, #84	; 0x54
  53d288:	e08f1001 	add	r1, pc, r1
  53d28c:	ebfae379 	bl	3f6078 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEaSEPKc>
  53d290:	eafffec5 	b	53cdac <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0xa4>
  53d294:	e59f1110 	ldr	r1, [pc, #272]	; 53d3ac <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0x6a4>
  53d298:	e28d0054 	add	r0, sp, #84	; 0x54
  53d29c:	e08f1001 	add	r1, pc, r1
  53d2a0:	ebfae374 	bl	3f6078 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEaSEPKc>
  53d2a4:	eafffec0 	b	53cdac <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0xa4>
  53d2a8:	e59f1100 	ldr	r1, [pc, #256]	; 53d3b0 <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0x6a8>
  53d2ac:	e28d0054 	add	r0, sp, #84	; 0x54
  53d2b0:	e08f1001 	add	r1, pc, r1
  53d2b4:	ebfae36f 	bl	3f6078 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEaSEPKc>
  53d2b8:	eafffebb 	b	53cdac <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0xa4>
  53d2bc:	e59f10f0 	ldr	r1, [pc, #240]	; 53d3b4 <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0x6ac>
  53d2c0:	e28d0054 	add	r0, sp, #84	; 0x54
  53d2c4:	e08f1001 	add	r1, pc, r1
  53d2c8:	ebfae36a 	bl	3f6078 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEaSEPKc>
  53d2cc:	eafffeb6 	b	53cdac <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0xa4>
  53d2d0:	e59f10e0 	ldr	r1, [pc, #224]	; 53d3b8 <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0x6b0>
  53d2d4:	e28d0054 	add	r0, sp, #84	; 0x54
  53d2d8:	e08f1001 	add	r1, pc, r1
  53d2dc:	ebfae365 	bl	3f6078 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEaSEPKc>
  53d2e0:	eafffeb1 	b	53cdac <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0xa4>
  53d2e4:	e59f10d0 	ldr	r1, [pc, #208]	; 53d3bc <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0x6b4>
  53d2e8:	e28d0054 	add	r0, sp, #84	; 0x54
  53d2ec:	e08f1001 	add	r1, pc, r1
  53d2f0:	ebfae360 	bl	3f6078 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEaSEPKc>
  53d2f4:	eafffeac 	b	53cdac <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0xa4>
  53d2f8:	e59f10c0 	ldr	r1, [pc, #192]	; 53d3c0 <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0x6b8>
  53d2fc:	e28d0054 	add	r0, sp, #84	; 0x54
  53d300:	e08f1001 	add	r1, pc, r1
  53d304:	ebfae35b 	bl	3f6078 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEaSEPKc>
  53d308:	eafffea7 	b	53cdac <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0xa4>
  53d30c:	e59f10b0 	ldr	r1, [pc, #176]	; 53d3c4 <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0x6bc>
  53d310:	e28d0054 	add	r0, sp, #84	; 0x54
  53d314:	e08f1001 	add	r1, pc, r1
  53d318:	ebfae356 	bl	3f6078 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEaSEPKc>
  53d31c:	eafffea2 	b	53cdac <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0xa4>
  53d320:	e59f10a0 	ldr	r1, [pc, #160]	; 53d3c8 <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0x6c0>
  53d324:	e28d0054 	add	r0, sp, #84	; 0x54
  53d328:	e08f1001 	add	r1, pc, r1
  53d32c:	ebfae351 	bl	3f6078 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEaSEPKc>
  53d330:	eafffe9d 	b	53cdac <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0xa4>
  53d334:	e59f1090 	ldr	r1, [pc, #144]	; 53d3cc <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0x6c4>
  53d338:	e28d0054 	add	r0, sp, #84	; 0x54
  53d33c:	e08f1001 	add	r1, pc, r1
  53d340:	ebfae34c 	bl	3f6078 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEaSEPKc>
  53d344:	eafffe98 	b	53cdac <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0xa4>
  53d348:	e59f1080 	ldr	r1, [pc, #128]	; 53d3d0 <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0x6c8>
  53d34c:	e28d0054 	add	r0, sp, #84	; 0x54
  53d350:	e08f1001 	add	r1, pc, r1
  53d354:	ebfae347 	bl	3f6078 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEaSEPKc>
  53d358:	eafffe93 	b	53cdac <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0xa4>
  53d35c:	e59f1070 	ldr	r1, [pc, #112]	; 53d3d4 <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0x6cc>
  53d360:	e28d0054 	add	r0, sp, #84	; 0x54
  53d364:	e08f1001 	add	r1, pc, r1
  53d368:	ebfae342 	bl	3f6078 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEaSEPKc>
  53d36c:	eafffe8e 	b	53cdac <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0xa4>
  53d370:	e59f1060 	ldr	r1, [pc, #96]	; 53d3d8 <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0x6d0>
  53d374:	e28d0054 	add	r0, sp, #84	; 0x54
  53d378:	e08f1001 	add	r1, pc, r1
  53d37c:	ebfae33d 	bl	3f6078 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEaSEPKc>
  53d380:	eafffe89 	b	53cdac <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0xa4>
  53d384:	00000000 	.word	0x00000000
  53d388:	0094878c 	.word	0x0094878c
  53d38c:	000041b8 	.word	0x000041b8
  53d390:	00003600 	.word	0x00003600
  53d394:	007fc254 	.word	0x007fc254
  53d398:	000047e0 	.word	0x000047e0
  53d39c:	00002338 	.word	0x00002338
  53d3a0:	00003748 	.word	0x00003748
  53d3a4:	00004a08 	.word	0x00004a08
  53d3a8:	00809148 	.word	0x00809148
  53d3ac:	008091e8 	.word	0x008091e8
  53d3b0:	0080919c 	.word	0x0080919c
  53d3b4:	008091a0 	.word	0x008091a0
  53d3b8:	00809110 	.word	0x00809110
  53d3bc:	00809120 	.word	0x00809120
  53d3c0:	0080912c 	.word	0x0080912c
  53d3c4:	00808fe4 	.word	0x00808fe4
  53d3c8:	0080908c 	.word	0x0080908c
  53d3cc:	0080903c 	.word	0x0080903c
  53d3d0:	00809044 	.word	0x00809044
  53d3d4:	00808fb0 	.word	0x00808fb0
  53d3d8:	00808fc0 	.word	0x00808fc0
  53d3dc:	00808f38 	.word	0x00808f38
  53d3e0:	00809198 	.word	0x00809198
  53d3e4:	00809058 	.word	0x00809058
  53d3e8:	00809190 	.word	0x00809190
  53d3ec:	00809194 	.word	0x00809194
  53d3f0:	00809104 	.word	0x00809104
  53d3f4:	00809114 	.word	0x00809114
  53d3f8:	008090c4 	.word	0x008090c4
  53d3fc:	00809164 	.word	0x00809164
  53d400:	00809008 	.word	0x00809008
  53d404:	00809014 	.word	0x00809014
  53d408:	00809058 	.word	0x00809058
  53d40c:	0080900c 	.word	0x0080900c
  53d410:	00809010 	.word	0x00809010
  53d414:	00808f80 	.word	0x00808f80
  53d418:	e51f1044 	ldr	r1, [pc, #-68]	; 53d3dc <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0x6d4>
  53d41c:	e28d0054 	add	r0, sp, #84	; 0x54
  53d420:	e08f1001 	add	r1, pc, r1
  53d424:	ebfae313 	bl	3f6078 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEaSEPKc>
  53d428:	eafffe5f 	b	53cdac <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0xa4>
  53d42c:	e51f1054 	ldr	r1, [pc, #-84]	; 53d3e0 <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0x6d8>
  53d430:	e28d0054 	add	r0, sp, #84	; 0x54
  53d434:	e08f1001 	add	r1, pc, r1
  53d438:	ebfae30e 	bl	3f6078 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEaSEPKc>
  53d43c:	eafffe5a 	b	53cdac <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0xa4>
  53d440:	e51f1064 	ldr	r1, [pc, #-100]	; 53d3e4 <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0x6dc>
  53d444:	e28d0054 	add	r0, sp, #84	; 0x54
  53d448:	e08f1001 	add	r1, pc, r1
  53d44c:	ebfae309 	bl	3f6078 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEaSEPKc>
  53d450:	eafffe55 	b	53cdac <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0xa4>
  53d454:	e51f1074 	ldr	r1, [pc, #-116]	; 53d3e8 <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0x6e0>
  53d458:	e28d0054 	add	r0, sp, #84	; 0x54
  53d45c:	e08f1001 	add	r1, pc, r1
  53d460:	ebfae304 	bl	3f6078 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEaSEPKc>
  53d464:	eafffe50 	b	53cdac <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0xa4>
  53d468:	e51f1084 	ldr	r1, [pc, #-132]	; 53d3ec <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0x6e4>
  53d46c:	e28d0054 	add	r0, sp, #84	; 0x54
  53d470:	e08f1001 	add	r1, pc, r1
  53d474:	ebfae2ff 	bl	3f6078 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEaSEPKc>
  53d478:	eafffe4b 	b	53cdac <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0xa4>
  53d47c:	e51f1094 	ldr	r1, [pc, #-148]	; 53d3f0 <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0x6e8>
  53d480:	e28d0054 	add	r0, sp, #84	; 0x54
  53d484:	e08f1001 	add	r1, pc, r1
  53d488:	ebfae2fa 	bl	3f6078 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEaSEPKc>
  53d48c:	eafffe46 	b	53cdac <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0xa4>
  53d490:	e51f10a4 	ldr	r1, [pc, #-164]	; 53d3f4 <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0x6ec>
  53d494:	e28d0054 	add	r0, sp, #84	; 0x54
  53d498:	e08f1001 	add	r1, pc, r1
  53d49c:	ebfae2f5 	bl	3f6078 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEaSEPKc>
  53d4a0:	eafffe41 	b	53cdac <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0xa4>
  53d4a4:	e51f10b4 	ldr	r1, [pc, #-180]	; 53d3f8 <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0x6f0>
  53d4a8:	e28d0054 	add	r0, sp, #84	; 0x54
  53d4ac:	e08f1001 	add	r1, pc, r1
  53d4b0:	ebfae2f0 	bl	3f6078 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEaSEPKc>
  53d4b4:	eafffe3c 	b	53cdac <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0xa4>
  53d4b8:	e51f10c4 	ldr	r1, [pc, #-196]	; 53d3fc <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0x6f4>
  53d4bc:	e28d0054 	add	r0, sp, #84	; 0x54
  53d4c0:	e08f1001 	add	r1, pc, r1
  53d4c4:	ebfae2eb 	bl	3f6078 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEaSEPKc>
  53d4c8:	eafffe37 	b	53cdac <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0xa4>
  53d4cc:	e51f10d4 	ldr	r1, [pc, #-212]	; 53d400 <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0x6f8>
  53d4d0:	e28d0054 	add	r0, sp, #84	; 0x54
  53d4d4:	e08f1001 	add	r1, pc, r1
  53d4d8:	ebfae2e6 	bl	3f6078 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEaSEPKc>
  53d4dc:	eafffe32 	b	53cdac <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0xa4>
  53d4e0:	e51f10e4 	ldr	r1, [pc, #-228]	; 53d404 <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0x6fc>
  53d4e4:	e28d0054 	add	r0, sp, #84	; 0x54
  53d4e8:	e08f1001 	add	r1, pc, r1
  53d4ec:	ebfae2e1 	bl	3f6078 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEaSEPKc>
  53d4f0:	eafffe2d 	b	53cdac <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0xa4>
  53d4f4:	e51f10f4 	ldr	r1, [pc, #-244]	; 53d408 <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0x700>
  53d4f8:	e28d0054 	add	r0, sp, #84	; 0x54
  53d4fc:	e08f1001 	add	r1, pc, r1
  53d500:	ebfae2dc 	bl	3f6078 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEaSEPKc>
  53d504:	eafffe28 	b	53cdac <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0xa4>
  53d508:	e51f1104 	ldr	r1, [pc, #-260]	; 53d40c <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0x704>
  53d50c:	e28d0054 	add	r0, sp, #84	; 0x54
  53d510:	e08f1001 	add	r1, pc, r1
  53d514:	ebfae2d7 	bl	3f6078 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEaSEPKc>
  53d518:	eafffe23 	b	53cdac <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0xa4>
  53d51c:	e51f1114 	ldr	r1, [pc, #-276]	; 53d410 <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0x708>
  53d520:	e28d0054 	add	r0, sp, #84	; 0x54
  53d524:	e08f1001 	add	r1, pc, r1
  53d528:	ebfae2d2 	bl	3f6078 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEaSEPKc>
  53d52c:	eafffe1e 	b	53cdac <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0xa4>
  53d530:	e51f1124 	ldr	r1, [pc, #-292]	; 53d414 <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0x70c>
  53d534:	e28d0054 	add	r0, sp, #84	; 0x54
  53d538:	e08f1001 	add	r1, pc, r1
  53d53c:	ebfae2cd 	bl	3f6078 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEaSEPKc>
  53d540:	eafffe19 	b	53cdac <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0xa4>
  53d544:	e243000c 	sub	r0, r3, #12	; 0xc
  53d548:	eafffec8 	b	53d070 <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0x368>
