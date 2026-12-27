/* _ZN9Character7copStopEv
 * Character::copStop()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 236
 * Address: 0x0056a98c  Size: 0x2c4
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 236
 * Status: analysis listing
 */

0056a98c <_ZN9Character7copStopEv>:
  56a98c:	e92d4070 	push	{r4, r5, r6, lr}
  56a990:	e5d06af5 	ldrb	r6, [r0, #2805]
  56a994:	e59f52ac 	ldr	r5, [pc, #684]	; 56ac48 <_ZN9Character7copStopEv+0x2bc>
  56a998:	e24dd038 	sub	sp, sp, #56	; 0x38
  56a99c:	e3560000 	cmp	r6, #0	; 0x0
  56a9a0:	e1a04000 	mov	r4, r0
  56a9a4:	e08f5005 	add	r5, pc, r5
  56a9a8:	0a000023 	beq	56aa3c <_ZN9Character7copStopEv+0xb0>
  56a9ac:	e5900884 	ldr	r0, [r0, #2180]
  56a9b0:	e3a015fe 	mov	r1, #1065353216	; 0x3f800000
  56a9b4:	eb02d88f 	bl	620bf8 <_ZN7Vehicle5brakeEf>
  56a9b8:	e5943884 	ldr	r3, [r4, #2180]
  56a9bc:	e1a00003 	mov	r0, r3
  56a9c0:	e5933000 	ldr	r3, [r3]
  56a9c4:	e1a0e00f 	mov	lr, pc
  56a9c8:	e593f0a0 	ldr	pc, [r3, #160]
  56a9cc:	eef77a00 	fconsts	s15, #112
  56a9d0:	ee070a10 	fmsr	s14, r0
  56a9d4:	eeb47a67 	fcmps	s14, s15
  56a9d8:	eef1fa10 	fmstat
  56a9dc:	8a000014 	bhi	56aa34 <_ZN9Character7copStopEv+0xa8>
  56a9e0:	e5943884 	ldr	r3, [r4, #2180]
  56a9e4:	e59f2260 	ldr	r2, [pc, #608]	; 56ac4c <_ZN9Character7copStopEv+0x2c0>
  56a9e8:	e5933050 	ldr	r3, [r3, #80]
  56a9ec:	e7952002 	ldr	r2, [r5, r2]
  56a9f0:	e1a01303 	lsl	r1, r3, #6
  56a9f4:	e5922010 	ldr	r2, [r2, #16]
  56a9f8:	e0413183 	sub	r3, r1, r3, lsl #3
  56a9fc:	e0823003 	add	r3, r2, r3
  56aa00:	e5933010 	ldr	r3, [r3, #16]
  56aa04:	e3530006 	cmp	r3, #6	; 0x6
  56aa08:	0a000005 	beq	56aa24 <_ZN9Character7copStopEv+0x98>
  56aa0c:	e3a01000 	mov	r1, #0	; 0x0
  56aa10:	e5943000 	ldr	r3, [r4]
  56aa14:	e1a00004 	mov	r0, r4
  56aa18:	e1a02001 	mov	r2, r1
  56aa1c:	e1a0e00f 	mov	lr, pc
  56aa20:	e593f1e8 	ldr	pc, [r3, #488]
  56aa24:	e1a00004 	mov	r0, r4
  56aa28:	eb00a30a 	bl	593658 <_ZN9Character20clearDrivingManeuverEv>
  56aa2c:	e3a03000 	mov	r3, #0	; 0x0
  56aa30:	e5c43af5 	strb	r3, [r4, #2805]
  56aa34:	e28dd038 	add	sp, sp, #56	; 0x38
  56aa38:	e8bd8070 	pop	{r4, r5, r6, pc}
  56aa3c:	e5903960 	ldr	r3, [r0, #2400]
  56aa40:	e1a00003 	mov	r0, r3
  56aa44:	e5933000 	ldr	r3, [r3]
  56aa48:	e1a0e00f 	mov	lr, pc
  56aa4c:	e593f140 	ldr	pc, [r3, #320]
  56aa50:	e3500000 	cmp	r0, #0	; 0x0
  56aa54:	0a000002 	beq	56aa64 <_ZN9Character7copStopEv+0xd8>
  56aa58:	e594376c 	ldr	r3, [r4, #1900]
  56aa5c:	e1500003 	cmp	r0, r3
  56aa60:	0a000057 	beq	56abc4 <_ZN9Character7copStopEv+0x238>
  56aa64:	e5943960 	ldr	r3, [r4, #2400]
  56aa68:	e28d0020 	add	r0, sp, #32	; 0x20
  56aa6c:	e1a01003 	mov	r1, r3
  56aa70:	e5933000 	ldr	r3, [r3]
  56aa74:	e1a0e00f 	mov	lr, pc
  56aa78:	e593f06c 	ldr	pc, [r3, #108]
  56aa7c:	e5943960 	ldr	r3, [r4, #2400]
  56aa80:	e28d0014 	add	r0, sp, #20	; 0x14
  56aa84:	e1a01003 	mov	r1, r3
  56aa88:	e5933000 	ldr	r3, [r3]
  56aa8c:	e1a0e00f 	mov	lr, pc
  56aa90:	e593f078 	ldr	pc, [r3, #120]
  56aa94:	eddf6a69 	flds	s13, [pc, #420]
  56aa98:	eddd5a05 	flds	s11, [sp, #20]
  56aa9c:	ed9d6a08 	flds	s12, [sp, #32]
  56aaa0:	ee056aa6 	fmacs	s12, s11, s13
  56aaa4:	e5943000 	ldr	r3, [r4]
  56aaa8:	eddd7a09 	flds	s15, [sp, #36]
  56aaac:	ed9d7a0a 	flds	s14, [sp, #40]
  56aab0:	eddd5a07 	flds	s11, [sp, #28]
  56aab4:	e28d0008 	add	r0, sp, #8	; 0x8
  56aab8:	e1a01004 	mov	r1, r4
  56aabc:	ee057aa6 	fmacs	s14, s11, s13
  56aac0:	ed8d6a0b 	fsts	s12, [sp, #44]
  56aac4:	ed9d6a06 	flds	s12, [sp, #24]
  56aac8:	ee467a26 	fmacs	s15, s12, s13
  56aacc:	ed8d7a0d 	fsts	s14, [sp, #52]
  56aad0:	edcd7a0c 	fsts	s15, [sp, #48]
  56aad4:	e1a0e00f 	mov	lr, pc
  56aad8:	e593f06c 	ldr	pc, [r3, #108]
  56aadc:	ed9d7a03 	flds	s14, [sp, #12]
  56aae0:	eddd7a0c 	flds	s15, [sp, #48]
  56aae4:	ee777a67 	fsubs	s15, s14, s15
  56aae8:	eddd6a02 	flds	s13, [sp, #8]
  56aaec:	ed9d7a0b 	flds	s14, [sp, #44]
  56aaf0:	ee677aa7 	fmuls	s15, s15, s15
  56aaf4:	ee367ac7 	fsubs	s14, s13, s14
  56aaf8:	eddd6a04 	flds	s13, [sp, #16]
  56aafc:	ee477a07 	fmacs	s15, s14, s14
  56ab00:	ed9d7a0d 	flds	s14, [sp, #52]
  56ab04:	ee367ac7 	fsubs	s14, s13, s14
  56ab08:	ee477a07 	fmacs	s15, s14, s14
  56ab0c:	ed9f7a4c 	flds	s14, [pc, #304]
  56ab10:	eef47ac7 	fcmpes	s15, s14
  56ab14:	eef1fa10 	fmstat
  56ab18:	8a000020 	bhi	56aba0 <_ZN9Character7copStopEv+0x214>
  56ab1c:	e5940884 	ldr	r0, [r4, #2180]
  56ab20:	e3a015fe 	mov	r1, #1065353216	; 0x3f800000
  56ab24:	eb02d833 	bl	620bf8 <_ZN7Vehicle5brakeEf>
  56ab28:	e5943884 	ldr	r3, [r4, #2180]
  56ab2c:	e1a00003 	mov	r0, r3
  56ab30:	e5933000 	ldr	r3, [r3]
  56ab34:	e1a0e00f 	mov	lr, pc
  56ab38:	e593f0a0 	ldr	pc, [r3, #160]
  56ab3c:	eef77a00 	fconsts	s15, #112
  56ab40:	ee070a10 	fmsr	s14, r0
  56ab44:	eeb47a67 	fcmps	s14, s15
  56ab48:	eef1fa10 	fmstat
  56ab4c:	8affffb8 	bhi	56aa34 <_ZN9Character7copStopEv+0xa8>
  56ab50:	e5943884 	ldr	r3, [r4, #2180]
  56ab54:	e59f20f0 	ldr	r2, [pc, #240]	; 56ac4c <_ZN9Character7copStopEv+0x2c0>
  56ab58:	e5933050 	ldr	r3, [r3, #80]
  56ab5c:	e7952002 	ldr	r2, [r5, r2]
  56ab60:	e1a01303 	lsl	r1, r3, #6
  56ab64:	e5922010 	ldr	r2, [r2, #16]
  56ab68:	e0413183 	sub	r3, r1, r3, lsl #3
  56ab6c:	e0823003 	add	r3, r2, r3
  56ab70:	e5933010 	ldr	r3, [r3, #16]
  56ab74:	e3530006 	cmp	r3, #6	; 0x6
  56ab78:	0a000005 	beq	56ab94 <_ZN9Character7copStopEv+0x208>
  56ab7c:	e3a01000 	mov	r1, #0	; 0x0
  56ab80:	e5943000 	ldr	r3, [r4]
  56ab84:	e1a00004 	mov	r0, r4
  56ab88:	e1a02001 	mov	r2, r1
  56ab8c:	e1a0e00f 	mov	lr, pc
  56ab90:	e593f1e8 	ldr	pc, [r3, #488]
  56ab94:	e1a00004 	mov	r0, r4
  56ab98:	eb00a2ae 	bl	593658 <_ZN9Character20clearDrivingManeuverEv>
  56ab9c:	eaffffa4 	b	56aa34 <_ZN9Character7copStopEv+0xa8>
  56aba0:	e1a00004 	mov	r0, r4
  56aba4:	e28d102c 	add	r1, sp, #44	; 0x2c
  56aba8:	e3a02064 	mov	r2, #100	; 0x64
  56abac:	e3a03001 	mov	r3, #1	; 0x1
  56abb0:	e3a0c000 	mov	ip, #0	; 0x0
  56abb4:	e58dc004 	str	ip, [sp, #4]
  56abb8:	e58dc000 	str	ip, [sp]
  56abbc:	eb0019cc 	bl	5712f4 <_ZN9Character14setDestinationERKN6glitch4core8vector3dIfEEibbb>
  56abc0:	eaffff9b 	b	56aa34 <_ZN9Character7copStopEv+0xa8>
  56abc4:	e5940884 	ldr	r0, [r4, #2180]
  56abc8:	e3a015fe 	mov	r1, #1065353216	; 0x3f800000
  56abcc:	eb02d809 	bl	620bf8 <_ZN7Vehicle5brakeEf>
  56abd0:	e5943884 	ldr	r3, [r4, #2180]
  56abd4:	e1a00003 	mov	r0, r3
  56abd8:	e5933000 	ldr	r3, [r3]
  56abdc:	e1a0e00f 	mov	lr, pc
  56abe0:	e593f0a0 	ldr	pc, [r3, #160]
  56abe4:	eef77a00 	fconsts	s15, #112
  56abe8:	ee070a10 	fmsr	s14, r0
  56abec:	eeb47a67 	fcmps	s14, s15
  56abf0:	eef1fa10 	fmstat
  56abf4:	8affff8e 	bhi	56aa34 <_ZN9Character7copStopEv+0xa8>
  56abf8:	e5943884 	ldr	r3, [r4, #2180]
  56abfc:	e59f2048 	ldr	r2, [pc, #72]	; 56ac4c <_ZN9Character7copStopEv+0x2c0>
  56ac00:	e5933050 	ldr	r3, [r3, #80]
  56ac04:	e7952002 	ldr	r2, [r5, r2]
  56ac08:	e1a01303 	lsl	r1, r3, #6
  56ac0c:	e5922010 	ldr	r2, [r2, #16]
  56ac10:	e0413183 	sub	r3, r1, r3, lsl #3
  56ac14:	e0823003 	add	r3, r2, r3
  56ac18:	e5933010 	ldr	r3, [r3, #16]
  56ac1c:	e3530006 	cmp	r3, #6	; 0x6
  56ac20:	0affffdb 	beq	56ab94 <_ZN9Character7copStopEv+0x208>
  56ac24:	e1a01006 	mov	r1, r6
  56ac28:	e5943000 	ldr	r3, [r4]
  56ac2c:	e1a00004 	mov	r0, r4
  56ac30:	e1a02006 	mov	r2, r6
  56ac34:	e1a0e00f 	mov	lr, pc
  56ac38:	e593f1e8 	ldr	pc, [r3, #488]
  56ac3c:	eaffffd4 	b	56ab94 <_ZN9Character7copStopEv+0x208>
  56ac40:	44160000 	.word	0x44160000
  56ac44:	48742400 	.word	0x48742400
  56ac48:	0091ab00 	.word	0x0091ab00
  56ac4c:	00003600 	.word	0x00003600
