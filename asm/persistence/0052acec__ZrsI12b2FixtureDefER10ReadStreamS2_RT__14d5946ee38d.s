/* _ZrsI12b2FixtureDefER10ReadStreamS2_RT_
 * ReadStream& operator>><b2FixtureDef>(ReadStream&, b2FixtureDef&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13406
 * Address: 0x0052acec  Size: 0x3a0
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: typed WriteStream or ReadStream operator
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 13406
 * Status: analysis listing
 */

0052acec <_ZrsI12b2FixtureDefER10ReadStreamS2_RT_>:
  52acec:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  52acf0:	e24dd054 	sub	sp, sp, #84	; 0x54
  52acf4:	e28d3050 	add	r3, sp, #80	; 0x50
  52acf8:	e3a02000 	mov	r2, #0	; 0x0
  52acfc:	e1a05001 	mov	r5, r1
  52ad00:	e1a04000 	mov	r4, r0
  52ad04:	e5632001 	strb	r2, [r3, #-1]!
  52ad08:	e3a02001 	mov	r2, #1	; 0x1
  52ad0c:	e1a01003 	mov	r1, r3
  52ad10:	e5903000 	ldr	r3, [r0]
  52ad14:	e1a0e00f 	mov	lr, pc
  52ad18:	e593f000 	ldr	pc, [r3]
  52ad1c:	e5d43008 	ldrb	r3, [r4, #8]
  52ad20:	e59f7350 	ldr	r7, [pc, #848]	; 52b078 <_ZrsI12b2FixtureDefER10ReadStreamS2_RT_+0x38c>
  52ad24:	e3530000 	cmp	r3, #0	; 0x0
  52ad28:	e08f7007 	add	r7, pc, r7
  52ad2c:	15dd204f 	ldrbne	r2, [sp, #79]
  52ad30:	05dd304f 	ldrbeq	r3, [sp, #79]
  52ad34:	11a03002 	movne	r3, r2
  52ad38:	15cd204e 	strbne	r2, [sp, #78]
  52ad3c:	15cd304f 	strbne	r3, [sp, #79]
  52ad40:	e3530001 	cmp	r3, #1	; 0x1
  52ad44:	0a0000a9 	beq	52aff0 <_ZrsI12b2FixtureDefER10ReadStreamS2_RT_+0x304>
  52ad48:	e3530002 	cmp	r3, #2	; 0x2
  52ad4c:	0a00001f 	beq	52add0 <_ZrsI12b2FixtureDefER10ReadStreamS2_RT_+0xe4>
  52ad50:	e2851014 	add	r1, r5, #20	; 0x14
  52ad54:	e1a00004 	mov	r0, r4
  52ad58:	eb007593 	bl	5483ac <_ZrsIfER10ReadStreamS1_RT_>
  52ad5c:	e2851010 	add	r1, r5, #16	; 0x10
  52ad60:	eb007591 	bl	5483ac <_ZrsIfER10ReadStreamS1_RT_>
  52ad64:	e3a02002 	mov	r2, #2	; 0x2
  52ad68:	e285101a 	add	r1, r5, #26	; 0x1a
  52ad6c:	e5903000 	ldr	r3, [r0]
  52ad70:	e1a06000 	mov	r6, r0
  52ad74:	e1a0e00f 	mov	lr, pc
  52ad78:	e593f000 	ldr	pc, [r3]
  52ad7c:	e1a00006 	mov	r0, r6
  52ad80:	e5d63008 	ldrb	r3, [r6, #8]
  52ad84:	e285101c 	add	r1, r5, #28	; 0x1c
  52ad88:	e3530000 	cmp	r3, #0	; 0x0
  52ad8c:	11d531ba 	ldrhne	r3, [r5, #26]
  52ad90:	11a02443 	asrne	r2, r3, #8
  52ad94:	11823403 	orrne	r3, r2, r3, lsl #8
  52ad98:	e3a02002 	mov	r2, #2	; 0x2
  52ad9c:	11c531ba 	strhne	r3, [r5, #26]
  52ada0:	e5963000 	ldr	r3, [r6]
  52ada4:	e1a0e00f 	mov	lr, pc
  52ada8:	e593f000 	ldr	pc, [r3]
  52adac:	e5d63008 	ldrb	r3, [r6, #8]
  52adb0:	e1a00004 	mov	r0, r4
  52adb4:	e3530000 	cmp	r3, #0	; 0x0
  52adb8:	11d531bc 	ldrhne	r3, [r5, #28]
  52adbc:	11a02443 	asrne	r2, r3, #8
  52adc0:	11823403 	orrne	r3, r2, r3, lsl #8
  52adc4:	11c531bc 	strhne	r3, [r5, #28]
  52adc8:	e28dd054 	add	sp, sp, #84	; 0x54
  52adcc:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  52add0:	e59f12a4 	ldr	r1, [pc, #676]	; 52b07c <_ZrsI12b2FixtureDefER10ReadStreamS2_RT_+0x390>
  52add4:	e3a02080 	mov	r2, #128	; 0x80
  52add8:	e3a03001 	mov	r3, #1	; 0x1
  52addc:	e3a00078 	mov	r0, #120	; 0x78
  52ade0:	e08f1001 	add	r1, pc, r1
  52ade4:	ebf98530 	bl	38c2ac <_Z11CustomAllocjPKcii>
  52ade8:	e59f3290 	ldr	r3, [pc, #656]	; 52b080 <_ZrsI12b2FixtureDefER10ReadStreamS2_RT_+0x394>
  52adec:	eddf7a9f 	flds	s15, [pc, #636]
  52adf0:	e3a02001 	mov	r2, #1	; 0x1
  52adf4:	e7973003 	ldr	r3, [r7, r3]
  52adf8:	e2833008 	add	r3, r3, #8	; 0x8
  52adfc:	e1a06000 	mov	r6, r0
  52ae00:	edc07a04 	fsts	s15, [r0, #16]
  52ae04:	edc07a03 	fsts	s15, [r0, #12]
  52ae08:	e5802004 	str	r2, [r0, #4]
  52ae0c:	e5803000 	str	r3, [r0]
  52ae10:	e2861074 	add	r1, r6, #116	; 0x74
  52ae14:	eddf7a96 	flds	s15, [pc, #600]
  52ae18:	e3a02000 	mov	r2, #0	; 0x0
  52ae1c:	edc07a02 	fsts	s15, [r0, #8]
  52ae20:	e5802074 	str	r2, [r0, #116]
  52ae24:	e3a02004 	mov	r2, #4	; 0x4
  52ae28:	e5943000 	ldr	r3, [r4]
  52ae2c:	e1a00004 	mov	r0, r4
  52ae30:	e1a0e00f 	mov	lr, pc
  52ae34:	e593f000 	ldr	pc, [r3]
  52ae38:	e5d43008 	ldrb	r3, [r4, #8]
  52ae3c:	e3530000 	cmp	r3, #0	; 0x0
  52ae40:	15963074 	ldrne	r3, [r6, #116]
  52ae44:	05962074 	ldreq	r2, [r6, #116]
  52ae48:	120318ff 	andne	r1, r3, #16711680	; 0xff0000
  52ae4c:	12032cff 	andne	r2, r3, #65280	; 0xff00
  52ae50:	11a00c23 	lsrne	r0, r3, #24
  52ae54:	11803c03 	orrne	r3, r0, r3, lsl #24
  52ae58:	11833421 	orrne	r3, r3, r1, lsr #8
  52ae5c:	11832402 	orrne	r2, r3, r2, lsl #8
  52ae60:	15862074 	strne	r2, [r6, #116]
  52ae64:	e3520000 	cmp	r2, #0	; 0x0
  52ae68:	da00007d 	ble	52b064 <_ZrsI12b2FixtureDefER10ReadStreamS2_RT_+0x378>
  52ae6c:	e3a08000 	mov	r8, #0	; 0x0
  52ae70:	e28da02c 	add	sl, sp, #44	; 0x2c
  52ae74:	e1a09008 	mov	r9, r8
  52ae78:	e1a07008 	mov	r7, r8
  52ae7c:	e28db00c 	add	fp, sp, #12	; 0xc
  52ae80:	e58d5004 	str	r5, [sp, #4]
  52ae84:	e1a05187 	lsl	r5, r7, #3
  52ae88:	e3a02004 	mov	r2, #4	; 0x4
  52ae8c:	e08a1005 	add	r1, sl, r5
  52ae90:	e5943000 	ldr	r3, [r4]
  52ae94:	e1a00004 	mov	r0, r4
  52ae98:	e1a0e00f 	mov	lr, pc
  52ae9c:	e593f000 	ldr	pc, [r3]
  52aea0:	e5d43008 	ldrb	r3, [r4, #8]
  52aea4:	e08a1005 	add	r1, sl, r5
  52aea8:	e3a02004 	mov	r2, #4	; 0x4
  52aeac:	e3530000 	cmp	r3, #0	; 0x0
  52aeb0:	e2811004 	add	r1, r1, #4	; 0x4
  52aeb4:	e1a00004 	mov	r0, r4
  52aeb8:	0a000007 	beq	52aedc <_ZrsI12b2FixtureDefER10ReadStreamS2_RT_+0x1f0>
  52aebc:	e79ac008 	ldr	ip, [sl, r8]
  52aec0:	e20ce8ff 	and	lr, ip, #16711680	; 0xff0000
  52aec4:	e20c5cff 	and	r5, ip, #65280	; 0xff00
  52aec8:	e1a03c2c 	lsr	r3, ip, #24
  52aecc:	e1833c0c 	orr	r3, r3, ip, lsl #24
  52aed0:	e183342e 	orr	r3, r3, lr, lsr #8
  52aed4:	e1833405 	orr	r3, r3, r5, lsl #8
  52aed8:	e78a3008 	str	r3, [sl, r8]
  52aedc:	e5943000 	ldr	r3, [r4]
  52aee0:	e1a0e00f 	mov	lr, pc
  52aee4:	e593f000 	ldr	pc, [r3]
  52aee8:	e5d43008 	ldrb	r3, [r4, #8]
  52aeec:	e08b1107 	add	r1, fp, r7, lsl #2
  52aef0:	e3a02004 	mov	r2, #4	; 0x4
  52aef4:	e3530000 	cmp	r3, #0	; 0x0
  52aef8:	e1a00004 	mov	r0, r4
  52aefc:	0a00000a 	beq	52af2c <_ZrsI12b2FixtureDefER10ReadStreamS2_RT_+0x240>
  52af00:	e08ae008 	add	lr, sl, r8
  52af04:	e59ec004 	ldr	ip, [lr, #4]
  52af08:	e20c3cff 	and	r3, ip, #65280	; 0xff00
  52af0c:	e58d3000 	str	r3, [sp]
  52af10:	e1a03c2c 	lsr	r3, ip, #24
  52af14:	e20c58ff 	and	r5, ip, #16711680	; 0xff0000
  52af18:	e1833c0c 	orr	r3, r3, ip, lsl #24
  52af1c:	e59dc000 	ldr	ip, [sp]
  52af20:	e1833425 	orr	r3, r3, r5, lsr #8
  52af24:	e183340c 	orr	r3, r3, ip, lsl #8
  52af28:	e58e3004 	str	r3, [lr, #4]
  52af2c:	e5943000 	ldr	r3, [r4]
  52af30:	e2888008 	add	r8, r8, #8	; 0x8
  52af34:	e1a0e00f 	mov	lr, pc
  52af38:	e593f000 	ldr	pc, [r3]
  52af3c:	e5d43008 	ldrb	r3, [r4, #8]
  52af40:	e1a00004 	mov	r0, r4
  52af44:	e3a02004 	mov	r2, #4	; 0x4
  52af48:	e3530000 	cmp	r3, #0	; 0x0
  52af4c:	0a000007 	beq	52af70 <_ZrsI12b2FixtureDefER10ReadStreamS2_RT_+0x284>
  52af50:	e79b3009 	ldr	r3, [fp, r9]
  52af54:	e20318ff 	and	r1, r3, #16711680	; 0xff0000
  52af58:	e203ecff 	and	lr, r3, #65280	; 0xff00
  52af5c:	e1a0cc23 	lsr	ip, r3, #24
  52af60:	e18c3c03 	orr	r3, ip, r3, lsl #24
  52af64:	e1833421 	orr	r3, r3, r1, lsr #8
  52af68:	e183e40e 	orr	lr, r3, lr, lsl #8
  52af6c:	e78be009 	str	lr, [fp, r9]
  52af70:	e5965074 	ldr	r5, [r6, #116]
  52af74:	e2899004 	add	r9, r9, #4	; 0x4
  52af78:	e5943000 	ldr	r3, [r4]
  52af7c:	e0875005 	add	r5, r7, r5
  52af80:	e2877001 	add	r7, r7, #1	; 0x1
  52af84:	e1a05105 	lsl	r5, r5, #2
  52af88:	e08b1005 	add	r1, fp, r5
  52af8c:	e1a0e00f 	mov	lr, pc
  52af90:	e593f000 	ldr	pc, [r3]
  52af94:	e5d43008 	ldrb	r3, [r4, #8]
  52af98:	e3530000 	cmp	r3, #0	; 0x0
  52af9c:	0a000009 	beq	52afc8 <_ZrsI12b2FixtureDefER10ReadStreamS2_RT_+0x2dc>
  52afa0:	e28d3050 	add	r3, sp, #80	; 0x50
  52afa4:	e0835005 	add	r5, r3, r5
  52afa8:	e5153044 	ldr	r3, [r5, #-68]
  52afac:	e20318ff 	and	r1, r3, #16711680	; 0xff0000
  52afb0:	e2032cff 	and	r2, r3, #65280	; 0xff00
  52afb4:	e1a00c23 	lsr	r0, r3, #24
  52afb8:	e1803c03 	orr	r3, r0, r3, lsl #24
  52afbc:	e1833421 	orr	r3, r3, r1, lsr #8
  52afc0:	e1833402 	orr	r3, r3, r2, lsl #8
  52afc4:	e5053044 	str	r3, [r5, #-68]
  52afc8:	e5962074 	ldr	r2, [r6, #116]
  52afcc:	e1520007 	cmp	r2, r7
  52afd0:	caffffab 	bgt	52ae84 <_ZrsI12b2FixtureDefER10ReadStreamS2_RT_+0x198>
  52afd4:	e59d5004 	ldr	r5, [sp, #4]
  52afd8:	e1a0100a 	mov	r1, sl
  52afdc:	e1a0300b 	mov	r3, fp
  52afe0:	e1a00006 	mov	r0, r6
  52afe4:	eb10f4fd 	bl	9683e0 <_ZN14b2PolygonShape3SetEPK6b2Vec2iPKf>
  52afe8:	e5856004 	str	r6, [r5, #4]
  52afec:	eaffff57 	b	52ad50 <_ZrsI12b2FixtureDefER10ReadStreamS2_RT_+0x64>
  52aff0:	e59f108c 	ldr	r1, [pc, #140]	; 52b084 <_ZrsI12b2FixtureDefER10ReadStreamS2_RT_+0x398>
  52aff4:	e3a02079 	mov	r2, #121	; 0x79
  52aff8:	e3a0001c 	mov	r0, #28	; 0x1c
  52affc:	e08f1001 	add	r1, pc, r1
  52b000:	ebf984a9 	bl	38c2ac <_Z11CustomAllocjPKcii>
  52b004:	e59f307c 	ldr	r3, [pc, #124]	; 52b088 <_ZrsI12b2FixtureDefER10ReadStreamS2_RT_+0x39c>
  52b008:	eddf7a18 	flds	s15, [pc, #96]
  52b00c:	e3a02000 	mov	r2, #0	; 0x0
  52b010:	e7973003 	ldr	r3, [r7, r3]
  52b014:	e2833008 	add	r3, r3, #8	; 0x8
  52b018:	e1a06000 	mov	r6, r0
  52b01c:	edc07a04 	fsts	s15, [r0, #16]
  52b020:	edc07a02 	fsts	s15, [r0, #8]
  52b024:	edc07a03 	fsts	s15, [r0, #12]
  52b028:	e5802004 	str	r2, [r0, #4]
  52b02c:	e2801008 	add	r1, r0, #8	; 0x8
  52b030:	e5863000 	str	r3, [r6]
  52b034:	e1a00004 	mov	r0, r4
  52b038:	eb0074db 	bl	5483ac <_ZrsIfER10ReadStreamS1_RT_>
  52b03c:	e286100c 	add	r1, r6, #12	; 0xc
  52b040:	eb0074d9 	bl	5483ac <_ZrsIfER10ReadStreamS1_RT_>
  52b044:	e2861010 	add	r1, r6, #16	; 0x10
  52b048:	eb0074d7 	bl	5483ac <_ZrsIfER10ReadStreamS1_RT_>
  52b04c:	e2861014 	add	r1, r6, #20	; 0x14
  52b050:	eb0074d5 	bl	5483ac <_ZrsIfER10ReadStreamS1_RT_>
  52b054:	e2861018 	add	r1, r6, #24	; 0x18
  52b058:	eb0074d3 	bl	5483ac <_ZrsIfER10ReadStreamS1_RT_>
  52b05c:	e5856004 	str	r6, [r5, #4]
  52b060:	eaffff3a 	b	52ad50 <_ZrsI12b2FixtureDefER10ReadStreamS2_RT_+0x64>
  52b064:	e28da02c 	add	sl, sp, #44	; 0x2c
  52b068:	e28db00c 	add	fp, sp, #12	; 0xc
  52b06c:	eaffffd9 	b	52afd8 <_ZrsI12b2FixtureDefER10ReadStreamS2_RT_+0x2ec>
  52b070:	00000000 	.word	0x00000000
  52b074:	3c23d70a 	.word	0x3c23d70a
  52b078:	0095a77c 	.word	0x0095a77c
  52b07c:	0081b0e4 	.word	0x0081b0e4
  52b080:	00001828 	.word	0x00001828
  52b084:	0081aec8 	.word	0x0081aec8
  52b088:	0000084c 	.word	0x0000084c
