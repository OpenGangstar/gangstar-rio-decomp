/* _ZN17CharacterAnimator12updateMotionEbbi
 * CharacterAnimator::updateMotion(bool, bool, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22356
 * Address: 0x004cdbac  Size: 0x520
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:CharacterAnimator
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 22356
 * Status: analysis listing
 */

004cdbac <_ZN17CharacterAnimator12updateMotionEbbi>:
  4cdbac:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  4cdbb0:	ed2d8b06 	vstmdb	sp!, {d8-d10}
  4cdbb4:	e1a06003 	mov	r6, r3
  4cdbb8:	e59033c4 	ldr	r3, [r0, #964]
  4cdbbc:	e24dd01c 	sub	sp, sp, #28	; 0x1c
  4cdbc0:	e5d07000 	ldrb	r7, [r0]
  4cdbc4:	e1a04000 	mov	r4, r0
  4cdbc8:	e1a00003 	mov	r0, r3
  4cdbcc:	e1a05002 	mov	r5, r2
  4cdbd0:	e3570000 	cmp	r7, #0	; 0x0
  4cdbd4:	e5933000 	ldr	r3, [r3]
  4cdbd8:	11a07001 	movne	r7, r1
  4cdbdc:	03a07000 	moveq	r7, #0	; 0x0
  4cdbe0:	e1a0e00f 	mov	lr, pc
  4cdbe4:	e593f0a4 	ldr	pc, [r3, #164]
  4cdbe8:	e3570000 	cmp	r7, #0	; 0x0
  4cdbec:	ed908a00 	flds	s16, [r0]
  4cdbf0:	ed8d8a03 	fsts	s16, [sp, #12]
  4cdbf4:	edd08a01 	flds	s17, [r0, #4]
  4cdbf8:	edcd8a04 	fsts	s17, [sp, #16]
  4cdbfc:	ed909a02 	flds	s18, [r0, #8]
  4cdc00:	ed8d9a05 	fsts	s18, [sp, #20]
  4cdc04:	1a00005a 	bne	4cdd74 <_ZN17CharacterAnimator12updateMotionEbbi+0x1c8>
  4cdc08:	e3560007 	cmp	r6, #7	; 0x7
  4cdc0c:	908ff106 	addls	pc, pc, r6, lsl #2
  4cdc10:	ea00000b 	b	4cdc44 <_ZN17CharacterAnimator12updateMotionEbbi+0x98>
  4cdc14:	ea0000ac 	b	4cdecc <_ZN17CharacterAnimator12updateMotionEbbi+0x320>
  4cdc18:	ea0000b1 	b	4cdee4 <_ZN17CharacterAnimator12updateMotionEbbi+0x338>
  4cdc1c:	ea0000c8 	b	4cdf44 <_ZN17CharacterAnimator12updateMotionEbbi+0x398>
  4cdc20:	ea0000cd 	b	4cdf5c <_ZN17CharacterAnimator12updateMotionEbbi+0x3b0>
  4cdc24:	ea0000b4 	b	4cdefc <_ZN17CharacterAnimator12updateMotionEbbi+0x350>
  4cdc28:	ea0000b9 	b	4cdf14 <_ZN17CharacterAnimator12updateMotionEbbi+0x368>
  4cdc2c:	ea0000be 	b	4cdf2c <_ZN17CharacterAnimator12updateMotionEbbi+0x380>
  4cdc30:	eaffffff 	b	4cdc34 <_ZN17CharacterAnimator12updateMotionEbbi+0x88>
  4cdc34:	eddf7ae9 	flds	s15, [pc, #932]
  4cdc38:	edcd7a05 	fsts	s15, [sp, #20]
  4cdc3c:	edcd7a03 	fsts	s15, [sp, #12]
  4cdc40:	edcd7a04 	fsts	s15, [sp, #16]
  4cdc44:	e59463bc 	ldr	r6, [r4, #956]
  4cdc48:	e5d6365c 	ldrb	r3, [r6, #1628]
  4cdc4c:	e3530000 	cmp	r3, #0	; 0x0
  4cdc50:	0a000040 	beq	4cdd58 <_ZN17CharacterAnimator12updateMotionEbbi+0x1ac>
  4cdc54:	e2862d19 	add	r2, r6, #1600	; 0x640
  4cdc58:	eddf9ae0 	flds	s19, [pc, #896]
  4cdc5c:	e282200c 	add	r2, r2, #12	; 0xc
  4cdc60:	edd27a00 	flds	s15, [r2]
  4cdc64:	eef47a69 	fcmps	s15, s19
  4cdc68:	eef1fa10 	fmstat
  4cdc6c:	0a000052 	beq	4cddbc <_ZN17CharacterAnimator12updateMotionEbbi+0x210>
  4cdc70:	e59f2364 	ldr	r2, [pc, #868]	; 4cdfdc <_ZN17CharacterAnimator12updateMotionEbbi+0x430>
  4cdc74:	e2840e4b 	add	r0, r4, #1200	; 0x4b0
  4cdc78:	e5963650 	ldr	r3, [r6, #1616]
  4cdc7c:	e2800008 	add	r0, r0, #8	; 0x8
  4cdc80:	e79f2002 	ldr	r2, [pc, r2]
  4cdc84:	ed927a00 	flds	s14, [r2]
  4cdc88:	eebc7ac7 	ftouizs	s14, s14
  4cdc8c:	e3530002 	cmp	r3, #2	; 0x2
  4cdc90:	e2862d19 	add	r2, r6, #1600	; 0x640
  4cdc94:	edd07a00 	flds	s15, [r0]
  4cdc98:	e2822008 	add	r2, r2, #8	; 0x8
  4cdc9c:	edd26a00 	flds	s13, [r2]
  4cdca0:	eeb87a47 	fuitos	s14, s14
  4cdca4:	ee677a27 	fmuls	s15, s14, s15
  4cdca8:	0a0000cd 	beq	4cdfe4 <_ZN17CharacterAnimator12updateMotionEbbi+0x438>
  4cdcac:	e3530003 	cmp	r3, #3	; 0x3
  4cdcb0:	0a00005c 	beq	4cde28 <_ZN17CharacterAnimator12updateMotionEbbi+0x27c>
  4cdcb4:	e3530001 	cmp	r3, #1	; 0x1
  4cdcb8:	1ef07a66 	fcpysne	s15, s13
  4cdcbc:	0a0000ac 	beq	4cdf74 <_ZN17CharacterAnimator12updateMotionEbbi+0x3c8>
  4cdcc0:	e2863e66 	add	r3, r6, #1632	; 0x660
  4cdcc4:	e2840d13 	add	r0, r4, #1216	; 0x4c0
  4cdcc8:	e2833004 	add	r3, r3, #4	; 0x4
  4cdccc:	ee776ae6 	fsubs	s13, s15, s13
  4cdcd0:	ed937a00 	flds	s14, [r3]
  4cdcd4:	e280000c 	add	r0, r0, #12	; 0xc
  4cdcd8:	edd07a00 	flds	s15, [r0]
  4cdcdc:	e1a0100d 	mov	r1, sp
  4cdce0:	ee777a27 	fadds	s15, s14, s15
  4cdce4:	ee776aa6 	fadds	s13, s15, s13
  4cdce8:	ee162a90 	fmrs	r2, s13
  4cdcec:	e5862664 	str	r2, [r6, #1636]
  4cdcf0:	e59423bc 	ldr	r2, [r4, #956]
  4cdcf4:	e59433c4 	ldr	r3, [r4, #964]
  4cdcf8:	e2820e66 	add	r0, r2, #1632	; 0x660
  4cdcfc:	e2822e66 	add	r2, r2, #1632	; 0x660
  4cdd00:	e2800004 	add	r0, r0, #4	; 0x4
  4cdd04:	ed927a00 	flds	s14, [r2]
  4cdd08:	edd07a00 	flds	s15, [r0]
  4cdd0c:	ee777a27 	fadds	s15, s14, s15
  4cdd10:	e1a00003 	mov	r0, r3
  4cdd14:	e5933000 	ldr	r3, [r3]
  4cdd18:	e59330a8 	ldr	r3, [r3, #168]
  4cdd1c:	ed8d8a00 	fsts	s16, [sp]
  4cdd20:	edcd8a01 	fsts	s17, [sp, #4]
  4cdd24:	edcd7a02 	fsts	s15, [sp, #8]
  4cdd28:	e12fff33 	blx	r3
  4cdd2c:	e3550000 	cmp	r5, #0	; 0x0
  4cdd30:	0a000005 	beq	4cdd4c <_ZN17CharacterAnimator12updateMotionEbbi+0x1a0>
  4cdd34:	ee192a10 	fmrs	r2, s18
  4cdd38:	ee183a10 	fmrs	r3, s16
  4cdd3c:	ee180a90 	fmrs	r0, s17
  4cdd40:	e58424d8 	str	r2, [r4, #1240]
  4cdd44:	e58434d0 	str	r3, [r4, #1232]
  4cdd48:	e58404d4 	str	r0, [r4, #1236]
  4cdd4c:	e28dd01c 	add	sp, sp, #28	; 0x1c
  4cdd50:	ecbd8b06 	vldmia	sp!, {d8-d10}
  4cdd54:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  4cdd58:	e59433c4 	ldr	r3, [r4, #964]
  4cdd5c:	e28d100c 	add	r1, sp, #12	; 0xc
  4cdd60:	e1a00003 	mov	r0, r3
  4cdd64:	e5933000 	ldr	r3, [r3]
  4cdd68:	e1a0e00f 	mov	lr, pc
  4cdd6c:	e593f0a8 	ldr	pc, [r3, #168]
  4cdd70:	eaffffed 	b	4cdd2c <_ZN17CharacterAnimator12updateMotionEbbi+0x180>
  4cdd74:	e2840e4d 	add	r0, r4, #1232	; 0x4d0
  4cdd78:	e2842e4d 	add	r2, r4, #1232	; 0x4d0
  4cdd7c:	e2800004 	add	r0, r0, #4	; 0x4
  4cdd80:	e2822008 	add	r2, r2, #8	; 0x8
  4cdd84:	edd06a00 	flds	s13, [r0]
  4cdd88:	ed927a00 	flds	s14, [r2]
  4cdd8c:	e2843e4d 	add	r3, r4, #1232	; 0x4d0
  4cdd90:	ee786ae6 	fsubs	s13, s17, s13
  4cdd94:	edd37a00 	flds	s15, [r3]
  4cdd98:	ee397a47 	fsubs	s14, s18, s14
  4cdd9c:	ee160a90 	fmrs	r0, s13
  4cdda0:	e58404c8 	str	r0, [r4, #1224]
  4cdda4:	ee787a67 	fsubs	s15, s16, s15
  4cdda8:	ee172a10 	fmrs	r2, s14
  4cddac:	e58424cc 	str	r2, [r4, #1228]
  4cddb0:	ee173a90 	fmrs	r3, s15
  4cddb4:	e58434c4 	str	r3, [r4, #1220]
  4cddb8:	eaffff92 	b	4cdc08 <_ZN17CharacterAnimator12updateMotionEbbi+0x5c>
  4cddbc:	e3a01000 	mov	r1, #0	; 0x0
  4cddc0:	e2863d19 	add	r3, r6, #1600	; 0x640
  4cddc4:	e59403e0 	ldr	r0, [r4, #992]
  4cddc8:	e2833004 	add	r3, r3, #4	; 0x4
  4cddcc:	ed93aa00 	flds	s20, [r3]
  4cddd0:	ebfff45b 	bl	4caf44 <_ZNK12AnimatorTree11getAnimatorEi>
  4cddd4:	e5903000 	ldr	r3, [r0]
  4cddd8:	e1a0e00f 	mov	lr, pc
  4cdddc:	e593f044 	ldr	pc, [r3, #68]
  4cdde0:	e5903000 	ldr	r3, [r0]
  4cdde4:	e1a00003 	mov	r0, r3
  4cdde8:	e5933000 	ldr	r3, [r3]
  4cddec:	e1a0e00f 	mov	lr, pc
  4cddf0:	e593f038 	ldr	pc, [r3, #56]
  4cddf4:	ee1a2a10 	fmrs	r2, s20
  4cddf8:	ee193a90 	fmrs	r3, s19
  4cddfc:	e5862644 	str	r2, [r6, #1604]
  4cde00:	e586364c 	str	r3, [r6, #1612]
  4cde04:	ee192a90 	fmrs	r2, s19
  4cde08:	e3a03001 	mov	r3, #1	; 0x1
  4cde0c:	e5862640 	str	r2, [r6, #1600]
  4cde10:	e5c63654 	strb	r3, [r6, #1620]
  4cde14:	e5862648 	str	r2, [r6, #1608]
  4cde18:	e5863650 	str	r3, [r6, #1616]
  4cde1c:	e5860658 	str	r0, [r6, #1624]
  4cde20:	e59463bc 	ldr	r6, [r4, #956]
  4cde24:	eaffff91 	b	4cdc70 <_ZN17CharacterAnimator12updateMotionEbbi+0xc4>
  4cde28:	e5d63654 	ldrb	r3, [r6, #1620]
  4cde2c:	e3530000 	cmp	r3, #0	; 0x0
  4cde30:	0a000085 	beq	4ce04c <_ZN17CharacterAnimator12updateMotionEbbi+0x4a0>
  4cde34:	e2860e65 	add	r0, r6, #1616	; 0x650
  4cde38:	e2800008 	add	r0, r0, #8	; 0x8
  4cde3c:	ed907a00 	flds	s14, [r0]
  4cde40:	eeb57ac0 	fcmpezs	s14
  4cde44:	eef1fa10 	fmstat
  4cde48:	ce876a87 	fdivsgt	s12, s15, s14
  4cde4c:	c2863d19 	addgt	r3, r6, #1600	; 0x640
  4cde50:	d2862d19 	addle	r2, r6, #1600	; 0x640
  4cde54:	c283300c 	addgt	r3, r3, #12	; 0xc
  4cde58:	cdd37a00 	fldsgt	s15, [r3]
  4cde5c:	d282200c 	addle	r2, r2, #12	; 0xc
  4cde60:	ddd27a00 	fldsle	s15, [r2]
  4cde64:	ce767a27 	faddsgt	s15, s12, s15
  4cde68:	eeb76a00 	fconsts	s12, #112
  4cde6c:	ce170a90 	fmrsgt	r0, s15
  4cde70:	c586064c 	strgt	r0, [r6, #1612]
  4cde74:	eef47ac6 	fcmpes	s15, s12
  4cde78:	eef1fa10 	fmstat
  4cde7c:	da00008e 	ble	4ce0bc <_ZN17CharacterAnimator12updateMotionEbbi+0x510>
  4cde80:	eef77a00 	fconsts	s15, #112
  4cde84:	e3a03000 	mov	r3, #0	; 0x0
  4cde88:	e5c63654 	strb	r3, [r6, #1620]
  4cde8c:	ee172a90 	fmrs	r2, s15
  4cde90:	e586264c 	str	r2, [r6, #1612]
  4cde94:	e2863d19 	add	r3, r6, #1600	; 0x640
  4cde98:	e2862d19 	add	r2, r6, #1600	; 0x640
  4cde9c:	e2833004 	add	r3, r3, #4	; 0x4
  4cdea0:	ed927a00 	flds	s14, [r2]
  4cdea4:	ed936a00 	flds	s12, [r3]
  4cdea8:	ee366a47 	fsubs	s12, s12, s14
  4cdeac:	ee067a27 	fmacs	s14, s12, s15
  4cdeb0:	ee170a10 	fmrs	r0, s14
  4cdeb4:	e5860648 	str	r0, [r6, #1608]
  4cdeb8:	e59463bc 	ldr	r6, [r4, #956]
  4cdebc:	e2862d19 	add	r2, r6, #1600	; 0x640
  4cdec0:	e2822008 	add	r2, r2, #8	; 0x8
  4cdec4:	edd27a00 	flds	s15, [r2]
  4cdec8:	eaffff7c 	b	4cdcc0 <_ZN17CharacterAnimator12updateMotionEbbi+0x114>
  4cdecc:	eddf7a43 	flds	s15, [pc, #268]
  4cded0:	ee170a90 	fmrs	r0, s15
  4cded4:	e58404cc 	str	r0, [r4, #1228]
  4cded8:	e58404c4 	str	r0, [r4, #1220]
  4cdedc:	e58404c8 	str	r0, [r4, #1224]
  4cdee0:	eaffff57 	b	4cdc44 <_ZN17CharacterAnimator12updateMotionEbbi+0x98>
  4cdee4:	eddf7a3d 	flds	s15, [pc, #244]
  4cdee8:	ee172a90 	fmrs	r2, s15
  4cdeec:	e58424cc 	str	r2, [r4, #1228]
  4cdef0:	edcd7a03 	fsts	s15, [sp, #12]
  4cdef4:	e58424c8 	str	r2, [r4, #1224]
  4cdef8:	eaffff51 	b	4cdc44 <_ZN17CharacterAnimator12updateMotionEbbi+0x98>
  4cdefc:	eddf7a37 	flds	s15, [pc, #220]
  4cdf00:	ee172a90 	fmrs	r2, s15
  4cdf04:	e58424cc 	str	r2, [r4, #1228]
  4cdf08:	edcd7a03 	fsts	s15, [sp, #12]
  4cdf0c:	edcd7a04 	fsts	s15, [sp, #16]
  4cdf10:	eaffff4b 	b	4cdc44 <_ZN17CharacterAnimator12updateMotionEbbi+0x98>
  4cdf14:	eddf7a31 	flds	s15, [pc, #196]
  4cdf18:	ee173a90 	fmrs	r3, s15
  4cdf1c:	e58434c8 	str	r3, [r4, #1224]
  4cdf20:	edcd7a03 	fsts	s15, [sp, #12]
  4cdf24:	edcd7a05 	fsts	s15, [sp, #20]
  4cdf28:	eaffff45 	b	4cdc44 <_ZN17CharacterAnimator12updateMotionEbbi+0x98>
  4cdf2c:	eddf7a2b 	flds	s15, [pc, #172]
  4cdf30:	ee170a90 	fmrs	r0, s15
  4cdf34:	e58404c4 	str	r0, [r4, #1220]
  4cdf38:	edcd7a04 	fsts	s15, [sp, #16]
  4cdf3c:	edcd7a05 	fsts	s15, [sp, #20]
  4cdf40:	eaffff3f 	b	4cdc44 <_ZN17CharacterAnimator12updateMotionEbbi+0x98>
  4cdf44:	eddf7a25 	flds	s15, [pc, #148]
  4cdf48:	ee173a90 	fmrs	r3, s15
  4cdf4c:	e58434cc 	str	r3, [r4, #1228]
  4cdf50:	edcd7a04 	fsts	s15, [sp, #16]
  4cdf54:	e58434c4 	str	r3, [r4, #1220]
  4cdf58:	eaffff39 	b	4cdc44 <_ZN17CharacterAnimator12updateMotionEbbi+0x98>
  4cdf5c:	eddf7a1f 	flds	s15, [pc, #124]
  4cdf60:	ee170a90 	fmrs	r0, s15
  4cdf64:	e58404c8 	str	r0, [r4, #1224]
  4cdf68:	edcd7a05 	fsts	s15, [sp, #20]
  4cdf6c:	e58404c4 	str	r0, [r4, #1220]
  4cdf70:	eaffff33 	b	4cdc44 <_ZN17CharacterAnimator12updateMotionEbbi+0x98>
  4cdf74:	e2863e65 	add	r3, r6, #1616	; 0x650
  4cdf78:	e2833008 	add	r3, r3, #8	; 0x8
  4cdf7c:	ed937a00 	flds	s14, [r3]
  4cdf80:	eeb57ac0 	fcmpezs	s14
  4cdf84:	eef1fa10 	fmstat
  4cdf88:	ce876a87 	fdivsgt	s12, s15, s14
  4cdf8c:	c2862d19 	addgt	r2, r6, #1600	; 0x640
  4cdf90:	d2860d19 	addle	r0, r6, #1600	; 0x640
  4cdf94:	c282200c 	addgt	r2, r2, #12	; 0xc
  4cdf98:	cdd27a00 	fldsgt	s15, [r2]
  4cdf9c:	d280000c 	addle	r0, r0, #12	; 0xc
  4cdfa0:	ddd07a00 	fldsle	s15, [r0]
  4cdfa4:	ce767a27 	faddsgt	s15, s12, s15
  4cdfa8:	eeb76a00 	fconsts	s12, #112
  4cdfac:	ce173a90 	fmrsgt	r3, s15
  4cdfb0:	c586364c 	strgt	r3, [r6, #1612]
  4cdfb4:	eef47ac6 	fcmpes	s15, s12
  4cdfb8:	eef1fa10 	fmstat
  4cdfbc:	ca000002 	bgt	4cdfcc <_ZN17CharacterAnimator12updateMotionEbbi+0x420>
  4cdfc0:	eeb57ac0 	fcmpezs	s14
  4cdfc4:	eef1fa10 	fmstat
  4cdfc8:	8affffb1 	bhi	4cde94 <_ZN17CharacterAnimator12updateMotionEbbi+0x2e8>
  4cdfcc:	eef77a00 	fconsts	s15, #112
  4cdfd0:	ee170a90 	fmrs	r0, s15
  4cdfd4:	e586064c 	str	r0, [r6, #1612]
  4cdfd8:	eaffffad 	b	4cde94 <_ZN17CharacterAnimator12updateMotionEbbi+0x2e8>
  4cdfdc:	009bbd24 	.word	0x009bbd24
  4cdfe0:	00000000 	.word	0x00000000
  4cdfe4:	e2862e65 	add	r2, r6, #1616	; 0x650
  4cdfe8:	e2822008 	add	r2, r2, #8	; 0x8
  4cdfec:	ed927a00 	flds	s14, [r2]
  4cdff0:	eeb57ac0 	fcmpezs	s14
  4cdff4:	eef1fa10 	fmstat
  4cdff8:	ce876a87 	fdivsgt	s12, s15, s14
  4cdffc:	c2860d19 	addgt	r0, r6, #1600	; 0x640
  4ce000:	d2863d19 	addle	r3, r6, #1600	; 0x640
  4ce004:	c280000c 	addgt	r0, r0, #12	; 0xc
  4ce008:	cdd07a00 	fldsgt	s15, [r0]
  4ce00c:	d283300c 	addle	r3, r3, #12	; 0xc
  4ce010:	ddd37a00 	fldsle	s15, [r3]
  4ce014:	ce767a27 	faddsgt	s15, s12, s15
  4ce018:	eeb76a00 	fconsts	s12, #112
  4ce01c:	ce172a90 	fmrsgt	r2, s15
  4ce020:	c586264c 	strgt	r2, [r6, #1612]
  4ce024:	eef47ac6 	fcmpes	s15, s12
  4ce028:	eef1fa10 	fmstat
  4ce02c:	ca000002 	bgt	4ce03c <_ZN17CharacterAnimator12updateMotionEbbi+0x490>
  4ce030:	eeb57ac0 	fcmpezs	s14
  4ce034:	eef1fa10 	fmstat
  4ce038:	8affff95 	bhi	4cde94 <_ZN17CharacterAnimator12updateMotionEbbi+0x2e8>
  4ce03c:	ed5f7a19 	flds	s15, [pc, #-100]
  4ce040:	ee173a90 	fmrs	r3, s15
  4ce044:	e586364c 	str	r3, [r6, #1612]
  4ce048:	eaffff91 	b	4cde94 <_ZN17CharacterAnimator12updateMotionEbbi+0x2e8>
  4ce04c:	e2863e65 	add	r3, r6, #1616	; 0x650
  4ce050:	e2833008 	add	r3, r3, #8	; 0x8
  4ce054:	ed937a00 	flds	s14, [r3]
  4ce058:	eeb57ac0 	fcmpezs	s14
  4ce05c:	eef1fa10 	fmstat
  4ce060:	cec77a87 	fdivsgt	s15, s15, s14
  4ce064:	c2862d19 	addgt	r2, r6, #1600	; 0x640
  4ce068:	d2860d19 	addle	r0, r6, #1600	; 0x640
  4ce06c:	c282200c 	addgt	r2, r2, #12	; 0xc
  4ce070:	cd926a00 	fldsgt	s12, [r2]
  4ce074:	d280000c 	addle	r0, r0, #12	; 0xc
  4ce078:	ddd07a00 	fldsle	s15, [r0]
  4ce07c:	ce767a67 	fsubsgt	s15, s12, s15
  4ce080:	eef57ac0 	fcmpezs	s15
  4ce084:	ce173a90 	fmrsgt	r3, s15
  4ce088:	c586364c 	strgt	r3, [r6, #1612]
  4ce08c:	eef1fa10 	fmstat
  4ce090:	5a000005 	bpl	4ce0ac <_ZN17CharacterAnimator12updateMotionEbbi+0x500>
  4ce094:	ed5f7a2f 	flds	s15, [pc, #-188]
  4ce098:	e3a03001 	mov	r3, #1	; 0x1
  4ce09c:	ee170a90 	fmrs	r0, s15
  4ce0a0:	e5c63654 	strb	r3, [r6, #1620]
  4ce0a4:	e586064c 	str	r0, [r6, #1612]
  4ce0a8:	eaffff79 	b	4cde94 <_ZN17CharacterAnimator12updateMotionEbbi+0x2e8>
  4ce0ac:	eeb57ac0 	fcmpezs	s14
  4ce0b0:	eef1fa10 	fmstat
  4ce0b4:	8affff76 	bhi	4cde94 <_ZN17CharacterAnimator12updateMotionEbbi+0x2e8>
  4ce0b8:	eafffff5 	b	4ce094 <_ZN17CharacterAnimator12updateMotionEbbi+0x4e8>
  4ce0bc:	eeb57ac0 	fcmpezs	s14
  4ce0c0:	eef1fa10 	fmstat
  4ce0c4:	8affff72 	bhi	4cde94 <_ZN17CharacterAnimator12updateMotionEbbi+0x2e8>
  4ce0c8:	eaffff6c 	b	4cde80 <_ZN17CharacterAnimator12updateMotionEbbi+0x2d4>
