/* _ZN9Character15canDetectTargetEPS_
 * Character::canDetectTarget(Character*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 6895
 * Address: 0x0057efa4  Size: 0x194
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 6895
 * Status: analysis listing
 */

0057efa4 <_ZN9Character15canDetectTargetEPS_>:
  57efa4:	e92d4030 	push	{r4, r5, lr}
  57efa8:	ed2d8b04 	vstmdb	sp!, {d8-d9}
  57efac:	e1a04000 	mov	r4, r0
  57efb0:	e24dd04c 	sub	sp, sp, #76	; 0x4c
  57efb4:	e5913000 	ldr	r3, [r1]
  57efb8:	e28d003c 	add	r0, sp, #60	; 0x3c
  57efbc:	e1a05001 	mov	r5, r1
  57efc0:	e1a0e00f 	mov	lr, pc
  57efc4:	e593f06c 	ldr	pc, [r3, #108]
  57efc8:	e5943000 	ldr	r3, [r4]
  57efcc:	e28d0030 	add	r0, sp, #48	; 0x30
  57efd0:	e1a01004 	mov	r1, r4
  57efd4:	e1a0e00f 	mov	lr, pc
  57efd8:	e593f06c 	ldr	pc, [r3, #108]
  57efdc:	ed9d7a10 	flds	s14, [sp, #64]
  57efe0:	eddd7a0d 	flds	s15, [sp, #52]
  57efe4:	ee777a67 	fsubs	s15, s14, s15
  57efe8:	ed9d6a0f 	flds	s12, [sp, #60]
  57efec:	eddd6a0c 	flds	s13, [sp, #48]
  57eff0:	e2843e93 	add	r3, r4, #2352	; 0x930
  57eff4:	e283300c 	add	r3, r3, #12	; 0xc
  57eff8:	ed937a00 	flds	s14, [r3]
  57effc:	ee677aa7 	fmuls	s15, s15, s15
  57f000:	ee766a66 	fsubs	s13, s12, s13
  57f004:	ed9d6a11 	flds	s12, [sp, #68]
  57f008:	ee467aa6 	fmacs	s15, s13, s13
  57f00c:	eddd6a0e 	flds	s13, [sp, #56]
  57f010:	ee766a66 	fsubs	s13, s12, s13
  57f014:	ee467aa6 	fmacs	s15, s13, s13
  57f018:	ee277a07 	fmuls	s14, s14, s14
  57f01c:	eeb47ae7 	fcmpes	s14, s15
  57f020:	eef1fa10 	fmstat
  57f024:	aa00000d 	bge	57f060 <_ZN9Character15canDetectTargetEPS_+0xbc>
  57f028:	e2843e93 	add	r3, r4, #2352	; 0x930
  57f02c:	e2833008 	add	r3, r3, #8	; 0x8
  57f030:	ed937a00 	flds	s14, [r3]
  57f034:	ee277a07 	fmuls	s14, s14, s14
  57f038:	eeb47ae7 	fcmpes	s14, s15
  57f03c:	eef1fa10 	fmstat
  57f040:	b3a00000 	movlt	r0, #0	; 0x0
  57f044:	aa000002 	bge	57f054 <_ZN9Character15canDetectTargetEPS_+0xb0>
  57f048:	e28dd04c 	add	sp, sp, #76	; 0x4c
  57f04c:	ecbd8b04 	vldmia	sp!, {d8-d9}
  57f050:	e8bd8030 	pop	{r4, r5, pc}
  57f054:	e5d436de 	ldrb	r3, [r4, #1758]
  57f058:	e3530000 	cmp	r3, #0	; 0x0
  57f05c:	0a000001 	beq	57f068 <_ZN9Character15canDetectTargetEPS_+0xc4>
  57f060:	e3a00001 	mov	r0, #1	; 0x1
  57f064:	eafffff7 	b	57f048 <_ZN9Character15canDetectTargetEPS_+0xa4>
  57f068:	e1a01005 	mov	r1, r5
  57f06c:	e28d0024 	add	r0, sp, #36	; 0x24
  57f070:	e5953000 	ldr	r3, [r5]
  57f074:	e1a0e00f 	mov	lr, pc
  57f078:	e593f06c 	ldr	pc, [r3, #108]
  57f07c:	e1a01004 	mov	r1, r4
  57f080:	e5943000 	ldr	r3, [r4]
  57f084:	e28d0018 	add	r0, sp, #24	; 0x18
  57f088:	e1a0e00f 	mov	lr, pc
  57f08c:	e593f06c 	ldr	pc, [r3, #108]
  57f090:	ed9d7a09 	flds	s14, [sp, #36]
  57f094:	eddd7a06 	flds	s15, [sp, #24]
  57f098:	ee777a67 	fsubs	s15, s14, s15
  57f09c:	eddd6a0a 	flds	s13, [sp, #40]
  57f0a0:	ed9d7a07 	flds	s14, [sp, #28]
  57f0a4:	e28d000c 	add	r0, sp, #12	; 0xc
  57f0a8:	ee367ac7 	fsubs	s14, s13, s14
  57f0ac:	edcd7a03 	fsts	s15, [sp, #12]
  57f0b0:	eddd6a0b 	flds	s13, [sp, #44]
  57f0b4:	eddd7a08 	flds	s15, [sp, #32]
  57f0b8:	ee767ae7 	fsubs	s15, s13, s15
  57f0bc:	ed8d7a04 	fsts	s14, [sp, #16]
  57f0c0:	edcd7a05 	fsts	s15, [sp, #20]
  57f0c4:	ebf9d5c3 	bl	3f47d8 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  57f0c8:	e1a01004 	mov	r1, r4
  57f0cc:	e5943000 	ldr	r3, [r4]
  57f0d0:	e2844d25 	add	r4, r4, #2368	; 0x940
  57f0d4:	e1a02000 	mov	r2, r0
  57f0d8:	e1a0000d 	mov	r0, sp
  57f0dc:	ed929a02 	flds	s18, [r2, #8]
  57f0e0:	edd28a00 	flds	s17, [r2]
  57f0e4:	ed928a01 	flds	s16, [r2, #4]
  57f0e8:	e1a0e00f 	mov	lr, pc
  57f0ec:	e593f078 	ldr	pc, [r3, #120]
  57f0f0:	ed947a00 	flds	s14, [r4]
  57f0f4:	eddf7a0e 	flds	s15, [pc, #56]
  57f0f8:	ee676a27 	fmuls	s13, s14, s15
  57f0fc:	ee160a90 	fmrs	r0, s13
  57f100:	ebf7c763 	bl	370e94 <_ZN3glf11GlobalsBaseD1Ev-0x6b4>
  57f104:	eddd7a01 	flds	s15, [sp, #4]
  57f108:	ee687a27 	fmuls	s15, s16, s15
  57f10c:	ed9d7a00 	flds	s14, [sp]
  57f110:	ee487a87 	fmacs	s15, s17, s14
  57f114:	ed9d7a02 	flds	s14, [sp, #8]
  57f118:	ee497a07 	fmacs	s15, s18, s14
  57f11c:	ee070a10 	fmsr	s14, r0
  57f120:	eeb47ae7 	fcmpes	s14, s15
  57f124:	eef1fa10 	fmstat
  57f128:	83a00000 	movhi	r0, #0	; 0x0
  57f12c:	93a00001 	movls	r0, #1	; 0x1
  57f130:	eaffffc4 	b	57f048 <_ZN9Character15canDetectTargetEPS_+0xa4>
  57f134:	3c8efa35 	.word	0x3c8efa35
