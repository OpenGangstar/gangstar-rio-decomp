/* _ZN9Character20setRandomDestinationEv
 * Character::setRandomDestination()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 6654
 * Address: 0x0057dd64  Size: 0x21c
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 6654
 * Status: analysis listing
 */

0057dd64 <_ZN9Character20setRandomDestinationEv>:
  57dd64:	e92d4df0 	push	{r4, r5, r6, r7, r8, sl, fp, lr}
  57dd68:	e590302c 	ldr	r3, [r0, #44]
  57dd6c:	e59f7204 	ldr	r7, [pc, #516]	; 57df78 <_ZN9Character20setRandomDestinationEv+0x214>
  57dd70:	e24dd020 	sub	sp, sp, #32	; 0x20
  57dd74:	e1a04000 	mov	r4, r0
  57dd78:	e5938094 	ldr	r8, [r3, #148]
  57dd7c:	e08f7007 	add	r7, pc, r7
  57dd80:	e5983000 	ldr	r3, [r8]
  57dd84:	e3730001 	cmn	r3, #1	; 0x1
  57dd88:	0a000037 	beq	57de6c <_ZN9Character20setRandomDestinationEv+0x108>
  57dd8c:	e30038b8 	movw	r3, #2232	; 0x8b8
  57dd90:	e180a0d3 	ldrd	sl, [r0, r3]
  57dd94:	e1cda0f0 	strd	sl, [sp]
  57dd98:	e3a0ac01 	mov	sl, #256	; 0x100
  57dd9c:	e1cd20d0 	ldrd	r2, [sp]
  57dda0:	e3a0b000 	mov	fp, #0	; 0x0
  57dda4:	e002200a 	and	r2, r2, sl
  57dda8:	e003300b 	and	r3, r3, fp
  57ddac:	e3520c01 	cmp	r2, #256	; 0x100
  57ddb0:	0a000044 	beq	57dec8 <_ZN9Character20setRandomDestinationEv+0x164>
  57ddb4:	e59fa1c0 	ldr	sl, [pc, #448]	; 57df7c <_ZN9Character20setRandomDestinationEv+0x218>
  57ddb8:	e1d860b2 	ldrh	r6, [r8, #2]
  57ddbc:	e797c00a 	ldr	ip, [r7, sl]
  57ddc0:	e1a061a6 	lsr	r6, r6, #3
  57ddc4:	e59cc00c 	ldr	ip, [ip, #12]
  57ddc8:	e086e186 	add	lr, r6, r6, lsl #3
  57ddcc:	e08cc10e 	add	ip, ip, lr, lsl #2
  57ddd0:	e5dce001 	ldrb	lr, [ip, #1]
  57ddd4:	e35e00fe 	cmp	lr, #254	; 0xfe
  57ddd8:	0a00002a 	beq	57de88 <_ZN9Character20setRandomDestinationEv+0x124>
  57dddc:	e3520c01 	cmp	r2, #256	; 0x100
  57dde0:	0a000056 	beq	57df40 <_ZN9Character20setRandomDestinationEv+0x1dc>
  57dde4:	e3a03001 	mov	r3, #1	; 0x1
  57dde8:	e7dc5003 	ldrb	r5, [ip, r3]
  57ddec:	ebf7cdbd 	bl	3714e8 <_ZN3glf11GlobalsBaseD1Ev-0x60>
  57ddf0:	e1d820b2 	ldrh	r2, [r8, #2]
  57ddf4:	e797100a 	ldr	r1, [r7, sl]
  57ddf8:	e1a03285 	lsl	r3, r5, #5
  57ddfc:	e1a021a2 	lsr	r2, r2, #3
  57de00:	e591100c 	ldr	r1, [r1, #12]
  57de04:	e0433105 	sub	r3, r3, r5, lsl #2
  57de08:	e0822182 	add	r2, r2, r2, lsl #3
  57de0c:	e0812102 	add	r2, r1, r2, lsl #2
  57de10:	e5922008 	ldr	r2, [r2, #8]
  57de14:	e0821003 	add	r1, r2, r3
  57de18:	e7923003 	ldr	r3, [r2, r3]
  57de1c:	e5911004 	ldr	r1, [r1, #4]
  57de20:	e0631001 	rsb	r1, r3, r1
  57de24:	e1a012c1 	asr	r1, r1, #5
  57de28:	ebf80dba 	bl	381518 <__aeabi_uidivmod>
  57de2c:	e5dd201c 	ldrb	r2, [sp, #28]
  57de30:	e5dd301e 	ldrb	r3, [sp, #30]
  57de34:	e3822001 	orr	r2, r2, #1	; 0x1
  57de38:	e5cd201c 	strb	r2, [sp, #28]
  57de3c:	e7c23015 	bfi	r3, r5, #0, #3
  57de40:	e5cd301e 	strb	r3, [sp, #30]
  57de44:	e1dd31bc 	ldrh	r3, [sp, #28]
  57de48:	e1dd21be 	ldrh	r2, [sp, #30]
  57de4c:	e7cf2196 	bfi	r2, r6, #3, #13
  57de50:	e1cd21be 	strh	r2, [sp, #30]
  57de54:	e7cf3091 	bfi	r3, r1, #1, #15
  57de58:	e1cd31bc 	strh	r3, [sp, #28]
  57de5c:	e59d301c 	ldr	r3, [sp, #28]
  57de60:	e584386c 	str	r3, [r4, #2156]
  57de64:	e28dd020 	add	sp, sp, #32	; 0x20
  57de68:	e8bd8df0 	pop	{r4, r5, r6, r7, r8, sl, fp, pc}
  57de6c:	e30038b8 	movw	r3, #2232	; 0x8b8
  57de70:	e3a06c01 	mov	r6, #256	; 0x100
  57de74:	e3a07000 	mov	r7, #0	; 0x0
  57de78:	e18000d3 	ldrd	r0, [r0, r3]
  57de7c:	e0002006 	and	r2, r0, r6
  57de80:	e0013007 	and	r3, r1, r7
  57de84:	e1cd00f0 	strd	r0, [sp]
  57de88:	e3520c01 	cmp	r2, #256	; 0x100
  57de8c:	0a000005 	beq	57dea8 <_ZN9Character20setRandomDestinationEv+0x144>
  57de90:	e3a01001 	mov	r1, #1	; 0x1
  57de94:	e2842e86 	add	r2, r4, #2144	; 0x860
  57de98:	e28d0010 	add	r0, sp, #16	; 0x10
  57de9c:	e282200c 	add	r2, r2, #12	; 0xc
  57dea0:	ebf985cf 	bl	3df5e4 <_ZN16PhysicAttributes20GetRandomDestinationEtR11TriangleUID>
  57dea4:	eaffffee 	b	57de64 <_ZN9Character20setRandomDestinationEv+0x100>
  57dea8:	e3530000 	cmp	r3, #0	; 0x0
  57deac:	1afffff7 	bne	57de90 <_ZN9Character20setRandomDestinationEv+0x12c>
  57deb0:	e89d0c00 	ldm	sp, {sl, fp}
  57deb4:	e1a02baa 	lsr	r2, sl, #23
  57deb8:	e182248b 	orr	r2, r2, fp, lsl #9
  57debc:	e1e01002 	mvn	r1, r2
  57dec0:	e2011001 	and	r1, r1, #1	; 0x1
  57dec4:	eafffff2 	b	57de94 <_ZN9Character20setRandomDestinationEv+0x130>
  57dec8:	e3530000 	cmp	r3, #0	; 0x0
  57decc:	1affffb8 	bne	57ddb4 <_ZN9Character20setRandomDestinationEv+0x50>
  57ded0:	e1cd00d0 	ldrd	r0, [sp]
  57ded4:	e3a0a502 	mov	sl, #8388608	; 0x800000
  57ded8:	e3a0b000 	mov	fp, #0	; 0x0
  57dedc:	e000000a 	and	r0, r0, sl
  57dee0:	e001100b 	and	r1, r1, fp
  57dee4:	e3500502 	cmp	r0, #8388608	; 0x800000
  57dee8:	e1cd00f8 	strd	r0, [sp, #8]
  57deec:	1affffb0 	bne	57ddb4 <_ZN9Character20setRandomDestinationEv+0x50>
  57def0:	e3510000 	cmp	r1, #0	; 0x0
  57def4:	1affffae 	bne	57ddb4 <_ZN9Character20setRandomDestinationEv+0x50>
  57def8:	e59fa07c 	ldr	sl, [pc, #124]	; 57df7c <_ZN9Character20setRandomDestinationEv+0x218>
  57defc:	e1d860b2 	ldrh	r6, [r8, #2]
  57df00:	e5d83002 	ldrb	r3, [r8, #2]
  57df04:	e797200a 	ldr	r2, [r7, sl]
  57df08:	e1a061a6 	lsr	r6, r6, #3
  57df0c:	e2033007 	and	r3, r3, #7	; 0x7
  57df10:	e592100c 	ldr	r1, [r2, #12]
  57df14:	e086c186 	add	ip, r6, r6, lsl #3
  57df18:	e1a02283 	lsl	r2, r3, #5
  57df1c:	e081c10c 	add	ip, r1, ip, lsl #2
  57df20:	e0423103 	sub	r3, r2, r3, lsl #2
  57df24:	e59c2008 	ldr	r2, [ip, #8]
  57df28:	e0823003 	add	r3, r2, r3
  57df2c:	e5d31018 	ldrb	r1, [r3, #24]
  57df30:	e3510000 	cmp	r1, #0	; 0x0
  57df34:	0affffd6 	beq	57de94 <_ZN9Character20setRandomDestinationEv+0x130>
  57df38:	e3a03000 	mov	r3, #0	; 0x0
  57df3c:	eaffffa9 	b	57dde8 <_ZN9Character20setRandomDestinationEv+0x84>
  57df40:	e3530000 	cmp	r3, #0	; 0x0
  57df44:	1affffa6 	bne	57dde4 <_ZN9Character20setRandomDestinationEv+0x80>
  57df48:	e1cd00d0 	ldrd	r0, [sp]
  57df4c:	e3a02502 	mov	r2, #8388608	; 0x800000
  57df50:	e3a03000 	mov	r3, #0	; 0x0
  57df54:	e0000002 	and	r0, r0, r2
  57df58:	e0011003 	and	r1, r1, r3
  57df5c:	e3500502 	cmp	r0, #8388608	; 0x800000
  57df60:	e1cd00f8 	strd	r0, [sp, #8]
  57df64:	1affff9e 	bne	57dde4 <_ZN9Character20setRandomDestinationEv+0x80>
  57df68:	e3510000 	cmp	r1, #0	; 0x0
  57df6c:	1affff9c 	bne	57dde4 <_ZN9Character20setRandomDestinationEv+0x80>
  57df70:	e3a03000 	mov	r3, #0	; 0x0
  57df74:	eaffff9b 	b	57dde8 <_ZN9Character20setRandomDestinationEv+0x84>
  57df78:	00907728 	.word	0x00907728
  57df7c:	00004680 	.word	0x00004680
