/* _ZN17CharacterAnimator11synchronizeERiN16AnimationManager4ClipES2_
 * CharacterAnimator::synchronize(int&, AnimationManager::Clip, AnimationManager::Clip)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4506
 * Address: 0x004cda00  Size: 0x144
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:CharacterAnimator
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 4506
 * Status: analysis listing
 */

004cda00 <_ZN17CharacterAnimator11synchronizeERiN16AnimationManager4ClipES2_>:
  4cda00:	e24dd008 	sub	sp, sp, #8	; 0x8
  4cda04:	e92d4070 	push	{r4, r5, r6, lr}
  4cda08:	ed2d8b02 	vstmdb	sp!, {d8}
  4cda0c:	e59d4030 	ldr	r4, [sp, #48]
  4cda10:	e28dc018 	add	ip, sp, #24	; 0x18
  4cda14:	e1a05000 	mov	r5, r0
  4cda18:	e35400d4 	cmp	r4, #212	; 0xd4
  4cda1c:	e1a06001 	mov	r6, r1
  4cda20:	e88c000c 	stm	ip, {r2, r3}
  4cda24:	e59d3058 	ldr	r3, [sp, #88]
  4cda28:	0a000028 	beq	4cdad0 <_ZN17CharacterAnimator11synchronizeERiN16AnimationManager4ClipES2_+0xd0>
  4cda2c:	e35400d7 	cmp	r4, #215	; 0xd7
  4cda30:	0a000005 	beq	4cda4c <_ZN17CharacterAnimator11synchronizeERiN16AnimationManager4ClipES2_+0x4c>
  4cda34:	e3a03000 	mov	r3, #0	; 0x0
  4cda38:	e1a00003 	mov	r0, r3
  4cda3c:	ecbd8b02 	vldmia	sp!, {d8}
  4cda40:	e8bd4070 	pop	{r4, r5, r6, lr}
  4cda44:	e28dd008 	add	sp, sp, #8	; 0x8
  4cda48:	e12fff1e 	bx	lr
  4cda4c:	e35300d4 	cmp	r3, #212	; 0xd4
  4cda50:	1afffff7 	bne	4cda34 <_ZN17CharacterAnimator11synchronizeERiN16AnimationManager4ClipES2_+0x34>
  4cda54:	e3a01000 	mov	r1, #0	; 0x0
  4cda58:	e59503e0 	ldr	r0, [r5, #992]
  4cda5c:	ebfff538 	bl	4caf44 <_ZNK12AnimatorTree11getAnimatorEi>
  4cda60:	e5903000 	ldr	r3, [r0]
  4cda64:	e1a0e00f 	mov	lr, pc
  4cda68:	e593f044 	ldr	pc, [r3, #68]
  4cda6c:	e5903000 	ldr	r3, [r0]
  4cda70:	e1a04000 	mov	r4, r0
  4cda74:	e3530000 	cmp	r3, #0	; 0x0
  4cda78:	0a000021 	beq	4cdb04 <_ZN17CharacterAnimator11synchronizeERiN16AnimationManager4ClipES2_+0x104>
  4cda7c:	e3a01000 	mov	r1, #0	; 0x0
  4cda80:	e59503e0 	ldr	r0, [r5, #992]
  4cda84:	ed938a01 	flds	s16, [r3, #4]
  4cda88:	ebfff52d 	bl	4caf44 <_ZNK12AnimatorTree11getAnimatorEi>
  4cda8c:	e5903000 	ldr	r3, [r0]
  4cda90:	e1a0e00f 	mov	lr, pc
  4cda94:	e593f044 	ldr	pc, [r3, #68]
  4cda98:	e5903000 	ldr	r3, [r0]
  4cda9c:	e1a04000 	mov	r4, r0
  4cdaa0:	e3530000 	cmp	r3, #0	; 0x0
  4cdaa4:	0a00000c 	beq	4cdadc <_ZN17CharacterAnimator11synchronizeERiN16AnimationManager4ClipES2_+0xdc>
  4cdaa8:	e1a00003 	mov	r0, r3
  4cdaac:	e5933000 	ldr	r3, [r3]
  4cdab0:	e1a0e00f 	mov	lr, pc
  4cdab4:	e593f030 	ldr	pc, [r3, #48]
  4cdab8:	e3a03001 	mov	r3, #1	; 0x1
  4cdabc:	ee070a90 	fmsr	s15, r0
  4cdac0:	ee388a67 	fsubs	s16, s16, s15
  4cdac4:	eebd8ac8 	ftosizs	s16, s16
  4cdac8:	ed868a00 	fsts	s16, [r6]
  4cdacc:	eaffffd9 	b	4cda38 <_ZN17CharacterAnimator11synchronizeERiN16AnimationManager4ClipES2_+0x38>
  4cdad0:	e35300d7 	cmp	r3, #215	; 0xd7
  4cdad4:	1affffd6 	bne	4cda34 <_ZN17CharacterAnimator11synchronizeERiN16AnimationManager4ClipES2_+0x34>
  4cdad8:	eaffffdd 	b	4cda54 <_ZN17CharacterAnimator11synchronizeERiN16AnimationManager4ClipES2_+0x54>
  4cdadc:	e59f0048 	ldr	r0, [pc, #72]	; 4cdb2c <_ZN17CharacterAnimator11synchronizeERiN16AnimationManager4ClipES2_+0x12c>
  4cdae0:	e3a010a6 	mov	r1, #166	; 0xa6
  4cdae4:	e59f2044 	ldr	r2, [pc, #68]	; 4cdb30 <_ZN17CharacterAnimator11synchronizeERiN16AnimationManager4ClipES2_+0x130>
  4cdae8:	e59f3044 	ldr	r3, [pc, #68]	; 4cdb34 <_ZN17CharacterAnimator11synchronizeERiN16AnimationManager4ClipES2_+0x134>
  4cdaec:	e08f0000 	add	r0, pc, r0
  4cdaf0:	e08f2002 	add	r2, pc, r2
  4cdaf4:	e08f3003 	add	r3, pc, r3
  4cdaf8:	ebfa8e20 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4cdafc:	e5943000 	ldr	r3, [r4]
  4cdb00:	eaffffe8 	b	4cdaa8 <_ZN17CharacterAnimator11synchronizeERiN16AnimationManager4ClipES2_+0xa8>
  4cdb04:	e59f002c 	ldr	r0, [pc, #44]	; 4cdb38 <_ZN17CharacterAnimator11synchronizeERiN16AnimationManager4ClipES2_+0x138>
  4cdb08:	e3a010a6 	mov	r1, #166	; 0xa6
  4cdb0c:	e59f2028 	ldr	r2, [pc, #40]	; 4cdb3c <_ZN17CharacterAnimator11synchronizeERiN16AnimationManager4ClipES2_+0x13c>
  4cdb10:	e59f3028 	ldr	r3, [pc, #40]	; 4cdb40 <_ZN17CharacterAnimator11synchronizeERiN16AnimationManager4ClipES2_+0x140>
  4cdb14:	e08f0000 	add	r0, pc, r0
  4cdb18:	e08f2002 	add	r2, pc, r2
  4cdb1c:	e08f3003 	add	r3, pc, r3
  4cdb20:	ebfa8e16 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4cdb24:	e5943000 	ldr	r3, [r4]
  4cdb28:	eaffffd3 	b	4cda7c <_ZN17CharacterAnimator11synchronizeERiN16AnimationManager4ClipES2_+0x7c>
  4cdb2c:	0085c2a8 	.word	0x0085c2a8
  4cdb30:	008772f8 	.word	0x008772f8
  4cdb34:	0085c2dc 	.word	0x0085c2dc
  4cdb38:	0085c280 	.word	0x0085c280
  4cdb3c:	008772d0 	.word	0x008772d0
  4cdb40:	0085c2b4 	.word	0x0085c2b4
