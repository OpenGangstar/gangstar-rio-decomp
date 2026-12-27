/* _ZN7Vehicle14clearWithNitroEv
 * Vehicle::clearWithNitro()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24202
 * Address: 0x0062dc64  Size: 0x11c
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 24202
 * Status: analysis listing
 */

0062dc64 <_ZN7Vehicle14clearWithNitroEv>:
  62dc64:	e92d45f0 	push	{r4, r5, r6, r7, r8, sl, lr}
  62dc68:	e5d034fc 	ldrb	r3, [r0, #1276]
  62dc6c:	e59f8100 	ldr	r8, [pc, #256]	; 62dd74 <_ZN7Vehicle14clearWithNitroEv+0x110>
  62dc70:	e24dd044 	sub	sp, sp, #68	; 0x44
  62dc74:	e3530000 	cmp	r3, #0	; 0x0
  62dc78:	e1a04000 	mov	r4, r0
  62dc7c:	e08f8008 	add	r8, pc, r8
  62dc80:	1a000024 	bne	62dd18 <_ZN7Vehicle14clearWithNitroEv+0xb4>
  62dc84:	e5d437c0 	ldrb	r3, [r4, #1984]
  62dc88:	e3530000 	cmp	r3, #0	; 0x0
  62dc8c:	1a000001 	bne	62dc98 <_ZN7Vehicle14clearWithNitroEv+0x34>
  62dc90:	e28dd044 	add	sp, sp, #68	; 0x44
  62dc94:	e8bd85f0 	pop	{r4, r5, r6, r7, r8, sl, pc}
  62dc98:	ebf58c24 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  62dc9c:	e3a07000 	mov	r7, #0	; 0x0
  62dca0:	e2841e79 	add	r1, r4, #1936	; 0x790
  62dca4:	e1a02007 	mov	r2, r7
  62dca8:	e2811008 	add	r1, r1, #8	; 0x8
  62dcac:	e3a0a000 	mov	sl, #0	; 0x0
  62dcb0:	e1a05000 	mov	r5, r0
  62dcb4:	ebfc4e02 	bl	5414c4 <_ZN12SoundManager4stopERN3vox13EmitterHandleEf>
  62dcb8:	e5c4a7c0 	strb	sl, [r4, #1984]
  62dcbc:	ebfc5285 	bl	5426d8 <_ZN12SoundManager11isSuspendedEv>
  62dcc0:	e2504000 	subs	r4, r0, #0	; 0x0
  62dcc4:	1a00001b 	bne	62dd38 <_ZN7Vehicle14clearWithNitroEv+0xd4>
  62dcc8:	eef77a00 	fconsts	s15, #112
  62dccc:	e59f20a4 	ldr	r2, [pc, #164]	; 62dd78 <_ZN7Vehicle14clearWithNitroEv+0x114>
  62dcd0:	e28d6018 	add	r6, sp, #24	; 0x18
  62dcd4:	e3a0c001 	mov	ip, #1	; 0x1
  62dcd8:	e08f2002 	add	r2, pc, r2
  62dcdc:	e5c5c13c 	strb	ip, [r5, #316]
  62dce0:	e1a00006 	mov	r0, r6
  62dce4:	e1a01005 	mov	r1, r5
  62dce8:	e1a03004 	mov	r3, r4
  62dcec:	e58d7008 	str	r7, [sp, #8]
  62dcf0:	e58dc00c 	str	ip, [sp, #12]
  62dcf4:	e58d4000 	str	r4, [sp]
  62dcf8:	e58d4014 	str	r4, [sp, #20]
  62dcfc:	edcd7a04 	fsts	s15, [sp, #16]
  62dd00:	edcd7a01 	fsts	s15, [sp, #4]
  62dd04:	ebfc4ccc 	bl	54103c <_ZN12SoundManager6playExEPKcPKN6glitch4core8vector3dIfEEbffbfPFvRN3vox13EmitterHandleEPvNS8_18EmitterExternStateEE>
  62dd08:	e5c5413c 	strb	r4, [r5, #316]
  62dd0c:	e1a00006 	mov	r0, r6
  62dd10:	eb0baab8 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  62dd14:	eaffffdd 	b	62dc90 <_ZN7Vehicle14clearWithNitroEv+0x2c>
  62dd18:	ed907ab9 	flds	s14, [r0, #740]
  62dd1c:	eddf7a13 	flds	s15, [pc, #76]
  62dd20:	eec77a27 	fdivs	s15, s14, s15
  62dd24:	e3a03000 	mov	r3, #0	; 0x0
  62dd28:	e5c034fc 	strb	r3, [r0, #1276]
  62dd2c:	edc07ab9 	fsts	s15, [r0, #740]
  62dd30:	eb000161 	bl	62e2bc <_ZN7Vehicle18stopNitroParticlesEv>
  62dd34:	eaffffd2 	b	62dc84 <_ZN7Vehicle14clearWithNitroEv+0x20>
  62dd38:	e59f303c 	ldr	r3, [pc, #60]	; 62dd7c <_ZN7Vehicle14clearWithNitroEv+0x118>
  62dd3c:	e28d6040 	add	r6, sp, #64	; 0x40
  62dd40:	e3e00000 	mvn	r0, #0	; 0x0
  62dd44:	e3e01000 	mvn	r1, #0	; 0x0
  62dd48:	e58da038 	str	sl, [sp, #56]
  62dd4c:	e7983003 	ldr	r3, [r8, r3]
  62dd50:	e1cd02f0 	strd	r0, [sp, #32]
  62dd54:	e2833008 	add	r3, r3, #8	; 0x8
  62dd58:	e58da028 	str	sl, [sp, #40]
  62dd5c:	e5263028 	str	r3, [r6, #-40]!
  62dd60:	e58da02c 	str	sl, [sp, #44]
  62dd64:	e58da030 	str	sl, [sp, #48]
  62dd68:	e58da034 	str	sl, [sp, #52]
  62dd6c:	eaffffe6 	b	62dd0c <_ZN7Vehicle14clearWithNitroEv+0xa8>
  62dd70:	3fb33334 	.word	0x3fb33334
  62dd74:	00857828 	.word	0x00857828
  62dd78:	00727b38 	.word	0x00727b38
  62dd7c:	00002e28 	.word	0x00002e28
