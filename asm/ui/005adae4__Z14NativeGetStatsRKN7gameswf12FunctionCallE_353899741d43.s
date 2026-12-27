/* _Z14NativeGetStatsRKN7gameswf12FunctionCallE
 * NativeGetStats(gameswf::FunctionCall const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29309
 * Address: 0x005adae4  Size: 0x430
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: free function taking gameswf::FunctionCall
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 29309
 * Status: analysis listing
 */

005adae4 <_Z14NativeGetStatsRKN7gameswf12FunctionCallE>:
  5adae4:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  5adae8:	e59f5400 	ldr	r5, [pc, #1024]	; 5adef0 <_Z14NativeGetStatsRKN7gameswf12FunctionCallE+0x40c>
  5adaec:	e1a08000 	mov	r8, r0
  5adaf0:	e59f03fc 	ldr	r0, [pc, #1020]	; 5adef4 <_Z14NativeGetStatsRKN7gameswf12FunctionCallE+0x410>
  5adaf4:	e08f5005 	add	r5, pc, r5
  5adaf8:	e24dd0c4 	sub	sp, sp, #196	; 0xc4
  5adafc:	e59fa3f4 	ldr	sl, [pc, #1012]	; 5adef8 <_Z14NativeGetStatsRKN7gameswf12FunctionCallE+0x414>
  5adb00:	e7951000 	ldr	r1, [r5, r0]
  5adb04:	e58d0028 	str	r0, [sp, #40]
  5adb08:	e1a00008 	mov	r0, r8
  5adb0c:	e5983014 	ldr	r3, [r8, #20]
  5adb10:	e598200c 	ldr	r2, [r8, #12]
  5adb14:	e5911000 	ldr	r1, [r1]
  5adb18:	e0833083 	add	r3, r3, r3, lsl #1
  5adb1c:	e58d10bc 	str	r1, [sp, #188]
  5adb20:	e1a03103 	lsl	r3, r3, #2
  5adb24:	e5922000 	ldr	r2, [r2]
  5adb28:	e0821003 	add	r1, r2, r3
  5adb2c:	e19230d3 	ldrsb	r3, [r2, r3]
  5adb30:	e3530005 	cmp	r3, #5	; 0x5
  5adb34:	13a02000 	movne	r2, #0	; 0x0
  5adb38:	158d202c 	strne	r2, [sp, #44]
  5adb3c:	05911004 	ldreq	r1, [r1, #4]
  5adb40:	058d102c 	streq	r1, [sp, #44]
  5adb44:	ebffad95 	bl	5991a0 <_ZNK7gameswf12FunctionCall9getPlayerEv>
  5adb48:	e3a01000 	mov	r1, #0	; 0x0
  5adb4c:	e1a04000 	mov	r4, r0
  5adb50:	e3a00060 	mov	r0, #96	; 0x60
  5adb54:	eb0f6441 	bl	986c60 <_ZnwjN7gameswf7MemHintE>
  5adb58:	e1a01004 	mov	r1, r4
  5adb5c:	e58d000c 	str	r0, [sp, #12]
  5adb60:	eb0f43c6 	bl	97ea80 <_ZN7gameswf7ASArrayC1EPNS_6PlayerE>
  5adb64:	eb1a0c2d 	bl	c30c20 <_ZN4glot15TrackingManager11GetInstanceEv>
  5adb68:	e59f338c 	ldr	r3, [pc, #908]	; 5adefc <_Z14NativeGetStatsRKN7gameswf12FunctionCallE+0x418>
  5adb6c:	e30213cc 	movw	r1, #9164	; 0x23cc
  5adb70:	e7953003 	ldr	r3, [r5, r3]
  5adb74:	e5933000 	ldr	r3, [r3]
  5adb78:	e593267c 	ldr	r2, [r3, #1660]
  5adb7c:	e2822001 	add	r2, r2, #1	; 0x1
  5adb80:	eb001c8d 	bl	5b4dbc <_ZNSt6vectorISbIcSt11char_traitsIcE13GameAllocatorIcEES2_IS4_EE13_M_insert_auxEN9__gnu_cxx17__normal_iteratorIPS4_S6_EERKS4_+0x1e98>
  5adb84:	e59f2374 	ldr	r2, [pc, #884]	; 5adf00 <_Z14NativeGetStatsRKN7gameswf12FunctionCallE+0x41c>
  5adb88:	e795100a 	ldr	r1, [r5, sl]
  5adb8c:	e3073ae8 	movw	r3, #31464	; 0x7ae8
  5adb90:	e3403001 	movt	r3, #1	; 0x1
  5adb94:	e7952002 	ldr	r2, [r5, r2]
  5adb98:	e5911000 	ldr	r1, [r1]
  5adb9c:	e5922000 	ldr	r2, [r2]
  5adba0:	e3510000 	cmp	r1, #0	; 0x0
  5adba4:	e7923003 	ldr	r3, [r2, r3]
  5adba8:	e58d3014 	str	r3, [sp, #20]
  5adbac:	da00009e 	ble	5ade2c <_Z14NativeGetStatsRKN7gameswf12FunctionCallE+0x348>
  5adbb0:	e28d30a8 	add	r3, sp, #168	; 0xa8
  5adbb4:	e58d3004 	str	r3, [sp, #4]
  5adbb8:	e59f3344 	ldr	r3, [pc, #836]	; 5adf04 <_Z14NativeGetStatsRKN7gameswf12FunctionCallE+0x420>
  5adbbc:	e28d0094 	add	r0, sp, #148	; 0x94
  5adbc0:	e58d0008 	str	r0, [sp, #8]
  5adbc4:	e28d2054 	add	r2, sp, #84	; 0x54
  5adbc8:	e08f3003 	add	r3, pc, r3
  5adbcc:	e58d3018 	str	r3, [sp, #24]
  5adbd0:	e59f3330 	ldr	r3, [pc, #816]	; 5adf08 <_Z14NativeGetStatsRKN7gameswf12FunctionCallE+0x424>
  5adbd4:	e3a04000 	mov	r4, #0	; 0x0
  5adbd8:	e59fb32c 	ldr	fp, [pc, #812]	; 5adf0c <_Z14NativeGetStatsRKN7gameswf12FunctionCallE+0x428>
  5adbdc:	e08f3003 	add	r3, pc, r3
  5adbe0:	e58d301c 	str	r3, [sp, #28]
  5adbe4:	e2803001 	add	r3, r0, #1	; 0x1
  5adbe8:	e59d0004 	ldr	r0, [sp, #4]
  5adbec:	e58d2000 	str	r2, [sp]
  5adbf0:	e2800001 	add	r0, r0, #1	; 0x1
  5adbf4:	e58d3020 	str	r3, [sp, #32]
  5adbf8:	e58d0024 	str	r0, [sp, #36]
  5adbfc:	ea000004 	b	5adc14 <_Z14NativeGetStatsRKN7gameswf12FunctionCallE+0x130>
  5adc00:	e795300a 	ldr	r3, [r5, sl]
  5adc04:	e2844001 	add	r4, r4, #1	; 0x1
  5adc08:	e5933000 	ldr	r3, [r3]
  5adc0c:	e1540003 	cmp	r4, r3
  5adc10:	aa000085 	bge	5ade2c <_Z14NativeGetStatsRKN7gameswf12FunctionCallE+0x348>
  5adc14:	e598600c 	ldr	r6, [r8, #12]
  5adc18:	e5967068 	ldr	r7, [r6, #104]
  5adc1c:	e3570000 	cmp	r7, #0	; 0x0
  5adc20:	0a00000d 	beq	5adc5c <_Z14NativeGetStatsRKN7gameswf12FunctionCallE+0x178>
  5adc24:	e5960064 	ldr	r0, [r6, #100]
  5adc28:	e5d03004 	ldrb	r3, [r0, #4]
  5adc2c:	e3530000 	cmp	r3, #0	; 0x0
  5adc30:	1a000009 	bne	5adc5c <_Z14NativeGetStatsRKN7gameswf12FunctionCallE+0x178>
  5adc34:	e5901000 	ldr	r1, [r0]
  5adc38:	e2411001 	sub	r1, r1, #1	; 0x1
  5adc3c:	e5801000 	str	r1, [r0]
  5adc40:	e3510000 	cmp	r1, #0	; 0x0
  5adc44:	1a000000 	bne	5adc4c <_Z14NativeGetStatsRKN7gameswf12FunctionCallE+0x168>
  5adc48:	eb0f63dd 	bl	986bc4 <_ZN7gameswf13free_internalEPvj>
  5adc4c:	e3a03000 	mov	r3, #0	; 0x0
  5adc50:	e5863068 	str	r3, [r6, #104]
  5adc54:	e1a07003 	mov	r7, r3
  5adc58:	e5863064 	str	r3, [r6, #100]
  5adc5c:	e3a01000 	mov	r1, #0	; 0x0
  5adc60:	e3a0003c 	mov	r0, #60	; 0x3c
  5adc64:	eb0f63fd 	bl	986c60 <_ZnwjN7gameswf7MemHintE>
  5adc68:	e1a01007 	mov	r1, r7
  5adc6c:	e1a06000 	mov	r6, r0
  5adc70:	eb10738c 	bl	9caaa8 <_ZN7gameswf8ASObjectC1EPNS_6PlayerE>
  5adc74:	e795000b 	ldr	r0, [r5, fp]
  5adc78:	e1a01004 	mov	r1, r4
  5adc7c:	ebfac1dc 	bl	45e3f4 <_ZN18AchievementManager18getConstStatFromIDEi>
  5adc80:	e5903000 	ldr	r3, [r0]
  5adc84:	e1a07000 	mov	r7, r0
  5adc88:	e3130001 	tst	r3, #1	; 0x1
  5adc8c:	0affffdb 	beq	5adc00 <_Z14NativeGetStatsRKN7gameswf12FunctionCallE+0x11c>
  5adc90:	e5963000 	ldr	r3, [r6]
  5adc94:	e3a01005 	mov	r1, #5	; 0x5
  5adc98:	e59d0004 	ldr	r0, [sp, #4]
  5adc9c:	e593901c 	ldr	r9, [r3, #28]
  5adca0:	e3a03001 	mov	r3, #1	; 0x1
  5adca4:	e5cd30a8 	strb	r3, [sp, #168]
  5adca8:	e3a03000 	mov	r3, #0	; 0x0
  5adcac:	e5cd30a9 	strb	r3, [sp, #169]
  5adcb0:	eb0f645c 	bl	986e28 <_ZN7gameswf6String6resizeEi>
  5adcb4:	e1dd3ad8 	ldrsb	r3, [sp, #168]
  5adcb8:	e3a01006 	mov	r1, #6	; 0x6
  5adcbc:	e59d2018 	ldr	r2, [sp, #24]
  5adcc0:	e3730001 	cmn	r3, #1	; 0x1
  5adcc4:	159d0024 	ldrne	r0, [sp, #36]
  5adcc8:	059d00b4 	ldreq	r0, [sp, #180]
  5adccc:	eb0f71b7 	bl	98a3b0 <_ZN7gameswf8Strcpy_sEPcjPKc>
  5adcd0:	e59d30b8 	ldr	r3, [sp, #184]
  5adcd4:	e3e02000 	mvn	r2, #0	; 0x0
  5adcd8:	e59d0014 	ldr	r0, [sp, #20]
  5adcdc:	e7d73012 	bfi	r3, r2, #0, #24
  5adce0:	e58d30b8 	str	r3, [sp, #184]
  5adce4:	e1a03c23 	lsr	r3, r3, #24
  5adce8:	e7c0301f 	bfc	r3, #0, #1
  5adcec:	e5cd30bb 	strb	r3, [sp, #187]
  5adcf0:	e5971008 	ldr	r1, [r7, #8]
  5adcf4:	ebfdda13 	bl	524548 <_ZNK13StringManager9getStringEi>
  5adcf8:	e3a03000 	mov	r3, #0	; 0x0
  5adcfc:	e5cd3055 	strb	r3, [sp, #85]
  5add00:	e5cd3054 	strb	r3, [sp, #84]
  5add04:	e1a01000 	mov	r1, r0
  5add08:	e59d0000 	ldr	r0, [sp]
  5add0c:	eb11ad66 	bl	a192ac <_ZN7gameswf7ASValue9setStringEPKc>
  5add10:	e59d1004 	ldr	r1, [sp, #4]
  5add14:	e59d2000 	ldr	r2, [sp]
  5add18:	e1a00006 	mov	r0, r6
  5add1c:	e12fff39 	blx	r9
  5add20:	e59d0000 	ldr	r0, [sp]
  5add24:	eb11aae7 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5add28:	e1dd3ad8 	ldrsb	r3, [sp, #168]
  5add2c:	e3730001 	cmn	r3, #1	; 0x1
  5add30:	0a000065 	beq	5adecc <_Z14NativeGetStatsRKN7gameswf12FunctionCallE+0x3e8>
  5add34:	e5963000 	ldr	r3, [r6]
  5add38:	e3a01005 	mov	r1, #5	; 0x5
  5add3c:	e59d0008 	ldr	r0, [sp, #8]
  5add40:	e28d9048 	add	r9, sp, #72	; 0x48
  5add44:	e593301c 	ldr	r3, [r3, #28]
  5add48:	e58d3010 	str	r3, [sp, #16]
  5add4c:	e3a03001 	mov	r3, #1	; 0x1
  5add50:	e5cd3094 	strb	r3, [sp, #148]
  5add54:	e3a03000 	mov	r3, #0	; 0x0
  5add58:	e5cd3095 	strb	r3, [sp, #149]
  5add5c:	eb0f6431 	bl	986e28 <_ZN7gameswf6String6resizeEi>
  5add60:	e1dd39d4 	ldrsb	r3, [sp, #148]
  5add64:	e3a01006 	mov	r1, #6	; 0x6
  5add68:	e59d201c 	ldr	r2, [sp, #28]
  5add6c:	e3730001 	cmn	r3, #1	; 0x1
  5add70:	159d0020 	ldrne	r0, [sp, #32]
  5add74:	059d00a0 	ldreq	r0, [sp, #160]
  5add78:	eb0f718c 	bl	98a3b0 <_ZN7gameswf8Strcpy_sEPcjPKc>
  5add7c:	e59d30a4 	ldr	r3, [sp, #164]
  5add80:	e3e02000 	mvn	r2, #0	; 0x0
  5add84:	e28d1060 	add	r1, sp, #96	; 0x60
  5add88:	e7d73012 	bfi	r3, r2, #0, #24
  5add8c:	e1a00007 	mov	r0, r7
  5add90:	e58d30a4 	str	r3, [sp, #164]
  5add94:	e1a03c23 	lsr	r3, r3, #24
  5add98:	e7c0301f 	bfc	r3, #0, #1
  5add9c:	e5cd30a7 	strb	r3, [sp, #167]
  5adda0:	ebfabf19 	bl	45da0c <_ZN18AchievementManager4Stat12formatStringEPc>
  5adda4:	e3a03000 	mov	r3, #0	; 0x0
  5adda8:	e5cd3049 	strb	r3, [sp, #73]
  5addac:	e5cd3048 	strb	r3, [sp, #72]
  5addb0:	e1a01000 	mov	r1, r0
  5addb4:	e1a00009 	mov	r0, r9
  5addb8:	eb11ad3b 	bl	a192ac <_ZN7gameswf7ASValue9setStringEPKc>
  5addbc:	e59d3010 	ldr	r3, [sp, #16]
  5addc0:	e59d1008 	ldr	r1, [sp, #8]
  5addc4:	e1a02009 	mov	r2, r9
  5addc8:	e1a00006 	mov	r0, r6
  5addcc:	e12fff33 	blx	r3
  5addd0:	e1a00009 	mov	r0, r9
  5addd4:	eb11aabb 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5addd8:	e1dd39d4 	ldrsb	r3, [sp, #148]
  5adddc:	e3730001 	cmn	r3, #1	; 0x1
  5adde0:	0a000035 	beq	5adebc <_Z14NativeGetStatsRKN7gameswf12FunctionCallE+0x3d8>
  5adde4:	e1a00006 	mov	r0, r6
  5adde8:	e28d703c 	add	r7, sp, #60	; 0x3c
  5addec:	e3a03005 	mov	r3, #5	; 0x5
  5addf0:	e58d6040 	str	r6, [sp, #64]
  5addf4:	e5cd303c 	strb	r3, [sp, #60]
  5addf8:	e3a03000 	mov	r3, #0	; 0x0
  5addfc:	e5cd303d 	strb	r3, [sp, #61]
  5ade00:	eb0f6fa4 	bl	989c98 <_ZNK7gameswf10RefCounted6addRefEv>
  5ade04:	e59d000c 	ldr	r0, [sp, #12]
  5ade08:	e1a01007 	mov	r1, r7
  5ade0c:	eb0f44d7 	bl	97f170 <_ZN7gameswf7ASArray4pushERKNS_7ASValueE>
  5ade10:	e1a00007 	mov	r0, r7
  5ade14:	eb11aaab 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5ade18:	e795300a 	ldr	r3, [r5, sl]
  5ade1c:	e2844001 	add	r4, r4, #1	; 0x1
  5ade20:	e5933000 	ldr	r3, [r3]
  5ade24:	e1540003 	cmp	r4, r3
  5ade28:	baffff79 	blt	5adc14 <_Z14NativeGetStatsRKN7gameswf12FunctionCallE+0x130>
  5ade2c:	e59d002c 	ldr	r0, [sp, #44]
  5ade30:	e28d7080 	add	r7, sp, #128	; 0x80
  5ade34:	e59f10d4 	ldr	r1, [pc, #212]	; 5adf10 <_Z14NativeGetStatsRKN7gameswf12FunctionCallE+0x42c>
  5ade38:	e5903000 	ldr	r3, [r0]
  5ade3c:	e08f1001 	add	r1, pc, r1
  5ade40:	e1a00007 	mov	r0, r7
  5ade44:	e593601c 	ldr	r6, [r3, #28]
  5ade48:	ebffacb6 	bl	599128 <_ZN7gameswf7StringIC1EPKc>
  5ade4c:	e59d200c 	ldr	r2, [sp, #12]
  5ade50:	e3a03005 	mov	r3, #5	; 0x5
  5ade54:	e5cd3030 	strb	r3, [sp, #48]
  5ade58:	e3a03000 	mov	r3, #0	; 0x0
  5ade5c:	e3520000 	cmp	r2, #0	; 0x0
  5ade60:	e5cd3031 	strb	r3, [sp, #49]
  5ade64:	e58d2034 	str	r2, [sp, #52]
  5ade68:	0a000001 	beq	5ade74 <_Z14NativeGetStatsRKN7gameswf12FunctionCallE+0x390>
  5ade6c:	e1a00002 	mov	r0, r2
  5ade70:	eb0f6f88 	bl	989c98 <_ZNK7gameswf10RefCounted6addRefEv>
  5ade74:	e28d4030 	add	r4, sp, #48	; 0x30
  5ade78:	e1a01007 	mov	r1, r7
  5ade7c:	e1a02004 	mov	r2, r4
  5ade80:	e59d002c 	ldr	r0, [sp, #44]
  5ade84:	e12fff36 	blx	r6
  5ade88:	e1a00004 	mov	r0, r4
  5ade8c:	eb11aa8d 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5ade90:	e1dd38d0 	ldrsb	r3, [sp, #128]
  5ade94:	e3730001 	cmn	r3, #1	; 0x1
  5ade98:	0a00000f 	beq	5adedc <_Z14NativeGetStatsRKN7gameswf12FunctionCallE+0x3f8>
  5ade9c:	e59d0028 	ldr	r0, [sp, #40]
  5adea0:	e59d20bc 	ldr	r2, [sp, #188]
  5adea4:	e7953000 	ldr	r3, [r5, r0]
  5adea8:	e5933000 	ldr	r3, [r3]
  5adeac:	e1520003 	cmp	r2, r3
  5adeb0:	1a00000d 	bne	5adeec <_Z14NativeGetStatsRKN7gameswf12FunctionCallE+0x408>
  5adeb4:	e28dd0c4 	add	sp, sp, #196	; 0xc4
  5adeb8:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  5adebc:	e59d00a0 	ldr	r0, [sp, #160]
  5adec0:	e59d109c 	ldr	r1, [sp, #156]
  5adec4:	eb0f633e 	bl	986bc4 <_ZN7gameswf13free_internalEPvj>
  5adec8:	eaffffc5 	b	5adde4 <_Z14NativeGetStatsRKN7gameswf12FunctionCallE+0x300>
  5adecc:	e59d00b4 	ldr	r0, [sp, #180]
  5aded0:	e59d10b0 	ldr	r1, [sp, #176]
  5aded4:	eb0f633a 	bl	986bc4 <_ZN7gameswf13free_internalEPvj>
  5aded8:	eaffff95 	b	5add34 <_Z14NativeGetStatsRKN7gameswf12FunctionCallE+0x250>
  5adedc:	e59d008c 	ldr	r0, [sp, #140]
  5adee0:	e59d1088 	ldr	r1, [sp, #136]
  5adee4:	eb0f6336 	bl	986bc4 <_ZN7gameswf13free_internalEPvj>
  5adee8:	eaffffeb 	b	5ade9c <_Z14NativeGetStatsRKN7gameswf12FunctionCallE+0x3b8>
  5adeec:	ebf70ace 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  5adef0:	008d79b0 	.word	0x008d79b0
  5adef4:	00004038 	.word	0x00004038
  5adef8:	000048f4 	.word	0x000048f4
  5adefc:	00003748 	.word	0x00003748
  5adf00:	000047e0 	.word	0x000047e0
  5adf04:	007a263c 	.word	0x007a263c
  5adf08:	007f0714 	.word	0x007f0714
  5adf0c:	00001670 	.word	0x00001670
  5adf10:	007a3de8 	.word	0x007a3de8
