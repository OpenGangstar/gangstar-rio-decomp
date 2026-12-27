/* _ZN16PhysicAttributes10LoadArraysEPKc
 * PhysicAttributes::LoadArrays(char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16328
 * Address: 0x003dba78  Size: 0x480
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:PhysicAttributes; source candidate from embedded path
 * Source file candidate: PhysicAttributes.cpp
 * Section: .text
 * Alias symbol indices: 16328
 * Status: analysis listing
 */

003dba78 <_ZN16PhysicAttributes10LoadArraysEPKc>:
  3dba78:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  3dba7c:	e59f4448 	ldr	r4, [pc, #1096]	; 3dbecc <_ZN16PhysicAttributes10LoadArraysEPKc+0x454>
  3dba80:	e59f5448 	ldr	r5, [pc, #1096]	; 3dbed0 <_ZN16PhysicAttributes10LoadArraysEPKc+0x458>
  3dba84:	e3083e39 	movw	r3, #36409	; 0x8e39
  3dba88:	e08f4004 	add	r4, pc, r4
  3dba8c:	e59f6440 	ldr	r6, [pc, #1088]	; 3dbed4 <_ZN16PhysicAttributes10LoadArraysEPKc+0x45c>
  3dba90:	e34338e3 	movt	r3, #14563	; 0x38e3
  3dba94:	e24ddf49 	sub	sp, sp, #292	; 0x124
  3dba98:	e7942005 	ldr	r2, [r4, r5]
  3dba9c:	e1a0a000 	mov	sl, r0
  3dbaa0:	e794c006 	ldr	ip, [r4, r6]
  3dbaa4:	e592100c 	ldr	r1, [r2, #12]
  3dbaa8:	e5927010 	ldr	r7, [r2, #16]
  3dbaac:	e59c2000 	ldr	r2, [ip]
  3dbab0:	e0617007 	rsb	r7, r1, r7
  3dbab4:	e1a07147 	asr	r7, r7, #2
  3dbab8:	e58d211c 	str	r2, [sp, #284]
  3dbabc:	e0070793 	mul	r7, r3, r7
  3dbac0:	e3570000 	cmp	r7, #0	; 0x0
  3dbac4:	1a000097 	bne	3dbd28 <_ZN16PhysicAttributes10LoadArraysEPKc+0x2b0>
  3dbac8:	e59f3408 	ldr	r3, [pc, #1032]	; 3dbed8 <_ZN16PhysicAttributes10LoadArraysEPKc+0x460>
  3dbacc:	e7943003 	ldr	r3, [r4, r3]
  3dbad0:	e5d33000 	ldrb	r3, [r3]
  3dbad4:	e3530000 	cmp	r3, #0	; 0x0
  3dbad8:	0a000012 	beq	3dbb28 <_ZN16PhysicAttributes10LoadArraysEPKc+0xb0>
  3dbadc:	e59f13f8 	ldr	r1, [pc, #1016]	; 3dbedc <_ZN16PhysicAttributes10LoadArraysEPKc+0x464>
  3dbae0:	e08f1001 	add	r1, pc, r1
  3dbae4:	ebfe5604 	bl	3712fc <_ZN3glf11GlobalsBaseD1Ev-0x24c>
  3dbae8:	e3500000 	cmp	r0, #0	; 0x0
  3dbaec:	0a00000d 	beq	3dbb28 <_ZN16PhysicAttributes10LoadArraysEPKc+0xb0>
  3dbaf0:	e28d8e12 	add	r8, sp, #288	; 0x120
  3dbaf4:	e06a2000 	rsb	r2, sl, r0
  3dbaf8:	e1a0100a 	mov	r1, sl
  3dbafc:	e5687104 	strb	r7, [r8, #-260]!
  3dbb00:	e1a00008 	mov	r0, r8
  3dbb04:	ebfe53e3 	bl	370a98 <_ZN3glf11GlobalsBaseD1Ev-0xab0>
  3dbb08:	e1a00008 	mov	r0, r8
  3dbb0c:	ebfe5294 	bl	370564 <_ZN3glf11GlobalsBaseD1Ev-0xfe4>
  3dbb10:	e59f13c8 	ldr	r1, [pc, #968]	; 3dbee0 <_ZN16PhysicAttributes10LoadArraysEPKc+0x468>
  3dbb14:	e3a0200c 	mov	r2, #12	; 0xc
  3dbb18:	e1a0a008 	mov	sl, r8
  3dbb1c:	e08f1001 	add	r1, pc, r1
  3dbb20:	e0880000 	add	r0, r8, r0
  3dbb24:	ebfe5522 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  3dbb28:	e59f13b4 	ldr	r1, [pc, #948]	; 3dbee4 <_ZN16PhysicAttributes10LoadArraysEPKc+0x46c>
  3dbb2c:	e3073abc 	movw	r3, #31420	; 0x7abc
  3dbb30:	e3403001 	movt	r3, #1	; 0x1
  3dbb34:	e28d800c 	add	r8, sp, #12	; 0xc
  3dbb38:	e1a0200a 	mov	r2, sl
  3dbb3c:	e1a00008 	mov	r0, r8
  3dbb40:	e7941001 	ldr	r1, [r4, r1]
  3dbb44:	e59f739c 	ldr	r7, [pc, #924]	; 3dbee8 <_ZN16PhysicAttributes10LoadArraysEPKc+0x470>
  3dbb48:	e5911000 	ldr	r1, [r1]
  3dbb4c:	e7913003 	ldr	r3, [r1, r3]
  3dbb50:	e593302c 	ldr	r3, [r3, #44]
  3dbb54:	e1a01003 	mov	r1, r3
  3dbb58:	e5933000 	ldr	r3, [r3]
  3dbb5c:	e1a0e00f 	mov	lr, pc
  3dbb60:	e593f00c 	ldr	pc, [r3, #12]
  3dbb64:	eb0068aa 	bl	3f5e14 <_ZN3glf9SingletonI16GameDataFilesMgrE11GetInstanceEv>
  3dbb68:	e3a01000 	mov	r1, #0	; 0x0
  3dbb6c:	ebfeba08 	bl	38a394 <_ZN16GameDataFilesMgr7getFileENS_5mmfIDE>
  3dbb70:	e7943007 	ldr	r3, [r4, r7]
  3dbb74:	e3500000 	cmp	r0, #0	; 0x0
  3dbb78:	e1a0b000 	mov	fp, r0
  3dbb7c:	e5830000 	str	r0, [r3]
  3dbb80:	0a00006f 	beq	3dbd44 <_ZN16PhysicAttributes10LoadArraysEPKc+0x2cc>
  3dbb84:	e794a005 	ldr	sl, [r4, r5]
  3dbb88:	e30f1ef4 	movw	r1, #65268	; 0xfef4
  3dbb8c:	e34f1fff 	movt	r1, #65535	; 0xffff
  3dbb90:	e28dce12 	add	ip, sp, #288	; 0x120
  3dbb94:	e3a00001 	mov	r0, #1	; 0x1
  3dbb98:	e3002d40 	movw	r2, #3392	; 0xd40
  3dbb9c:	e59a3030 	ldr	r3, [sl, #48]
  3dbba0:	e3402003 	movt	r2, #3	; 0x3
  3dbba4:	e18c00b1 	strh	r0, [ip, r1]
  3dbba8:	e59a102c 	ldr	r1, [sl, #44]
  3dbbac:	e0619003 	rsb	r9, r1, r3
  3dbbb0:	e1a090c9 	asr	r9, r9, #1
  3dbbb4:	e1590002 	cmp	r9, r2
  3dbbb8:	82811a61 	addhi	r1, r1, #397312	; 0x61000
  3dbbbc:	82811d2a 	addhi	r1, r1, #2688	; 0xa80
  3dbbc0:	858a1030 	strhi	r1, [sl, #48]
  3dbbc4:	8a00001c 	bhi	3dbc3c <_ZN16PhysicAttributes10LoadArraysEPKc+0x1c4>
  3dbbc8:	e58d3000 	str	r3, [sp]
  3dbbcc:	eb010c2b 	bl	41ec80 <_ZSt22__uninitialized_move_aIPN6glitch5scene15SLodSegmentInfoES3_NS0_4core10SAllocatorIS2_LNS0_6memory13E_MEMORY_HINTE0EEEET0_T_SA_S9_RT1_+0x6468>
  3dbbd0:	e59d3000 	ldr	r3, [sp]
  3dbbd4:	e2602bc3 	rsb	r2, r0, #199680	; 0x30c00
  3dbbd8:	e2922d05 	adds	r2, r2, #320	; 0x140
  3dbbdc:	0a000016 	beq	3dbc3c <_ZN16PhysicAttributes10LoadArraysEPKc+0x1c4>
  3dbbe0:	e59a1034 	ldr	r1, [sl, #52]
  3dbbe4:	e0631001 	rsb	r1, r3, r1
  3dbbe8:	e15200c1 	cmp	r2, r1, asr #1
  3dbbec:	8a000059 	bhi	3dbd58 <_ZN16PhysicAttributes10LoadArraysEPKc+0x2e0>
  3dbbf0:	e30f0ef0 	movw	r0, #65264	; 0xfef0
  3dbbf4:	e28dce12 	add	ip, sp, #288	; 0x120
  3dbbf8:	e34f0fff 	movt	r0, #65535	; 0xffff
  3dbbfc:	e1a01002 	mov	r1, r2
  3dbc00:	e3a0e001 	mov	lr, #1	; 0x1
  3dbc04:	e18ce0b0 	strh	lr, [ip, r0]
  3dbc08:	e3530000 	cmp	r3, #0	; 0x0
  3dbc0c:	128dee12 	addne	lr, sp, #288	; 0x120
  3dbc10:	119ee0b0 	ldrhne	lr, [lr, r0]
  3dbc14:	11c3e0b0 	strhne	lr, [r3]
  3dbc18:	e2511001 	subs	r1, r1, #1	; 0x1
  3dbc1c:	e2833002 	add	r3, r3, #2	; 0x2
  3dbc20:	1afffff8 	bne	3dbc08 <_ZN16PhysicAttributes10LoadArraysEPKc+0x190>
  3dbc24:	e7940007 	ldr	r0, [r4, r7]
  3dbc28:	e7943005 	ldr	r3, [r4, r5]
  3dbc2c:	e590b000 	ldr	fp, [r0]
  3dbc30:	e5931030 	ldr	r1, [r3, #48]
  3dbc34:	e0812082 	add	r2, r1, r2, lsl #1
  3dbc38:	e5832030 	str	r2, [r3, #48]
  3dbc3c:	e59f12a8 	ldr	r1, [pc, #680]	; 3dbeec <_ZN16PhysicAttributes10LoadArraysEPKc+0x474>
  3dbc40:	e28da018 	add	sl, sp, #24	; 0x18
  3dbc44:	e1a0200b 	mov	r2, fp
  3dbc48:	e1a0000a 	mov	r0, sl
  3dbc4c:	e08f1001 	add	r1, pc, r1
  3dbc50:	ebfec0e0 	bl	38bfd8 <_ZN13MemBlockScopeC1EPKcR16MemoryMappedFile>
  3dbc54:	e1a01008 	mov	r1, r8
  3dbc58:	e7940005 	ldr	r0, [r4, r5]
  3dbc5c:	ebfff734 	bl	3d9934 <_ZN9PhysicMgr5load2ERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEE>
  3dbc60:	e7943007 	ldr	r3, [r4, r7]
  3dbc64:	e5930000 	ldr	r0, [r3]
  3dbc68:	ebfec2a7 	bl	38c70c <_ZN16MemoryMappedFile8flushAllEv>
  3dbc6c:	e1a0000a 	mov	r0, sl
  3dbc70:	ebfec12e 	bl	38c130 <_ZN13MemBlockScopeD1Ev>
  3dbc74:	e59d000c 	ldr	r0, [sp, #12]
  3dbc78:	e3500000 	cmp	r0, #0	; 0x0
  3dbc7c:	0a000000 	beq	3dbc84 <_ZN16PhysicAttributes10LoadArraysEPKc+0x20c>
  3dbc80:	ebfeb655 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  3dbc84:	eef77a00 	fconsts	s15, #112
  3dbc88:	e59f3260 	ldr	r3, [pc, #608]	; 3dbef0 <_ZN16PhysicAttributes10LoadArraysEPKc+0x478>
  3dbc8c:	ed9f7a8c 	flds	s14, [pc, #560]
  3dbc90:	eddf6a8c 	flds	s13, [pc, #560]
  3dbc94:	e7943003 	ldr	r3, [r4, r3]
  3dbc98:	edc36a02 	fsts	s13, [r3, #8]
  3dbc9c:	edc36a01 	fsts	s13, [r3, #4]
  3dbca0:	ed837a03 	fsts	s14, [r3, #12]
  3dbca4:	ed837a06 	fsts	s14, [r3, #24]
  3dbca8:	ed837a07 	fsts	s14, [r3, #28]
  3dbcac:	ed837a08 	fsts	s14, [r3, #32]
  3dbcb0:	ed837a0a 	fsts	s14, [r3, #40]
  3dbcb4:	ed837a0b 	fsts	s14, [r3, #44]
  3dbcb8:	ed837a0c 	fsts	s14, [r3, #48]
  3dbcbc:	ed837a0f 	fsts	s14, [r3, #60]
  3dbcc0:	ed837a10 	fsts	s14, [r3, #64]
  3dbcc4:	ed837a11 	fsts	s14, [r3, #68]
  3dbcc8:	edc37a00 	fsts	s15, [r3]
  3dbccc:	edc37a04 	fsts	s15, [r3, #16]
  3dbcd0:	edc37a05 	fsts	s15, [r3, #20]
  3dbcd4:	edc37a09 	fsts	s15, [r3, #36]
  3dbcd8:	edc37a0d 	fsts	s15, [r3, #52]
  3dbcdc:	edc37a0e 	fsts	s15, [r3, #56]
  3dbce0:	edc37a13 	fsts	s15, [r3, #76]
  3dbce4:	edc37a12 	fsts	s15, [r3, #72]
  3dbce8:	edc37a14 	fsts	s15, [r3, #80]
  3dbcec:	edc37a15 	fsts	s15, [r3, #84]
  3dbcf0:	edc37a16 	fsts	s15, [r3, #88]
  3dbcf4:	edc37a17 	fsts	s15, [r3, #92]
  3dbcf8:	edc37a18 	fsts	s15, [r3, #96]
  3dbcfc:	edc37a19 	fsts	s15, [r3, #100]
  3dbd00:	edc37a1a 	fsts	s15, [r3, #104]
  3dbd04:	edc37a1c 	fsts	s15, [r3, #112]
  3dbd08:	edc37a1b 	fsts	s15, [r3, #108]
  3dbd0c:	edc37a1d 	fsts	s15, [r3, #116]
  3dbd10:	edc37a1e 	fsts	s15, [r3, #120]
  3dbd14:	edc37a1f 	fsts	s15, [r3, #124]
  3dbd18:	edc37a20 	fsts	s15, [r3, #128]
  3dbd1c:	ed837a23 	fsts	s14, [r3, #140]
  3dbd20:	edc37a22 	fsts	s15, [r3, #136]
  3dbd24:	ed837a21 	fsts	s14, [r3, #132]
  3dbd28:	e7943006 	ldr	r3, [r4, r6]
  3dbd2c:	e59d211c 	ldr	r2, [sp, #284]
  3dbd30:	e5933000 	ldr	r3, [r3]
  3dbd34:	e1520003 	cmp	r2, r3
  3dbd38:	1a00005d 	bne	3dbeb4 <_ZN16PhysicAttributes10LoadArraysEPKc+0x43c>
  3dbd3c:	e28ddf49 	add	sp, sp, #292	; 0x124
  3dbd40:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  3dbd44:	e59d000c 	ldr	r0, [sp, #12]
  3dbd48:	e3500000 	cmp	r0, #0	; 0x0
  3dbd4c:	0afffff5 	beq	3dbd28 <_ZN16PhysicAttributes10LoadArraysEPKc+0x2b0>
  3dbd50:	ebfeb621 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  3dbd54:	eafffff3 	b	3dbd28 <_ZN16PhysicAttributes10LoadArraysEPKc+0x2b0>
  3dbd58:	e30f1fff 	movw	r1, #65535	; 0xffff
  3dbd5c:	e3471fff 	movt	r1, #32767	; 0x7fff
  3dbd60:	e0601001 	rsb	r1, r0, r1
  3dbd64:	e1520001 	cmp	r2, r1
  3dbd68:	8a000052 	bhi	3dbeb8 <_ZN16PhysicAttributes10LoadArraysEPKc+0x440>
  3dbd6c:	e1520000 	cmp	r2, r0
  3dbd70:	20801002 	addcs	r1, r0, r2
  3dbd74:	30801000 	addcc	r1, r0, r0
  3dbd78:	e1500001 	cmp	r0, r1
  3dbd7c:	83e0b001 	mvnhi	fp, #1	; 0x1
  3dbd80:	9a000044 	bls	3dbe98 <_ZN16PhysicAttributes10LoadArraysEPKc+0x420>
  3dbd84:	e1a0000b 	mov	r0, fp
  3dbd88:	e58d2004 	str	r2, [sp, #4]
  3dbd8c:	e58d3000 	str	r3, [sp]
  3dbd90:	ebfec174 	bl	38c368 <_Z11CustomAllocj>
  3dbd94:	e59d3000 	ldr	r3, [sp]
  3dbd98:	e59d2004 	ldr	r2, [sp, #4]
  3dbd9c:	e1a0a000 	mov	sl, r0
  3dbda0:	e30f0ef4 	movw	r0, #65268	; 0xfef4
  3dbda4:	e08a9089 	add	r9, sl, r9, lsl #1
  3dbda8:	e34f0fff 	movt	r0, #65535	; 0xffff
  3dbdac:	e1a01002 	mov	r1, r2
  3dbdb0:	ea000000 	b	3dbdb8 <_ZN16PhysicAttributes10LoadArraysEPKc+0x340>
  3dbdb4:	e2899002 	add	r9, r9, #2	; 0x2
  3dbdb8:	e3590000 	cmp	r9, #0	; 0x0
  3dbdbc:	128dce12 	addne	ip, sp, #288	; 0x120
  3dbdc0:	119cc0b0 	ldrhne	ip, [ip, r0]
  3dbdc4:	11c9c0b0 	strhne	ip, [r9]
  3dbdc8:	e2511001 	subs	r1, r1, #1	; 0x1
  3dbdcc:	1afffff8 	bne	3dbdb4 <_ZN16PhysicAttributes10LoadArraysEPKc+0x33c>
  3dbdd0:	e7940005 	ldr	r0, [r4, r5]
  3dbdd4:	e590002c 	ldr	r0, [r0, #44]
  3dbdd8:	e1530000 	cmp	r3, r0
  3dbddc:	01a0100a 	moveq	r1, sl
  3dbde0:	0a00000c 	beq	3dbe18 <_ZN16PhysicAttributes10LoadArraysEPKc+0x3a0>
  3dbde4:	e280c002 	add	ip, r0, #2	; 0x2
  3dbde8:	e06c3003 	rsb	r3, ip, r3
  3dbdec:	e3c3c001 	bic	ip, r3, #1	; 0x1
  3dbdf0:	e28cc002 	add	ip, ip, #2	; 0x2
  3dbdf4:	e08a3001 	add	r3, sl, r1
  3dbdf8:	e3530000 	cmp	r3, #0	; 0x0
  3dbdfc:	1190e0b1 	ldrhne	lr, [r0, r1]
  3dbe00:	118ae0b1 	strhne	lr, [sl, r1]
  3dbe04:	e2811002 	add	r1, r1, #2	; 0x2
  3dbe08:	e151000c 	cmp	r1, ip
  3dbe0c:	1afffff8 	bne	3dbdf4 <_ZN16PhysicAttributes10LoadArraysEPKc+0x37c>
  3dbe10:	e0803001 	add	r3, r0, r1
  3dbe14:	e08a1001 	add	r1, sl, r1
  3dbe18:	e7940005 	ldr	r0, [r4, r5]
  3dbe1c:	e0819082 	add	r9, r1, r2, lsl #1
  3dbe20:	e5901030 	ldr	r1, [r0, #48]
  3dbe24:	e1510003 	cmp	r1, r3
  3dbe28:	0a00000c 	beq	3dbe60 <_ZN16PhysicAttributes10LoadArraysEPKc+0x3e8>
  3dbe2c:	e2830002 	add	r0, r3, #2	; 0x2
  3dbe30:	e3a02000 	mov	r2, #0	; 0x0
  3dbe34:	e0601001 	rsb	r1, r0, r1
  3dbe38:	e3c10001 	bic	r0, r1, #1	; 0x1
  3dbe3c:	e2800002 	add	r0, r0, #2	; 0x2
  3dbe40:	e0891002 	add	r1, r9, r2
  3dbe44:	e3510000 	cmp	r1, #0	; 0x0
  3dbe48:	119310b2 	ldrhne	r1, [r3, r2]
  3dbe4c:	118910b2 	strhne	r1, [r9, r2]
  3dbe50:	e2822002 	add	r2, r2, #2	; 0x2
  3dbe54:	e1520000 	cmp	r2, r0
  3dbe58:	1afffff8 	bne	3dbe40 <_ZN16PhysicAttributes10LoadArraysEPKc+0x3c8>
  3dbe5c:	e0899002 	add	r9, r9, r2
  3dbe60:	e7943005 	ldr	r3, [r4, r5]
  3dbe64:	e593002c 	ldr	r0, [r3, #44]
  3dbe68:	e3500000 	cmp	r0, #0	; 0x0
  3dbe6c:	0a000002 	beq	3dbe7c <_ZN16PhysicAttributes10LoadArraysEPKc+0x404>
  3dbe70:	e3a01000 	mov	r1, #0	; 0x0
  3dbe74:	ebfec141 	bl	38c380 <_Z10CustomFreePvi>
  3dbe78:	e7943005 	ldr	r3, [r4, r5]
  3dbe7c:	e7941007 	ldr	r1, [r4, r7]
  3dbe80:	e08a200b 	add	r2, sl, fp
  3dbe84:	e5839030 	str	r9, [r3, #48]
  3dbe88:	e5832034 	str	r2, [r3, #52]
  3dbe8c:	e591b000 	ldr	fp, [r1]
  3dbe90:	e583a02c 	str	sl, [r3, #44]
  3dbe94:	eaffff68 	b	3dbc3c <_ZN16PhysicAttributes10LoadArraysEPKc+0x1c4>
  3dbe98:	e3e0a102 	mvn	sl, #-2147483648	; 0x80000000
  3dbe9c:	e151000a 	cmp	r1, sl
  3dbea0:	31a0a001 	movcc	sl, r1
  3dbea4:	e35a0000 	cmp	sl, #0	; 0x0
  3dbea8:	e1a0b08a 	lsl	fp, sl, #1
  3dbeac:	0affffbb 	beq	3dbda0 <_ZN16PhysicAttributes10LoadArraysEPKc+0x328>
  3dbeb0:	eaffffb3 	b	3dbd84 <_ZN16PhysicAttributes10LoadArraysEPKc+0x30c>
  3dbeb4:	ebfe52dc 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  3dbeb8:	e59f0034 	ldr	r0, [pc, #52]	; 3dbef4 <_ZN16PhysicAttributes10LoadArraysEPKc+0x47c>
  3dbebc:	e08f0000 	add	r0, pc, r0
  3dbec0:	eb21759a 	bl	c39530 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x13f4>
  3dbec4:	43fa0000 	.word	0x43fa0000
  3dbec8:	3e99999a 	.word	0x3e99999a
  3dbecc:	00aa9a1c 	.word	0x00aa9a1c
  3dbed0:	00004680 	.word	0x00004680
  3dbed4:	00004038 	.word	0x00004038
  3dbed8:	00001c80 	.word	0x00001c80
  3dbedc:	00952910 	.word	0x00952910
  3dbee0:	00952178 	.word	0x00952178
  3dbee4:	000047e0 	.word	0x000047e0
  3dbee8:	00003fa0 	.word	0x00003fa0
  3dbeec:	00952054 	.word	0x00952054
  3dbef0:	00001370 	.word	0x00001370
  3dbef4:	008b38ec 	.word	0x008b38ec
