/* _ZN7Mission7messageEi
 * Mission::message(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32629
 * Address: 0x005cba20  Size: 0x1ec
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:Mission; source candidate from embedded path
 * Source file candidate: Mission.cpp
 * Section: .text
 * Alias symbol indices: 32629
 * Status: analysis listing
 */

005cba20 <_ZN7Mission7messageEi>:
  5cba20:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  5cba24:	e5903024 	ldr	r3, [r0, #36]
  5cba28:	e59f41b8 	ldr	r4, [pc, #440]	; 5cbbe8 <_ZN7Mission7messageEi+0x1c8>
  5cba2c:	e24dd040 	sub	sp, sp, #64	; 0x40
  5cba30:	e1530001 	cmp	r3, r1
  5cba34:	e1a05000 	mov	r5, r0
  5cba38:	e08f4004 	add	r4, pc, r4
  5cba3c:	e1a06001 	mov	r6, r1
  5cba40:	0a00002c 	beq	5cbaf8 <_ZN7Mission7messageEi+0xd8>
  5cba44:	ebfffdca 	bl	5cb174 <_ZN7Mission14setTextToPrintEi>
  5cba48:	e3760001 	cmn	r6, #1	; 0x1
  5cba4c:	0a00002c 	beq	5cbb04 <_ZN7Mission7messageEi+0xe4>
  5cba50:	e59f3194 	ldr	r3, [pc, #404]	; 5cbbec <_ZN7Mission7messageEi+0x1cc>
  5cba54:	e7947003 	ldr	r7, [r4, r3]
  5cba58:	e5976000 	ldr	r6, [r7]
  5cba5c:	e3560000 	cmp	r6, #0	; 0x0
  5cba60:	0a000052 	beq	5cbbb0 <_ZN7Mission7messageEi+0x190>
  5cba64:	ebfddb1b 	bl	5426d8 <_ZN12SoundManager11isSuspendedEv>
  5cba68:	e2508000 	subs	r8, r0, #0	; 0x0
  5cba6c:	1a000032 	bne	5cbb3c <_ZN7Mission7messageEi+0x11c>
  5cba70:	eef77a00 	fconsts	s15, #112
  5cba74:	e59f2174 	ldr	r2, [pc, #372]	; 5cbbf0 <_ZN7Mission7messageEi+0x1d0>
  5cba78:	e28d7018 	add	r7, sp, #24	; 0x18
  5cba7c:	e3a0c001 	mov	ip, #1	; 0x1
  5cba80:	e08f2002 	add	r2, pc, r2
  5cba84:	e5c6c13c 	strb	ip, [r6, #316]
  5cba88:	e1a00007 	mov	r0, r7
  5cba8c:	e1a01006 	mov	r1, r6
  5cba90:	e1a03008 	mov	r3, r8
  5cba94:	ed9f7a52 	flds	s14, [pc, #328]
  5cba98:	e58dc00c 	str	ip, [sp, #12]
  5cba9c:	ed8d7a02 	fsts	s14, [sp, #8]
  5cbaa0:	e58d8000 	str	r8, [sp]
  5cbaa4:	e58d8014 	str	r8, [sp, #20]
  5cbaa8:	edcd7a04 	fsts	s15, [sp, #16]
  5cbaac:	edcd7a01 	fsts	s15, [sp, #4]
  5cbab0:	ebfdd561 	bl	54103c <_ZN12SoundManager6playExEPKcPKN6glitch4core8vector3dIfEEbffbfPFvRN3vox13EmitterHandleEPvNS8_18EmitterExternStateEE>
  5cbab4:	e5c6813c 	strb	r8, [r6, #316]
  5cbab8:	e1a00007 	mov	r0, r7
  5cbabc:	eb0d334d 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  5cbac0:	e59f312c 	ldr	r3, [pc, #300]	; 5cbbf4 <_ZN7Mission7messageEi+0x1d4>
  5cbac4:	e3a02efa 	mov	r2, #4000	; 0xfa0
  5cbac8:	e5852018 	str	r2, [r5, #24]
  5cbacc:	e585201c 	str	r2, [r5, #28]
  5cbad0:	e7947003 	ldr	r7, [r4, r3]
  5cbad4:	e5973000 	ldr	r3, [r7]
  5cbad8:	e3130001 	tst	r3, #1	; 0x1
  5cbadc:	0a000010 	beq	5cbb24 <_ZN7Mission7messageEi+0x104>
  5cbae0:	e59f6110 	ldr	r6, [pc, #272]	; 5cbbf8 <_ZN7Mission7messageEi+0x1d8>
  5cbae4:	e7940006 	ldr	r0, [r4, r6]
  5cbae8:	e5951024 	ldr	r1, [r5, #36]
  5cbaec:	ebf963c2 	bl	4249fc <_ZN11CHudManager19setMissionObjectiveEii>
  5cbaf0:	e28dd040 	add	sp, sp, #64	; 0x40
  5cbaf4:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  5cbaf8:	e3730001 	cmn	r3, #1	; 0x1
  5cbafc:	13a02efa 	movne	r2, #4000	; 0xfa0
  5cbb00:	1a000000 	bne	5cbb08 <_ZN7Mission7messageEi+0xe8>
  5cbb04:	e3a02000 	mov	r2, #0	; 0x0
  5cbb08:	e59f30e4 	ldr	r3, [pc, #228]	; 5cbbf4 <_ZN7Mission7messageEi+0x1d4>
  5cbb0c:	e5852018 	str	r2, [r5, #24]
  5cbb10:	e585201c 	str	r2, [r5, #28]
  5cbb14:	e7947003 	ldr	r7, [r4, r3]
  5cbb18:	e5973000 	ldr	r3, [r7]
  5cbb1c:	e3130001 	tst	r3, #1	; 0x1
  5cbb20:	1affffee 	bne	5cbae0 <_ZN7Mission7messageEi+0xc0>
  5cbb24:	e1a00007 	mov	r0, r7
  5cbb28:	ebf694e2 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  5cbb2c:	e3500000 	cmp	r0, #0	; 0x0
  5cbb30:	1a000010 	bne	5cbb78 <_ZN7Mission7messageEi+0x158>
  5cbb34:	e595201c 	ldr	r2, [r5, #28]
  5cbb38:	eaffffe8 	b	5cbae0 <_ZN7Mission7messageEi+0xc0>
  5cbb3c:	e59f20b8 	ldr	r2, [pc, #184]	; 5cbbfc <_ZN7Mission7messageEi+0x1dc>
  5cbb40:	e28d7040 	add	r7, sp, #64	; 0x40
  5cbb44:	e3a03000 	mov	r3, #0	; 0x0
  5cbb48:	e3e00000 	mvn	r0, #0	; 0x0
  5cbb4c:	e3e01000 	mvn	r1, #0	; 0x0
  5cbb50:	e58d3038 	str	r3, [sp, #56]
  5cbb54:	e7942002 	ldr	r2, [r4, r2]
  5cbb58:	e58d3028 	str	r3, [sp, #40]
  5cbb5c:	e2822008 	add	r2, r2, #8	; 0x8
  5cbb60:	e1cd02f0 	strd	r0, [sp, #32]
  5cbb64:	e5272028 	str	r2, [r7, #-40]!
  5cbb68:	e58d302c 	str	r3, [sp, #44]
  5cbb6c:	e58d3030 	str	r3, [sp, #48]
  5cbb70:	e58d3034 	str	r3, [sp, #52]
  5cbb74:	eaffffcf 	b	5cbab8 <_ZN7Mission7messageEi+0x98>
  5cbb78:	e59f6078 	ldr	r6, [pc, #120]	; 5cbbf8 <_ZN7Mission7messageEi+0x1d8>
  5cbb7c:	e7948006 	ldr	r8, [r4, r6]
  5cbb80:	e1a00008 	mov	r0, r8
  5cbb84:	ebf951db 	bl	4202f8 <_ZN11CHudManagerC1Ev>
  5cbb88:	e1a00007 	mov	r0, r7
  5cbb8c:	ebf69577 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  5cbb90:	e59f3068 	ldr	r3, [pc, #104]	; 5cbc00 <_ZN7Mission7messageEi+0x1e0>
  5cbb94:	e1a00008 	mov	r0, r8
  5cbb98:	e7941003 	ldr	r1, [r4, r3]
  5cbb9c:	e59f3060 	ldr	r3, [pc, #96]	; 5cbc04 <_ZN7Mission7messageEi+0x1e4>
  5cbba0:	e7942003 	ldr	r2, [r4, r3]
  5cbba4:	ebf6939d 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  5cbba8:	e595201c 	ldr	r2, [r5, #28]
  5cbbac:	eaffffcc 	b	5cbae4 <_ZN7Mission7messageEi+0xc4>
  5cbbb0:	eb0d12c8 	bl	9106d8 <_ZN3vox9VoxEngine12GetVoxEngineEv>
  5cbbb4:	e59f104c 	ldr	r1, [pc, #76]	; 5cbc08 <_ZN7Mission7messageEi+0x1e8>
  5cbbb8:	e30021df 	movw	r2, #479	; 0x1df
  5cbbbc:	e3a03001 	mov	r3, #1	; 0x1
  5cbbc0:	e08f1001 	add	r1, pc, r1
  5cbbc4:	e1a08000 	mov	r8, r0
  5cbbc8:	e3a00f56 	mov	r0, #344	; 0x158
  5cbbcc:	ebf701b6 	bl	38c2ac <_Z11CustomAllocjPKcii>
  5cbbd0:	e1a01008 	mov	r1, r8
  5cbbd4:	e1a06000 	mov	r6, r0
  5cbbd8:	ebfdd28c 	bl	540610 <_ZN12SoundManagerC1ERN3vox9VoxEngineE>
  5cbbdc:	e5876000 	str	r6, [r7]
  5cbbe0:	eaffff9f 	b	5cba64 <_ZN7Mission7messageEi+0x44>
  5cbbe4:	00000000 	.word	0x00000000
  5cbbe8:	008b9a6c 	.word	0x008b9a6c
  5cbbec:	00001ad4 	.word	0x00001ad4
  5cbbf0:	00786748 	.word	0x00786748
  5cbbf4:	00002200 	.word	0x00002200
  5cbbf8:	00002558 	.word	0x00002558
  5cbbfc:	00002e28 	.word	0x00002e28
  5cbc00:	00002714 	.word	0x00002714
  5cbc04:	00001838 	.word	0x00001838
  5cbc08:	0075e378 	.word	0x0075e378
