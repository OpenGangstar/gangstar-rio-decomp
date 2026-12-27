/* _ZN6MyMath10GetZRotMatEf
 * MyMath::GetZRotMat(float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5023
 * Address: 0x0038cfcc  Size: 0x158
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:MyMath
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 5023
 * Status: analysis listing
 */

0038cfcc <_ZN6MyMath10GetZRotMatEf>:
  38cfcc:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  38cfd0:	ee061a10 	fmsr	s12, r1
  38cfd4:	ed2d8b04 	vstmdb	sp!, {d8-d9}
  38cfd8:	eeb79ac6 	fcvtds	d9, s12
  38cfdc:	e24dd080 	sub	sp, sp, #128	; 0x80
  38cfe0:	e1a04000 	mov	r4, r0
  38cfe4:	e28d6030 	add	r6, sp, #48	; 0x30
  38cfe8:	e28d5060 	add	r5, sp, #96	; 0x60
  38cfec:	e28d7020 	add	r7, sp, #32	; 0x20
  38cff0:	e28d8050 	add	r8, sp, #80	; 0x50
  38cff4:	e28da010 	add	sl, sp, #16	; 0x10
  38cff8:	e28d9040 	add	r9, sp, #64	; 0x40
  38cffc:	ec510b19 	vmov	r0, r1, d9
  38d000:	ebff8e11 	bl	37084c <_ZN3glf11GlobalsBaseD1Ev-0xcfc>
  38d004:	ec410b17 	vmov	d7, r0, r1
  38d008:	ec510b19 	vmov	r0, r1, d9
  38d00c:	eeb78bc7 	fcvtsd	s16, d7
  38d010:	ebff8db9 	bl	3706fc <_ZN3glf11GlobalsBaseD1Ev-0xe4c>
  38d014:	eddf7a41 	flds	s15, [pc, #260]
  38d018:	edcd7a1e 	fsts	s15, [sp, #120]
  38d01c:	edcd7a1f 	fsts	s15, [sp, #124]
  38d020:	edcd7a1a 	fsts	s15, [sp, #104]
  38d024:	edcd7a1b 	fsts	s15, [sp, #108]
  38d028:	edcd7a12 	fsts	s15, [sp, #72]
  38d02c:	edcd7a14 	fsts	s15, [sp, #80]
  38d030:	edcd7a15 	fsts	s15, [sp, #84]
  38d034:	edcd7a17 	fsts	s15, [sp, #92]
  38d038:	edcd7a10 	fsts	s15, [sp, #64]
  38d03c:	edcd7a11 	fsts	s15, [sp, #68]
  38d040:	e28d3070 	add	r3, sp, #112	; 0x70
  38d044:	ed8d8a1c 	fsts	s16, [sp, #112]
  38d048:	eeb77a00 	fconsts	s14, #112
  38d04c:	ed8d8a19 	fsts	s16, [sp, #100]
  38d050:	e1a0c00d 	mov	ip, sp
  38d054:	ed8d7a13 	fsts	s14, [sp, #76]
  38d058:	ed8d7a16 	fsts	s14, [sp, #88]
  38d05c:	ec410b16 	vmov	d6, r0, r1
  38d060:	eef77bc6 	fcvtsd	s15, d6
  38d064:	edcd7a1d 	fsts	s15, [sp, #116]
  38d068:	e893000f 	ldm	r3, {r0, r1, r2, r3}
  38d06c:	eef17a67 	fnegs	s15, s15
  38d070:	e886000f 	stm	r6, {r0, r1, r2, r3}
  38d074:	edcd7a18 	fsts	s15, [sp, #96]
  38d078:	e895000f 	ldm	r5, {r0, r1, r2, r3}
  38d07c:	e887000f 	stm	r7, {r0, r1, r2, r3}
  38d080:	eddd7a0c 	flds	s15, [sp, #48]
  38d084:	edc47a00 	fsts	s15, [r4]
  38d088:	e898000f 	ldm	r8, {r0, r1, r2, r3}
  38d08c:	eddd7a08 	flds	s15, [sp, #32]
  38d090:	edc47a04 	fsts	s15, [r4, #16]
  38d094:	eddd7a0d 	flds	s15, [sp, #52]
  38d098:	edc47a01 	fsts	s15, [r4, #4]
  38d09c:	eddd7a09 	flds	s15, [sp, #36]
  38d0a0:	edc47a05 	fsts	s15, [r4, #20]
  38d0a4:	eddd7a0e 	flds	s15, [sp, #56]
  38d0a8:	e88a000f 	stm	sl, {r0, r1, r2, r3}
  38d0ac:	ed9d7a04 	flds	s14, [sp, #16]
  38d0b0:	ed847a08 	fsts	s14, [r4, #32]
  38d0b4:	e899000f 	ldm	r9, {r0, r1, r2, r3}
  38d0b8:	ed9d7a05 	flds	s14, [sp, #20]
  38d0bc:	ed847a09 	fsts	s14, [r4, #36]
  38d0c0:	e88c000f 	stm	ip, {r0, r1, r2, r3}
  38d0c4:	ed9d7a00 	flds	s14, [sp]
  38d0c8:	ed847a0c 	fsts	s14, [r4, #48]
  38d0cc:	e1a00004 	mov	r0, r4
  38d0d0:	ed9d7a01 	flds	s14, [sp, #4]
  38d0d4:	ed847a0d 	fsts	s14, [r4, #52]
  38d0d8:	edc47a02 	fsts	s15, [r4, #8]
  38d0dc:	eddd7a0a 	flds	s15, [sp, #40]
  38d0e0:	edc47a06 	fsts	s15, [r4, #24]
  38d0e4:	eddd7a06 	flds	s15, [sp, #24]
  38d0e8:	edc47a0a 	fsts	s15, [r4, #40]
  38d0ec:	eddd7a02 	flds	s15, [sp, #8]
  38d0f0:	edc47a0e 	fsts	s15, [r4, #56]
  38d0f4:	eddd7a0f 	flds	s15, [sp, #60]
  38d0f8:	edc47a03 	fsts	s15, [r4, #12]
  38d0fc:	eddd7a0b 	flds	s15, [sp, #44]
  38d100:	edc47a07 	fsts	s15, [r4, #28]
  38d104:	eddd7a07 	flds	s15, [sp, #28]
  38d108:	edc47a0b 	fsts	s15, [r4, #44]
  38d10c:	eddd7a03 	flds	s15, [sp, #12]
  38d110:	edc47a0f 	fsts	s15, [r4, #60]
  38d114:	e28dd080 	add	sp, sp, #128	; 0x80
  38d118:	ecbd8b04 	vldmia	sp!, {d8-d9}
  38d11c:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  38d120:	00000000 	.word	0x00000000
