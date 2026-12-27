/* _ZN3GPS15_createGeometryERKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS4_EERS7_RS0_INS1_5video6SColorES5_ISC_EERS0_ItS5_ItEE
 * GPS::_createGeometry(std::vector<glitch::core::vector3d<float>, GameAllocator<glitch::core::vector3d<float> > > const&, std::vector<glitch::core::vector3d<float>, GameAllocator<glitch::core::vector3d<float> > >&, std::vector<glitch::video::SColor, GameAllocator<glitch::video::SColor> >&, std::vector<unsigned short, GameAllocator<unsigned short> >&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5355
 * Address: 0x0042cf00  Size: 0x26d8
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:GPS; source candidate from embedded path
 * Source file candidate: GPS.cpp
 * Section: .text
 * Alias symbol indices: 5355
 * Status: analysis listing
 */

0042cf00 <_ZN3GPS15_createGeometryERKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS4_EERS7_RS0_INS1_5video6SColorES5_ISC_EERS0_ItS5_ItEE>:
  42cf00:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  42cf04:	ed2d8b0a 	vstmdb	sp!, {d8-d12}
  42cf08:	e24ddf5b 	sub	sp, sp, #364	; 0x16c
  42cf0c:	e1a0b001 	mov	fp, r1
  42cf10:	e1a05002 	mov	r5, r2
  42cf14:	e58d0014 	str	r0, [sp, #20]
  42cf18:	e58d3010 	str	r3, [sp, #16]
  42cf1c:	e59d41b8 	ldr	r4, [sp, #440]
  42cf20:	e5923000 	ldr	r3, [r2]
  42cf24:	e5823004 	str	r3, [r2, #4]
  42cf28:	e5943000 	ldr	r3, [r4]
  42cf2c:	e5843004 	str	r3, [r4, #4]
  42cf30:	e59d0010 	ldr	r0, [sp, #16]
  42cf34:	e5903000 	ldr	r3, [r0]
  42cf38:	e5803004 	str	r3, [r0, #4]
  42cf3c:	e59d1014 	ldr	r1, [sp, #20]
  42cf40:	e5916004 	ldr	r6, [r1, #4]
  42cf44:	e3560000 	cmp	r6, #0	; 0x0
  42cf48:	0a00036c 	beq	42dd00 <_ZN3GPS15_createGeometryERKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS4_EERS7_RS0_INS1_5video6SColorES5_ISC_EERS0_ItS5_ItEE+0xe00>
  42cf4c:	e59b0004 	ldr	r0, [fp, #4]
  42cf50:	e59b2000 	ldr	r2, [fp]
  42cf54:	e0623000 	rsb	r3, r2, r0
  42cf58:	e1a03143 	asr	r3, r3, #2
  42cf5c:	e0831103 	add	r1, r3, r3, lsl #2
  42cf60:	e0811201 	add	r1, r1, r1, lsl #4
  42cf64:	e0811401 	add	r1, r1, r1, lsl #8
  42cf68:	e0811801 	add	r1, r1, r1, lsl #16
  42cf6c:	e0833081 	add	r3, r3, r1, lsl #1
  42cf70:	e3530001 	cmp	r3, #1	; 0x1
  42cf74:	9a000361 	bls	42dd00 <_ZN3GPS15_createGeometryERKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS4_EERS7_RS0_INS1_5video6SColorES5_ISC_EERS0_ItS5_ItEE+0xe00>
  42cf78:	e5961000 	ldr	r1, [r6]
  42cf7c:	edd69a0c 	flds	s19, [r6, #48]
  42cf80:	ed969a0d 	flds	s18, [r6, #52]
  42cf84:	ed96ca0e 	flds	s24, [r6, #56]
  42cf88:	e3510000 	cmp	r1, #0	; 0x0
  42cf8c:	edd6ba0f 	flds	s23, [r6, #60]
  42cf90:	ee3cca69 	fsubs	s24, s24, s19
  42cf94:	ee7bbac9 	fsubs	s23, s23, s18
  42cf98:	0a000923 	beq	42f42c <_ZN3GPS15_createGeometryERKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS4_EERS7_RS0_INS1_5video6SColorES5_ISC_EERS0_ItS5_ItEE+0x252c>
  42cf9c:	e0623000 	rsb	r3, r2, r0
  42cfa0:	e3a07000 	mov	r7, #0	; 0x0
  42cfa4:	edd1aa06 	flds	s21, [r1, #24]
  42cfa8:	ed91ba07 	flds	s22, [r1, #28]
  42cfac:	e1a03143 	asr	r3, r3, #2
  42cfb0:	e58d70c8 	str	r7, [sp, #200]
  42cfb4:	e58d70cc 	str	r7, [sp, #204]
  42cfb8:	e0839103 	add	r9, r3, r3, lsl #2
  42cfbc:	e58d70d0 	str	r7, [sp, #208]
  42cfc0:	e0899209 	add	r9, r9, r9, lsl #4
  42cfc4:	e0899409 	add	r9, r9, r9, lsl #8
  42cfc8:	e0899809 	add	r9, r9, r9, lsl #16
  42cfcc:	e0839089 	add	r9, r3, r9, lsl #1
  42cfd0:	e1590007 	cmp	r9, r7
  42cfd4:	da00034c 	ble	42dd0c <_ZN3GPS15_createGeometryERKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS4_EERS7_RS0_INS1_5video6SColorES5_ISC_EERS0_ItS5_ItEE+0xe0c>
  42cfd8:	e59f1210 	ldr	r1, [pc, #528]	; 42d1f0 <_ZN3GPS15_createGeometryERKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS4_EERS7_RS0_INS1_5video6SColorES5_ISC_EERS0_ItS5_ItEE+0x2f0>
  42cfdc:	e30a3aab 	movw	r3, #43691	; 0xaaab
  42cfe0:	e30acaab 	movw	ip, #43691	; 0xaaab
  42cfe4:	e34a3aaa 	movt	r3, #43690	; 0xaaaa
  42cfe8:	e08f1001 	add	r1, pc, r1
  42cfec:	e342caaa 	movt	ip, #10922	; 0x2aaa
  42cff0:	e28d00c8 	add	r0, sp, #200	; 0xc8
  42cff4:	eeb7aa00 	fconsts	s20, #112
  42cff8:	e58d1024 	str	r1, [sp, #36]
  42cffc:	e1a0a007 	mov	sl, r7
  42d000:	e58dc018 	str	ip, [sp, #24]
  42d004:	e1a06007 	mov	r6, r7
  42d008:	e1a08007 	mov	r8, r7
  42d00c:	e58d001c 	str	r0, [sp, #28]
  42d010:	eddfca75 	flds	s25, [pc, #468]
  42d014:	e58d3028 	str	r3, [sp, #40]
  42d018:	eef8aaea 	fsitos	s21, s21
  42d01c:	eeb8bacb 	fsitos	s22, s22
  42d020:	ea00000d 	b	42d05c <_ZN3GPS15_createGeometryERKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS4_EERS7_RS0_INS1_5video6SColorES5_ISC_EERS0_ItS5_ItEE+0x15c>
  42d024:	e3560000 	cmp	r6, #0	; 0x0
  42d028:	1dc68a00 	fstsne	s17, [r6]
  42d02c:	1d868a01 	fstsne	s16, [r6, #4]
  42d030:	1dc6ca02 	fstsne	s25, [r6, #8]
  42d034:	159d60cc 	ldrne	r6, [sp, #204]
  42d038:	e286600c 	add	r6, r6, #12	; 0xc
  42d03c:	e58d60cc 	str	r6, [sp, #204]
  42d040:	e2888001 	add	r8, r8, #1	; 0x1
  42d044:	e287700c 	add	r7, r7, #12	; 0xc
  42d048:	e1580009 	cmp	r8, r9
  42d04c:	0a00032e 	beq	42dd0c <_ZN3GPS15_createGeometryERKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS4_EERS7_RS0_INS1_5video6SColorES5_ISC_EERS0_ItS5_ItEE+0xe0c>
  42d050:	e59d60cc 	ldr	r6, [sp, #204]
  42d054:	e59da0d0 	ldr	sl, [sp, #208]
  42d058:	e59b2000 	ldr	r2, [fp]
  42d05c:	e0823007 	add	r3, r2, r7
  42d060:	edd37a01 	flds	s15, [r3, #4]
  42d064:	ee777ac9 	fsubs	s15, s15, s18
  42d068:	ed937a00 	flds	s14, [r3]
  42d06c:	e15a0006 	cmp	sl, r6
  42d070:	ee377a69 	fsubs	s14, s14, s19
  42d074:	eec77aab 	fdivs	s15, s15, s23
  42d078:	ee877a0c 	fdivs	s14, s14, s24
  42d07c:	ee7a7a67 	fsubs	s15, s20, s15
  42d080:	ee678a2a 	fmuls	s17, s14, s21
  42d084:	ee278a8b 	fmuls	s16, s15, s22
  42d088:	1affffe5 	bne	42d024 <_ZN3GPS15_createGeometryERKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS4_EERS7_RS0_INS1_5video6SColorES5_ISC_EERS0_ItS5_ItEE+0x124>
  42d08c:	e3a01001 	mov	r1, #1	; 0x1
  42d090:	e59d2024 	ldr	r2, [sp, #36]
  42d094:	e59d001c 	ldr	r0, [sp, #28]
  42d098:	ebff7c90 	bl	40c2e0 <_ZNKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS3_EE12_M_check_lenEjPKc>
  42d09c:	e59d20c8 	ldr	r2, [sp, #200]
  42d0a0:	e59d1028 	ldr	r1, [sp, #40]
  42d0a4:	e062200a 	rsb	r2, r2, sl
  42d0a8:	e1a02142 	asr	r2, r2, #2
  42d0ac:	e0020291 	mul	r2, r1, r2
  42d0b0:	e2503000 	subs	r3, r0, #0	; 0x0
  42d0b4:	01a0c003 	moveq	ip, r3
  42d0b8:	1a0008e7 	bne	42f45c <_ZN3GPS15_createGeometryERKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS4_EERS7_RS0_INS1_5video6SColorES5_ISC_EERS0_ItS5_ItEE+0x255c>
  42d0bc:	e3a0000c 	mov	r0, #12	; 0xc
  42d0c0:	e0020290 	mul	r2, r0, r2
  42d0c4:	e09c1002 	adds	r1, ip, r2
  42d0c8:	1e180a90 	fmrsne	r0, s17
  42d0cc:	178c0002 	strne	r0, [ip, r2]
  42d0d0:	1d818a01 	fstsne	s16, [r1, #4]
  42d0d4:	1dc1ca02 	fstsne	s25, [r1, #8]
  42d0d8:	e59d00c8 	ldr	r0, [sp, #200]
  42d0dc:	e150000a 	cmp	r0, sl
  42d0e0:	01a0600c 	moveq	r6, ip
  42d0e4:	0a000016 	beq	42d144 <_ZN3GPS15_createGeometryERKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS4_EERS7_RS0_INS1_5video6SColorES5_ISC_EERS0_ItS5_ItEE+0x244>
  42d0e8:	e1a02000 	mov	r2, r0
  42d0ec:	e1a0100c 	mov	r1, ip
  42d0f0:	e3510000 	cmp	r1, #0	; 0x0
  42d0f4:	0a000005 	beq	42d110 <_ZN3GPS15_createGeometryERKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS4_EERS7_RS0_INS1_5video6SColorES5_ISC_EERS0_ItS5_ItEE+0x210>
  42d0f8:	edd27a00 	flds	s15, [r2]
  42d0fc:	edc17a00 	fsts	s15, [r1]
  42d100:	edd27a01 	flds	s15, [r2, #4]
  42d104:	edc17a01 	fsts	s15, [r1, #4]
  42d108:	edd27a02 	flds	s15, [r2, #8]
  42d10c:	edc17a02 	fsts	s15, [r1, #8]
  42d110:	e282200c 	add	r2, r2, #12	; 0xc
  42d114:	e281100c 	add	r1, r1, #12	; 0xc
  42d118:	e1520006 	cmp	r2, r6
  42d11c:	1afffff3 	bne	42d0f0 <_ZN3GPS15_createGeometryERKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS4_EERS7_RS0_INS1_5video6SColorES5_ISC_EERS0_ItS5_ItEE+0x1f0>
  42d120:	e280000c 	add	r0, r0, #12	; 0xc
  42d124:	e59d1018 	ldr	r1, [sp, #24]
  42d128:	e0602002 	rsb	r2, r0, r2
  42d12c:	e1a06122 	lsr	r6, r2, #2
  42d130:	e3a0200c 	mov	r2, #12	; 0xc
  42d134:	e0060691 	mul	r6, r1, r6
  42d138:	e3c66103 	bic	r6, r6, #-1073741824	; 0xc0000000
  42d13c:	e2866001 	add	r6, r6, #1	; 0x1
  42d140:	e026c692 	mla	r6, r2, r6, ip
  42d144:	e59d00cc 	ldr	r0, [sp, #204]
  42d148:	e286600c 	add	r6, r6, #12	; 0xc
  42d14c:	e150000a 	cmp	r0, sl
  42d150:	0a000016 	beq	42d1b0 <_ZN3GPS15_createGeometryERKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS4_EERS7_RS0_INS1_5video6SColorES5_ISC_EERS0_ItS5_ItEE+0x2b0>
  42d154:	e1a0100a 	mov	r1, sl
  42d158:	e1a02006 	mov	r2, r6
  42d15c:	e3520000 	cmp	r2, #0	; 0x0
  42d160:	0a000005 	beq	42d17c <_ZN3GPS15_createGeometryERKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS4_EERS7_RS0_INS1_5video6SColorES5_ISC_EERS0_ItS5_ItEE+0x27c>
  42d164:	edd17a00 	flds	s15, [r1]
  42d168:	edc27a00 	fsts	s15, [r2]
  42d16c:	edd17a01 	flds	s15, [r1, #4]
  42d170:	edc27a01 	fsts	s15, [r2, #4]
  42d174:	edd17a02 	flds	s15, [r1, #8]
  42d178:	edc27a02 	fsts	s15, [r2, #8]
  42d17c:	e281100c 	add	r1, r1, #12	; 0xc
  42d180:	e282200c 	add	r2, r2, #12	; 0xc
  42d184:	e1500001 	cmp	r0, r1
  42d188:	1afffff3 	bne	42d15c <_ZN3GPS15_createGeometryERKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS4_EERS7_RS0_INS1_5video6SColorES5_ISC_EERS0_ItS5_ItEE+0x25c>
  42d18c:	e28aa00c 	add	sl, sl, #12	; 0xc
  42d190:	e3a0100c 	mov	r1, #12	; 0xc
  42d194:	e06a2000 	rsb	r2, sl, r0
  42d198:	e59d0018 	ldr	r0, [sp, #24]
  42d19c:	e1a02122 	lsr	r2, r2, #2
  42d1a0:	e0020290 	mul	r2, r0, r2
  42d1a4:	e3c22103 	bic	r2, r2, #-1073741824	; 0xc0000000
  42d1a8:	e2822001 	add	r2, r2, #1	; 0x1
  42d1ac:	e0266291 	mla	r6, r1, r2, r6
  42d1b0:	e59d00c8 	ldr	r0, [sp, #200]
  42d1b4:	e3500000 	cmp	r0, #0	; 0x0
  42d1b8:	0a000005 	beq	42d1d4 <_ZN3GPS15_createGeometryERKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS4_EERS7_RS0_INS1_5video6SColorES5_ISC_EERS0_ItS5_ItEE+0x2d4>
  42d1bc:	e3a01000 	mov	r1, #0	; 0x0
  42d1c0:	e58d3008 	str	r3, [sp, #8]
  42d1c4:	e58dc004 	str	ip, [sp, #4]
  42d1c8:	ebfd7c6c 	bl	38c380 <_Z10CustomFreePvi>
  42d1cc:	e59dc004 	ldr	ip, [sp, #4]
  42d1d0:	e59d3008 	ldr	r3, [sp, #8]
  42d1d4:	e3a0200c 	mov	r2, #12	; 0xc
  42d1d8:	e58d60cc 	str	r6, [sp, #204]
  42d1dc:	e58dc0c8 	str	ip, [sp, #200]
  42d1e0:	e023c392 	mla	r3, r2, r3, ip
  42d1e4:	e58d30d0 	str	r3, [sp, #208]
  42d1e8:	eaffff94 	b	42d040 <_ZN3GPS15_createGeometryERKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS4_EERS7_RS0_INS1_5video6SColorES5_ISC_EERS0_ItS5_ItEE+0x140>
  42d1ec:	00000000 	.word	0x00000000
  42d1f0:	008fceb4 	.word	0x008fceb4
  42d1f4:	008fcad0 	.word	0x008fcad0
  42d1f8:	008fcab8 	.word	0x008fcab8
  42d1fc:	008fb77c 	.word	0x008fb77c
  42d200:	008fca98 	.word	0x008fca98
  42d204:	008fca88 	.word	0x008fca88
  42d208:	008fc170 	.word	0x008fc170
  42d20c:	c0490fdb 	.word	0xc0490fdb
  42d210:	40490fdb 	.word	0x40490fdb
  42d214:	40c90fdb 	.word	0x40c90fdb
  42d218:	eef7aa00 	fconsts	s21, #112
  42d21c:	e59d1014 	ldr	r1, [sp, #20]
  42d220:	ed91aa0f 	flds	s20, [r1, #60]
  42d224:	e59d30c8 	ldr	r3, [sp, #200]
  42d228:	e59d20bc 	ldr	r2, [sp, #188]
  42d22c:	edd36a00 	flds	s13, [r3]
  42d230:	ed926a02 	flds	s12, [r2, #8]
  42d234:	ed925a00 	flds	s10, [r2]
  42d238:	edd25a01 	flds	s11, [r2, #4]
  42d23c:	edcd6a2c 	fsts	s13, [sp, #176]
  42d240:	ed937a01 	flds	s14, [r3, #4]
  42d244:	ed8d7a2d 	fsts	s14, [sp, #180]
  42d248:	edd37a02 	flds	s15, [r3, #8]
  42d24c:	e59d3014 	ldr	r3, [sp, #20]
  42d250:	e1a00005 	mov	r0, r5
  42d254:	e28d10b0 	add	r1, sp, #176	; 0xb0
  42d258:	e28d20d4 	add	r2, sp, #212	; 0xd4
  42d25c:	e2833048 	add	r3, r3, #72	; 0x48
  42d260:	e58d202c 	str	r2, [sp, #44]
  42d264:	ee7aaa2a 	fadds	s21, s20, s21
  42d268:	e58d3028 	str	r3, [sp, #40]
  42d26c:	ee4a6ac5 	fnmacs	s13, s21, s10
  42d270:	ee0a7ae5 	fnmacs	s14, s21, s11
  42d274:	edcd6a2c 	fsts	s13, [sp, #176]
  42d278:	ee4a7ac6 	fnmacs	s15, s21, s12
  42d27c:	ed8d7a2d 	fsts	s14, [sp, #180]
  42d280:	edcd7a2e 	fsts	s15, [sp, #184]
  42d284:	ebff255e 	bl	3f6804 <_ZNSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS3_EE9push_backERKS3_>
  42d288:	e59d30c8 	ldr	r3, [sp, #200]
  42d28c:	edd37a00 	flds	s15, [r3]
  42d290:	eeb05a67 	fcpys	s10, s15
  42d294:	e59d20bc 	ldr	r2, [sp, #188]
  42d298:	edd26a02 	flds	s13, [r2, #8]
  42d29c:	ed926a00 	flds	s12, [r2]
  42d2a0:	edd25a01 	flds	s11, [r2, #4]
  42d2a4:	edcd7a29 	fsts	s15, [sp, #164]
  42d2a8:	ed937a01 	flds	s14, [r3, #4]
  42d2ac:	ed8d7a2a 	fsts	s14, [sp, #168]
  42d2b0:	ee0a5a46 	fnmacs	s10, s20, s12
  42d2b4:	edd37a02 	flds	s15, [r3, #8]
  42d2b8:	e1a00005 	mov	r0, r5
  42d2bc:	e28d10a4 	add	r1, sp, #164	; 0xa4
  42d2c0:	ee0a7a65 	fnmacs	s14, s20, s11
  42d2c4:	ed8d5a29 	fsts	s10, [sp, #164]
  42d2c8:	ee4a7a66 	fnmacs	s15, s20, s13
  42d2cc:	ed8d7a2a 	fsts	s14, [sp, #168]
  42d2d0:	edcd7a2b 	fsts	s15, [sp, #172]
  42d2d4:	ebff254a 	bl	3f6804 <_ZNSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS3_EE9push_backERKS3_>
  42d2d8:	e59d30c8 	ldr	r3, [sp, #200]
  42d2dc:	edd37a00 	flds	s15, [r3]
  42d2e0:	eef05a67 	fcpys	s11, s15
  42d2e4:	e59d20bc 	ldr	r2, [sp, #188]
  42d2e8:	ed926a00 	flds	s12, [r2]
  42d2ec:	edd26a02 	flds	s13, [r2, #8]
  42d2f0:	e1a00005 	mov	r0, r5
  42d2f4:	e28d1098 	add	r1, sp, #152	; 0x98
  42d2f8:	ee4a5a06 	fmacs	s11, s20, s12
  42d2fc:	eeb06a65 	fcpys	s12, s11
  42d300:	edd25a01 	flds	s11, [r2, #4]
  42d304:	edcd7a26 	fsts	s15, [sp, #152]
  42d308:	ed937a01 	flds	s14, [r3, #4]
  42d30c:	ed8d7a27 	fsts	s14, [sp, #156]
  42d310:	edd37a02 	flds	s15, [r3, #8]
  42d314:	ee0a7a25 	fmacs	s14, s20, s11
  42d318:	ed8d6a26 	fsts	s12, [sp, #152]
  42d31c:	ee4a7a26 	fmacs	s15, s20, s13
  42d320:	ed8d7a27 	fsts	s14, [sp, #156]
  42d324:	edcd7a28 	fsts	s15, [sp, #160]
  42d328:	ebff2535 	bl	3f6804 <_ZNSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS3_EE9push_backERKS3_>
  42d32c:	e59d30c8 	ldr	r3, [sp, #200]
  42d330:	edd37a00 	flds	s15, [r3]
  42d334:	eeb07a67 	fcpys	s14, s15
  42d338:	e59d20bc 	ldr	r2, [sp, #188]
  42d33c:	ed926a00 	flds	s12, [r2]
  42d340:	edd26a02 	flds	s13, [r2, #8]
  42d344:	edd25a01 	flds	s11, [r2, #4]
  42d348:	edcd7a23 	fsts	s15, [sp, #140]
  42d34c:	e1a00005 	mov	r0, r5
  42d350:	e28d108c 	add	r1, sp, #140	; 0x8c
  42d354:	ee0a7a86 	fmacs	s14, s21, s12
  42d358:	eeb06a47 	fcpys	s12, s14
  42d35c:	ed937a01 	flds	s14, [r3, #4]
  42d360:	ed8d7a24 	fsts	s14, [sp, #144]
  42d364:	edd37a02 	flds	s15, [r3, #8]
  42d368:	ee0a7aa5 	fmacs	s14, s21, s11
  42d36c:	ed8d6a23 	fsts	s12, [sp, #140]
  42d370:	ee4a7aa6 	fmacs	s15, s21, s13
  42d374:	ed8d7a24 	fsts	s14, [sp, #144]
  42d378:	edcd7a25 	fsts	s15, [sp, #148]
  42d37c:	ebff2520 	bl	3f6804 <_ZNSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS3_EE9push_backERKS3_>
  42d380:	e59d0010 	ldr	r0, [sp, #16]
  42d384:	e59d102c 	ldr	r1, [sp, #44]
  42d388:	eb009601 	bl	452b94 <_ZNSt6vectorIN6glitch5video6SColorE13GameAllocatorIS2_EE9push_backERKS2_>
  42d38c:	e59d0010 	ldr	r0, [sp, #16]
  42d390:	e59d1028 	ldr	r1, [sp, #40]
  42d394:	eb0095fe 	bl	452b94 <_ZNSt6vectorIN6glitch5video6SColorE13GameAllocatorIS2_EE9push_backERKS2_>
  42d398:	e59d0010 	ldr	r0, [sp, #16]
  42d39c:	e59d1028 	ldr	r1, [sp, #40]
  42d3a0:	eb0095fb 	bl	452b94 <_ZNSt6vectorIN6glitch5video6SColorE13GameAllocatorIS2_EE9push_backERKS2_>
  42d3a4:	e59d0010 	ldr	r0, [sp, #16]
  42d3a8:	e59d102c 	ldr	r1, [sp, #44]
  42d3ac:	eb0095f8 	bl	452b94 <_ZNSt6vectorIN6glitch5video6SColorE13GameAllocatorIS2_EE9push_backERKS2_>
  42d3b0:	e59d0034 	ldr	r0, [sp, #52]
  42d3b4:	e3500001 	cmp	r0, #1	; 0x1
  42d3b8:	da00017d 	ble	42d9b4 <_ZN3GPS15_createGeometryERKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS4_EERS7_RS0_INS1_5video6SColorES5_ISC_EERS0_ItS5_ItEE+0xab4>
  42d3bc:	e51f31d0 	ldr	r3, [pc, #-464]	; 42d1f4 <_ZN3GPS15_createGeometryERKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS4_EERS7_RS0_INS1_5video6SColorES5_ISC_EERS0_ItS5_ItEE+0x2f4>
  42d3c0:	e3a0b000 	mov	fp, #0	; 0x0
  42d3c4:	e3a01001 	mov	r1, #1	; 0x1
  42d3c8:	e3a02005 	mov	r2, #5	; 0x5
  42d3cc:	e08f3003 	add	r3, pc, r3
  42d3d0:	e58d303c 	str	r3, [sp, #60]
  42d3d4:	e51f31e4 	ldr	r3, [pc, #-484]	; 42d1f8 <_ZN3GPS15_createGeometryERKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS4_EERS7_RS0_INS1_5video6SColorES5_ISC_EERS0_ItS5_ItEE+0x2f8>
  42d3d8:	e3a0c004 	mov	ip, #4	; 0x4
  42d3dc:	e3a0000c 	mov	r0, #12	; 0xc
  42d3e0:	e58d1024 	str	r1, [sp, #36]
  42d3e4:	e08f3003 	add	r3, pc, r3
  42d3e8:	e58d3040 	str	r3, [sp, #64]
  42d3ec:	e51f31f8 	ldr	r3, [pc, #-504]	; 42d1fc <_ZN3GPS15_createGeometryERKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS4_EERS7_RS0_INS1_5video6SColorES5_ISC_EERS0_ItS5_ItEE+0x2fc>
  42d3f0:	e58d2018 	str	r2, [sp, #24]
  42d3f4:	e58dc014 	str	ip, [sp, #20]
  42d3f8:	e58d304c 	str	r3, [sp, #76]
  42d3fc:	e51f3204 	ldr	r3, [pc, #-516]	; 42d200 <_ZN3GPS15_createGeometryERKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS4_EERS7_RS0_INS1_5video6SColorES5_ISC_EERS0_ItS5_ItEE+0x300>
  42d400:	e58d001c 	str	r0, [sp, #28]
  42d404:	e08f3003 	add	r3, pc, r3
  42d408:	e58d3044 	str	r3, [sp, #68]
  42d40c:	e51f3210 	ldr	r3, [pc, #-528]	; 42d204 <_ZN3GPS15_createGeometryERKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS4_EERS7_RS0_INS1_5video6SColorES5_ISC_EERS0_ItS5_ItEE+0x304>
  42d410:	e58d1030 	str	r1, [sp, #48]
  42d414:	e08f3003 	add	r3, pc, r3
  42d418:	e58d3048 	str	r3, [sp, #72]
  42d41c:	e59d101c 	ldr	r1, [sp, #28]
  42d420:	e59d90bc 	ldr	r9, [sp, #188]
  42d424:	e241c00c 	sub	ip, r1, #12	; 0xc
  42d428:	e59d60c8 	ldr	r6, [sp, #200]
  42d42c:	e089800c 	add	r8, r9, ip
  42d430:	e0897001 	add	r7, r9, r1
  42d434:	ed985a01 	flds	s10, [r8, #4]
  42d438:	ed977a01 	flds	s14, [r7, #4]
  42d43c:	ee759a07 	fadds	s19, s10, s14
  42d440:	edd85a00 	flds	s11, [r8]
  42d444:	edd76a00 	flds	s13, [r7]
  42d448:	ed986a02 	flds	s12, [r8, #8]
  42d44c:	ed979a02 	flds	s18, [r7, #8]
  42d450:	e0866001 	add	r6, r6, r1
  42d454:	ee697aa9 	fmuls	s15, s19, s19
  42d458:	ee758aa6 	fadds	s17, s11, s13
  42d45c:	ee487aa8 	fmacs	s15, s17, s17
  42d460:	ee369a09 	fadds	s18, s12, s18
  42d464:	ee497a09 	fmacs	s15, s18, s18
  42d468:	eef57a40 	fcmpzs	s15
  42d46c:	eef1fa10 	fmstat
  42d470:	1a0003da 	bne	42e3e0 <_ZN3GPS15_createGeometryERKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS4_EERS7_RS0_INS1_5video6SColorES5_ISC_EERS0_ItS5_ItEE+0x14e0>
  42d474:	ee657a29 	fmuls	s15, s10, s19
  42d478:	e58dc004 	str	ip, [sp, #4]
  42d47c:	ee457aa8 	fmacs	s15, s11, s17
  42d480:	ee497a06 	fmacs	s15, s18, s12
  42d484:	eef57a40 	fcmpzs	s15
  42d488:	eef1fa10 	fmstat
  42d48c:	1eb76a00 	fconstsne	s12, #112
  42d490:	1ec67a27 	fdivsne	s15, s12, s15
  42d494:	eeb75ae6 	fcvtds	d5, s13
  42d498:	eeb76ac7 	fcvtds	d6, s14
  42d49c:	ec532b15 	vmov	r2, r3, d5
  42d4a0:	ec510b16 	vmov	r0, r1, d6
  42d4a4:	1e299a27 	fmulsne	s18, s18, s15
  42d4a8:	1e688aa7 	fmulsne	s17, s17, s15
  42d4ac:	1e699aa7 	fmulsne	s19, s19, s15
  42d4b0:	ebfd0c5b 	bl	370624 <_ZN3glf11GlobalsBaseD1Ev-0xf24>
  42d4b4:	e59dc004 	ldr	ip, [sp, #4]
  42d4b8:	edd87a01 	flds	s15, [r8, #4]
  42d4bc:	eeb76ae7 	fcvtds	d6, s15
  42d4c0:	ec410b1b 	vmov	d11, r0, r1
  42d4c4:	e089000c 	add	r0, r9, ip
  42d4c8:	ed907a00 	flds	s14, [r0]
  42d4cc:	eeb75ac7 	fcvtds	d5, s14
  42d4d0:	ec510b16 	vmov	r0, r1, d6
  42d4d4:	ec532b15 	vmov	r2, r3, d5
  42d4d8:	ebfd0c51 	bl	370624 <_ZN3glf11GlobalsBaseD1Ev-0xf24>
  42d4dc:	ed1f7ab6 	flds	s14, [pc, #-728]
  42d4e0:	e59dc004 	ldr	ip, [sp, #4]
  42d4e4:	ec410b15 	vmov	d5, r0, r1
  42d4e8:	ee3bbb45 	fsubd	d11, d11, d5
  42d4ec:	eeb7bbcb 	fcvtsd	s22, d11
  42d4f0:	eeb4bac7 	fcmpes	s22, s14
  42d4f4:	eef1fa10 	fmstat
  42d4f8:	5a000004 	bpl	42d510 <_ZN3GPS15_createGeometryERKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS4_EERS7_RS0_INS1_5video6SColorES5_ISC_EERS0_ItS5_ItEE+0x610>
  42d4fc:	ed5f7abc 	flds	s15, [pc, #-752]
  42d500:	ee3bba27 	fadds	s22, s22, s15
  42d504:	eeb4bac7 	fcmpes	s22, s14
  42d508:	eef1fa10 	fmstat
  42d50c:	4afffffb 	bmi	42d500 <_ZN3GPS15_createGeometryERKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS4_EERS7_RS0_INS1_5video6SColorES5_ISC_EERS0_ItS5_ItEE+0x600>
  42d510:	ed1f7ac2 	flds	s14, [pc, #-776]
  42d514:	eeb4bac7 	fcmpes	s22, s14
  42d518:	eef1fa10 	fmstat
  42d51c:	da000004 	ble	42d534 <_ZN3GPS15_createGeometryERKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS4_EERS7_RS0_INS1_5video6SColorES5_ISC_EERS0_ItS5_ItEE+0x634>
  42d520:	ed5f7ac5 	flds	s15, [pc, #-788]
  42d524:	ee3bba67 	fsubs	s22, s22, s15
  42d528:	eeb4bac7 	fcmpes	s22, s14
  42d52c:	eef1fa10 	fmstat
  42d530:	cafffffb 	bgt	42d524 <_ZN3GPS15_createGeometryERKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS4_EERS7_RS0_INS1_5video6SColorES5_ISC_EERS0_ItS5_ItEE+0x624>
  42d534:	eeb5bac0 	fcmpezs	s22
  42d538:	eef1fa10 	fmstat
  42d53c:	ba00029e 	blt	42dfbc <_ZN3GPS15_createGeometryERKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS4_EERS7_RS0_INS1_5video6SColorES5_ISC_EERS0_ItS5_ItEE+0x10bc>
  42d540:	e5950004 	ldr	r0, [r5, #4]
  42d544:	e089100c 	add	r1, r9, ip
  42d548:	e58d0020 	str	r0, [sp, #32]
  42d54c:	edd86a01 	flds	s13, [r8, #4]
  42d550:	e595a008 	ldr	sl, [r5, #8]
  42d554:	edd87a02 	flds	s15, [r8, #8]
  42d558:	ed917a00 	flds	s14, [r1]
  42d55c:	ed96ba00 	flds	s22, [r6]
  42d560:	e150000a 	cmp	r0, sl
  42d564:	edd6ba01 	flds	s23, [r6, #4]
  42d568:	ed968a02 	flds	s16, [r6, #8]
  42d56c:	ee4abae6 	fnmacs	s23, s21, s13
  42d570:	ee0abac7 	fnmacs	s22, s21, s14
  42d574:	ee0a8ae7 	fnmacs	s16, s21, s15
  42d578:	0a0005db 	beq	42ecec <_ZN3GPS15_createGeometryERKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS4_EERS7_RS0_INS1_5video6SColorES5_ISC_EERS0_ItS5_ItEE+0x1dec>
  42d57c:	e3500000 	cmp	r0, #0	; 0x0
  42d580:	01a03000 	moveq	r3, r0
  42d584:	159d2020 	ldrne	r2, [sp, #32]
  42d588:	1d828a02 	fstsne	s16, [r2, #8]
  42d58c:	1d82ba00 	fstsne	s22, [r2]
  42d590:	1dc2ba01 	fstsne	s23, [r2, #4]
  42d594:	1595a008 	ldrne	sl, [r5, #8]
  42d598:	15953004 	ldrne	r3, [r5, #4]
  42d59c:	e283300c 	add	r3, r3, #12	; 0xc
  42d5a0:	e5853004 	str	r3, [r5, #4]
  42d5a4:	e15a0003 	cmp	sl, r3
  42d5a8:	e08cc009 	add	ip, ip, r9
  42d5ac:	edd87a02 	flds	s15, [r8, #8]
  42d5b0:	eddc6a00 	flds	s13, [ip]
  42d5b4:	ed987a01 	flds	s14, [r8, #4]
  42d5b8:	ed96ba00 	flds	s22, [r6]
  42d5bc:	edd6ba01 	flds	s23, [r6, #4]
  42d5c0:	ed968a02 	flds	s16, [r6, #8]
  42d5c4:	ee0aba66 	fnmacs	s22, s20, s13
  42d5c8:	ee4aba47 	fnmacs	s23, s20, s14
  42d5cc:	ee0a8a67 	fnmacs	s16, s20, s15
  42d5d0:	0a000739 	beq	42f2bc <_ZN3GPS15_createGeometryERKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS4_EERS7_RS0_INS1_5video6SColorES5_ISC_EERS0_ItS5_ItEE+0x23bc>
  42d5d4:	e3530000 	cmp	r3, #0	; 0x0
  42d5d8:	1d838a02 	fstsne	s16, [r3, #8]
  42d5dc:	1d83ba00 	fstsne	s22, [r3]
  42d5e0:	1dc3ba01 	fstsne	s23, [r3, #4]
  42d5e4:	15953004 	ldrne	r3, [r5, #4]
  42d5e8:	e283300c 	add	r3, r3, #12	; 0xc
  42d5ec:	e5853004 	str	r3, [r5, #4]
  42d5f0:	e59d0010 	ldr	r0, [sp, #16]
  42d5f4:	e59d102c 	ldr	r1, [sp, #44]
  42d5f8:	eb009565 	bl	452b94 <_ZNSt6vectorIN6glitch5video6SColorE13GameAllocatorIS2_EE9push_backERKS2_>
  42d5fc:	e59d0010 	ldr	r0, [sp, #16]
  42d600:	e59d1028 	ldr	r1, [sp, #40]
  42d604:	eb009562 	bl	452b94 <_ZNSt6vectorIN6glitch5video6SColorE13GameAllocatorIS2_EE9push_backERKS2_>
  42d608:	e9950600 	ldmib	r5, {r9, sl}
  42d60c:	edd76a00 	flds	s13, [r7]
  42d610:	ed977a01 	flds	s14, [r7, #4]
  42d614:	edd77a02 	flds	s15, [r7, #8]
  42d618:	e159000a 	cmp	r9, sl
  42d61c:	ed96ba00 	flds	s22, [r6]
  42d620:	edd6ba01 	flds	s23, [r6, #4]
  42d624:	ed968a02 	flds	s16, [r6, #8]
  42d628:	ee0abae6 	fnmacs	s22, s21, s13
  42d62c:	ee4abac7 	fnmacs	s23, s21, s14
  42d630:	ee0a8ae7 	fnmacs	s16, s21, s15
  42d634:	0a0006c5 	beq	42f150 <_ZN3GPS15_createGeometryERKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS4_EERS7_RS0_INS1_5video6SColorES5_ISC_EERS0_ItS5_ItEE+0x2250>
  42d638:	e3590000 	cmp	r9, #0	; 0x0
  42d63c:	1d898a02 	fstsne	s16, [r9, #8]
  42d640:	1d89ba00 	fstsne	s22, [r9]
  42d644:	1dc9ba01 	fstsne	s23, [r9, #4]
  42d648:	1595a008 	ldrne	sl, [r5, #8]
  42d64c:	01a08009 	moveq	r8, r9
  42d650:	15958004 	ldrne	r8, [r5, #4]
  42d654:	e288800c 	add	r8, r8, #12	; 0xc
  42d658:	e5858004 	str	r8, [r5, #4]
  42d65c:	e15a0008 	cmp	sl, r8
  42d660:	edd77a02 	flds	s15, [r7, #8]
  42d664:	edd76a00 	flds	s13, [r7]
  42d668:	ed977a01 	flds	s14, [r7, #4]
  42d66c:	ed96ba00 	flds	s22, [r6]
  42d670:	edd6ba01 	flds	s23, [r6, #4]
  42d674:	ed968a02 	flds	s16, [r6, #8]
  42d678:	ee0aba66 	fnmacs	s22, s20, s13
  42d67c:	ee4aba47 	fnmacs	s23, s20, s14
  42d680:	ee0a8a67 	fnmacs	s16, s20, s15
  42d684:	0a000657 	beq	42efe8 <_ZN3GPS15_createGeometryERKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS4_EERS7_RS0_INS1_5video6SColorES5_ISC_EERS0_ItS5_ItEE+0x20e8>
  42d688:	e3580000 	cmp	r8, #0	; 0x0
  42d68c:	1d888a02 	fstsne	s16, [r8, #8]
  42d690:	1d88ba00 	fstsne	s22, [r8]
  42d694:	1dc8ba01 	fstsne	s23, [r8, #4]
  42d698:	15958004 	ldrne	r8, [r5, #4]
  42d69c:	e288800c 	add	r8, r8, #12	; 0xc
  42d6a0:	e5858004 	str	r8, [r5, #4]
  42d6a4:	edd67a00 	flds	s15, [r6]
  42d6a8:	eef06a67 	fcpys	s13, s15
  42d6ac:	edcd7a20 	fsts	s15, [sp, #128]
  42d6b0:	ed967a01 	flds	s14, [r6, #4]
  42d6b4:	ed8d7a21 	fsts	s14, [sp, #132]
  42d6b8:	edd67a02 	flds	s15, [r6, #8]
  42d6bc:	e1a00005 	mov	r0, r5
  42d6c0:	e28d1080 	add	r1, sp, #128	; 0x80
  42d6c4:	ee4a7a09 	fmacs	s15, s20, s18
  42d6c8:	ee4a6a28 	fmacs	s13, s20, s17
  42d6cc:	edcd7a22 	fsts	s15, [sp, #136]
  42d6d0:	ee0a7a29 	fmacs	s14, s20, s19
  42d6d4:	edcd6a20 	fsts	s13, [sp, #128]
  42d6d8:	ed8d7a21 	fsts	s14, [sp, #132]
  42d6dc:	ebff2448 	bl	3f6804 <_ZNSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS3_EE9push_backERKS3_>
  42d6e0:	e5957004 	ldr	r7, [r5, #4]
  42d6e4:	ed96ba02 	flds	s22, [r6, #8]
  42d6e8:	e5953008 	ldr	r3, [r5, #8]
  42d6ec:	ee0aba89 	fmacs	s22, s21, s18
  42d6f0:	ed968a01 	flds	s16, [r6, #4]
  42d6f4:	ed969a00 	flds	s18, [r6]
  42d6f8:	e1570003 	cmp	r7, r3
  42d6fc:	ee0a9aa8 	fmacs	s18, s21, s17
  42d700:	ee0a8aa9 	fmacs	s16, s21, s19
  42d704:	0a0005df 	beq	42ee88 <_ZN3GPS15_createGeometryERKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS4_EERS7_RS0_INS1_5video6SColorES5_ISC_EERS0_ItS5_ItEE+0x1f88>
  42d708:	e3570000 	cmp	r7, #0	; 0x0
  42d70c:	1d87ba02 	fstsne	s22, [r7, #8]
  42d710:	1d879a00 	fstsne	s18, [r7]
  42d714:	1d878a01 	fstsne	s16, [r7, #4]
  42d718:	15957004 	ldrne	r7, [r5, #4]
  42d71c:	e287700c 	add	r7, r7, #12	; 0xc
  42d720:	e5857004 	str	r7, [r5, #4]
  42d724:	e59d0010 	ldr	r0, [sp, #16]
  42d728:	e28b7008 	add	r7, fp, #8	; 0x8
  42d72c:	e59d102c 	ldr	r1, [sp, #44]
  42d730:	e28b8002 	add	r8, fp, #2	; 0x2
  42d734:	eb009516 	bl	452b94 <_ZNSt6vectorIN6glitch5video6SColorE13GameAllocatorIS2_EE9push_backERKS2_>
  42d738:	e59d0010 	ldr	r0, [sp, #16]
  42d73c:	e59d1028 	ldr	r1, [sp, #40]
  42d740:	e6ff7077 	uxth	r7, r7
  42d744:	eb009512 	bl	452b94 <_ZNSt6vectorIN6glitch5video6SColorE13GameAllocatorIS2_EE9push_backERKS2_>
  42d748:	e59d0010 	ldr	r0, [sp, #16]
  42d74c:	e59d1028 	ldr	r1, [sp, #40]
  42d750:	e6ff8078 	uxth	r8, r8
  42d754:	eb00950e 	bl	452b94 <_ZNSt6vectorIN6glitch5video6SColorE13GameAllocatorIS2_EE9push_backERKS2_>
  42d758:	e59d0010 	ldr	r0, [sp, #16]
  42d75c:	e59d102c 	ldr	r1, [sp, #44]
  42d760:	e28ba009 	add	sl, fp, #9	; 0x9
  42d764:	eb00950a 	bl	452b94 <_ZNSt6vectorIN6glitch5video6SColorE13GameAllocatorIS2_EE9push_backERKS2_>
  42d768:	e59d2014 	ldr	r2, [sp, #20]
  42d76c:	e28d1f5a 	add	r1, sp, #360	; 0x168
  42d770:	e1a00004 	mov	r0, r4
  42d774:	e6ffa07a 	uxth	sl, sl
  42d778:	e28b6006 	add	r6, fp, #6	; 0x6
  42d77c:	e16120b2 	strh	r2, [r1, #-2]!
  42d780:	eb00956b 	bl	452d34 <_ZNSt6vectorIt13GameAllocatorItEE9push_backERKt>
  42d784:	e28d1f5a 	add	r1, sp, #360	; 0x168
  42d788:	e1a00004 	mov	r0, r4
  42d78c:	e161b0b4 	strh	fp, [r1, #-4]!
  42d790:	eb009567 	bl	452d34 <_ZNSt6vectorIt13GameAllocatorItEE9push_backERKt>
  42d794:	e59dc018 	ldr	ip, [sp, #24]
  42d798:	e28d1f5a 	add	r1, sp, #360	; 0x168
  42d79c:	e1a00004 	mov	r0, r4
  42d7a0:	e161c0b6 	strh	ip, [r1, #-6]!
  42d7a4:	eb009562 	bl	452d34 <_ZNSt6vectorIt13GameAllocatorItEE9push_backERKt>
  42d7a8:	e59d2018 	ldr	r2, [sp, #24]
  42d7ac:	e28d1f5a 	add	r1, sp, #360	; 0x168
  42d7b0:	e1a00004 	mov	r0, r4
  42d7b4:	e16120b8 	strh	r2, [r1, #-8]!
  42d7b8:	eb00955d 	bl	452d34 <_ZNSt6vectorIt13GameAllocatorItEE9push_backERKt>
  42d7bc:	e28d1f5a 	add	r1, sp, #360	; 0x168
  42d7c0:	e1a00004 	mov	r0, r4
  42d7c4:	e161b0ba 	strh	fp, [r1, #-10]!
  42d7c8:	eb009559 	bl	452d34 <_ZNSt6vectorIt13GameAllocatorItEE9push_backERKt>
  42d7cc:	e59dc024 	ldr	ip, [sp, #36]
  42d7d0:	e28d1f5a 	add	r1, sp, #360	; 0x168
  42d7d4:	e1a00004 	mov	r0, r4
  42d7d8:	e161c0bc 	strh	ip, [r1, #-12]!
  42d7dc:	eb009554 	bl	452d34 <_ZNSt6vectorIt13GameAllocatorItEE9push_backERKt>
  42d7e0:	e59d2018 	ldr	r2, [sp, #24]
  42d7e4:	e28d1f5a 	add	r1, sp, #360	; 0x168
  42d7e8:	e1a00004 	mov	r0, r4
  42d7ec:	e16120be 	strh	r2, [r1, #-14]!
  42d7f0:	eb00954f 	bl	452d34 <_ZNSt6vectorIt13GameAllocatorItEE9push_backERKt>
  42d7f4:	e59d3024 	ldr	r3, [sp, #36]
  42d7f8:	e28d1f5a 	add	r1, sp, #360	; 0x168
  42d7fc:	e1a00004 	mov	r0, r4
  42d800:	e16131b0 	strh	r3, [r1, #-16]!
  42d804:	eb00954a 	bl	452d34 <_ZNSt6vectorIt13GameAllocatorItEE9push_backERKt>
  42d808:	e28d1f5a 	add	r1, sp, #360	; 0x168
  42d80c:	e1a00004 	mov	r0, r4
  42d810:	e16171b2 	strh	r7, [r1, #-18]!
  42d814:	eb009546 	bl	452d34 <_ZNSt6vectorIt13GameAllocatorItEE9push_backERKt>
  42d818:	e28d1f5a 	add	r1, sp, #360	; 0x168
  42d81c:	e1a00004 	mov	r0, r4
  42d820:	e16171b4 	strh	r7, [r1, #-20]!
  42d824:	eb009542 	bl	452d34 <_ZNSt6vectorIt13GameAllocatorItEE9push_backERKt>
  42d828:	e59dc024 	ldr	ip, [sp, #36]
  42d82c:	e28d1f5a 	add	r1, sp, #360	; 0x168
  42d830:	e1a00004 	mov	r0, r4
  42d834:	e161c1b6 	strh	ip, [r1, #-22]!
  42d838:	eb00953d 	bl	452d34 <_ZNSt6vectorIt13GameAllocatorItEE9push_backERKt>
  42d83c:	e28d1f5a 	add	r1, sp, #360	; 0x168
  42d840:	e1a00004 	mov	r0, r4
  42d844:	e16181b8 	strh	r8, [r1, #-24]!
  42d848:	eb009539 	bl	452d34 <_ZNSt6vectorIt13GameAllocatorItEE9push_backERKt>
  42d84c:	e28d1f5a 	add	r1, sp, #360	; 0x168
  42d850:	e1a00004 	mov	r0, r4
  42d854:	e16171ba 	strh	r7, [r1, #-26]!
  42d858:	eb009535 	bl	452d34 <_ZNSt6vectorIt13GameAllocatorItEE9push_backERKt>
  42d85c:	e28d1f5a 	add	r1, sp, #360	; 0x168
  42d860:	e1a00004 	mov	r0, r4
  42d864:	e16181bc 	strh	r8, [r1, #-28]!
  42d868:	eb009531 	bl	452d34 <_ZNSt6vectorIt13GameAllocatorItEE9push_backERKt>
  42d86c:	e28d1f5a 	add	r1, sp, #360	; 0x168
  42d870:	e1a00004 	mov	r0, r4
  42d874:	e161a1be 	strh	sl, [r1, #-30]!
  42d878:	eb00952d 	bl	452d34 <_ZNSt6vectorIt13GameAllocatorItEE9push_backERKt>
  42d87c:	e28d1f5a 	add	r1, sp, #360	; 0x168
  42d880:	e1a00004 	mov	r0, r4
  42d884:	e161a2b0 	strh	sl, [r1, #-32]!
  42d888:	eb009529 	bl	452d34 <_ZNSt6vectorIt13GameAllocatorItEE9push_backERKt>
  42d88c:	e28d1f5a 	add	r1, sp, #360	; 0x168
  42d890:	e1a00004 	mov	r0, r4
  42d894:	e16182b2 	strh	r8, [r1, #-34]!
  42d898:	eb009525 	bl	452d34 <_ZNSt6vectorIt13GameAllocatorItEE9push_backERKt>
  42d89c:	e28d1f5a 	add	r1, sp, #360	; 0x168
  42d8a0:	e28b3003 	add	r3, fp, #3	; 0x3
  42d8a4:	e1a00004 	mov	r0, r4
  42d8a8:	e16132b4 	strh	r3, [r1, #-36]!
  42d8ac:	e28bb007 	add	fp, fp, #7	; 0x7
  42d8b0:	eb00951f 	bl	452d34 <_ZNSt6vectorIt13GameAllocatorItEE9push_backERKt>
  42d8b4:	e28d1f5a 	add	r1, sp, #360	; 0x168
  42d8b8:	e1a00004 	mov	r0, r4
  42d8bc:	e6ffb07b 	uxth	fp, fp
  42d8c0:	e16162b6 	strh	r6, [r1, #-38]!
  42d8c4:	eb00951a 	bl	452d34 <_ZNSt6vectorIt13GameAllocatorItEE9push_backERKt>
  42d8c8:	e59d2014 	ldr	r2, [sp, #20]
  42d8cc:	e28d1f5a 	add	r1, sp, #360	; 0x168
  42d8d0:	e1a00004 	mov	r0, r4
  42d8d4:	e16122b8 	strh	r2, [r1, #-40]!
  42d8d8:	eb009515 	bl	452d34 <_ZNSt6vectorIt13GameAllocatorItEE9push_backERKt>
  42d8dc:	e28d1f5a 	add	r1, sp, #360	; 0x168
  42d8e0:	e1a00004 	mov	r0, r4
  42d8e4:	e161b2ba 	strh	fp, [r1, #-42]!
  42d8e8:	eb009511 	bl	452d34 <_ZNSt6vectorIt13GameAllocatorItEE9push_backERKt>
  42d8ec:	e28d1f5a 	add	r1, sp, #360	; 0x168
  42d8f0:	e1a00004 	mov	r0, r4
  42d8f4:	e161b2bc 	strh	fp, [r1, #-44]!
  42d8f8:	eb00950d 	bl	452d34 <_ZNSt6vectorIt13GameAllocatorItEE9push_backERKt>
  42d8fc:	e59d2014 	ldr	r2, [sp, #20]
  42d900:	e28d1f5a 	add	r1, sp, #360	; 0x168
  42d904:	e1a00004 	mov	r0, r4
  42d908:	e16122be 	strh	r2, [r1, #-46]!
  42d90c:	eb009508 	bl	452d34 <_ZNSt6vectorIt13GameAllocatorItEE9push_backERKt>
  42d910:	e59d3018 	ldr	r3, [sp, #24]
  42d914:	e28d1f5a 	add	r1, sp, #360	; 0x168
  42d918:	e1a00004 	mov	r0, r4
  42d91c:	e16133b0 	strh	r3, [r1, #-48]!
  42d920:	eb009503 	bl	452d34 <_ZNSt6vectorIt13GameAllocatorItEE9push_backERKt>
  42d924:	e28d1f5a 	add	r1, sp, #360	; 0x168
  42d928:	e1a00004 	mov	r0, r4
  42d92c:	e161b3b2 	strh	fp, [r1, #-50]!
  42d930:	eb0094ff 	bl	452d34 <_ZNSt6vectorIt13GameAllocatorItEE9push_backERKt>
  42d934:	e59dc018 	ldr	ip, [sp, #24]
  42d938:	e28d1f5a 	add	r1, sp, #360	; 0x168
  42d93c:	e1a00004 	mov	r0, r4
  42d940:	e161c3b4 	strh	ip, [r1, #-52]!
  42d944:	eb0094fa 	bl	452d34 <_ZNSt6vectorIt13GameAllocatorItEE9push_backERKt>
  42d948:	e28d1f5a 	add	r1, sp, #360	; 0x168
  42d94c:	e1a00004 	mov	r0, r4
  42d950:	e16173b6 	strh	r7, [r1, #-54]!
  42d954:	eb0094f6 	bl	452d34 <_ZNSt6vectorIt13GameAllocatorItEE9push_backERKt>
  42d958:	e59dc014 	ldr	ip, [sp, #20]
  42d95c:	e6ffb076 	uxth	fp, r6
  42d960:	e59d3030 	ldr	r3, [sp, #48]
  42d964:	e59d0018 	ldr	r0, [sp, #24]
  42d968:	e28c1006 	add	r1, ip, #6	; 0x6
  42d96c:	e59dc024 	ldr	ip, [sp, #36]
  42d970:	e2833001 	add	r3, r3, #1	; 0x1
  42d974:	e58d3030 	str	r3, [sp, #48]
  42d978:	e2802006 	add	r2, r0, #6	; 0x6
  42d97c:	e28c3006 	add	r3, ip, #6	; 0x6
  42d980:	e59d0030 	ldr	r0, [sp, #48]
  42d984:	e59dc034 	ldr	ip, [sp, #52]
  42d988:	e6ff1071 	uxth	r1, r1
  42d98c:	e6ff2072 	uxth	r2, r2
  42d990:	e6ff3073 	uxth	r3, r3
  42d994:	e150000c 	cmp	r0, ip
  42d998:	e59d001c 	ldr	r0, [sp, #28]
  42d99c:	e58d1014 	str	r1, [sp, #20]
  42d9a0:	e280000c 	add	r0, r0, #12	; 0xc
  42d9a4:	e58d2018 	str	r2, [sp, #24]
  42d9a8:	e58d001c 	str	r0, [sp, #28]
  42d9ac:	e58d3024 	str	r3, [sp, #36]
  42d9b0:	1afffe99 	bne	42d41c <_ZN3GPS15_createGeometryERKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS4_EERS7_RS0_INS1_5video6SColorES5_ISC_EERS0_ItS5_ItEE+0x51c>
  42d9b4:	e59d1034 	ldr	r1, [sp, #52]
  42d9b8:	e1a00005 	mov	r0, r5
  42d9bc:	e59d30c8 	ldr	r3, [sp, #200]
  42d9c0:	e2416001 	sub	r6, r1, #1	; 0x1
  42d9c4:	e59d20bc 	ldr	r2, [sp, #188]
  42d9c8:	e0819081 	add	r9, r1, r1, lsl #1
  42d9cc:	e0866086 	add	r6, r6, r6, lsl #1
  42d9d0:	e083c109 	add	ip, r3, r9, lsl #2
  42d9d4:	eddc7a00 	flds	s15, [ip]
  42d9d8:	eeb05a67 	fcpys	s10, s15
  42d9dc:	e1a07106 	lsl	r7, r6, #2
  42d9e0:	e1a08109 	lsl	r8, r9, #2
  42d9e4:	e0821106 	add	r1, r2, r6, lsl #2
  42d9e8:	e0833008 	add	r3, r3, r8
  42d9ec:	ed916a00 	flds	s12, [r1]
  42d9f0:	e0822007 	add	r2, r2, r7
  42d9f4:	edd26a02 	flds	s13, [r2, #8]
  42d9f8:	ee0a5ac6 	fnmacs	s10, s21, s12
  42d9fc:	edd25a01 	flds	s11, [r2, #4]
  42da00:	edcd7a1d 	fsts	s15, [sp, #116]
  42da04:	ed937a01 	flds	s14, [r3, #4]
  42da08:	ed8d7a1e 	fsts	s14, [sp, #120]
  42da0c:	edd37a02 	flds	s15, [r3, #8]
  42da10:	e28d1074 	add	r1, sp, #116	; 0x74
  42da14:	ee0a7ae5 	fnmacs	s14, s21, s11
  42da18:	ed8d5a1d 	fsts	s10, [sp, #116]
  42da1c:	ee4a7ae6 	fnmacs	s15, s21, s13
  42da20:	ed8d7a1e 	fsts	s14, [sp, #120]
  42da24:	edcd7a1f 	fsts	s15, [sp, #124]
  42da28:	ebff2375 	bl	3f6804 <_ZNSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS3_EE9push_backERKS3_>
  42da2c:	e59d30c8 	ldr	r3, [sp, #200]
  42da30:	e1a00005 	mov	r0, r5
  42da34:	e59dc0bc 	ldr	ip, [sp, #188]
  42da38:	e28d1068 	add	r1, sp, #104	; 0x68
  42da3c:	e0832008 	add	r2, r3, r8
  42da40:	e0833109 	add	r3, r3, r9, lsl #2
  42da44:	edd37a00 	flds	s15, [r3]
  42da48:	e08c3007 	add	r3, ip, r7
  42da4c:	e08cc106 	add	ip, ip, r6, lsl #2
  42da50:	edd36a02 	flds	s13, [r3, #8]
  42da54:	ed9c6a00 	flds	s12, [ip]
  42da58:	edd35a01 	flds	s11, [r3, #4]
  42da5c:	edcd7a1a 	fsts	s15, [sp, #104]
  42da60:	ee4a7a46 	fnmacs	s15, s20, s12
  42da64:	ed927a01 	flds	s14, [r2, #4]
  42da68:	ed8d7a1b 	fsts	s14, [sp, #108]
  42da6c:	eeb06a67 	fcpys	s12, s15
  42da70:	edd27a02 	flds	s15, [r2, #8]
  42da74:	ee0a7a65 	fnmacs	s14, s20, s11
  42da78:	ed8d6a1a 	fsts	s12, [sp, #104]
  42da7c:	ee4a7a66 	fnmacs	s15, s20, s13
  42da80:	ed8d7a1b 	fsts	s14, [sp, #108]
  42da84:	edcd7a1c 	fsts	s15, [sp, #112]
  42da88:	ebff235d 	bl	3f6804 <_ZNSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS3_EE9push_backERKS3_>
  42da8c:	e59d30c8 	ldr	r3, [sp, #200]
  42da90:	e1a00005 	mov	r0, r5
  42da94:	e59dc0bc 	ldr	ip, [sp, #188]
  42da98:	e28d105c 	add	r1, sp, #92	; 0x5c
  42da9c:	e0832008 	add	r2, r3, r8
  42daa0:	e0833109 	add	r3, r3, r9, lsl #2
  42daa4:	edd37a00 	flds	s15, [r3]
  42daa8:	e08c3007 	add	r3, ip, r7
  42daac:	e08cc106 	add	ip, ip, r6, lsl #2
  42dab0:	edd35a02 	flds	s11, [r3, #8]
  42dab4:	ed9c6a00 	flds	s12, [ip]
  42dab8:	edd36a01 	flds	s13, [r3, #4]
  42dabc:	edcd7a17 	fsts	s15, [sp, #92]
  42dac0:	ee4a7a06 	fmacs	s15, s20, s12
  42dac4:	ed927a01 	flds	s14, [r2, #4]
  42dac8:	ed8d7a18 	fsts	s14, [sp, #96]
  42dacc:	eeb06a67 	fcpys	s12, s15
  42dad0:	edd27a02 	flds	s15, [r2, #8]
  42dad4:	ee0a7a26 	fmacs	s14, s20, s13
  42dad8:	ed8d6a17 	fsts	s12, [sp, #92]
  42dadc:	ee4a7a25 	fmacs	s15, s20, s11
  42dae0:	ed8d7a18 	fsts	s14, [sp, #96]
  42dae4:	edcd7a19 	fsts	s15, [sp, #100]
  42dae8:	ebff2345 	bl	3f6804 <_ZNSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS3_EE9push_backERKS3_>
  42daec:	e59d30c8 	ldr	r3, [sp, #200]
  42daf0:	e1a00005 	mov	r0, r5
  42daf4:	e59d20bc 	ldr	r2, [sp, #188]
  42daf8:	e28d1050 	add	r1, sp, #80	; 0x50
  42dafc:	e0838008 	add	r8, r3, r8
  42db00:	e0833109 	add	r3, r3, r9, lsl #2
  42db04:	e0827007 	add	r7, r2, r7
  42db08:	edd37a00 	flds	s15, [r3]
  42db0c:	edd75a02 	flds	s11, [r7, #8]
  42db10:	edd76a01 	flds	s13, [r7, #4]
  42db14:	e0822106 	add	r2, r2, r6, lsl #2
  42db18:	ed926a00 	flds	s12, [r2]
  42db1c:	edcd7a14 	fsts	s15, [sp, #80]
  42db20:	ee4a7a86 	fmacs	s15, s21, s12
  42db24:	ed987a01 	flds	s14, [r8, #4]
  42db28:	ed8d7a15 	fsts	s14, [sp, #84]
  42db2c:	e1a05086 	lsl	r5, r6, #1
  42db30:	e2866001 	add	r6, r6, #1	; 0x1
  42db34:	e6ff5075 	uxth	r5, r5
  42db38:	e1a06086 	lsl	r6, r6, #1
  42db3c:	e2857005 	add	r7, r5, #5	; 0x5
  42db40:	e6ff6076 	uxth	r6, r6
  42db44:	e6ff7077 	uxth	r7, r7
  42db48:	eeb06a67 	fcpys	s12, s15
  42db4c:	edd87a02 	flds	s15, [r8, #8]
  42db50:	e2858001 	add	r8, r5, #1	; 0x1
  42db54:	e6ff8078 	uxth	r8, r8
  42db58:	ee4a7aa5 	fmacs	s15, s21, s11
  42db5c:	ed8d6a14 	fsts	s12, [sp, #80]
  42db60:	ee0a7aa6 	fmacs	s14, s21, s13
  42db64:	edcd7a16 	fsts	s15, [sp, #88]
  42db68:	ed8d7a15 	fsts	s14, [sp, #84]
  42db6c:	ebff2324 	bl	3f6804 <_ZNSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS3_EE9push_backERKS3_>
  42db70:	e59d0010 	ldr	r0, [sp, #16]
  42db74:	e59d102c 	ldr	r1, [sp, #44]
  42db78:	eb009405 	bl	452b94 <_ZNSt6vectorIN6glitch5video6SColorE13GameAllocatorIS2_EE9push_backERKS2_>
  42db7c:	e59d0010 	ldr	r0, [sp, #16]
  42db80:	e59d1028 	ldr	r1, [sp, #40]
  42db84:	eb009402 	bl	452b94 <_ZNSt6vectorIN6glitch5video6SColorE13GameAllocatorIS2_EE9push_backERKS2_>
  42db88:	e59d0010 	ldr	r0, [sp, #16]
  42db8c:	e59d1028 	ldr	r1, [sp, #40]
  42db90:	eb0093ff 	bl	452b94 <_ZNSt6vectorIN6glitch5video6SColorE13GameAllocatorIS2_EE9push_backERKS2_>
  42db94:	e59d0010 	ldr	r0, [sp, #16]
  42db98:	e59d102c 	ldr	r1, [sp, #44]
  42db9c:	eb0093fc 	bl	452b94 <_ZNSt6vectorIN6glitch5video6SColorE13GameAllocatorIS2_EE9push_backERKS2_>
  42dba0:	e28d1f5a 	add	r1, sp, #360	; 0x168
  42dba4:	e2853004 	add	r3, r5, #4	; 0x4
  42dba8:	e1a00004 	mov	r0, r4
  42dbac:	e16136be 	strh	r3, [r1, #-110]!
  42dbb0:	eb00945f 	bl	452d34 <_ZNSt6vectorIt13GameAllocatorItEE9push_backERKt>
  42dbb4:	e28d1f5a 	add	r1, sp, #360	; 0x168
  42dbb8:	e1a00004 	mov	r0, r4
  42dbbc:	e16157b0 	strh	r5, [r1, #-112]!
  42dbc0:	eb00945b 	bl	452d34 <_ZNSt6vectorIt13GameAllocatorItEE9push_backERKt>
  42dbc4:	e28d1f5a 	add	r1, sp, #360	; 0x168
  42dbc8:	e1a00004 	mov	r0, r4
  42dbcc:	e16177b2 	strh	r7, [r1, #-114]!
  42dbd0:	eb009457 	bl	452d34 <_ZNSt6vectorIt13GameAllocatorItEE9push_backERKt>
  42dbd4:	e28d1f5a 	add	r1, sp, #360	; 0x168
  42dbd8:	e1a00004 	mov	r0, r4
  42dbdc:	e16177b4 	strh	r7, [r1, #-116]!
  42dbe0:	eb009453 	bl	452d34 <_ZNSt6vectorIt13GameAllocatorItEE9push_backERKt>
  42dbe4:	e28d1f5a 	add	r1, sp, #360	; 0x168
  42dbe8:	e1a00004 	mov	r0, r4
  42dbec:	e16157b6 	strh	r5, [r1, #-118]!
  42dbf0:	eb00944f 	bl	452d34 <_ZNSt6vectorIt13GameAllocatorItEE9push_backERKt>
  42dbf4:	e28d1f5a 	add	r1, sp, #360	; 0x168
  42dbf8:	e1a00004 	mov	r0, r4
  42dbfc:	e16187b8 	strh	r8, [r1, #-120]!
  42dc00:	eb00944b 	bl	452d34 <_ZNSt6vectorIt13GameAllocatorItEE9push_backERKt>
  42dc04:	e28d1f5a 	add	r1, sp, #360	; 0x168
  42dc08:	e1a00004 	mov	r0, r4
  42dc0c:	e16177ba 	strh	r7, [r1, #-122]!
  42dc10:	e1a07089 	lsl	r7, r9, #1
  42dc14:	eb009446 	bl	452d34 <_ZNSt6vectorIt13GameAllocatorItEE9push_backERKt>
  42dc18:	e28d1f5a 	add	r1, sp, #360	; 0x168
  42dc1c:	e1a00004 	mov	r0, r4
  42dc20:	e6ff7077 	uxth	r7, r7
  42dc24:	e16187bc 	strh	r8, [r1, #-124]!
  42dc28:	eb009441 	bl	452d34 <_ZNSt6vectorIt13GameAllocatorItEE9push_backERKt>
  42dc2c:	e28d1f5a 	add	r1, sp, #360	; 0x168
  42dc30:	e1a00004 	mov	r0, r4
  42dc34:	e16177be 	strh	r7, [r1, #-126]!
  42dc38:	eb00943d 	bl	452d34 <_ZNSt6vectorIt13GameAllocatorItEE9push_backERKt>
  42dc3c:	e28d1f5a 	add	r1, sp, #360	; 0x168
  42dc40:	e1a00004 	mov	r0, r4
  42dc44:	e16178b0 	strh	r7, [r1, #-128]!
  42dc48:	eb009439 	bl	452d34 <_ZNSt6vectorIt13GameAllocatorItEE9push_backERKt>
  42dc4c:	e28d1f5a 	add	r1, sp, #360	; 0x168
  42dc50:	e1a00004 	mov	r0, r4
  42dc54:	e16188b2 	strh	r8, [r1, #-130]!
  42dc58:	eb009435 	bl	452d34 <_ZNSt6vectorIt13GameAllocatorItEE9push_backERKt>
  42dc5c:	e28d1f5a 	add	r1, sp, #360	; 0x168
  42dc60:	e1a00004 	mov	r0, r4
  42dc64:	e16168b4 	strh	r6, [r1, #-132]!
  42dc68:	eb009431 	bl	452d34 <_ZNSt6vectorIt13GameAllocatorItEE9push_backERKt>
  42dc6c:	e28d1f5a 	add	r1, sp, #360	; 0x168
  42dc70:	e1a00004 	mov	r0, r4
  42dc74:	e16178b6 	strh	r7, [r1, #-134]!
  42dc78:	e2857007 	add	r7, r5, #7	; 0x7
  42dc7c:	eb00942c 	bl	452d34 <_ZNSt6vectorIt13GameAllocatorItEE9push_backERKt>
  42dc80:	e28d1f5a 	add	r1, sp, #360	; 0x168
  42dc84:	e1a00004 	mov	r0, r4
  42dc88:	e6ff7077 	uxth	r7, r7
  42dc8c:	e16168b8 	strh	r6, [r1, #-136]!
  42dc90:	e2855003 	add	r5, r5, #3	; 0x3
  42dc94:	eb009426 	bl	452d34 <_ZNSt6vectorIt13GameAllocatorItEE9push_backERKt>
  42dc98:	e28d1f5a 	add	r1, sp, #360	; 0x168
  42dc9c:	e1a00004 	mov	r0, r4
  42dca0:	e16178ba 	strh	r7, [r1, #-138]!
  42dca4:	eb009422 	bl	452d34 <_ZNSt6vectorIt13GameAllocatorItEE9push_backERKt>
  42dca8:	e28d1f5a 	add	r1, sp, #360	; 0x168
  42dcac:	e1a00004 	mov	r0, r4
  42dcb0:	e16178bc 	strh	r7, [r1, #-140]!
  42dcb4:	eb00941e 	bl	452d34 <_ZNSt6vectorIt13GameAllocatorItEE9push_backERKt>
  42dcb8:	e28d1f5a 	add	r1, sp, #360	; 0x168
  42dcbc:	e1a00004 	mov	r0, r4
  42dcc0:	e16168be 	strh	r6, [r1, #-142]!
  42dcc4:	eb00941a 	bl	452d34 <_ZNSt6vectorIt13GameAllocatorItEE9push_backERKt>
  42dcc8:	e28d1f5a 	add	r1, sp, #360	; 0x168
  42dccc:	e1a00004 	mov	r0, r4
  42dcd0:	e16159b0 	strh	r5, [r1, #-144]!
  42dcd4:	eb009416 	bl	452d34 <_ZNSt6vectorIt13GameAllocatorItEE9push_backERKt>
  42dcd8:	e59d00bc 	ldr	r0, [sp, #188]
  42dcdc:	e3500000 	cmp	r0, #0	; 0x0
  42dce0:	0a000001 	beq	42dcec <_ZN3GPS15_createGeometryERKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS4_EERS7_RS0_INS1_5video6SColorES5_ISC_EERS0_ItS5_ItEE+0xdec>
  42dce4:	e3a01000 	mov	r1, #0	; 0x0
  42dce8:	ebfd79a4 	bl	38c380 <_Z10CustomFreePvi>
  42dcec:	e59d00c8 	ldr	r0, [sp, #200]
  42dcf0:	e3500000 	cmp	r0, #0	; 0x0
  42dcf4:	0a000001 	beq	42dd00 <_ZN3GPS15_createGeometryERKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS4_EERS7_RS0_INS1_5video6SColorES5_ISC_EERS0_ItS5_ItEE+0xe00>
  42dcf8:	e3a01000 	mov	r1, #0	; 0x0
  42dcfc:	ebfd799f 	bl	38c380 <_Z10CustomFreePvi>
  42dd00:	e28ddf5b 	add	sp, sp, #364	; 0x16c
  42dd04:	ecbd8b0a 	vldmia	sp!, {d8-d12}
  42dd08:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  42dd0c:	eef79a00 	fconsts	s19, #112
  42dd10:	e2499001 	sub	r9, r9, #1	; 0x1
  42dd14:	e58d9034 	str	r9, [sp, #52]
  42dd18:	e30aaaab 	movw	sl, #43691	; 0xaaab
  42dd1c:	e51f9b1c 	ldr	r9, [pc, #-2844]	; 42d208 <_ZN3GPS15_createGeometryERKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS4_EERS7_RS0_INS1_5video6SColorES5_ISC_EERS0_ItS5_ItEE+0x308>
  42dd20:	e34aaaaa 	movt	sl, #43690	; 0xaaaa
  42dd24:	e30abaab 	movw	fp, #43691	; 0xaaab
  42dd28:	e3a03000 	mov	r3, #0	; 0x0
  42dd2c:	e08f9009 	add	r9, pc, r9
  42dd30:	e342baaa 	movt	fp, #10922	; 0x2aaa
  42dd34:	e58db01c 	str	fp, [sp, #28]
  42dd38:	e1a0b009 	mov	fp, r9
  42dd3c:	e1a0900a 	mov	r9, sl
  42dd40:	e59da034 	ldr	sl, [sp, #52]
  42dd44:	e1a02003 	mov	r2, r3
  42dd48:	e5cd30d4 	strb	r3, [sp, #212]
  42dd4c:	e5cd30d5 	strb	r3, [sp, #213]
  42dd50:	e1a08003 	mov	r8, r3
  42dd54:	e5cd30d6 	strb	r3, [sp, #214]
  42dd58:	ed9f9a93 	flds	s18, [pc, #588]
  42dd5c:	e5cd30d7 	strb	r3, [sp, #215]
  42dd60:	e58d30bc 	str	r3, [sp, #188]
  42dd64:	e58d30c0 	str	r3, [sp, #192]
  42dd68:	e58d30c4 	str	r3, [sp, #196]
  42dd6c:	e28d30bc 	add	r3, sp, #188	; 0xbc
  42dd70:	e58d3018 	str	r3, [sp, #24]
  42dd74:	e158000a 	cmp	r8, sl
  42dd78:	aafffd26 	bge	42d218 <_ZN3GPS15_createGeometryERKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS4_EERS7_RS0_INS1_5video6SColorES5_ISC_EERS0_ItS5_ItEE+0x318>
  42dd7c:	e59d30c8 	ldr	r3, [sp, #200]
  42dd80:	e282700c 	add	r7, r2, #12	; 0xc
  42dd84:	e2888001 	add	r8, r8, #1	; 0x1
  42dd88:	e0830007 	add	r0, r3, r7
  42dd8c:	e0831002 	add	r1, r3, r2
  42dd90:	ed908a01 	flds	s16, [r0, #4]
  42dd94:	edd17a01 	flds	s15, [r1, #4]
  42dd98:	ee388a67 	fsubs	s16, s16, s15
  42dd9c:	ed916a00 	flds	s12, [r1]
  42dda0:	edd08a00 	flds	s17, [r0]
  42dda4:	edd06a02 	flds	s13, [r0, #8]
  42dda8:	ed917a02 	flds	s14, [r1, #8]
  42ddac:	ee687a08 	fmuls	s15, s16, s16
  42ddb0:	ee788ac6 	fsubs	s17, s17, s12
  42ddb4:	ee487aa8 	fmacs	s15, s17, s17
  42ddb8:	ee367ac7 	fsubs	s14, s13, s14
  42ddbc:	ee477a07 	fmacs	s15, s14, s14
  42ddc0:	eef57a40 	fcmpzs	s15
  42ddc4:	eef1fa10 	fmstat
  42ddc8:	1a00000d 	bne	42de04 <_ZN3GPS15_createGeometryERKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS4_EERS7_RS0_INS1_5video6SColorES5_ISC_EERS0_ItS5_ItEE+0xf04>
  42ddcc:	e59d60c0 	ldr	r6, [sp, #192]
  42ddd0:	eeb18a48 	fnegs	s16, s16
  42ddd4:	e59d30c4 	ldr	r3, [sp, #196]
  42ddd8:	e1560003 	cmp	r6, r3
  42dddc:	0a000017 	beq	42de40 <_ZN3GPS15_createGeometryERKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS4_EERS7_RS0_INS1_5video6SColorES5_ISC_EERS0_ItS5_ItEE+0xf40>
  42dde0:	e3560000 	cmp	r6, #0	; 0x0
  42dde4:	1d868a00 	fstsne	s16, [r6]
  42dde8:	1dc68a01 	fstsne	s17, [r6, #4]
  42ddec:	1d869a02 	fstsne	s18, [r6, #8]
  42ddf0:	159d60c0 	ldrne	r6, [sp, #192]
  42ddf4:	e1a02007 	mov	r2, r7
  42ddf8:	e286600c 	add	r6, r6, #12	; 0xc
  42ddfc:	e58d60c0 	str	r6, [sp, #192]
  42de00:	eaffffdb 	b	42dd74 <_ZN3GPS15_createGeometryERKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS4_EERS7_RS0_INS1_5video6SColorES5_ISC_EERS0_ItS5_ItEE+0xe74>
  42de04:	eeb17ae7 	fsqrts	s14, s15
  42de08:	eeb47a47 	fcmps	s14, s14
  42de0c:	eef1fa10 	fmstat
  42de10:	0a000002 	beq	42de20 <_ZN3GPS15_createGeometryERKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS4_EERS7_RS0_INS1_5video6SColorES5_ISC_EERS0_ItS5_ItEE+0xf20>
  42de14:	ee170a90 	fmrs	r0, s15
  42de18:	ebfd0a82 	bl	370828 <_ZN3glf11GlobalsBaseD1Ev-0xd20>
  42de1c:	ee070a10 	fmsr	s14, r0
  42de20:	eec97a87 	fdivs	s15, s19, s14
  42de24:	e59d60c0 	ldr	r6, [sp, #192]
  42de28:	e59d30c4 	ldr	r3, [sp, #196]
  42de2c:	e1560003 	cmp	r6, r3
  42de30:	ee288a27 	fmuls	s16, s16, s15
  42de34:	ee688aa7 	fmuls	s17, s17, s15
  42de38:	eeb18a48 	fnegs	s16, s16
  42de3c:	1affffe7 	bne	42dde0 <_ZN3GPS15_createGeometryERKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS4_EERS7_RS0_INS1_5video6SColorES5_ISC_EERS0_ItS5_ItEE+0xee0>
  42de40:	e1a0200b 	mov	r2, fp
  42de44:	e59d0018 	ldr	r0, [sp, #24]
  42de48:	e3a01001 	mov	r1, #1	; 0x1
  42de4c:	ebff7923 	bl	40c2e0 <_ZNKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS3_EE12_M_check_lenEjPKc>
  42de50:	e59d20bc 	ldr	r2, [sp, #188]
  42de54:	e0622006 	rsb	r2, r2, r6
  42de58:	e1a02142 	asr	r2, r2, #2
  42de5c:	e0020299 	mul	r2, r9, r2
  42de60:	e2503000 	subs	r3, r0, #0	; 0x0
  42de64:	01a0c003 	moveq	ip, r3
  42de68:	1a000584 	bne	42f480 <_ZN3GPS15_createGeometryERKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS4_EERS7_RS0_INS1_5video6SColorES5_ISC_EERS0_ItS5_ItEE+0x2580>
  42de6c:	e3a0000c 	mov	r0, #12	; 0xc
  42de70:	e0020290 	mul	r2, r0, r2
  42de74:	e09c1002 	adds	r1, ip, r2
  42de78:	1e180a10 	fmrsne	r0, s16
  42de7c:	178c0002 	strne	r0, [ip, r2]
  42de80:	1dc18a01 	fstsne	s17, [r1, #4]
  42de84:	1d819a02 	fstsne	s18, [r1, #8]
  42de88:	e59d00bc 	ldr	r0, [sp, #188]
  42de8c:	e1560000 	cmp	r6, r0
  42de90:	01a0200c 	moveq	r2, ip
  42de94:	0a000016 	beq	42def4 <_ZN3GPS15_createGeometryERKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS4_EERS7_RS0_INS1_5video6SColorES5_ISC_EERS0_ItS5_ItEE+0xff4>
  42de98:	e1a01000 	mov	r1, r0
  42de9c:	e1a0200c 	mov	r2, ip
  42dea0:	e3520000 	cmp	r2, #0	; 0x0
  42dea4:	0a000005 	beq	42dec0 <_ZN3GPS15_createGeometryERKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS4_EERS7_RS0_INS1_5video6SColorES5_ISC_EERS0_ItS5_ItEE+0xfc0>
  42dea8:	edd17a00 	flds	s15, [r1]
  42deac:	edc27a00 	fsts	s15, [r2]
  42deb0:	edd17a01 	flds	s15, [r1, #4]
  42deb4:	edc27a01 	fsts	s15, [r2, #4]
  42deb8:	edd17a02 	flds	s15, [r1, #8]
  42debc:	edc27a02 	fsts	s15, [r2, #8]
  42dec0:	e281100c 	add	r1, r1, #12	; 0xc
  42dec4:	e282200c 	add	r2, r2, #12	; 0xc
  42dec8:	e1510006 	cmp	r1, r6
  42decc:	1afffff3 	bne	42dea0 <_ZN3GPS15_createGeometryERKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS4_EERS7_RS0_INS1_5video6SColorES5_ISC_EERS0_ItS5_ItEE+0xfa0>
  42ded0:	e280200c 	add	r2, r0, #12	; 0xc
  42ded4:	e59d101c 	ldr	r1, [sp, #28]
  42ded8:	e0622006 	rsb	r2, r2, r6
  42dedc:	e3a0000c 	mov	r0, #12	; 0xc
  42dee0:	e1a02122 	lsr	r2, r2, #2
  42dee4:	e0020291 	mul	r2, r1, r2
  42dee8:	e3c22103 	bic	r2, r2, #-1073741824	; 0xc0000000
  42deec:	e2822001 	add	r2, r2, #1	; 0x1
  42def0:	e022c290 	mla	r2, r0, r2, ip
  42def4:	e59d00c0 	ldr	r0, [sp, #192]
  42def8:	e282200c 	add	r2, r2, #12	; 0xc
  42defc:	e58d2024 	str	r2, [sp, #36]
  42df00:	e1560000 	cmp	r6, r0
  42df04:	0a000017 	beq	42df68 <_ZN3GPS15_createGeometryERKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS4_EERS7_RS0_INS1_5video6SColorES5_ISC_EERS0_ItS5_ItEE+0x1068>
  42df08:	e1a01006 	mov	r1, r6
  42df0c:	e3520000 	cmp	r2, #0	; 0x0
  42df10:	0a000005 	beq	42df2c <_ZN3GPS15_createGeometryERKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS4_EERS7_RS0_INS1_5video6SColorES5_ISC_EERS0_ItS5_ItEE+0x102c>
  42df14:	edd17a00 	flds	s15, [r1]
  42df18:	edc27a00 	fsts	s15, [r2]
  42df1c:	edd17a01 	flds	s15, [r1, #4]
  42df20:	edc27a01 	fsts	s15, [r2, #4]
  42df24:	edd17a02 	flds	s15, [r1, #8]
  42df28:	edc27a02 	fsts	s15, [r2, #8]
  42df2c:	e281100c 	add	r1, r1, #12	; 0xc
  42df30:	e282200c 	add	r2, r2, #12	; 0xc
  42df34:	e1500001 	cmp	r0, r1
  42df38:	1afffff3 	bne	42df0c <_ZN3GPS15_createGeometryERKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS4_EERS7_RS0_INS1_5video6SColorES5_ISC_EERS0_ItS5_ItEE+0x100c>
  42df3c:	e286600c 	add	r6, r6, #12	; 0xc
  42df40:	e59d101c 	ldr	r1, [sp, #28]
  42df44:	e0662000 	rsb	r2, r6, r0
  42df48:	e3a0000c 	mov	r0, #12	; 0xc
  42df4c:	e1a02122 	lsr	r2, r2, #2
  42df50:	e0020291 	mul	r2, r1, r2
  42df54:	e59d1024 	ldr	r1, [sp, #36]
  42df58:	e3c22103 	bic	r2, r2, #-1073741824	; 0xc0000000
  42df5c:	e2822001 	add	r2, r2, #1	; 0x1
  42df60:	e0211290 	mla	r1, r0, r2, r1
  42df64:	e58d1024 	str	r1, [sp, #36]
  42df68:	e59d00bc 	ldr	r0, [sp, #188]
  42df6c:	e3500000 	cmp	r0, #0	; 0x0
  42df70:	0a000005 	beq	42df8c <_ZN3GPS15_createGeometryERKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS4_EERS7_RS0_INS1_5video6SColorES5_ISC_EERS0_ItS5_ItEE+0x108c>
  42df74:	e3a01000 	mov	r1, #0	; 0x0
  42df78:	e58d3008 	str	r3, [sp, #8]
  42df7c:	e58dc004 	str	ip, [sp, #4]
  42df80:	ebfd78fe 	bl	38c380 <_Z10CustomFreePvi>
  42df84:	e59dc004 	ldr	ip, [sp, #4]
  42df88:	e59d3008 	ldr	r3, [sp, #8]
  42df8c:	e3a0200c 	mov	r2, #12	; 0xc
  42df90:	e59d0024 	ldr	r0, [sp, #36]
  42df94:	e58dc0bc 	str	ip, [sp, #188]
  42df98:	e023c392 	mla	r3, r2, r3, ip
  42df9c:	e58d00c0 	str	r0, [sp, #192]
  42dfa0:	e1a02007 	mov	r2, r7
  42dfa4:	e58d30c4 	str	r3, [sp, #196]
  42dfa8:	eaffff71 	b	42dd74 <_ZN3GPS15_createGeometryERKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS4_EERS7_RS0_INS1_5video6SColorES5_ISC_EERS0_ItS5_ItEE+0xe74>
  42dfac:	00000000 	.word	0x00000000
  42dfb0:	008fb60c 	.word	0x008fb60c
  42dfb4:	008fb1a0 	.word	0x008fb1a0
  42dfb8:	008fb008 	.word	0x008fb008
  42dfbc:	e5950004 	ldr	r0, [r5, #4]
  42dfc0:	e089100c 	add	r1, r9, ip
  42dfc4:	e58d0020 	str	r0, [sp, #32]
  42dfc8:	edd86a01 	flds	s13, [r8, #4]
  42dfcc:	e595a008 	ldr	sl, [r5, #8]
  42dfd0:	edd87a02 	flds	s15, [r8, #8]
  42dfd4:	ed917a00 	flds	s14, [r1]
  42dfd8:	ed96ba00 	flds	s22, [r6]
  42dfdc:	e150000a 	cmp	r0, sl
  42dfe0:	edd6ba01 	flds	s23, [r6, #4]
  42dfe4:	ed968a02 	flds	s16, [r6, #8]
  42dfe8:	ee4aba26 	fmacs	s23, s20, s13
  42dfec:	ee0aba07 	fmacs	s22, s20, s14
  42dff0:	ee0a8a27 	fmacs	s16, s20, s15
  42dff4:	0a000221 	beq	42e880 <_ZN3GPS15_createGeometryERKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS4_EERS7_RS0_INS1_5video6SColorES5_ISC_EERS0_ItS5_ItEE+0x1980>
  42dff8:	e3500000 	cmp	r0, #0	; 0x0
  42dffc:	01a03000 	moveq	r3, r0
  42e000:	159d2020 	ldrne	r2, [sp, #32]
  42e004:	1d828a02 	fstsne	s16, [r2, #8]
  42e008:	1d82ba00 	fstsne	s22, [r2]
  42e00c:	1dc2ba01 	fstsne	s23, [r2, #4]
  42e010:	1595a008 	ldrne	sl, [r5, #8]
  42e014:	15953004 	ldrne	r3, [r5, #4]
  42e018:	e283300c 	add	r3, r3, #12	; 0xc
  42e01c:	e5853004 	str	r3, [r5, #4]
  42e020:	e15a0003 	cmp	sl, r3
  42e024:	e08cc009 	add	ip, ip, r9
  42e028:	edd87a02 	flds	s15, [r8, #8]
  42e02c:	eddc6a00 	flds	s13, [ip]
  42e030:	ed987a01 	flds	s14, [r8, #4]
  42e034:	ed96ba00 	flds	s22, [r6]
  42e038:	edd6ba01 	flds	s23, [r6, #4]
  42e03c:	ed968a02 	flds	s16, [r6, #8]
  42e040:	ee0abaa6 	fmacs	s22, s21, s13
  42e044:	ee4aba87 	fmacs	s23, s21, s14
  42e048:	ee0a8aa7 	fmacs	s16, s21, s15
  42e04c:	0a0001af 	beq	42e710 <_ZN3GPS15_createGeometryERKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS4_EERS7_RS0_INS1_5video6SColorES5_ISC_EERS0_ItS5_ItEE+0x1810>
  42e050:	e3530000 	cmp	r3, #0	; 0x0
  42e054:	1d838a02 	fstsne	s16, [r3, #8]
  42e058:	1d83ba00 	fstsne	s22, [r3]
  42e05c:	1dc3ba01 	fstsne	s23, [r3, #4]
  42e060:	15953004 	ldrne	r3, [r5, #4]
  42e064:	e283300c 	add	r3, r3, #12	; 0xc
  42e068:	e5853004 	str	r3, [r5, #4]
  42e06c:	e59d0010 	ldr	r0, [sp, #16]
  42e070:	e59d1028 	ldr	r1, [sp, #40]
  42e074:	eb0092c6 	bl	452b94 <_ZNSt6vectorIN6glitch5video6SColorE13GameAllocatorIS2_EE9push_backERKS2_>
  42e078:	e59d0010 	ldr	r0, [sp, #16]
  42e07c:	e59d102c 	ldr	r1, [sp, #44]
  42e080:	eb0092c3 	bl	452b94 <_ZNSt6vectorIN6glitch5video6SColorE13GameAllocatorIS2_EE9push_backERKS2_>
  42e084:	e9950600 	ldmib	r5, {r9, sl}
  42e088:	ed96ba00 	flds	s22, [r6]
  42e08c:	edd6ba01 	flds	s23, [r6, #4]
  42e090:	ed968a02 	flds	s16, [r6, #8]
  42e094:	e159000a 	cmp	r9, sl
  42e098:	ee0abae8 	fnmacs	s22, s21, s17
  42e09c:	ee4abae9 	fnmacs	s23, s21, s19
  42e0a0:	ee0a8ac9 	fnmacs	s16, s21, s18
  42e0a4:	0a00013f 	beq	42e5a8 <_ZN3GPS15_createGeometryERKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS4_EERS7_RS0_INS1_5video6SColorES5_ISC_EERS0_ItS5_ItEE+0x16a8>
  42e0a8:	e3590000 	cmp	r9, #0	; 0x0
  42e0ac:	1d898a02 	fstsne	s16, [r9, #8]
  42e0b0:	1d89ba00 	fstsne	s22, [r9]
  42e0b4:	1dc9ba01 	fstsne	s23, [r9, #4]
  42e0b8:	1595a008 	ldrne	sl, [r5, #8]
  42e0bc:	01a08009 	moveq	r8, r9
  42e0c0:	15958004 	ldrne	r8, [r5, #4]
  42e0c4:	e288800c 	add	r8, r8, #12	; 0xc
  42e0c8:	e5858004 	str	r8, [r5, #4]
  42e0cc:	e15a0008 	cmp	sl, r8
  42e0d0:	ed96ba00 	flds	s22, [r6]
  42e0d4:	ed968a02 	flds	s16, [r6, #8]
  42e0d8:	ee0aba68 	fnmacs	s22, s20, s17
  42e0dc:	edd68a01 	flds	s17, [r6, #4]
  42e0e0:	ee0a8a49 	fnmacs	s16, s20, s18
  42e0e4:	ee4a8a69 	fnmacs	s17, s20, s19
  42e0e8:	0a0000d1 	beq	42e434 <_ZN3GPS15_createGeometryERKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS4_EERS7_RS0_INS1_5video6SColorES5_ISC_EERS0_ItS5_ItEE+0x1534>
  42e0ec:	e3580000 	cmp	r8, #0	; 0x0
  42e0f0:	1d888a02 	fstsne	s16, [r8, #8]
  42e0f4:	1d88ba00 	fstsne	s22, [r8]
  42e0f8:	1dc88a01 	fstsne	s17, [r8, #4]
  42e0fc:	1595a008 	ldrne	sl, [r5, #8]
  42e100:	15958004 	ldrne	r8, [r5, #4]
  42e104:	e288800c 	add	r8, r8, #12	; 0xc
  42e108:	e5858004 	str	r8, [r5, #4]
  42e10c:	e158000a 	cmp	r8, sl
  42e110:	edd76a00 	flds	s13, [r7]
  42e114:	ed977a01 	flds	s14, [r7, #4]
  42e118:	edd77a02 	flds	s15, [r7, #8]
  42e11c:	edd68a00 	flds	s17, [r6]
  42e120:	ed969a01 	flds	s18, [r6, #4]
  42e124:	ed968a02 	flds	s16, [r6, #8]
  42e128:	ee4a8a26 	fmacs	s17, s20, s13
  42e12c:	ee0a9a07 	fmacs	s18, s20, s14
  42e130:	ee0a8a27 	fmacs	s16, s20, s15
  42e134:	0a00028f 	beq	42eb78 <_ZN3GPS15_createGeometryERKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS4_EERS7_RS0_INS1_5video6SColorES5_ISC_EERS0_ItS5_ItEE+0x1c78>
  42e138:	e3580000 	cmp	r8, #0	; 0x0
  42e13c:	1d888a02 	fstsne	s16, [r8, #8]
  42e140:	1dc88a00 	fstsne	s17, [r8]
  42e144:	1d889a01 	fstsne	s18, [r8, #4]
  42e148:	1595a008 	ldrne	sl, [r5, #8]
  42e14c:	01a09008 	moveq	r9, r8
  42e150:	15959004 	ldrne	r9, [r5, #4]
  42e154:	e289900c 	add	r9, r9, #12	; 0xc
  42e158:	e5859004 	str	r9, [r5, #4]
  42e15c:	e159000a 	cmp	r9, sl
  42e160:	edd77a02 	flds	s15, [r7, #8]
  42e164:	ed969a02 	flds	s18, [r6, #8]
  42e168:	ed977a00 	flds	s14, [r7]
  42e16c:	ee0a9aa7 	fmacs	s18, s21, s15
  42e170:	edd68a00 	flds	s17, [r6]
  42e174:	edd77a01 	flds	s15, [r7, #4]
  42e178:	ed968a01 	flds	s16, [r6, #4]
  42e17c:	ee4a8a87 	fmacs	s17, s21, s14
  42e180:	ee0a8aa7 	fmacs	s16, s21, s15
  42e184:	0a000224 	beq	42ea1c <_ZN3GPS15_createGeometryERKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS4_EERS7_RS0_INS1_5video6SColorES5_ISC_EERS0_ItS5_ItEE+0x1b1c>
  42e188:	e3590000 	cmp	r9, #0	; 0x0
  42e18c:	1d899a02 	fstsne	s18, [r9, #8]
  42e190:	1dc98a00 	fstsne	s17, [r9]
  42e194:	1d898a01 	fstsne	s16, [r9, #4]
  42e198:	15959004 	ldrne	r9, [r5, #4]
  42e19c:	e289900c 	add	r9, r9, #12	; 0xc
  42e1a0:	e5859004 	str	r9, [r5, #4]
  42e1a4:	e59d0010 	ldr	r0, [sp, #16]
  42e1a8:	e28b6006 	add	r6, fp, #6	; 0x6
  42e1ac:	e59d102c 	ldr	r1, [sp, #44]
  42e1b0:	e28b7007 	add	r7, fp, #7	; 0x7
  42e1b4:	eb009276 	bl	452b94 <_ZNSt6vectorIN6glitch5video6SColorE13GameAllocatorIS2_EE9push_backERKS2_>
  42e1b8:	e59d0010 	ldr	r0, [sp, #16]
  42e1bc:	e59d1028 	ldr	r1, [sp, #40]
  42e1c0:	e6ff7077 	uxth	r7, r7
  42e1c4:	eb009272 	bl	452b94 <_ZNSt6vectorIN6glitch5video6SColorE13GameAllocatorIS2_EE9push_backERKS2_>
  42e1c8:	e59d0010 	ldr	r0, [sp, #16]
  42e1cc:	e59d1028 	ldr	r1, [sp, #40]
  42e1d0:	e28b8002 	add	r8, fp, #2	; 0x2
  42e1d4:	eb00926e 	bl	452b94 <_ZNSt6vectorIN6glitch5video6SColorE13GameAllocatorIS2_EE9push_backERKS2_>
  42e1d8:	e59d0010 	ldr	r0, [sp, #16]
  42e1dc:	e59d102c 	ldr	r1, [sp, #44]
  42e1e0:	e6ff8078 	uxth	r8, r8
  42e1e4:	eb00926a 	bl	452b94 <_ZNSt6vectorIN6glitch5video6SColorE13GameAllocatorIS2_EE9push_backERKS2_>
  42e1e8:	e28d1f5a 	add	r1, sp, #360	; 0x168
  42e1ec:	e1a00004 	mov	r0, r4
  42e1f0:	e16163b8 	strh	r6, [r1, #-56]!
  42e1f4:	eb0092ce 	bl	452d34 <_ZNSt6vectorIt13GameAllocatorItEE9push_backERKt>
  42e1f8:	e28d1f5a 	add	r1, sp, #360	; 0x168
  42e1fc:	e1a00004 	mov	r0, r4
  42e200:	e161b3ba 	strh	fp, [r1, #-58]!
  42e204:	eb0092ca 	bl	452d34 <_ZNSt6vectorIt13GameAllocatorItEE9push_backERKt>
  42e208:	e28d1f5a 	add	r1, sp, #360	; 0x168
  42e20c:	e1a00004 	mov	r0, r4
  42e210:	e16173bc 	strh	r7, [r1, #-60]!
  42e214:	eb0092c6 	bl	452d34 <_ZNSt6vectorIt13GameAllocatorItEE9push_backERKt>
  42e218:	e28d1f5a 	add	r1, sp, #360	; 0x168
  42e21c:	e1a00004 	mov	r0, r4
  42e220:	e16173be 	strh	r7, [r1, #-62]!
  42e224:	eb0092c2 	bl	452d34 <_ZNSt6vectorIt13GameAllocatorItEE9push_backERKt>
  42e228:	e28d1f5a 	add	r1, sp, #360	; 0x168
  42e22c:	e1a00004 	mov	r0, r4
  42e230:	e161b4b0 	strh	fp, [r1, #-64]!
  42e234:	eb0092be 	bl	452d34 <_ZNSt6vectorIt13GameAllocatorItEE9push_backERKt>
  42e238:	e59d2024 	ldr	r2, [sp, #36]
  42e23c:	e28d1f5a 	add	r1, sp, #360	; 0x168
  42e240:	e1a00004 	mov	r0, r4
  42e244:	e16124b2 	strh	r2, [r1, #-66]!
  42e248:	eb0092b9 	bl	452d34 <_ZNSt6vectorIt13GameAllocatorItEE9push_backERKt>
  42e24c:	e28d1f5a 	add	r1, sp, #360	; 0x168
  42e250:	e1a00004 	mov	r0, r4
  42e254:	e16174b4 	strh	r7, [r1, #-68]!
  42e258:	eb0092b5 	bl	452d34 <_ZNSt6vectorIt13GameAllocatorItEE9push_backERKt>
  42e25c:	e59d3024 	ldr	r3, [sp, #36]
  42e260:	e28d1f5a 	add	r1, sp, #360	; 0x168
  42e264:	e1a00004 	mov	r0, r4
  42e268:	e16134b6 	strh	r3, [r1, #-70]!
  42e26c:	eb0092b0 	bl	452d34 <_ZNSt6vectorIt13GameAllocatorItEE9push_backERKt>
  42e270:	e59dc014 	ldr	ip, [sp, #20]
  42e274:	e28d1f5a 	add	r1, sp, #360	; 0x168
  42e278:	e1a00004 	mov	r0, r4
  42e27c:	e161c4b8 	strh	ip, [r1, #-72]!
  42e280:	eb0092ab 	bl	452d34 <_ZNSt6vectorIt13GameAllocatorItEE9push_backERKt>
  42e284:	e59d2014 	ldr	r2, [sp, #20]
  42e288:	e28d1f5a 	add	r1, sp, #360	; 0x168
  42e28c:	e1a00004 	mov	r0, r4
  42e290:	e16124ba 	strh	r2, [r1, #-74]!
  42e294:	eb0092a6 	bl	452d34 <_ZNSt6vectorIt13GameAllocatorItEE9push_backERKt>
  42e298:	e59d3024 	ldr	r3, [sp, #36]
  42e29c:	e28d1f5a 	add	r1, sp, #360	; 0x168
  42e2a0:	e1a00004 	mov	r0, r4
  42e2a4:	e16134bc 	strh	r3, [r1, #-76]!
  42e2a8:	eb0092a1 	bl	452d34 <_ZNSt6vectorIt13GameAllocatorItEE9push_backERKt>
  42e2ac:	e28d1f5a 	add	r1, sp, #360	; 0x168
  42e2b0:	e1a00004 	mov	r0, r4
  42e2b4:	e16184be 	strh	r8, [r1, #-78]!
  42e2b8:	eb00929d 	bl	452d34 <_ZNSt6vectorIt13GameAllocatorItEE9push_backERKt>
  42e2bc:	e59dc014 	ldr	ip, [sp, #20]
  42e2c0:	e28d1f5a 	add	r1, sp, #360	; 0x168
  42e2c4:	e1a00004 	mov	r0, r4
  42e2c8:	e161c5b0 	strh	ip, [r1, #-80]!
  42e2cc:	eb009298 	bl	452d34 <_ZNSt6vectorIt13GameAllocatorItEE9push_backERKt>
  42e2d0:	e28d1f5a 	add	r1, sp, #360	; 0x168
  42e2d4:	e1a00004 	mov	r0, r4
  42e2d8:	e16185b2 	strh	r8, [r1, #-82]!
  42e2dc:	eb009294 	bl	452d34 <_ZNSt6vectorIt13GameAllocatorItEE9push_backERKt>
  42e2e0:	e59d2018 	ldr	r2, [sp, #24]
  42e2e4:	e28d1f5a 	add	r1, sp, #360	; 0x168
  42e2e8:	e1a00004 	mov	r0, r4
  42e2ec:	e16125b4 	strh	r2, [r1, #-84]!
  42e2f0:	eb00928f 	bl	452d34 <_ZNSt6vectorIt13GameAllocatorItEE9push_backERKt>
  42e2f4:	e59d3018 	ldr	r3, [sp, #24]
  42e2f8:	e28d1f5a 	add	r1, sp, #360	; 0x168
  42e2fc:	e1a00004 	mov	r0, r4
  42e300:	e16135b6 	strh	r3, [r1, #-86]!
  42e304:	eb00928a 	bl	452d34 <_ZNSt6vectorIt13GameAllocatorItEE9push_backERKt>
  42e308:	e28d1f5a 	add	r1, sp, #360	; 0x168
  42e30c:	e1a00004 	mov	r0, r4
  42e310:	e16185b8 	strh	r8, [r1, #-88]!
  42e314:	eb009286 	bl	452d34 <_ZNSt6vectorIt13GameAllocatorItEE9push_backERKt>
  42e318:	e28d1f5a 	add	r1, sp, #360	; 0x168
  42e31c:	e28b3003 	add	r3, fp, #3	; 0x3
  42e320:	e1a00004 	mov	r0, r4
  42e324:	e16135ba 	strh	r3, [r1, #-90]!
  42e328:	eb009281 	bl	452d34 <_ZNSt6vectorIt13GameAllocatorItEE9push_backERKt>
  42e32c:	e28d1f5a 	add	r1, sp, #360	; 0x168
  42e330:	e1a00004 	mov	r0, r4
  42e334:	e16175bc 	strh	r7, [r1, #-92]!
  42e338:	e28b7008 	add	r7, fp, #8	; 0x8
  42e33c:	eb00927c 	bl	452d34 <_ZNSt6vectorIt13GameAllocatorItEE9push_backERKt>
  42e340:	e59dc014 	ldr	ip, [sp, #20]
  42e344:	e28d1f5a 	add	r1, sp, #360	; 0x168
  42e348:	e1a00004 	mov	r0, r4
  42e34c:	e6ff7077 	uxth	r7, r7
  42e350:	e28bb009 	add	fp, fp, #9	; 0x9
  42e354:	e161c5be 	strh	ip, [r1, #-94]!
  42e358:	eb009275 	bl	452d34 <_ZNSt6vectorIt13GameAllocatorItEE9push_backERKt>
  42e35c:	e28d1f5a 	add	r1, sp, #360	; 0x168
  42e360:	e1a00004 	mov	r0, r4
  42e364:	e6ffb07b 	uxth	fp, fp
  42e368:	e16176b0 	strh	r7, [r1, #-96]!
  42e36c:	eb009270 	bl	452d34 <_ZNSt6vectorIt13GameAllocatorItEE9push_backERKt>
  42e370:	e28d1f5a 	add	r1, sp, #360	; 0x168
  42e374:	e1a00004 	mov	r0, r4
  42e378:	e16176b2 	strh	r7, [r1, #-98]!
  42e37c:	eb00926c 	bl	452d34 <_ZNSt6vectorIt13GameAllocatorItEE9push_backERKt>
  42e380:	e59d2014 	ldr	r2, [sp, #20]
  42e384:	e28d1f5a 	add	r1, sp, #360	; 0x168
  42e388:	e1a00004 	mov	r0, r4
  42e38c:	e16126b4 	strh	r2, [r1, #-100]!
  42e390:	eb009267 	bl	452d34 <_ZNSt6vectorIt13GameAllocatorItEE9push_backERKt>
  42e394:	e28d1f5a 	add	r1, sp, #360	; 0x168
  42e398:	e1a00004 	mov	r0, r4
  42e39c:	e161b6b6 	strh	fp, [r1, #-102]!
  42e3a0:	eb009263 	bl	452d34 <_ZNSt6vectorIt13GameAllocatorItEE9push_backERKt>
  42e3a4:	e28d1f5a 	add	r1, sp, #360	; 0x168
  42e3a8:	e1a00004 	mov	r0, r4
  42e3ac:	e161b6b8 	strh	fp, [r1, #-104]!
  42e3b0:	eb00925f 	bl	452d34 <_ZNSt6vectorIt13GameAllocatorItEE9push_backERKt>
  42e3b4:	e59dc014 	ldr	ip, [sp, #20]
  42e3b8:	e28d1f5a 	add	r1, sp, #360	; 0x168
  42e3bc:	e1a00004 	mov	r0, r4
  42e3c0:	e161c6ba 	strh	ip, [r1, #-106]!
  42e3c4:	eb00925a 	bl	452d34 <_ZNSt6vectorIt13GameAllocatorItEE9push_backERKt>
  42e3c8:	e59d2018 	ldr	r2, [sp, #24]
  42e3cc:	e28d1f5a 	add	r1, sp, #360	; 0x168
  42e3d0:	e1a00004 	mov	r0, r4
  42e3d4:	e16126bc 	strh	r2, [r1, #-108]!
  42e3d8:	eb009255 	bl	452d34 <_ZNSt6vectorIt13GameAllocatorItEE9push_backERKt>
  42e3dc:	eafffd5d 	b	42d958 <_ZN3GPS15_createGeometryERKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS4_EERS7_RS0_INS1_5video6SColorES5_ISC_EERS0_ItS5_ItEE+0xa58>
  42e3e0:	eef14ae7 	fsqrts	s9, s15
  42e3e4:	eef44a64 	fcmps	s9, s9
  42e3e8:	eef1fa10 	fmstat
  42e3ec:	0a00000a 	beq	42e41c <_ZN3GPS15_createGeometryERKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS4_EERS7_RS0_INS1_5video6SColorES5_ISC_EERS0_ItS5_ItEE+0x151c>
  42e3f0:	ee170a90 	fmrs	r0, s15
  42e3f4:	e58dc004 	str	ip, [sp, #4]
  42e3f8:	ebfd090a 	bl	370828 <_ZN3glf11GlobalsBaseD1Ev-0xd20>
  42e3fc:	e59dc004 	ldr	ip, [sp, #4]
  42e400:	ed985a01 	flds	s10, [r8, #4]
  42e404:	ed986a02 	flds	s12, [r8, #8]
  42e408:	edd76a00 	flds	s13, [r7]
  42e40c:	ed977a01 	flds	s14, [r7, #4]
  42e410:	ee040a90 	fmsr	s9, r0
  42e414:	e089000c 	add	r0, r9, ip
  42e418:	edd05a00 	flds	s11, [r0]
  42e41c:	eef77a00 	fconsts	s15, #112
  42e420:	eec77aa4 	fdivs	s15, s15, s9
  42e424:	ee299a27 	fmuls	s18, s18, s15
  42e428:	ee688aa7 	fmuls	s17, s17, s15
  42e42c:	ee699aa7 	fmuls	s19, s19, s15
  42e430:	eafffc0f 	b	42d474 <_ZN3GPS15_createGeometryERKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS4_EERS7_RS0_INS1_5video6SColorES5_ISC_EERS0_ItS5_ItEE+0x574>
  42e434:	e59d2044 	ldr	r2, [sp, #68]
  42e438:	e1a00005 	mov	r0, r5
  42e43c:	e3a01001 	mov	r1, #1	; 0x1
  42e440:	ebff77a6 	bl	40c2e0 <_ZNKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS3_EE12_M_check_lenEjPKc>
  42e444:	e5953000 	ldr	r3, [r5]
  42e448:	e30a2aab 	movw	r2, #43691	; 0xaaab
  42e44c:	e063300a 	rsb	r3, r3, sl
  42e450:	e34a2aaa 	movt	r2, #43690	; 0xaaaa
  42e454:	e1a03143 	asr	r3, r3, #2
  42e458:	e0090392 	mul	r9, r2, r3
  42e45c:	e250c000 	subs	ip, r0, #0	; 0x0
  42e460:	058dc020 	streq	ip, [sp, #32]
  42e464:	1a000427 	bne	42f508 <_ZN3GPS15_createGeometryERKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS4_EERS7_RS0_INS1_5video6SColorES5_ISC_EERS0_ItS5_ItEE+0x2608>
  42e468:	e3a0300c 	mov	r3, #12	; 0xc
  42e46c:	e59d2020 	ldr	r2, [sp, #32]
  42e470:	e0090993 	mul	r9, r3, r9
  42e474:	e0923009 	adds	r3, r2, r9
  42e478:	1e1b0a10 	fmrsne	r0, s22
  42e47c:	17820009 	strne	r0, [r2, r9]
  42e480:	1d838a02 	fstsne	s16, [r3, #8]
  42e484:	1dc38a01 	fstsne	s17, [r3, #4]
  42e488:	e5951000 	ldr	r1, [r5]
  42e48c:	e151000a 	cmp	r1, sl
  42e490:	059d3020 	ldreq	r3, [sp, #32]
  42e494:	0a000018 	beq	42e4fc <_ZN3GPS15_createGeometryERKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS4_EERS7_RS0_INS1_5video6SColorES5_ISC_EERS0_ItS5_ItEE+0x15fc>
  42e498:	e59d2020 	ldr	r2, [sp, #32]
  42e49c:	e1a03001 	mov	r3, r1
  42e4a0:	e3520000 	cmp	r2, #0	; 0x0
  42e4a4:	0a000005 	beq	42e4c0 <_ZN3GPS15_createGeometryERKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS4_EERS7_RS0_INS1_5video6SColorES5_ISC_EERS0_ItS5_ItEE+0x15c0>
  42e4a8:	edd37a00 	flds	s15, [r3]
  42e4ac:	edc27a00 	fsts	s15, [r2]
  42e4b0:	edd37a01 	flds	s15, [r3, #4]
  42e4b4:	edc27a01 	fsts	s15, [r2, #4]
  42e4b8:	edd37a02 	flds	s15, [r3, #8]
  42e4bc:	edc27a02 	fsts	s15, [r2, #8]
  42e4c0:	e283300c 	add	r3, r3, #12	; 0xc
  42e4c4:	e282200c 	add	r2, r2, #12	; 0xc
  42e4c8:	e1530008 	cmp	r3, r8
  42e4cc:	1afffff3 	bne	42e4a0 <_ZN3GPS15_createGeometryERKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS4_EERS7_RS0_INS1_5video6SColorES5_ISC_EERS0_ItS5_ItEE+0x15a0>
  42e4d0:	e281100c 	add	r1, r1, #12	; 0xc
  42e4d4:	e30a2aab 	movw	r2, #43691	; 0xaaab
  42e4d8:	e0613003 	rsb	r3, r1, r3
  42e4dc:	e3422aaa 	movt	r2, #10922	; 0x2aaa
  42e4e0:	e59d1020 	ldr	r1, [sp, #32]
  42e4e4:	e1a03123 	lsr	r3, r3, #2
  42e4e8:	e0030392 	mul	r3, r2, r3
  42e4ec:	e3c33103 	bic	r3, r3, #-1073741824	; 0xc0000000
  42e4f0:	e2832001 	add	r2, r3, #1	; 0x1
  42e4f4:	e3a0300c 	mov	r3, #12	; 0xc
  42e4f8:	e0231293 	mla	r3, r3, r2, r1
  42e4fc:	e5951004 	ldr	r1, [r5, #4]
  42e500:	e283800c 	add	r8, r3, #12	; 0xc
  42e504:	e151000a 	cmp	r1, sl
  42e508:	0a000017 	beq	42e56c <_ZN3GPS15_createGeometryERKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS4_EERS7_RS0_INS1_5video6SColorES5_ISC_EERS0_ItS5_ItEE+0x166c>
  42e50c:	e1a0300a 	mov	r3, sl
  42e510:	e1a02008 	mov	r2, r8
  42e514:	e3520000 	cmp	r2, #0	; 0x0
  42e518:	0a000005 	beq	42e534 <_ZN3GPS15_createGeometryERKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS4_EERS7_RS0_INS1_5video6SColorES5_ISC_EERS0_ItS5_ItEE+0x1634>
  42e51c:	edd37a00 	flds	s15, [r3]
  42e520:	edc27a00 	fsts	s15, [r2]
  42e524:	edd37a01 	flds	s15, [r3, #4]
  42e528:	edc27a01 	fsts	s15, [r2, #4]
  42e52c:	edd37a02 	flds	s15, [r3, #8]
  42e530:	edc27a02 	fsts	s15, [r2, #8]
  42e534:	e283300c 	add	r3, r3, #12	; 0xc
  42e538:	e282200c 	add	r2, r2, #12	; 0xc
  42e53c:	e1510003 	cmp	r1, r3
  42e540:	1afffff3 	bne	42e514 <_ZN3GPS15_createGeometryERKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS4_EERS7_RS0_INS1_5video6SColorES5_ISC_EERS0_ItS5_ItEE+0x1614>
  42e544:	e28a300c 	add	r3, sl, #12	; 0xc
  42e548:	e30a2aab 	movw	r2, #43691	; 0xaaab
  42e54c:	e0633001 	rsb	r3, r3, r1
  42e550:	e3422aaa 	movt	r2, #10922	; 0x2aaa
  42e554:	e1a03123 	lsr	r3, r3, #2
  42e558:	e0030392 	mul	r3, r2, r3
  42e55c:	e3c33103 	bic	r3, r3, #-1073741824	; 0xc0000000
  42e560:	e2832001 	add	r2, r3, #1	; 0x1
  42e564:	e3a0300c 	mov	r3, #12	; 0xc
  42e568:	e0288293 	mla	r8, r3, r2, r8
  42e56c:	e5950000 	ldr	r0, [r5]
  42e570:	e3500000 	cmp	r0, #0	; 0x0
  42e574:	0a000003 	beq	42e588 <_ZN3GPS15_createGeometryERKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS4_EERS7_RS0_INS1_5video6SColorES5_ISC_EERS0_ItS5_ItEE+0x1688>
  42e578:	e3a01000 	mov	r1, #0	; 0x0
  42e57c:	e58dc004 	str	ip, [sp, #4]
  42e580:	ebfd777e 	bl	38c380 <_Z10CustomFreePvi>
  42e584:	e59dc004 	ldr	ip, [sp, #4]
  42e588:	e59d2020 	ldr	r2, [sp, #32]
  42e58c:	e3a0300c 	mov	r3, #12	; 0xc
  42e590:	e5858004 	str	r8, [r5, #4]
  42e594:	e0232c93 	mla	r3, r3, ip, r2
  42e598:	e5852000 	str	r2, [r5]
  42e59c:	e1a0a003 	mov	sl, r3
  42e5a0:	e5853008 	str	r3, [r5, #8]
  42e5a4:	eafffed8 	b	42e10c <_ZN3GPS15_createGeometryERKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS4_EERS7_RS0_INS1_5video6SColorES5_ISC_EERS0_ItS5_ItEE+0x120c>
  42e5a8:	e59d2048 	ldr	r2, [sp, #72]
  42e5ac:	e1a00005 	mov	r0, r5
  42e5b0:	e3a01001 	mov	r1, #1	; 0x1
  42e5b4:	ebff7749 	bl	40c2e0 <_ZNKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS3_EE12_M_check_lenEjPKc>
  42e5b8:	e5953000 	ldr	r3, [r5]
  42e5bc:	e30a2aab 	movw	r2, #43691	; 0xaaab
  42e5c0:	e0633009 	rsb	r3, r3, r9
  42e5c4:	e34a2aaa 	movt	r2, #43690	; 0xaaaa
  42e5c8:	e1a03143 	asr	r3, r3, #2
  42e5cc:	e0080392 	mul	r8, r2, r3
  42e5d0:	e250a000 	subs	sl, r0, #0	; 0x0
  42e5d4:	01a0c00a 	moveq	ip, sl
  42e5d8:	1a0003f3 	bne	42f5ac <_ZN3GPS15_createGeometryERKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS4_EERS7_RS0_INS1_5video6SColorES5_ISC_EERS0_ItS5_ItEE+0x26ac>
  42e5dc:	e3a0300c 	mov	r3, #12	; 0xc
  42e5e0:	e0080893 	mul	r8, r3, r8
  42e5e4:	e09c3008 	adds	r3, ip, r8
  42e5e8:	1e1b1a10 	fmrsne	r1, s22
  42e5ec:	178c1008 	strne	r1, [ip, r8]
  42e5f0:	1d838a02 	fstsne	s16, [r3, #8]
  42e5f4:	1dc3ba01 	fstsne	s23, [r3, #4]
  42e5f8:	e5951000 	ldr	r1, [r5]
  42e5fc:	e1590001 	cmp	r9, r1
  42e600:	01a0300c 	moveq	r3, ip
  42e604:	0a000017 	beq	42e668 <_ZN3GPS15_createGeometryERKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS4_EERS7_RS0_INS1_5video6SColorES5_ISC_EERS0_ItS5_ItEE+0x1768>
  42e608:	e1a02001 	mov	r2, r1
  42e60c:	e1a0300c 	mov	r3, ip
  42e610:	e3530000 	cmp	r3, #0	; 0x0
  42e614:	0a000005 	beq	42e630 <_ZN3GPS15_createGeometryERKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS4_EERS7_RS0_INS1_5video6SColorES5_ISC_EERS0_ItS5_ItEE+0x1730>
  42e618:	edd27a00 	flds	s15, [r2]
  42e61c:	edc37a00 	fsts	s15, [r3]
  42e620:	edd27a01 	flds	s15, [r2, #4]
  42e624:	edc37a01 	fsts	s15, [r3, #4]
  42e628:	edd27a02 	flds	s15, [r2, #8]
  42e62c:	edc37a02 	fsts	s15, [r3, #8]
  42e630:	e282200c 	add	r2, r2, #12	; 0xc
  42e634:	e283300c 	add	r3, r3, #12	; 0xc
  42e638:	e1590002 	cmp	r9, r2
  42e63c:	1afffff3 	bne	42e610 <_ZN3GPS15_createGeometryERKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS4_EERS7_RS0_INS1_5video6SColorES5_ISC_EERS0_ItS5_ItEE+0x1710>
  42e640:	e281300c 	add	r3, r1, #12	; 0xc
  42e644:	e30a2aab 	movw	r2, #43691	; 0xaaab
  42e648:	e0633009 	rsb	r3, r3, r9
  42e64c:	e3422aaa 	movt	r2, #10922	; 0x2aaa
  42e650:	e1a03123 	lsr	r3, r3, #2
  42e654:	e0030392 	mul	r3, r2, r3
  42e658:	e3c33103 	bic	r3, r3, #-1073741824	; 0xc0000000
  42e65c:	e2832001 	add	r2, r3, #1	; 0x1
  42e660:	e3a0300c 	mov	r3, #12	; 0xc
  42e664:	e023c293 	mla	r3, r3, r2, ip
  42e668:	e5951004 	ldr	r1, [r5, #4]
  42e66c:	e283800c 	add	r8, r3, #12	; 0xc
  42e670:	e1590001 	cmp	r9, r1
  42e674:	0a000017 	beq	42e6d8 <_ZN3GPS15_createGeometryERKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS4_EERS7_RS0_INS1_5video6SColorES5_ISC_EERS0_ItS5_ItEE+0x17d8>
  42e678:	e1a03009 	mov	r3, r9
  42e67c:	e1a02008 	mov	r2, r8
  42e680:	e3520000 	cmp	r2, #0	; 0x0
  42e684:	0a000005 	beq	42e6a0 <_ZN3GPS15_createGeometryERKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS4_EERS7_RS0_INS1_5video6SColorES5_ISC_EERS0_ItS5_ItEE+0x17a0>
  42e688:	edd37a00 	flds	s15, [r3]
  42e68c:	edc27a00 	fsts	s15, [r2]
  42e690:	edd37a01 	flds	s15, [r3, #4]
  42e694:	edc27a01 	fsts	s15, [r2, #4]
  42e698:	edd37a02 	flds	s15, [r3, #8]
  42e69c:	edc27a02 	fsts	s15, [r2, #8]
  42e6a0:	e283300c 	add	r3, r3, #12	; 0xc
  42e6a4:	e282200c 	add	r2, r2, #12	; 0xc
  42e6a8:	e1510003 	cmp	r1, r3
  42e6ac:	1afffff3 	bne	42e680 <_ZN3GPS15_createGeometryERKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS4_EERS7_RS0_INS1_5video6SColorES5_ISC_EERS0_ItS5_ItEE+0x1780>
  42e6b0:	e289300c 	add	r3, r9, #12	; 0xc
  42e6b4:	e30a2aab 	movw	r2, #43691	; 0xaaab
  42e6b8:	e0633001 	rsb	r3, r3, r1
  42e6bc:	e3422aaa 	movt	r2, #10922	; 0x2aaa
  42e6c0:	e1a03123 	lsr	r3, r3, #2
  42e6c4:	e0030392 	mul	r3, r2, r3
  42e6c8:	e3c33103 	bic	r3, r3, #-1073741824	; 0xc0000000
  42e6cc:	e2832001 	add	r2, r3, #1	; 0x1
  42e6d0:	e3a0300c 	mov	r3, #12	; 0xc
  42e6d4:	e0288293 	mla	r8, r3, r2, r8
  42e6d8:	e5950000 	ldr	r0, [r5]
  42e6dc:	e3500000 	cmp	r0, #0	; 0x0
  42e6e0:	0a000003 	beq	42e6f4 <_ZN3GPS15_createGeometryERKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS4_EERS7_RS0_INS1_5video6SColorES5_ISC_EERS0_ItS5_ItEE+0x17f4>
  42e6e4:	e3a01000 	mov	r1, #0	; 0x0
  42e6e8:	e58dc004 	str	ip, [sp, #4]
  42e6ec:	ebfd7723 	bl	38c380 <_Z10CustomFreePvi>
  42e6f0:	e59dc004 	ldr	ip, [sp, #4]
  42e6f4:	e3a0300c 	mov	r3, #12	; 0xc
  42e6f8:	e585c000 	str	ip, [r5]
  42e6fc:	e5858004 	str	r8, [r5, #4]
  42e700:	e023ca93 	mla	r3, r3, sl, ip
  42e704:	e1a0a003 	mov	sl, r3
  42e708:	e5853008 	str	r3, [r5, #8]
  42e70c:	eafffe6e 	b	42e0cc <_ZN3GPS15_createGeometryERKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS4_EERS7_RS0_INS1_5video6SColorES5_ISC_EERS0_ItS5_ItEE+0x11cc>
  42e710:	e59dc04c 	ldr	ip, [sp, #76]
  42e714:	e3a01001 	mov	r1, #1	; 0x1
  42e718:	e1a00005 	mov	r0, r5
  42e71c:	e58d3008 	str	r3, [sp, #8]
  42e720:	e08f200c 	add	r2, pc, ip
  42e724:	ebff76ed 	bl	40c2e0 <_ZNKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS3_EE12_M_check_lenEjPKc>
  42e728:	e5952000 	ldr	r2, [r5]
  42e72c:	e30a1aab 	movw	r1, #43691	; 0xaaab
  42e730:	e59d3008 	ldr	r3, [sp, #8]
  42e734:	e062200a 	rsb	r2, r2, sl
  42e738:	e34a1aaa 	movt	r1, #43690	; 0xaaaa
  42e73c:	e1a02142 	asr	r2, r2, #2
  42e740:	e0080291 	mul	r8, r1, r2
  42e744:	e2509000 	subs	r9, r0, #0	; 0x0
  42e748:	01a0c009 	moveq	ip, r9
  42e74c:	1a000379 	bne	42f538 <_ZN3GPS15_createGeometryERKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS4_EERS7_RS0_INS1_5video6SColorES5_ISC_EERS0_ItS5_ItEE+0x2638>
  42e750:	e3a0200c 	mov	r2, #12	; 0xc
  42e754:	e0080892 	mul	r8, r2, r8
  42e758:	e09c2008 	adds	r2, ip, r8
  42e75c:	1e1b0a10 	fmrsne	r0, s22
  42e760:	178c0008 	strne	r0, [ip, r8]
  42e764:	1d828a02 	fstsne	s16, [r2, #8]
  42e768:	1dc2ba01 	fstsne	s23, [r2, #4]
  42e76c:	e5950000 	ldr	r0, [r5]
  42e770:	e150000a 	cmp	r0, sl
  42e774:	01a0300c 	moveq	r3, ip
  42e778:	0a000017 	beq	42e7dc <_ZN3GPS15_createGeometryERKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS4_EERS7_RS0_INS1_5video6SColorES5_ISC_EERS0_ItS5_ItEE+0x18dc>
  42e77c:	e1a02000 	mov	r2, r0
  42e780:	e1a0100c 	mov	r1, ip
  42e784:	e3510000 	cmp	r1, #0	; 0x0
  42e788:	0a000005 	beq	42e7a4 <_ZN3GPS15_createGeometryERKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS4_EERS7_RS0_INS1_5video6SColorES5_ISC_EERS0_ItS5_ItEE+0x18a4>
  42e78c:	edd27a00 	flds	s15, [r2]
  42e790:	edc17a00 	fsts	s15, [r1]
  42e794:	edd27a01 	flds	s15, [r2, #4]
  42e798:	edc17a01 	fsts	s15, [r1, #4]
  42e79c:	edd27a02 	flds	s15, [r2, #8]
  42e7a0:	edc17a02 	fsts	s15, [r1, #8]
  42e7a4:	e282200c 	add	r2, r2, #12	; 0xc
  42e7a8:	e281100c 	add	r1, r1, #12	; 0xc
  42e7ac:	e1520003 	cmp	r2, r3
  42e7b0:	1afffff3 	bne	42e784 <_ZN3GPS15_createGeometryERKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS4_EERS7_RS0_INS1_5video6SColorES5_ISC_EERS0_ItS5_ItEE+0x1884>
  42e7b4:	e280300c 	add	r3, r0, #12	; 0xc
  42e7b8:	e30a1aab 	movw	r1, #43691	; 0xaaab
  42e7bc:	e0633002 	rsb	r3, r3, r2
  42e7c0:	e3421aaa 	movt	r1, #10922	; 0x2aaa
  42e7c4:	e1a03123 	lsr	r3, r3, #2
  42e7c8:	e0030391 	mul	r3, r1, r3
  42e7cc:	e3c33103 	bic	r3, r3, #-1073741824	; 0xc0000000
  42e7d0:	e2832001 	add	r2, r3, #1	; 0x1
  42e7d4:	e3a0300c 	mov	r3, #12	; 0xc
  42e7d8:	e023c293 	mla	r3, r3, r2, ip
  42e7dc:	e5951004 	ldr	r1, [r5, #4]
  42e7e0:	e283800c 	add	r8, r3, #12	; 0xc
  42e7e4:	e151000a 	cmp	r1, sl
  42e7e8:	0a000017 	beq	42e84c <_ZN3GPS15_createGeometryERKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS4_EERS7_RS0_INS1_5video6SColorES5_ISC_EERS0_ItS5_ItEE+0x194c>
  42e7ec:	e1a0200a 	mov	r2, sl
  42e7f0:	e1a03008 	mov	r3, r8
  42e7f4:	e3530000 	cmp	r3, #0	; 0x0
  42e7f8:	0a000005 	beq	42e814 <_ZN3GPS15_createGeometryERKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS4_EERS7_RS0_INS1_5video6SColorES5_ISC_EERS0_ItS5_ItEE+0x1914>
  42e7fc:	edd27a00 	flds	s15, [r2]
  42e800:	edc37a00 	fsts	s15, [r3]
  42e804:	edd27a01 	flds	s15, [r2, #4]
  42e808:	edc37a01 	fsts	s15, [r3, #4]
  42e80c:	edd27a02 	flds	s15, [r2, #8]
  42e810:	edc37a02 	fsts	s15, [r3, #8]
  42e814:	e282200c 	add	r2, r2, #12	; 0xc
  42e818:	e283300c 	add	r3, r3, #12	; 0xc
  42e81c:	e1510002 	cmp	r1, r2
  42e820:	1afffff3 	bne	42e7f4 <_ZN3GPS15_createGeometryERKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS4_EERS7_RS0_INS1_5video6SColorES5_ISC_EERS0_ItS5_ItEE+0x18f4>
  42e824:	e28a300c 	add	r3, sl, #12	; 0xc
  42e828:	e30a2aab 	movw	r2, #43691	; 0xaaab
  42e82c:	e0633001 	rsb	r3, r3, r1
  42e830:	e3422aaa 	movt	r2, #10922	; 0x2aaa
  42e834:	e1a03123 	lsr	r3, r3, #2
  42e838:	e0030392 	mul	r3, r2, r3
  42e83c:	e3c33103 	bic	r3, r3, #-1073741824	; 0xc0000000
  42e840:	e2832001 	add	r2, r3, #1	; 0x1
  42e844:	e3a0300c 	mov	r3, #12	; 0xc
  42e848:	e0288293 	mla	r8, r3, r2, r8
  42e84c:	e5950000 	ldr	r0, [r5]
  42e850:	e3500000 	cmp	r0, #0	; 0x0
  42e854:	0a000003 	beq	42e868 <_ZN3GPS15_createGeometryERKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS4_EERS7_RS0_INS1_5video6SColorES5_ISC_EERS0_ItS5_ItEE+0x1968>
  42e858:	e3a01000 	mov	r1, #0	; 0x0
  42e85c:	e58dc004 	str	ip, [sp, #4]
  42e860:	ebfd76c6 	bl	38c380 <_Z10CustomFreePvi>
  42e864:	e59dc004 	ldr	ip, [sp, #4]
  42e868:	e3a0300c 	mov	r3, #12	; 0xc
  42e86c:	e5858004 	str	r8, [r5, #4]
  42e870:	e585c000 	str	ip, [r5]
  42e874:	e023c993 	mla	r3, r3, r9, ip
  42e878:	e5853008 	str	r3, [r5, #8]
  42e87c:	eafffdfa 	b	42e06c <_ZN3GPS15_createGeometryERKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS4_EERS7_RS0_INS1_5video6SColorES5_ISC_EERS0_ItS5_ItEE+0x116c>
  42e880:	e51f28d8 	ldr	r2, [pc, #-2264]	; 42dfb0 <_ZN3GPS15_createGeometryERKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS4_EERS7_RS0_INS1_5video6SColorES5_ISC_EERS0_ItS5_ItEE+0x10b0>
  42e884:	e3a01001 	mov	r1, #1	; 0x1
  42e888:	e1a00005 	mov	r0, r5
  42e88c:	e58dc004 	str	ip, [sp, #4]
  42e890:	e08f2002 	add	r2, pc, r2
  42e894:	ebff7691 	bl	40c2e0 <_ZNKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS3_EE12_M_check_lenEjPKc>
  42e898:	e5953000 	ldr	r3, [r5]
  42e89c:	e59d1020 	ldr	r1, [sp, #32]
  42e8a0:	e30a2aab 	movw	r2, #43691	; 0xaaab
  42e8a4:	e34a2aaa 	movt	r2, #43690	; 0xaaaa
  42e8a8:	e59dc004 	ldr	ip, [sp, #4]
  42e8ac:	e0633001 	rsb	r3, r3, r1
  42e8b0:	e1a03143 	asr	r3, r3, #2
  42e8b4:	e0020392 	mul	r2, r2, r3
  42e8b8:	e250a000 	subs	sl, r0, #0	; 0x0
  42e8bc:	058da038 	streq	sl, [sp, #56]
  42e8c0:	1a0002fe 	bne	42f4c0 <_ZN3GPS15_createGeometryERKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS4_EERS7_RS0_INS1_5video6SColorES5_ISC_EERS0_ItS5_ItEE+0x25c0>
  42e8c4:	e3a0300c 	mov	r3, #12	; 0xc
  42e8c8:	e59d0038 	ldr	r0, [sp, #56]
  42e8cc:	e0020293 	mul	r2, r3, r2
  42e8d0:	e0903002 	adds	r3, r0, r2
  42e8d4:	1e1b1a10 	fmrsne	r1, s22
  42e8d8:	17801002 	strne	r1, [r0, r2]
  42e8dc:	1d838a02 	fstsne	s16, [r3, #8]
  42e8e0:	1dc3ba01 	fstsne	s23, [r3, #4]
  42e8e4:	e5951000 	ldr	r1, [r5]
  42e8e8:	e59d2020 	ldr	r2, [sp, #32]
  42e8ec:	e1520001 	cmp	r2, r1
  42e8f0:	059d3038 	ldreq	r3, [sp, #56]
  42e8f4:	0a00001a 	beq	42e964 <_ZN3GPS15_createGeometryERKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS4_EERS7_RS0_INS1_5video6SColorES5_ISC_EERS0_ItS5_ItEE+0x1a64>
  42e8f8:	e59d2038 	ldr	r2, [sp, #56]
  42e8fc:	e1a03001 	mov	r3, r1
  42e900:	e59d0020 	ldr	r0, [sp, #32]
  42e904:	e3520000 	cmp	r2, #0	; 0x0
  42e908:	0a000005 	beq	42e924 <_ZN3GPS15_createGeometryERKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS4_EERS7_RS0_INS1_5video6SColorES5_ISC_EERS0_ItS5_ItEE+0x1a24>
  42e90c:	edd37a00 	flds	s15, [r3]
  42e910:	edc27a00 	fsts	s15, [r2]
  42e914:	edd37a01 	flds	s15, [r3, #4]
  42e918:	edc27a01 	fsts	s15, [r2, #4]
  42e91c:	edd37a02 	flds	s15, [r3, #8]
  42e920:	edc27a02 	fsts	s15, [r2, #8]
  42e924:	e283300c 	add	r3, r3, #12	; 0xc
  42e928:	e282200c 	add	r2, r2, #12	; 0xc
  42e92c:	e1500003 	cmp	r0, r3
  42e930:	1afffff3 	bne	42e904 <_ZN3GPS15_createGeometryERKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS4_EERS7_RS0_INS1_5video6SColorES5_ISC_EERS0_ItS5_ItEE+0x1a04>
  42e934:	e59d0020 	ldr	r0, [sp, #32]
  42e938:	e281300c 	add	r3, r1, #12	; 0xc
  42e93c:	e30a2aab 	movw	r2, #43691	; 0xaaab
  42e940:	e59d1038 	ldr	r1, [sp, #56]
  42e944:	e0633000 	rsb	r3, r3, r0
  42e948:	e3422aaa 	movt	r2, #10922	; 0x2aaa
  42e94c:	e1a03123 	lsr	r3, r3, #2
  42e950:	e0030392 	mul	r3, r2, r3
  42e954:	e3c33103 	bic	r3, r3, #-1073741824	; 0xc0000000
  42e958:	e2832001 	add	r2, r3, #1	; 0x1
  42e95c:	e3a0300c 	mov	r3, #12	; 0xc
  42e960:	e0231293 	mla	r3, r3, r2, r1
  42e964:	e5950004 	ldr	r0, [r5, #4]
  42e968:	e283300c 	add	r3, r3, #12	; 0xc
  42e96c:	e59d2020 	ldr	r2, [sp, #32]
  42e970:	e1520000 	cmp	r2, r0
  42e974:	0a000017 	beq	42e9d8 <_ZN3GPS15_createGeometryERKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS4_EERS7_RS0_INS1_5video6SColorES5_ISC_EERS0_ItS5_ItEE+0x1ad8>
  42e978:	e1a01003 	mov	r1, r3
  42e97c:	e3510000 	cmp	r1, #0	; 0x0
  42e980:	0a000005 	beq	42e99c <_ZN3GPS15_createGeometryERKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS4_EERS7_RS0_INS1_5video6SColorES5_ISC_EERS0_ItS5_ItEE+0x1a9c>
  42e984:	edd27a00 	flds	s15, [r2]
  42e988:	edc17a00 	fsts	s15, [r1]
  42e98c:	edd27a01 	flds	s15, [r2, #4]
  42e990:	edc17a01 	fsts	s15, [r1, #4]
  42e994:	edd27a02 	flds	s15, [r2, #8]
  42e998:	edc17a02 	fsts	s15, [r1, #8]
  42e99c:	e282200c 	add	r2, r2, #12	; 0xc
  42e9a0:	e281100c 	add	r1, r1, #12	; 0xc
  42e9a4:	e1500002 	cmp	r0, r2
  42e9a8:	1afffff3 	bne	42e97c <_ZN3GPS15_createGeometryERKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS4_EERS7_RS0_INS1_5video6SColorES5_ISC_EERS0_ItS5_ItEE+0x1a7c>
  42e9ac:	e59d1020 	ldr	r1, [sp, #32]
  42e9b0:	e281200c 	add	r2, r1, #12	; 0xc
  42e9b4:	e30a1aab 	movw	r1, #43691	; 0xaaab
  42e9b8:	e0622000 	rsb	r2, r2, r0
  42e9bc:	e3421aaa 	movt	r1, #10922	; 0x2aaa
  42e9c0:	e1a02122 	lsr	r2, r2, #2
  42e9c4:	e0020291 	mul	r2, r1, r2
  42e9c8:	e3c22103 	bic	r2, r2, #-1073741824	; 0xc0000000
  42e9cc:	e2821001 	add	r1, r2, #1	; 0x1
  42e9d0:	e3a0200c 	mov	r2, #12	; 0xc
  42e9d4:	e0233192 	mla	r3, r2, r1, r3
  42e9d8:	e5950000 	ldr	r0, [r5]
  42e9dc:	e3500000 	cmp	r0, #0	; 0x0
  42e9e0:	0a000005 	beq	42e9fc <_ZN3GPS15_createGeometryERKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS4_EERS7_RS0_INS1_5video6SColorES5_ISC_EERS0_ItS5_ItEE+0x1afc>
  42e9e4:	e3a01000 	mov	r1, #0	; 0x0
  42e9e8:	e58d3008 	str	r3, [sp, #8]
  42e9ec:	e58dc004 	str	ip, [sp, #4]
  42e9f0:	ebfd7662 	bl	38c380 <_Z10CustomFreePvi>
  42e9f4:	e59dc004 	ldr	ip, [sp, #4]
  42e9f8:	e59d3008 	ldr	r3, [sp, #8]
  42e9fc:	e59d2038 	ldr	r2, [sp, #56]
  42ea00:	e885000c 	stm	r5, {r2, r3}
  42ea04:	e3a0200c 	mov	r2, #12	; 0xc
  42ea08:	e59d0038 	ldr	r0, [sp, #56]
  42ea0c:	e0220a92 	mla	r2, r2, sl, r0
  42ea10:	e1a0a002 	mov	sl, r2
  42ea14:	e5852008 	str	r2, [r5, #8]
  42ea18:	eafffd80 	b	42e020 <_ZN3GPS15_createGeometryERKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS4_EERS7_RS0_INS1_5video6SColorES5_ISC_EERS0_ItS5_ItEE+0x1120>
  42ea1c:	e59d203c 	ldr	r2, [sp, #60]
  42ea20:	e1a00005 	mov	r0, r5
  42ea24:	e3a01001 	mov	r1, #1	; 0x1
  42ea28:	ebff762c 	bl	40c2e0 <_ZNKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS3_EE12_M_check_lenEjPKc>
  42ea2c:	e5952000 	ldr	r2, [r5]
  42ea30:	e30a3aab 	movw	r3, #43691	; 0xaaab
  42ea34:	e0622009 	rsb	r2, r2, r9
  42ea38:	e34a3aaa 	movt	r3, #43690	; 0xaaaa
  42ea3c:	e1a02142 	asr	r2, r2, #2
  42ea40:	e0060293 	mul	r6, r3, r2
  42ea44:	e2508000 	subs	r8, r0, #0	; 0x0
  42ea48:	01a07008 	moveq	r7, r8
  42ea4c:	1a0002c5 	bne	42f568 <_ZN3GPS15_createGeometryERKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS4_EERS7_RS0_INS1_5video6SColorES5_ISC_EERS0_ItS5_ItEE+0x2668>
  42ea50:	e3a0300c 	mov	r3, #12	; 0xc
  42ea54:	e0060693 	mul	r6, r3, r6
  42ea58:	e0973006 	adds	r3, r7, r6
  42ea5c:	1e182a90 	fmrsne	r2, s17
  42ea60:	17872006 	strne	r2, [r7, r6]
  42ea64:	1d839a02 	fstsne	s18, [r3, #8]
  42ea68:	1d838a01 	fstsne	s16, [r3, #4]
  42ea6c:	e5951000 	ldr	r1, [r5]
  42ea70:	e1590001 	cmp	r9, r1
  42ea74:	01a03007 	moveq	r3, r7
  42ea78:	0a000017 	beq	42eadc <_ZN3GPS15_createGeometryERKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS4_EERS7_RS0_INS1_5video6SColorES5_ISC_EERS0_ItS5_ItEE+0x1bdc>
  42ea7c:	e1a02001 	mov	r2, r1
  42ea80:	e1a03007 	mov	r3, r7
  42ea84:	e3530000 	cmp	r3, #0	; 0x0
  42ea88:	0a000005 	beq	42eaa4 <_ZN3GPS15_createGeometryERKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS4_EERS7_RS0_INS1_5video6SColorES5_ISC_EERS0_ItS5_ItEE+0x1ba4>
  42ea8c:	edd27a00 	flds	s15, [r2]
  42ea90:	edc37a00 	fsts	s15, [r3]
  42ea94:	edd27a01 	flds	s15, [r2, #4]
  42ea98:	edc37a01 	fsts	s15, [r3, #4]
  42ea9c:	edd27a02 	flds	s15, [r2, #8]
  42eaa0:	edc37a02 	fsts	s15, [r3, #8]
  42eaa4:	e282200c 	add	r2, r2, #12	; 0xc
  42eaa8:	e283300c 	add	r3, r3, #12	; 0xc
  42eaac:	e1590002 	cmp	r9, r2
  42eab0:	1afffff3 	bne	42ea84 <_ZN3GPS15_createGeometryERKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS4_EERS7_RS0_INS1_5video6SColorES5_ISC_EERS0_ItS5_ItEE+0x1b84>
  42eab4:	e281300c 	add	r3, r1, #12	; 0xc
  42eab8:	e30a2aab 	movw	r2, #43691	; 0xaaab
  42eabc:	e0633009 	rsb	r3, r3, r9
  42eac0:	e3422aaa 	movt	r2, #10922	; 0x2aaa
  42eac4:	e1a03123 	lsr	r3, r3, #2
  42eac8:	e0030392 	mul	r3, r2, r3
  42eacc:	e3c33103 	bic	r3, r3, #-1073741824	; 0xc0000000
  42ead0:	e2832001 	add	r2, r3, #1	; 0x1
  42ead4:	e3a0300c 	mov	r3, #12	; 0xc
  42ead8:	e0237293 	mla	r3, r3, r2, r7
  42eadc:	e5951004 	ldr	r1, [r5, #4]
  42eae0:	e283600c 	add	r6, r3, #12	; 0xc
  42eae4:	e1590001 	cmp	r9, r1
  42eae8:	0a000017 	beq	42eb4c <_ZN3GPS15_createGeometryERKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS4_EERS7_RS0_INS1_5video6SColorES5_ISC_EERS0_ItS5_ItEE+0x1c4c>
  42eaec:	e1a02009 	mov	r2, r9
  42eaf0:	e1a03006 	mov	r3, r6
  42eaf4:	e3530000 	cmp	r3, #0	; 0x0
  42eaf8:	0a000005 	beq	42eb14 <_ZN3GPS15_createGeometryERKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS4_EERS7_RS0_INS1_5video6SColorES5_ISC_EERS0_ItS5_ItEE+0x1c14>
  42eafc:	edd27a00 	flds	s15, [r2]
  42eb00:	edc37a00 	fsts	s15, [r3]
  42eb04:	edd27a01 	flds	s15, [r2, #4]
  42eb08:	edc37a01 	fsts	s15, [r3, #4]
  42eb0c:	edd27a02 	flds	s15, [r2, #8]
  42eb10:	edc37a02 	fsts	s15, [r3, #8]
  42eb14:	e282200c 	add	r2, r2, #12	; 0xc
  42eb18:	e283300c 	add	r3, r3, #12	; 0xc
  42eb1c:	e1510002 	cmp	r1, r2
  42eb20:	1afffff3 	bne	42eaf4 <_ZN3GPS15_createGeometryERKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS4_EERS7_RS0_INS1_5video6SColorES5_ISC_EERS0_ItS5_ItEE+0x1bf4>
  42eb24:	e289300c 	add	r3, r9, #12	; 0xc
  42eb28:	e30a2aab 	movw	r2, #43691	; 0xaaab
  42eb2c:	e0633001 	rsb	r3, r3, r1
  42eb30:	e3422aaa 	movt	r2, #10922	; 0x2aaa
  42eb34:	e1a03123 	lsr	r3, r3, #2
  42eb38:	e0030392 	mul	r3, r2, r3
  42eb3c:	e3c33103 	bic	r3, r3, #-1073741824	; 0xc0000000
  42eb40:	e2832001 	add	r2, r3, #1	; 0x1
  42eb44:	e3a0300c 	mov	r3, #12	; 0xc
  42eb48:	e0266293 	mla	r6, r3, r2, r6
  42eb4c:	e5950000 	ldr	r0, [r5]
  42eb50:	e3500000 	cmp	r0, #0	; 0x0
  42eb54:	0a000001 	beq	42eb60 <_ZN3GPS15_createGeometryERKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS4_EERS7_RS0_INS1_5video6SColorES5_ISC_EERS0_ItS5_ItEE+0x1c60>
  42eb58:	e3a01000 	mov	r1, #0	; 0x0
  42eb5c:	ebfd7607 	bl	38c380 <_Z10CustomFreePvi>
  42eb60:	e3a0300c 	mov	r3, #12	; 0xc
  42eb64:	e5856004 	str	r6, [r5, #4]
  42eb68:	e5857000 	str	r7, [r5]
  42eb6c:	e0237893 	mla	r3, r3, r8, r7
  42eb70:	e5853008 	str	r3, [r5, #8]
  42eb74:	eafffd8a 	b	42e1a4 <_ZN3GPS15_createGeometryERKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS4_EERS7_RS0_INS1_5video6SColorES5_ISC_EERS0_ItS5_ItEE+0x12a4>
  42eb78:	e59d2040 	ldr	r2, [sp, #64]
  42eb7c:	e1a00005 	mov	r0, r5
  42eb80:	e3a01001 	mov	r1, #1	; 0x1
  42eb84:	ebff75d5 	bl	40c2e0 <_ZNKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS3_EE12_M_check_lenEjPKc>
  42eb88:	e5953000 	ldr	r3, [r5]
  42eb8c:	e30a2aab 	movw	r2, #43691	; 0xaaab
  42eb90:	e0633008 	rsb	r3, r3, r8
  42eb94:	e34a2aaa 	movt	r2, #43690	; 0xaaaa
  42eb98:	e1a03143 	asr	r3, r3, #2
  42eb9c:	e00a0392 	mul	sl, r2, r3
  42eba0:	e250c000 	subs	ip, r0, #0	; 0x0
  42eba4:	058dc020 	streq	ip, [sp, #32]
  42eba8:	1a00023d 	bne	42f4a4 <_ZN3GPS15_createGeometryERKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS4_EERS7_RS0_INS1_5video6SColorES5_ISC_EERS0_ItS5_ItEE+0x25a4>
  42ebac:	e3a0300c 	mov	r3, #12	; 0xc
  42ebb0:	e59d0020 	ldr	r0, [sp, #32]
  42ebb4:	e00a0a93 	mul	sl, r3, sl
  42ebb8:	e090300a 	adds	r3, r0, sl
  42ebbc:	1e181a90 	fmrsne	r1, s17
  42ebc0:	1780100a 	strne	r1, [r0, sl]
  42ebc4:	1d838a02 	fstsne	s16, [r3, #8]
  42ebc8:	1d839a01 	fstsne	s18, [r3, #4]
  42ebcc:	e5951000 	ldr	r1, [r5]
  42ebd0:	e1580001 	cmp	r8, r1
  42ebd4:	059d3020 	ldreq	r3, [sp, #32]
  42ebd8:	0a000018 	beq	42ec40 <_ZN3GPS15_createGeometryERKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS4_EERS7_RS0_INS1_5video6SColorES5_ISC_EERS0_ItS5_ItEE+0x1d40>
  42ebdc:	e59d3020 	ldr	r3, [sp, #32]
  42ebe0:	e1a02001 	mov	r2, r1
  42ebe4:	e3530000 	cmp	r3, #0	; 0x0
  42ebe8:	0a000005 	beq	42ec04 <_ZN3GPS15_createGeometryERKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS4_EERS7_RS0_INS1_5video6SColorES5_ISC_EERS0_ItS5_ItEE+0x1d04>
  42ebec:	edd27a00 	flds	s15, [r2]
  42ebf0:	edc37a00 	fsts	s15, [r3]
  42ebf4:	edd27a01 	flds	s15, [r2, #4]
  42ebf8:	edc37a01 	fsts	s15, [r3, #4]
  42ebfc:	edd27a02 	flds	s15, [r2, #8]
  42ec00:	edc37a02 	fsts	s15, [r3, #8]
  42ec04:	e282200c 	add	r2, r2, #12	; 0xc
  42ec08:	e283300c 	add	r3, r3, #12	; 0xc
  42ec0c:	e1520008 	cmp	r2, r8
  42ec10:	1afffff3 	bne	42ebe4 <_ZN3GPS15_createGeometryERKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS4_EERS7_RS0_INS1_5video6SColorES5_ISC_EERS0_ItS5_ItEE+0x1ce4>
  42ec14:	e281300c 	add	r3, r1, #12	; 0xc
  42ec18:	e30a2aab 	movw	r2, #43691	; 0xaaab
  42ec1c:	e0633008 	rsb	r3, r3, r8
  42ec20:	e3422aaa 	movt	r2, #10922	; 0x2aaa
  42ec24:	e59d0020 	ldr	r0, [sp, #32]
  42ec28:	e1a03123 	lsr	r3, r3, #2
  42ec2c:	e0030392 	mul	r3, r2, r3
  42ec30:	e3c33103 	bic	r3, r3, #-1073741824	; 0xc0000000
  42ec34:	e2832001 	add	r2, r3, #1	; 0x1
  42ec38:	e3a0300c 	mov	r3, #12	; 0xc
  42ec3c:	e0230293 	mla	r3, r3, r2, r0
  42ec40:	e5951004 	ldr	r1, [r5, #4]
  42ec44:	e283900c 	add	r9, r3, #12	; 0xc
  42ec48:	e1580001 	cmp	r8, r1
  42ec4c:	0a000017 	beq	42ecb0 <_ZN3GPS15_createGeometryERKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS4_EERS7_RS0_INS1_5video6SColorES5_ISC_EERS0_ItS5_ItEE+0x1db0>
  42ec50:	e1a03008 	mov	r3, r8
  42ec54:	e1a02009 	mov	r2, r9
  42ec58:	e3520000 	cmp	r2, #0	; 0x0
  42ec5c:	0a000005 	beq	42ec78 <_ZN3GPS15_createGeometryERKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS4_EERS7_RS0_INS1_5video6SColorES5_ISC_EERS0_ItS5_ItEE+0x1d78>
  42ec60:	edd37a00 	flds	s15, [r3]
  42ec64:	edc27a00 	fsts	s15, [r2]
  42ec68:	edd37a01 	flds	s15, [r3, #4]
  42ec6c:	edc27a01 	fsts	s15, [r2, #4]
  42ec70:	edd37a02 	flds	s15, [r3, #8]
  42ec74:	edc27a02 	fsts	s15, [r2, #8]
  42ec78:	e283300c 	add	r3, r3, #12	; 0xc
  42ec7c:	e282200c 	add	r2, r2, #12	; 0xc
  42ec80:	e1510003 	cmp	r1, r3
  42ec84:	1afffff3 	bne	42ec58 <_ZN3GPS15_createGeometryERKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS4_EERS7_RS0_INS1_5video6SColorES5_ISC_EERS0_ItS5_ItEE+0x1d58>
  42ec88:	e288300c 	add	r3, r8, #12	; 0xc
  42ec8c:	e30a2aab 	movw	r2, #43691	; 0xaaab
  42ec90:	e0633001 	rsb	r3, r3, r1
  42ec94:	e3422aaa 	movt	r2, #10922	; 0x2aaa
  42ec98:	e1a03123 	lsr	r3, r3, #2
  42ec9c:	e0030392 	mul	r3, r2, r3
  42eca0:	e3c33103 	bic	r3, r3, #-1073741824	; 0xc0000000
  42eca4:	e2832001 	add	r2, r3, #1	; 0x1
  42eca8:	e3a0300c 	mov	r3, #12	; 0xc
  42ecac:	e0299293 	mla	r9, r3, r2, r9
  42ecb0:	e5950000 	ldr	r0, [r5]
  42ecb4:	e3500000 	cmp	r0, #0	; 0x0
  42ecb8:	0a000003 	beq	42eccc <_ZN3GPS15_createGeometryERKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS4_EERS7_RS0_INS1_5video6SColorES5_ISC_EERS0_ItS5_ItEE+0x1dcc>
  42ecbc:	e3a01000 	mov	r1, #0	; 0x0
  42ecc0:	e58dc004 	str	ip, [sp, #4]
  42ecc4:	ebfd75ad 	bl	38c380 <_Z10CustomFreePvi>
  42ecc8:	e59dc004 	ldr	ip, [sp, #4]
  42eccc:	e59d1020 	ldr	r1, [sp, #32]
  42ecd0:	e3a0300c 	mov	r3, #12	; 0xc
  42ecd4:	e5859004 	str	r9, [r5, #4]
  42ecd8:	e0231c93 	mla	r3, r3, ip, r1
  42ecdc:	e5851000 	str	r1, [r5]
  42ece0:	e1a0a003 	mov	sl, r3
  42ece4:	e5853008 	str	r3, [r5, #8]
  42ece8:	eafffd1b 	b	42e15c <_ZN3GPS15_createGeometryERKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS4_EERS7_RS0_INS1_5video6SColorES5_ISC_EERS0_ItS5_ItEE+0x125c>
  42ecec:	e51f2d40 	ldr	r2, [pc, #-3392]	; 42dfb4 <_ZN3GPS15_createGeometryERKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS4_EERS7_RS0_INS1_5video6SColorES5_ISC_EERS0_ItS5_ItEE+0x10b4>
  42ecf0:	e3a01001 	mov	r1, #1	; 0x1
  42ecf4:	e1a00005 	mov	r0, r5
  42ecf8:	e58dc004 	str	ip, [sp, #4]
  42ecfc:	e08f2002 	add	r2, pc, r2
  42ed00:	ebff7576 	bl	40c2e0 <_ZNKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS3_EE12_M_check_lenEjPKc>
  42ed04:	e5953000 	ldr	r3, [r5]
  42ed08:	e59d1020 	ldr	r1, [sp, #32]
  42ed0c:	e30a2aab 	movw	r2, #43691	; 0xaaab
  42ed10:	e34a2aaa 	movt	r2, #43690	; 0xaaaa
  42ed14:	e59dc004 	ldr	ip, [sp, #4]
  42ed18:	e0633001 	rsb	r3, r3, r1
  42ed1c:	e1a03143 	asr	r3, r3, #2
  42ed20:	e0020392 	mul	r2, r2, r3
  42ed24:	e250a000 	subs	sl, r0, #0	; 0x0
  42ed28:	058da038 	streq	sl, [sp, #56]
  42ed2c:	1a0001ec 	bne	42f4e4 <_ZN3GPS15_createGeometryERKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS4_EERS7_RS0_INS1_5video6SColorES5_ISC_EERS0_ItS5_ItEE+0x25e4>
  42ed30:	e3a0300c 	mov	r3, #12	; 0xc
  42ed34:	e59d0038 	ldr	r0, [sp, #56]
  42ed38:	e0020293 	mul	r2, r3, r2
  42ed3c:	e0903002 	adds	r3, r0, r2
  42ed40:	1e1b1a10 	fmrsne	r1, s22
  42ed44:	17801002 	strne	r1, [r0, r2]
  42ed48:	1d838a02 	fstsne	s16, [r3, #8]
  42ed4c:	1dc3ba01 	fstsne	s23, [r3, #4]
  42ed50:	e5951000 	ldr	r1, [r5]
  42ed54:	e59d2020 	ldr	r2, [sp, #32]
  42ed58:	e1520001 	cmp	r2, r1
  42ed5c:	059d3038 	ldreq	r3, [sp, #56]
  42ed60:	0a00001a 	beq	42edd0 <_ZN3GPS15_createGeometryERKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS4_EERS7_RS0_INS1_5video6SColorES5_ISC_EERS0_ItS5_ItEE+0x1ed0>
  42ed64:	e59d2038 	ldr	r2, [sp, #56]
  42ed68:	e1a03001 	mov	r3, r1
  42ed6c:	e59d0020 	ldr	r0, [sp, #32]
  42ed70:	e3520000 	cmp	r2, #0	; 0x0
  42ed74:	0a000005 	beq	42ed90 <_ZN3GPS15_createGeometryERKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS4_EERS7_RS0_INS1_5video6SColorES5_ISC_EERS0_ItS5_ItEE+0x1e90>
  42ed78:	edd37a00 	flds	s15, [r3]
  42ed7c:	edc27a00 	fsts	s15, [r2]
  42ed80:	edd37a01 	flds	s15, [r3, #4]
  42ed84:	edc27a01 	fsts	s15, [r2, #4]
  42ed88:	edd37a02 	flds	s15, [r3, #8]
  42ed8c:	edc27a02 	fsts	s15, [r2, #8]
  42ed90:	e283300c 	add	r3, r3, #12	; 0xc
  42ed94:	e282200c 	add	r2, r2, #12	; 0xc
  42ed98:	e1530000 	cmp	r3, r0
  42ed9c:	1afffff3 	bne	42ed70 <_ZN3GPS15_createGeometryERKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS4_EERS7_RS0_INS1_5video6SColorES5_ISC_EERS0_ItS5_ItEE+0x1e70>
  42eda0:	e59d0020 	ldr	r0, [sp, #32]
  42eda4:	e281300c 	add	r3, r1, #12	; 0xc
  42eda8:	e30a2aab 	movw	r2, #43691	; 0xaaab
  42edac:	e59d1038 	ldr	r1, [sp, #56]
  42edb0:	e0633000 	rsb	r3, r3, r0
  42edb4:	e3422aaa 	movt	r2, #10922	; 0x2aaa
  42edb8:	e1a03123 	lsr	r3, r3, #2
  42edbc:	e0030392 	mul	r3, r2, r3
  42edc0:	e3c33103 	bic	r3, r3, #-1073741824	; 0xc0000000
  42edc4:	e2832001 	add	r2, r3, #1	; 0x1
  42edc8:	e3a0300c 	mov	r3, #12	; 0xc
  42edcc:	e0231293 	mla	r3, r3, r2, r1
  42edd0:	e5950004 	ldr	r0, [r5, #4]
  42edd4:	e283300c 	add	r3, r3, #12	; 0xc
  42edd8:	e59d2020 	ldr	r2, [sp, #32]
  42eddc:	e1520000 	cmp	r2, r0
  42ede0:	0a000017 	beq	42ee44 <_ZN3GPS15_createGeometryERKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS4_EERS7_RS0_INS1_5video6SColorES5_ISC_EERS0_ItS5_ItEE+0x1f44>
  42ede4:	e1a01003 	mov	r1, r3
  42ede8:	e3510000 	cmp	r1, #0	; 0x0
  42edec:	0a000005 	beq	42ee08 <_ZN3GPS15_createGeometryERKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS4_EERS7_RS0_INS1_5video6SColorES5_ISC_EERS0_ItS5_ItEE+0x1f08>
  42edf0:	edd27a00 	flds	s15, [r2]
  42edf4:	edc17a00 	fsts	s15, [r1]
  42edf8:	edd27a01 	flds	s15, [r2, #4]
  42edfc:	edc17a01 	fsts	s15, [r1, #4]
  42ee00:	edd27a02 	flds	s15, [r2, #8]
  42ee04:	edc17a02 	fsts	s15, [r1, #8]
  42ee08:	e282200c 	add	r2, r2, #12	; 0xc
  42ee0c:	e281100c 	add	r1, r1, #12	; 0xc
  42ee10:	e1500002 	cmp	r0, r2
  42ee14:	1afffff3 	bne	42ede8 <_ZN3GPS15_createGeometryERKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS4_EERS7_RS0_INS1_5video6SColorES5_ISC_EERS0_ItS5_ItEE+0x1ee8>
  42ee18:	e59d1020 	ldr	r1, [sp, #32]
  42ee1c:	e281200c 	add	r2, r1, #12	; 0xc
  42ee20:	e30a1aab 	movw	r1, #43691	; 0xaaab
  42ee24:	e0622000 	rsb	r2, r2, r0
  42ee28:	e3421aaa 	movt	r1, #10922	; 0x2aaa
  42ee2c:	e1a02122 	lsr	r2, r2, #2
  42ee30:	e0020291 	mul	r2, r1, r2
  42ee34:	e3c22103 	bic	r2, r2, #-1073741824	; 0xc0000000
  42ee38:	e2821001 	add	r1, r2, #1	; 0x1
  42ee3c:	e3a0200c 	mov	r2, #12	; 0xc
  42ee40:	e0233192 	mla	r3, r2, r1, r3
  42ee44:	e5950000 	ldr	r0, [r5]
  42ee48:	e3500000 	cmp	r0, #0	; 0x0
  42ee4c:	0a000005 	beq	42ee68 <_ZN3GPS15_createGeometryERKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS4_EERS7_RS0_INS1_5video6SColorES5_ISC_EERS0_ItS5_ItEE+0x1f68>
  42ee50:	e3a01000 	mov	r1, #0	; 0x0
  42ee54:	e58d3008 	str	r3, [sp, #8]
  42ee58:	e58dc004 	str	ip, [sp, #4]
  42ee5c:	ebfd7547 	bl	38c380 <_Z10CustomFreePvi>
  42ee60:	e59dc004 	ldr	ip, [sp, #4]
  42ee64:	e59d3008 	ldr	r3, [sp, #8]
  42ee68:	e59d2038 	ldr	r2, [sp, #56]
  42ee6c:	e885000c 	stm	r5, {r2, r3}
  42ee70:	e3a0200c 	mov	r2, #12	; 0xc
  42ee74:	e59d0038 	ldr	r0, [sp, #56]
  42ee78:	e0220a92 	mla	r2, r2, sl, r0
  42ee7c:	e1a0a002 	mov	sl, r2
  42ee80:	e5852008 	str	r2, [r5, #8]
  42ee84:	eafff9c6 	b	42d5a4 <_ZN3GPS15_createGeometryERKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS4_EERS7_RS0_INS1_5video6SColorES5_ISC_EERS0_ItS5_ItEE+0x6a4>
  42ee88:	e51f2ed8 	ldr	r2, [pc, #-3800]	; 42dfb8 <_ZN3GPS15_createGeometryERKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS4_EERS7_RS0_INS1_5video6SColorES5_ISC_EERS0_ItS5_ItEE+0x10b8>
  42ee8c:	e1a00005 	mov	r0, r5
  42ee90:	e3a01001 	mov	r1, #1	; 0x1
  42ee94:	e08f2002 	add	r2, pc, r2
  42ee98:	ebff7510 	bl	40c2e0 <_ZNKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS3_EE12_M_check_lenEjPKc>
  42ee9c:	e5952000 	ldr	r2, [r5]
  42eea0:	e30a3aab 	movw	r3, #43691	; 0xaaab
  42eea4:	e0622007 	rsb	r2, r2, r7
  42eea8:	e34a3aaa 	movt	r3, #43690	; 0xaaaa
  42eeac:	e1a02142 	asr	r2, r2, #2
  42eeb0:	e0060293 	mul	r6, r3, r2
  42eeb4:	e250a000 	subs	sl, r0, #0	; 0x0
  42eeb8:	01a0800a 	moveq	r8, sl
  42eebc:	1a0001a4 	bne	42f554 <_ZN3GPS15_createGeometryERKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS4_EERS7_RS0_INS1_5video6SColorES5_ISC_EERS0_ItS5_ItEE+0x2654>
  42eec0:	e3a0300c 	mov	r3, #12	; 0xc
  42eec4:	e0060693 	mul	r6, r3, r6
  42eec8:	e0983006 	adds	r3, r8, r6
  42eecc:	1e191a10 	fmrsne	r1, s18
  42eed0:	17881006 	strne	r1, [r8, r6]
  42eed4:	1d83ba02 	fstsne	s22, [r3, #8]
  42eed8:	1d838a01 	fstsne	s16, [r3, #4]
  42eedc:	e5951000 	ldr	r1, [r5]
  42eee0:	e1570001 	cmp	r7, r1
  42eee4:	01a03008 	moveq	r3, r8
  42eee8:	0a000017 	beq	42ef4c <_ZN3GPS15_createGeometryERKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS4_EERS7_RS0_INS1_5video6SColorES5_ISC_EERS0_ItS5_ItEE+0x204c>
  42eeec:	e1a02001 	mov	r2, r1
  42eef0:	e1a03008 	mov	r3, r8
  42eef4:	e3530000 	cmp	r3, #0	; 0x0
  42eef8:	0a000005 	beq	42ef14 <_ZN3GPS15_createGeometryERKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS4_EERS7_RS0_INS1_5video6SColorES5_ISC_EERS0_ItS5_ItEE+0x2014>
  42eefc:	edd27a00 	flds	s15, [r2]
  42ef00:	edc37a00 	fsts	s15, [r3]
  42ef04:	edd27a01 	flds	s15, [r2, #4]
  42ef08:	edc37a01 	fsts	s15, [r3, #4]
  42ef0c:	edd27a02 	flds	s15, [r2, #8]
  42ef10:	edc37a02 	fsts	s15, [r3, #8]
  42ef14:	e282200c 	add	r2, r2, #12	; 0xc
  42ef18:	e283300c 	add	r3, r3, #12	; 0xc
  42ef1c:	e1570002 	cmp	r7, r2
  42ef20:	1afffff3 	bne	42eef4 <_ZN3GPS15_createGeometryERKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS4_EERS7_RS0_INS1_5video6SColorES5_ISC_EERS0_ItS5_ItEE+0x1ff4>
  42ef24:	e281300c 	add	r3, r1, #12	; 0xc
  42ef28:	e30a2aab 	movw	r2, #43691	; 0xaaab
  42ef2c:	e0633007 	rsb	r3, r3, r7
  42ef30:	e3422aaa 	movt	r2, #10922	; 0x2aaa
  42ef34:	e1a03123 	lsr	r3, r3, #2
  42ef38:	e0030392 	mul	r3, r2, r3
  42ef3c:	e3c33103 	bic	r3, r3, #-1073741824	; 0xc0000000
  42ef40:	e2832001 	add	r2, r3, #1	; 0x1
  42ef44:	e3a0300c 	mov	r3, #12	; 0xc
  42ef48:	e0238293 	mla	r3, r3, r2, r8
  42ef4c:	e5951004 	ldr	r1, [r5, #4]
  42ef50:	e283600c 	add	r6, r3, #12	; 0xc
  42ef54:	e1570001 	cmp	r7, r1
  42ef58:	0a000017 	beq	42efbc <_ZN3GPS15_createGeometryERKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS4_EERS7_RS0_INS1_5video6SColorES5_ISC_EERS0_ItS5_ItEE+0x20bc>
  42ef5c:	e1a02007 	mov	r2, r7
  42ef60:	e1a03006 	mov	r3, r6
  42ef64:	e3530000 	cmp	r3, #0	; 0x0
  42ef68:	0a000005 	beq	42ef84 <_ZN3GPS15_createGeometryERKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS4_EERS7_RS0_INS1_5video6SColorES5_ISC_EERS0_ItS5_ItEE+0x2084>
  42ef6c:	edd27a00 	flds	s15, [r2]
  42ef70:	edc37a00 	fsts	s15, [r3]
  42ef74:	edd27a01 	flds	s15, [r2, #4]
  42ef78:	edc37a01 	fsts	s15, [r3, #4]
  42ef7c:	edd27a02 	flds	s15, [r2, #8]
  42ef80:	edc37a02 	fsts	s15, [r3, #8]
  42ef84:	e282200c 	add	r2, r2, #12	; 0xc
  42ef88:	e283300c 	add	r3, r3, #12	; 0xc
  42ef8c:	e1510002 	cmp	r1, r2
  42ef90:	1afffff3 	bne	42ef64 <_ZN3GPS15_createGeometryERKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS4_EERS7_RS0_INS1_5video6SColorES5_ISC_EERS0_ItS5_ItEE+0x2064>
  42ef94:	e287300c 	add	r3, r7, #12	; 0xc
  42ef98:	e30a2aab 	movw	r2, #43691	; 0xaaab
  42ef9c:	e0633001 	rsb	r3, r3, r1
  42efa0:	e3422aaa 	movt	r2, #10922	; 0x2aaa
  42efa4:	e1a03123 	lsr	r3, r3, #2
  42efa8:	e0030392 	mul	r3, r2, r3
  42efac:	e3c33103 	bic	r3, r3, #-1073741824	; 0xc0000000
  42efb0:	e2832001 	add	r2, r3, #1	; 0x1
  42efb4:	e3a0300c 	mov	r3, #12	; 0xc
  42efb8:	e0266293 	mla	r6, r3, r2, r6
  42efbc:	e5950000 	ldr	r0, [r5]
  42efc0:	e3500000 	cmp	r0, #0	; 0x0
  42efc4:	0a000001 	beq	42efd0 <_ZN3GPS15_createGeometryERKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS4_EERS7_RS0_INS1_5video6SColorES5_ISC_EERS0_ItS5_ItEE+0x20d0>
  42efc8:	e3a01000 	mov	r1, #0	; 0x0
  42efcc:	ebfd74eb 	bl	38c380 <_Z10CustomFreePvi>
  42efd0:	e3a0300c 	mov	r3, #12	; 0xc
  42efd4:	e5856004 	str	r6, [r5, #4]
  42efd8:	e5858000 	str	r8, [r5]
  42efdc:	e0238a93 	mla	r3, r3, sl, r8
  42efe0:	e5853008 	str	r3, [r5, #8]
  42efe4:	eafff9ce 	b	42d724 <_ZN3GPS15_createGeometryERKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS4_EERS7_RS0_INS1_5video6SColorES5_ISC_EERS0_ItS5_ItEE+0x824>
  42efe8:	e59f25d0 	ldr	r2, [pc, #1488]	; 42f5c0 <_ZN3GPS15_createGeometryERKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS4_EERS7_RS0_INS1_5video6SColorES5_ISC_EERS0_ItS5_ItEE+0x26c0>
  42efec:	e1a00005 	mov	r0, r5
  42eff0:	e3a01001 	mov	r1, #1	; 0x1
  42eff4:	e08f2002 	add	r2, pc, r2
  42eff8:	ebff74b8 	bl	40c2e0 <_ZNKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS3_EE12_M_check_lenEjPKc>
  42effc:	e5953000 	ldr	r3, [r5]
  42f000:	e30a2aab 	movw	r2, #43691	; 0xaaab
  42f004:	e063300a 	rsb	r3, r3, sl
  42f008:	e34a2aaa 	movt	r2, #43690	; 0xaaaa
  42f00c:	e1a03143 	asr	r3, r3, #2
  42f010:	e0070392 	mul	r7, r2, r3
  42f014:	e2509000 	subs	r9, r0, #0	; 0x0
  42f018:	01a0c009 	moveq	ip, r9
  42f01c:	1a00015d 	bne	42f598 <_ZN3GPS15_createGeometryERKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS4_EERS7_RS0_INS1_5video6SColorES5_ISC_EERS0_ItS5_ItEE+0x2698>
  42f020:	e3a0300c 	mov	r3, #12	; 0xc
  42f024:	e0070793 	mul	r7, r3, r7
  42f028:	e09c3007 	adds	r3, ip, r7
  42f02c:	1e1b0a10 	fmrsne	r0, s22
  42f030:	178c0007 	strne	r0, [ip, r7]
  42f034:	1d838a02 	fstsne	s16, [r3, #8]
  42f038:	1dc3ba01 	fstsne	s23, [r3, #4]
  42f03c:	e5951000 	ldr	r1, [r5]
  42f040:	e151000a 	cmp	r1, sl
  42f044:	01a0300c 	moveq	r3, ip
  42f048:	0a000017 	beq	42f0ac <_ZN3GPS15_createGeometryERKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS4_EERS7_RS0_INS1_5video6SColorES5_ISC_EERS0_ItS5_ItEE+0x21ac>
  42f04c:	e1a03001 	mov	r3, r1
  42f050:	e1a0200c 	mov	r2, ip
  42f054:	e3520000 	cmp	r2, #0	; 0x0
  42f058:	0a000005 	beq	42f074 <_ZN3GPS15_createGeometryERKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS4_EERS7_RS0_INS1_5video6SColorES5_ISC_EERS0_ItS5_ItEE+0x2174>
  42f05c:	edd37a00 	flds	s15, [r3]
  42f060:	edc27a00 	fsts	s15, [r2]
  42f064:	edd37a01 	flds	s15, [r3, #4]
  42f068:	edc27a01 	fsts	s15, [r2, #4]
  42f06c:	edd37a02 	flds	s15, [r3, #8]
  42f070:	edc27a02 	fsts	s15, [r2, #8]
  42f074:	e283300c 	add	r3, r3, #12	; 0xc
  42f078:	e282200c 	add	r2, r2, #12	; 0xc
  42f07c:	e1530008 	cmp	r3, r8
  42f080:	1afffff3 	bne	42f054 <_ZN3GPS15_createGeometryERKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS4_EERS7_RS0_INS1_5video6SColorES5_ISC_EERS0_ItS5_ItEE+0x2154>
  42f084:	e281100c 	add	r1, r1, #12	; 0xc
  42f088:	e30a2aab 	movw	r2, #43691	; 0xaaab
  42f08c:	e0613003 	rsb	r3, r1, r3
  42f090:	e3422aaa 	movt	r2, #10922	; 0x2aaa
  42f094:	e1a03123 	lsr	r3, r3, #2
  42f098:	e0030392 	mul	r3, r2, r3
  42f09c:	e3c33103 	bic	r3, r3, #-1073741824	; 0xc0000000
  42f0a0:	e2832001 	add	r2, r3, #1	; 0x1
  42f0a4:	e3a0300c 	mov	r3, #12	; 0xc
  42f0a8:	e023c293 	mla	r3, r3, r2, ip
  42f0ac:	e5951004 	ldr	r1, [r5, #4]
  42f0b0:	e283700c 	add	r7, r3, #12	; 0xc
  42f0b4:	e151000a 	cmp	r1, sl
  42f0b8:	0a000017 	beq	42f11c <_ZN3GPS15_createGeometryERKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS4_EERS7_RS0_INS1_5video6SColorES5_ISC_EERS0_ItS5_ItEE+0x221c>
  42f0bc:	e1a0200a 	mov	r2, sl
  42f0c0:	e1a03007 	mov	r3, r7
  42f0c4:	e3530000 	cmp	r3, #0	; 0x0
  42f0c8:	0a000005 	beq	42f0e4 <_ZN3GPS15_createGeometryERKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS4_EERS7_RS0_INS1_5video6SColorES5_ISC_EERS0_ItS5_ItEE+0x21e4>
  42f0cc:	edd27a00 	flds	s15, [r2]
  42f0d0:	edc37a00 	fsts	s15, [r3]
  42f0d4:	edd27a01 	flds	s15, [r2, #4]
  42f0d8:	edc37a01 	fsts	s15, [r3, #4]
  42f0dc:	edd27a02 	flds	s15, [r2, #8]
  42f0e0:	edc37a02 	fsts	s15, [r3, #8]
  42f0e4:	e282200c 	add	r2, r2, #12	; 0xc
  42f0e8:	e283300c 	add	r3, r3, #12	; 0xc
  42f0ec:	e1510002 	cmp	r1, r2
  42f0f0:	1afffff3 	bne	42f0c4 <_ZN3GPS15_createGeometryERKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS4_EERS7_RS0_INS1_5video6SColorES5_ISC_EERS0_ItS5_ItEE+0x21c4>
  42f0f4:	e28a300c 	add	r3, sl, #12	; 0xc
  42f0f8:	e30a2aab 	movw	r2, #43691	; 0xaaab
  42f0fc:	e0633001 	rsb	r3, r3, r1
  42f100:	e3422aaa 	movt	r2, #10922	; 0x2aaa
  42f104:	e1a03123 	lsr	r3, r3, #2
  42f108:	e0030392 	mul	r3, r2, r3
  42f10c:	e3c33103 	bic	r3, r3, #-1073741824	; 0xc0000000
  42f110:	e2832001 	add	r2, r3, #1	; 0x1
  42f114:	e3a0300c 	mov	r3, #12	; 0xc
  42f118:	e0277293 	mla	r7, r3, r2, r7
  42f11c:	e5950000 	ldr	r0, [r5]
  42f120:	e3500000 	cmp	r0, #0	; 0x0
  42f124:	0a000003 	beq	42f138 <_ZN3GPS15_createGeometryERKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS4_EERS7_RS0_INS1_5video6SColorES5_ISC_EERS0_ItS5_ItEE+0x2238>
  42f128:	e3a01000 	mov	r1, #0	; 0x0
  42f12c:	e58dc004 	str	ip, [sp, #4]
  42f130:	ebfd7492 	bl	38c380 <_Z10CustomFreePvi>
  42f134:	e59dc004 	ldr	ip, [sp, #4]
  42f138:	e3a0300c 	mov	r3, #12	; 0xc
  42f13c:	e5857004 	str	r7, [r5, #4]
  42f140:	e585c000 	str	ip, [r5]
  42f144:	e023c993 	mla	r3, r3, r9, ip
  42f148:	e5853008 	str	r3, [r5, #8]
  42f14c:	eafff954 	b	42d6a4 <_ZN3GPS15_createGeometryERKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS4_EERS7_RS0_INS1_5video6SColorES5_ISC_EERS0_ItS5_ItEE+0x7a4>
  42f150:	e59f246c 	ldr	r2, [pc, #1132]	; 42f5c4 <_ZN3GPS15_createGeometryERKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS4_EERS7_RS0_INS1_5video6SColorES5_ISC_EERS0_ItS5_ItEE+0x26c4>
  42f154:	e1a00005 	mov	r0, r5
  42f158:	e3a01001 	mov	r1, #1	; 0x1
  42f15c:	e08f2002 	add	r2, pc, r2
  42f160:	ebff745e 	bl	40c2e0 <_ZNKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS3_EE12_M_check_lenEjPKc>
  42f164:	e5953000 	ldr	r3, [r5]
  42f168:	e30a2aab 	movw	r2, #43691	; 0xaaab
  42f16c:	e0633009 	rsb	r3, r3, r9
  42f170:	e34a2aaa 	movt	r2, #43690	; 0xaaaa
  42f174:	e1a03143 	asr	r3, r3, #2
  42f178:	e0080392 	mul	r8, r2, r3
  42f17c:	e250a000 	subs	sl, r0, #0	; 0x0
  42f180:	01a0c00a 	moveq	ip, sl
  42f184:	1a0000e6 	bne	42f524 <_ZN3GPS15_createGeometryERKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS4_EERS7_RS0_INS1_5video6SColorES5_ISC_EERS0_ItS5_ItEE+0x2624>
  42f188:	e3a0300c 	mov	r3, #12	; 0xc
  42f18c:	e0080893 	mul	r8, r3, r8
  42f190:	e09c3008 	adds	r3, ip, r8
  42f194:	1e1b2a10 	fmrsne	r2, s22
  42f198:	178c2008 	strne	r2, [ip, r8]
  42f19c:	1d838a02 	fstsne	s16, [r3, #8]
  42f1a0:	1dc3ba01 	fstsne	s23, [r3, #4]
  42f1a4:	e5951000 	ldr	r1, [r5]
  42f1a8:	e1590001 	cmp	r9, r1
  42f1ac:	01a0300c 	moveq	r3, ip
  42f1b0:	0a000017 	beq	42f214 <_ZN3GPS15_createGeometryERKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS4_EERS7_RS0_INS1_5video6SColorES5_ISC_EERS0_ItS5_ItEE+0x2314>
  42f1b4:	e1a02001 	mov	r2, r1
  42f1b8:	e1a0300c 	mov	r3, ip
  42f1bc:	e3530000 	cmp	r3, #0	; 0x0
  42f1c0:	0a000005 	beq	42f1dc <_ZN3GPS15_createGeometryERKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS4_EERS7_RS0_INS1_5video6SColorES5_ISC_EERS0_ItS5_ItEE+0x22dc>
  42f1c4:	edd27a00 	flds	s15, [r2]
  42f1c8:	edc37a00 	fsts	s15, [r3]
  42f1cc:	edd27a01 	flds	s15, [r2, #4]
  42f1d0:	edc37a01 	fsts	s15, [r3, #4]
  42f1d4:	edd27a02 	flds	s15, [r2, #8]
  42f1d8:	edc37a02 	fsts	s15, [r3, #8]
  42f1dc:	e282200c 	add	r2, r2, #12	; 0xc
  42f1e0:	e283300c 	add	r3, r3, #12	; 0xc
  42f1e4:	e1520009 	cmp	r2, r9
  42f1e8:	1afffff3 	bne	42f1bc <_ZN3GPS15_createGeometryERKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS4_EERS7_RS0_INS1_5video6SColorES5_ISC_EERS0_ItS5_ItEE+0x22bc>
  42f1ec:	e281300c 	add	r3, r1, #12	; 0xc
  42f1f0:	e30a2aab 	movw	r2, #43691	; 0xaaab
  42f1f4:	e0633009 	rsb	r3, r3, r9
  42f1f8:	e3422aaa 	movt	r2, #10922	; 0x2aaa
  42f1fc:	e1a03123 	lsr	r3, r3, #2
  42f200:	e0030392 	mul	r3, r2, r3
  42f204:	e3c33103 	bic	r3, r3, #-1073741824	; 0xc0000000
  42f208:	e2832001 	add	r2, r3, #1	; 0x1
  42f20c:	e3a0300c 	mov	r3, #12	; 0xc
  42f210:	e023c293 	mla	r3, r3, r2, ip
  42f214:	e5951004 	ldr	r1, [r5, #4]
  42f218:	e283800c 	add	r8, r3, #12	; 0xc
  42f21c:	e1590001 	cmp	r9, r1
  42f220:	0a000017 	beq	42f284 <_ZN3GPS15_createGeometryERKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS4_EERS7_RS0_INS1_5video6SColorES5_ISC_EERS0_ItS5_ItEE+0x2384>
  42f224:	e1a03009 	mov	r3, r9
  42f228:	e1a02008 	mov	r2, r8
  42f22c:	e3520000 	cmp	r2, #0	; 0x0
  42f230:	0a000005 	beq	42f24c <_ZN3GPS15_createGeometryERKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS4_EERS7_RS0_INS1_5video6SColorES5_ISC_EERS0_ItS5_ItEE+0x234c>
  42f234:	edd37a00 	flds	s15, [r3]
  42f238:	edc27a00 	fsts	s15, [r2]
  42f23c:	edd37a01 	flds	s15, [r3, #4]
  42f240:	edc27a01 	fsts	s15, [r2, #4]
  42f244:	edd37a02 	flds	s15, [r3, #8]
  42f248:	edc27a02 	fsts	s15, [r2, #8]
  42f24c:	e283300c 	add	r3, r3, #12	; 0xc
  42f250:	e282200c 	add	r2, r2, #12	; 0xc
  42f254:	e1510003 	cmp	r1, r3
  42f258:	1afffff3 	bne	42f22c <_ZN3GPS15_createGeometryERKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS4_EERS7_RS0_INS1_5video6SColorES5_ISC_EERS0_ItS5_ItEE+0x232c>
  42f25c:	e289300c 	add	r3, r9, #12	; 0xc
  42f260:	e30a2aab 	movw	r2, #43691	; 0xaaab
  42f264:	e0633001 	rsb	r3, r3, r1
  42f268:	e3422aaa 	movt	r2, #10922	; 0x2aaa
  42f26c:	e1a03123 	lsr	r3, r3, #2
  42f270:	e0030392 	mul	r3, r2, r3
  42f274:	e3c33103 	bic	r3, r3, #-1073741824	; 0xc0000000
  42f278:	e2832001 	add	r2, r3, #1	; 0x1
  42f27c:	e3a0300c 	mov	r3, #12	; 0xc
  42f280:	e0288293 	mla	r8, r3, r2, r8
  42f284:	e5950000 	ldr	r0, [r5]
  42f288:	e3500000 	cmp	r0, #0	; 0x0
  42f28c:	0a000003 	beq	42f2a0 <_ZN3GPS15_createGeometryERKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS4_EERS7_RS0_INS1_5video6SColorES5_ISC_EERS0_ItS5_ItEE+0x23a0>
  42f290:	e3a01000 	mov	r1, #0	; 0x0
  42f294:	e58dc004 	str	ip, [sp, #4]
  42f298:	ebfd7438 	bl	38c380 <_Z10CustomFreePvi>
  42f29c:	e59dc004 	ldr	ip, [sp, #4]
  42f2a0:	e3a0300c 	mov	r3, #12	; 0xc
  42f2a4:	e585c000 	str	ip, [r5]
  42f2a8:	e5858004 	str	r8, [r5, #4]
  42f2ac:	e023ca93 	mla	r3, r3, sl, ip
  42f2b0:	e1a0a003 	mov	sl, r3
  42f2b4:	e5853008 	str	r3, [r5, #8]
  42f2b8:	eafff8e7 	b	42d65c <_ZN3GPS15_createGeometryERKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS4_EERS7_RS0_INS1_5video6SColorES5_ISC_EERS0_ItS5_ItEE+0x75c>
  42f2bc:	e59f2304 	ldr	r2, [pc, #772]	; 42f5c8 <_ZN3GPS15_createGeometryERKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS4_EERS7_RS0_INS1_5video6SColorES5_ISC_EERS0_ItS5_ItEE+0x26c8>
  42f2c0:	e3a01001 	mov	r1, #1	; 0x1
  42f2c4:	e1a00005 	mov	r0, r5
  42f2c8:	e58d3008 	str	r3, [sp, #8]
  42f2cc:	e08f2002 	add	r2, pc, r2
  42f2d0:	ebff7402 	bl	40c2e0 <_ZNKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS3_EE12_M_check_lenEjPKc>
  42f2d4:	e5952000 	ldr	r2, [r5]
  42f2d8:	e30a1aab 	movw	r1, #43691	; 0xaaab
  42f2dc:	e59d3008 	ldr	r3, [sp, #8]
  42f2e0:	e062200a 	rsb	r2, r2, sl
  42f2e4:	e34a1aaa 	movt	r1, #43690	; 0xaaaa
  42f2e8:	e1a02142 	asr	r2, r2, #2
  42f2ec:	e0080291 	mul	r8, r1, r2
  42f2f0:	e2509000 	subs	r9, r0, #0	; 0x0
  42f2f4:	01a0c009 	moveq	ip, r9
  42f2f8:	1a00009f 	bne	42f57c <_ZN3GPS15_createGeometryERKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS4_EERS7_RS0_INS1_5video6SColorES5_ISC_EERS0_ItS5_ItEE+0x267c>
  42f2fc:	e3a0200c 	mov	r2, #12	; 0xc
  42f300:	e0080892 	mul	r8, r2, r8
  42f304:	e09c2008 	adds	r2, ip, r8
  42f308:	1e1b1a10 	fmrsne	r1, s22
  42f30c:	178c1008 	strne	r1, [ip, r8]
  42f310:	1d828a02 	fstsne	s16, [r2, #8]
  42f314:	1dc2ba01 	fstsne	s23, [r2, #4]
  42f318:	e5950000 	ldr	r0, [r5]
  42f31c:	e150000a 	cmp	r0, sl
  42f320:	01a0300c 	moveq	r3, ip
  42f324:	0a000017 	beq	42f388 <_ZN3GPS15_createGeometryERKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS4_EERS7_RS0_INS1_5video6SColorES5_ISC_EERS0_ItS5_ItEE+0x2488>
  42f328:	e1a02000 	mov	r2, r0
  42f32c:	e1a0100c 	mov	r1, ip
  42f330:	e3510000 	cmp	r1, #0	; 0x0
  42f334:	0a000005 	beq	42f350 <_ZN3GPS15_createGeometryERKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS4_EERS7_RS0_INS1_5video6SColorES5_ISC_EERS0_ItS5_ItEE+0x2450>
  42f338:	edd27a00 	flds	s15, [r2]
  42f33c:	edc17a00 	fsts	s15, [r1]
  42f340:	edd27a01 	flds	s15, [r2, #4]
  42f344:	edc17a01 	fsts	s15, [r1, #4]
  42f348:	edd27a02 	flds	s15, [r2, #8]
  42f34c:	edc17a02 	fsts	s15, [r1, #8]
  42f350:	e282200c 	add	r2, r2, #12	; 0xc
  42f354:	e281100c 	add	r1, r1, #12	; 0xc
  42f358:	e1520003 	cmp	r2, r3
  42f35c:	1afffff3 	bne	42f330 <_ZN3GPS15_createGeometryERKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS4_EERS7_RS0_INS1_5video6SColorES5_ISC_EERS0_ItS5_ItEE+0x2430>
  42f360:	e280300c 	add	r3, r0, #12	; 0xc
  42f364:	e30a1aab 	movw	r1, #43691	; 0xaaab
  42f368:	e0633002 	rsb	r3, r3, r2
  42f36c:	e3421aaa 	movt	r1, #10922	; 0x2aaa
  42f370:	e1a03123 	lsr	r3, r3, #2
  42f374:	e0030391 	mul	r3, r1, r3
  42f378:	e3c33103 	bic	r3, r3, #-1073741824	; 0xc0000000
  42f37c:	e2832001 	add	r2, r3, #1	; 0x1
  42f380:	e3a0300c 	mov	r3, #12	; 0xc
  42f384:	e023c293 	mla	r3, r3, r2, ip
  42f388:	e5951004 	ldr	r1, [r5, #4]
  42f38c:	e283800c 	add	r8, r3, #12	; 0xc
  42f390:	e151000a 	cmp	r1, sl
  42f394:	0a000017 	beq	42f3f8 <_ZN3GPS15_createGeometryERKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS4_EERS7_RS0_INS1_5video6SColorES5_ISC_EERS0_ItS5_ItEE+0x24f8>
  42f398:	e1a0200a 	mov	r2, sl
  42f39c:	e1a03008 	mov	r3, r8
  42f3a0:	e3530000 	cmp	r3, #0	; 0x0
  42f3a4:	0a000005 	beq	42f3c0 <_ZN3GPS15_createGeometryERKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS4_EERS7_RS0_INS1_5video6SColorES5_ISC_EERS0_ItS5_ItEE+0x24c0>
  42f3a8:	edd27a00 	flds	s15, [r2]
  42f3ac:	edc37a00 	fsts	s15, [r3]
  42f3b0:	edd27a01 	flds	s15, [r2, #4]
  42f3b4:	edc37a01 	fsts	s15, [r3, #4]
  42f3b8:	edd27a02 	flds	s15, [r2, #8]
  42f3bc:	edc37a02 	fsts	s15, [r3, #8]
  42f3c0:	e282200c 	add	r2, r2, #12	; 0xc
  42f3c4:	e283300c 	add	r3, r3, #12	; 0xc
  42f3c8:	e1510002 	cmp	r1, r2
  42f3cc:	1afffff3 	bne	42f3a0 <_ZN3GPS15_createGeometryERKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS4_EERS7_RS0_INS1_5video6SColorES5_ISC_EERS0_ItS5_ItEE+0x24a0>
  42f3d0:	e28a300c 	add	r3, sl, #12	; 0xc
  42f3d4:	e30a2aab 	movw	r2, #43691	; 0xaaab
  42f3d8:	e0633001 	rsb	r3, r3, r1
  42f3dc:	e3422aaa 	movt	r2, #10922	; 0x2aaa
  42f3e0:	e1a03123 	lsr	r3, r3, #2
  42f3e4:	e0030392 	mul	r3, r2, r3
  42f3e8:	e3c33103 	bic	r3, r3, #-1073741824	; 0xc0000000
  42f3ec:	e2832001 	add	r2, r3, #1	; 0x1
  42f3f0:	e3a0300c 	mov	r3, #12	; 0xc
  42f3f4:	e0288293 	mla	r8, r3, r2, r8
  42f3f8:	e5950000 	ldr	r0, [r5]
  42f3fc:	e3500000 	cmp	r0, #0	; 0x0
  42f400:	0a000003 	beq	42f414 <_ZN3GPS15_createGeometryERKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS4_EERS7_RS0_INS1_5video6SColorES5_ISC_EERS0_ItS5_ItEE+0x2514>
  42f404:	e3a01000 	mov	r1, #0	; 0x0
  42f408:	e58dc004 	str	ip, [sp, #4]
  42f40c:	ebfd73db 	bl	38c380 <_Z10CustomFreePvi>
  42f410:	e59dc004 	ldr	ip, [sp, #4]
  42f414:	e3a0300c 	mov	r3, #12	; 0xc
  42f418:	e5858004 	str	r8, [r5, #4]
  42f41c:	e585c000 	str	ip, [r5]
  42f420:	e023c993 	mla	r3, r3, r9, ip
  42f424:	e5853008 	str	r3, [r5, #8]
  42f428:	eafff870 	b	42d5f0 <_ZN3GPS15_createGeometryERKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS4_EERS7_RS0_INS1_5video6SColorES5_ISC_EERS0_ItS5_ItEE+0x6f0>
  42f42c:	e59f0198 	ldr	r0, [pc, #408]	; 42f5cc <_ZN3GPS15_createGeometryERKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS4_EERS7_RS0_INS1_5video6SColorES5_ISC_EERS0_ItS5_ItEE+0x26cc>
  42f430:	e3a010a6 	mov	r1, #166	; 0xa6
  42f434:	e59f2194 	ldr	r2, [pc, #404]	; 42f5d0 <_ZN3GPS15_createGeometryERKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS4_EERS7_RS0_INS1_5video6SColorES5_ISC_EERS0_ItS5_ItEE+0x26d0>
  42f438:	e59f3194 	ldr	r3, [pc, #404]	; 42f5d4 <_ZN3GPS15_createGeometryERKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS4_EERS7_RS0_INS1_5video6SColorES5_ISC_EERS0_ItS5_ItEE+0x26d4>
  42f43c:	e08f0000 	add	r0, pc, r0
  42f440:	e08f2002 	add	r2, pc, r2
  42f444:	e08f3003 	add	r3, pc, r3
  42f448:	ebfd07cc 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  42f44c:	e5961000 	ldr	r1, [r6]
  42f450:	e59b0004 	ldr	r0, [fp, #4]
  42f454:	e59b2000 	ldr	r2, [fp]
  42f458:	eafff6cf 	b	42cf9c <_ZN3GPS15_createGeometryERKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS4_EERS7_RS0_INS1_5video6SColorES5_ISC_EERS0_ItS5_ItEE+0x9c>
  42f45c:	e3a0c00c 	mov	ip, #12	; 0xc
  42f460:	e58d200c 	str	r2, [sp, #12]
  42f464:	e58d3008 	str	r3, [sp, #8]
  42f468:	e000039c 	mul	r0, ip, r3
  42f46c:	ebfd73bd 	bl	38c368 <_Z11CustomAllocj>
  42f470:	e59d3008 	ldr	r3, [sp, #8]
  42f474:	e59d200c 	ldr	r2, [sp, #12]
  42f478:	e1a0c000 	mov	ip, r0
  42f47c:	eafff70e 	b	42d0bc <_ZN3GPS15_createGeometryERKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS4_EERS7_RS0_INS1_5video6SColorES5_ISC_EERS0_ItS5_ItEE+0x1bc>
  42f480:	e3a0c00c 	mov	ip, #12	; 0xc
  42f484:	e58d200c 	str	r2, [sp, #12]
  42f488:	e58d3008 	str	r3, [sp, #8]
  42f48c:	e000039c 	mul	r0, ip, r3
  42f490:	ebfd73b4 	bl	38c368 <_Z11CustomAllocj>
  42f494:	e59d3008 	ldr	r3, [sp, #8]
  42f498:	e59d200c 	ldr	r2, [sp, #12]
  42f49c:	e1a0c000 	mov	ip, r0
  42f4a0:	eafffa71 	b	42de6c <_ZN3GPS15_createGeometryERKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS4_EERS7_RS0_INS1_5video6SColorES5_ISC_EERS0_ItS5_ItEE+0xf6c>
  42f4a4:	e3a0000c 	mov	r0, #12	; 0xc
  42f4a8:	e58dc004 	str	ip, [sp, #4]
  42f4ac:	e0000c90 	mul	r0, r0, ip
  42f4b0:	ebfd73ac 	bl	38c368 <_Z11CustomAllocj>
  42f4b4:	e59dc004 	ldr	ip, [sp, #4]
  42f4b8:	e58d0020 	str	r0, [sp, #32]
  42f4bc:	eafffdba 	b	42ebac <_ZN3GPS15_createGeometryERKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS4_EERS7_RS0_INS1_5video6SColorES5_ISC_EERS0_ItS5_ItEE+0x1cac>
  42f4c0:	e3a0000c 	mov	r0, #12	; 0xc
  42f4c4:	e58d200c 	str	r2, [sp, #12]
  42f4c8:	e58dc004 	str	ip, [sp, #4]
  42f4cc:	e0000a90 	mul	r0, r0, sl
  42f4d0:	ebfd73a4 	bl	38c368 <_Z11CustomAllocj>
  42f4d4:	e59dc004 	ldr	ip, [sp, #4]
  42f4d8:	e59d200c 	ldr	r2, [sp, #12]
  42f4dc:	e58d0038 	str	r0, [sp, #56]
  42f4e0:	eafffcf7 	b	42e8c4 <_ZN3GPS15_createGeometryERKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS4_EERS7_RS0_INS1_5video6SColorES5_ISC_EERS0_ItS5_ItEE+0x19c4>
  42f4e4:	e3a0000c 	mov	r0, #12	; 0xc
  42f4e8:	e58d200c 	str	r2, [sp, #12]
  42f4ec:	e58dc004 	str	ip, [sp, #4]
  42f4f0:	e0000a90 	mul	r0, r0, sl
  42f4f4:	ebfd739b 	bl	38c368 <_Z11CustomAllocj>
  42f4f8:	e59dc004 	ldr	ip, [sp, #4]
  42f4fc:	e59d200c 	ldr	r2, [sp, #12]
  42f500:	e58d0038 	str	r0, [sp, #56]
  42f504:	eafffe09 	b	42ed30 <_ZN3GPS15_createGeometryERKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS4_EERS7_RS0_INS1_5video6SColorES5_ISC_EERS0_ItS5_ItEE+0x1e30>
  42f508:	e3a0000c 	mov	r0, #12	; 0xc
  42f50c:	e58dc004 	str	ip, [sp, #4]
  42f510:	e0000c90 	mul	r0, r0, ip
  42f514:	ebfd7393 	bl	38c368 <_Z11CustomAllocj>
  42f518:	e59dc004 	ldr	ip, [sp, #4]
  42f51c:	e58d0020 	str	r0, [sp, #32]
  42f520:	eafffbd0 	b	42e468 <_ZN3GPS15_createGeometryERKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS4_EERS7_RS0_INS1_5video6SColorES5_ISC_EERS0_ItS5_ItEE+0x1568>
  42f524:	e3a0000c 	mov	r0, #12	; 0xc
  42f528:	e0000a90 	mul	r0, r0, sl
  42f52c:	ebfd738d 	bl	38c368 <_Z11CustomAllocj>
  42f530:	e1a0c000 	mov	ip, r0
  42f534:	eaffff13 	b	42f188 <_ZN3GPS15_createGeometryERKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS4_EERS7_RS0_INS1_5video6SColorES5_ISC_EERS0_ItS5_ItEE+0x2288>
  42f538:	e3a0000c 	mov	r0, #12	; 0xc
  42f53c:	e58d3008 	str	r3, [sp, #8]
  42f540:	e0000990 	mul	r0, r0, r9
  42f544:	ebfd7387 	bl	38c368 <_Z11CustomAllocj>
  42f548:	e59d3008 	ldr	r3, [sp, #8]
  42f54c:	e1a0c000 	mov	ip, r0
  42f550:	eafffc7e 	b	42e750 <_ZN3GPS15_createGeometryERKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS4_EERS7_RS0_INS1_5video6SColorES5_ISC_EERS0_ItS5_ItEE+0x1850>
  42f554:	e3a0000c 	mov	r0, #12	; 0xc
  42f558:	e0000a90 	mul	r0, r0, sl
  42f55c:	ebfd7381 	bl	38c368 <_Z11CustomAllocj>
  42f560:	e1a08000 	mov	r8, r0
  42f564:	eafffe55 	b	42eec0 <_ZN3GPS15_createGeometryERKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS4_EERS7_RS0_INS1_5video6SColorES5_ISC_EERS0_ItS5_ItEE+0x1fc0>
  42f568:	e3a0000c 	mov	r0, #12	; 0xc
  42f56c:	e0000890 	mul	r0, r0, r8
  42f570:	ebfd737c 	bl	38c368 <_Z11CustomAllocj>
  42f574:	e1a07000 	mov	r7, r0
  42f578:	eafffd34 	b	42ea50 <_ZN3GPS15_createGeometryERKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS4_EERS7_RS0_INS1_5video6SColorES5_ISC_EERS0_ItS5_ItEE+0x1b50>
  42f57c:	e3a0000c 	mov	r0, #12	; 0xc
  42f580:	e58d3008 	str	r3, [sp, #8]
  42f584:	e0000990 	mul	r0, r0, r9
  42f588:	ebfd7376 	bl	38c368 <_Z11CustomAllocj>
  42f58c:	e59d3008 	ldr	r3, [sp, #8]
  42f590:	e1a0c000 	mov	ip, r0
  42f594:	eaffff58 	b	42f2fc <_ZN3GPS15_createGeometryERKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS4_EERS7_RS0_INS1_5video6SColorES5_ISC_EERS0_ItS5_ItEE+0x23fc>
  42f598:	e3a0000c 	mov	r0, #12	; 0xc
  42f59c:	e0000990 	mul	r0, r0, r9
  42f5a0:	ebfd7370 	bl	38c368 <_Z11CustomAllocj>
  42f5a4:	e1a0c000 	mov	ip, r0
  42f5a8:	eafffe9c 	b	42f020 <_ZN3GPS15_createGeometryERKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS4_EERS7_RS0_INS1_5video6SColorES5_ISC_EERS0_ItS5_ItEE+0x2120>
  42f5ac:	e3a0000c 	mov	r0, #12	; 0xc
  42f5b0:	e0000a90 	mul	r0, r0, sl
  42f5b4:	ebfd736b 	bl	38c368 <_Z11CustomAllocj>
  42f5b8:	e1a0c000 	mov	ip, r0
  42f5bc:	eafffc06 	b	42e5dc <_ZN3GPS15_createGeometryERKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS4_EERS7_RS0_INS1_5video6SColorES5_ISC_EERS0_ItS5_ItEE+0x16dc>
  42f5c0:	008faea8 	.word	0x008faea8
  42f5c4:	008fad40 	.word	0x008fad40
  42f5c8:	008fabd0 	.word	0x008fabd0
  42f5cc:	008fa958 	.word	0x008fa958
  42f5d0:	00907c64 	.word	0x00907c64
  42f5d4:	008fa98c 	.word	0x008fa98c
