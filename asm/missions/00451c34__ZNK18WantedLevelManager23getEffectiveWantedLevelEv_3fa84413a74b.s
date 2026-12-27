/* _ZNK18WantedLevelManager23getEffectiveWantedLevelEv
 * WantedLevelManager::getEffectiveWantedLevel() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18044
 * Address: 0x00451c34  Size: 0xa4
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:WantedLevelManager; source candidate from embedded path
 * Source file candidate: WantedLevelManager.cpp
 * Section: .text
 * Alias symbol indices: 18044
 * Status: analysis listing
 */

00451c34 <_ZNK18WantedLevelManager23getEffectiveWantedLevelEv>:
  451c34:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  451c38:	ed2d8b02 	vstmdb	sp!, {d8}
  451c3c:	e59f4080 	ldr	r4, [pc, #128]	; 451cc4 <_ZNK18WantedLevelManager23getEffectiveWantedLevelEv+0x90>
  451c40:	ed908a01 	flds	s16, [r0, #4]
  451c44:	e59f307c 	ldr	r3, [pc, #124]	; 451cc8 <_ZNK18WantedLevelManager23getEffectiveWantedLevelEv+0x94>
  451c48:	eeb88ac8 	fsitos	s16, s16
  451c4c:	e08f4004 	add	r4, pc, r4
  451c50:	e7946003 	ldr	r6, [r4, r3]
  451c54:	e5963000 	ldr	r3, [r6]
  451c58:	e3130001 	tst	r3, #1	; 0x1
  451c5c:	0a000007 	beq	451c80 <_ZNK18WantedLevelManager23getEffectiveWantedLevelEv+0x4c>
  451c60:	e59f5064 	ldr	r5, [pc, #100]	; 451ccc <_ZNK18WantedLevelManager23getEffectiveWantedLevelEv+0x98>
  451c64:	e7943005 	ldr	r3, [r4, r5]
  451c68:	e59330f0 	ldr	r3, [r3, #240]
  451c6c:	edd37a1d 	flds	s15, [r3, #116]
  451c70:	ee287a27 	fmuls	s14, s16, s15
  451c74:	ee170a10 	fmrs	r0, s14
  451c78:	ecbd8b02 	vldmia	sp!, {d8}
  451c7c:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  451c80:	e1a00006 	mov	r0, r6
  451c84:	ebfc7c8b 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  451c88:	e3500000 	cmp	r0, #0	; 0x0
  451c8c:	0afffff3 	beq	451c60 <_ZNK18WantedLevelManager23getEffectiveWantedLevelEv+0x2c>
  451c90:	e59f5034 	ldr	r5, [pc, #52]	; 451ccc <_ZNK18WantedLevelManager23getEffectiveWantedLevelEv+0x98>
  451c94:	e7947005 	ldr	r7, [r4, r5]
  451c98:	e1a00007 	mov	r0, r7
  451c9c:	ebff3995 	bl	4202f8 <_ZN11CHudManagerC1Ev>
  451ca0:	e1a00006 	mov	r0, r6
  451ca4:	ebfc7d31 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  451ca8:	e59f3020 	ldr	r3, [pc, #32]	; 451cd0 <_ZNK18WantedLevelManager23getEffectiveWantedLevelEv+0x9c>
  451cac:	e1a00007 	mov	r0, r7
  451cb0:	e7941003 	ldr	r1, [r4, r3]
  451cb4:	e59f3018 	ldr	r3, [pc, #24]	; 451cd4 <_ZNK18WantedLevelManager23getEffectiveWantedLevelEv+0xa0>
  451cb8:	e7942003 	ldr	r2, [r4, r3]
  451cbc:	ebfc7b57 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  451cc0:	eaffffe7 	b	451c64 <_ZNK18WantedLevelManager23getEffectiveWantedLevelEv+0x30>
  451cc4:	00a33858 	.word	0x00a33858
  451cc8:	00002200 	.word	0x00002200
  451ccc:	00002558 	.word	0x00002558
  451cd0:	00002714 	.word	0x00002714
  451cd4:	00001838 	.word	0x00001838
