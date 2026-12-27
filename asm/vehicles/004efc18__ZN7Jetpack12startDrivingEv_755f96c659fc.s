/* _ZN7Jetpack12startDrivingEv
 * Jetpack::startDriving()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 9401
 * Address: 0x004efc18  Size: 0x224
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Jetpack; source candidate from embedded path
 * Source file candidate: Jetpack.cpp
 * Section: .text
 * Alias symbol indices: 9401
 * Status: analysis listing
 */

004efc18 <_ZN7Jetpack12startDrivingEv>:
  4efc18:	e92d45f0 	push	{r4, r5, r6, r7, r8, sl, lr}
  4efc1c:	ed2d8b02 	vstmdb	sp!, {d8}
  4efc20:	e5903820 	ldr	r3, [r0, #2080]
  4efc24:	e24dd0c4 	sub	sp, sp, #196	; 0xc4
  4efc28:	e1a04000 	mov	r4, r0
  4efc2c:	e3530003 	cmp	r3, #3	; 0x3
  4efc30:	0a000064 	beq	4efdc8 <_ZN7Jetpack12startDrivingEv+0x1b0>
  4efc34:	eb04bf77 	bl	61fa18 <_ZN7Vehicle12startDrivingEv>
  4efc38:	e1a00004 	mov	r0, r4
  4efc3c:	e3a01001 	mov	r1, #1	; 0x1
  4efc40:	e28d80b4 	add	r8, sp, #180	; 0xb4
  4efc44:	ebfff637 	bl	4ed528 <_ZN7Jetpack12setSmokeAnimEb>
  4efc48:	e1a00004 	mov	r0, r4
  4efc4c:	e3a01000 	mov	r1, #0	; 0x0
  4efc50:	e28d7088 	add	r7, sp, #136	; 0x88
  4efc54:	eb00040a 	bl	4f0c84 <_ZN7Jetpack16togglePickupModeEb>
  4efc58:	e3a05001 	mov	r5, #1	; 0x1
  4efc5c:	ebfa8433 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  4efc60:	e1a01004 	mov	r1, r4
  4efc64:	e5943000 	ldr	r3, [r4]
  4efc68:	ed9f8a6c 	flds	s16, [pc, #432]
  4efc6c:	e1a06000 	mov	r6, r0
  4efc70:	e1a00008 	mov	r0, r8
  4efc74:	e1a0e00f 	mov	lr, pc
  4efc78:	e593f06c 	ldr	pc, [r3, #108]
  4efc7c:	e59f21a0 	ldr	r2, [pc, #416]	; 4efe24 <_ZN7Jetpack12startDrivingEv+0x20c>
  4efc80:	e594a824 	ldr	sl, [r4, #2084]
  4efc84:	e1a03008 	mov	r3, r8
  4efc88:	e08f2002 	add	r2, pc, r2
  4efc8c:	e1a00007 	mov	r0, r7
  4efc90:	e1a01006 	mov	r1, r6
  4efc94:	e58d5000 	str	r5, [sp]
  4efc98:	e58d5004 	str	r5, [sp, #4]
  4efc9c:	ed8d8a02 	fsts	s16, [sp, #8]
  4efca0:	eb00b570 	bl	51d268 <_ZNSt6vectorIP8Teleport13GameAllocatorIS1_EED1Ev+0x23ac>
  4efca4:	e1a01007 	mov	r1, r7
  4efca8:	e1a0000a 	mov	r0, sl
  4efcac:	e28da060 	add	sl, sp, #96	; 0x60
  4efcb0:	eb10a333 	bl	918984 <_ZN3vox13EmitterHandleaSERKS0_>
  4efcb4:	e1a00007 	mov	r0, r7
  4efcb8:	eb10a2ce 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  4efcbc:	e5947824 	ldr	r7, [r4, #2084]
  4efcc0:	e59f2160 	ldr	r2, [pc, #352]	; 4efe28 <_ZN7Jetpack12startDrivingEv+0x210>
  4efcc4:	e1a03008 	mov	r3, r8
  4efcc8:	e2877028 	add	r7, r7, #40	; 0x28
  4efccc:	e1a0000a 	mov	r0, sl
  4efcd0:	e08f2002 	add	r2, pc, r2
  4efcd4:	e1a01006 	mov	r1, r6
  4efcd8:	e58d5000 	str	r5, [sp]
  4efcdc:	ed8d8a02 	fsts	s16, [sp, #8]
  4efce0:	e58d5004 	str	r5, [sp, #4]
  4efce4:	eb00b55f 	bl	51d268 <_ZNSt6vectorIP8Teleport13GameAllocatorIS1_EED1Ev+0x23ac>
  4efce8:	e1a0100a 	mov	r1, sl
  4efcec:	e1a00007 	mov	r0, r7
  4efcf0:	eb10a323 	bl	918984 <_ZN3vox13EmitterHandleaSERKS0_>
  4efcf4:	e1a0000a 	mov	r0, sl
  4efcf8:	eb10a2be 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  4efcfc:	e5943830 	ldr	r3, [r4, #2096]
  4efd00:	edd37a01 	flds	s15, [r3, #4]
  4efd04:	eef47a48 	fcmps	s15, s16
  4efd08:	e59f211c 	ldr	r2, [pc, #284]	; 4efe2c <_ZN7Jetpack12startDrivingEv+0x214>
  4efd0c:	e28d7038 	add	r7, sp, #56	; 0x38
  4efd10:	e1a00007 	mov	r0, r7
  4efd14:	e1a01006 	mov	r1, r6
  4efd18:	e08f2002 	add	r2, pc, r2
  4efd1c:	eef1fa10 	fmstat
  4efd20:	15c45840 	strbne	r5, [r4, #2112]
  4efd24:	1d838a01 	fstsne	s16, [r3, #4]
  4efd28:	e5945824 	ldr	r5, [r4, #2084]
  4efd2c:	e3a03000 	mov	r3, #0	; 0x0
  4efd30:	e2855050 	add	r5, r5, #80	; 0x50
  4efd34:	eb01451c 	bl	5411ac <_ZN12SoundManager10getEmitterEPKcPKN6glitch4core8vector3dIfEE>
  4efd38:	e1a01007 	mov	r1, r7
  4efd3c:	e1a00005 	mov	r0, r5
  4efd40:	eb10a30f 	bl	918984 <_ZN3vox13EmitterHandleaSERKS0_>
  4efd44:	e1a00007 	mov	r0, r7
  4efd48:	eb10a2aa 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  4efd4c:	e5944824 	ldr	r4, [r4, #2084]
  4efd50:	e59f20d8 	ldr	r2, [pc, #216]	; 4efe30 <_ZN7Jetpack12startDrivingEv+0x218>
  4efd54:	e28d5010 	add	r5, sp, #16	; 0x10
  4efd58:	e3a03000 	mov	r3, #0	; 0x0
  4efd5c:	e1a01006 	mov	r1, r6
  4efd60:	e08f2002 	add	r2, pc, r2
  4efd64:	e1a00005 	mov	r0, r5
  4efd68:	e2844078 	add	r4, r4, #120	; 0x78
  4efd6c:	eb01450e 	bl	5411ac <_ZN12SoundManager10getEmitterEPKcPKN6glitch4core8vector3dIfEE>
  4efd70:	e1a01005 	mov	r1, r5
  4efd74:	e1a00004 	mov	r0, r4
  4efd78:	eb10a301 	bl	918984 <_ZN3vox13EmitterHandleaSERKS0_>
  4efd7c:	e1a00005 	mov	r0, r5
  4efd80:	eb10a29c 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  4efd84:	ebfdc444 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  4efd88:	e5903000 	ldr	r3, [r0]
  4efd8c:	e3130001 	tst	r3, #1	; 0x1
  4efd90:	0a00000c 	beq	4efdc8 <_ZN7Jetpack12startDrivingEv+0x1b0>
  4efd94:	e59f3098 	ldr	r3, [pc, #152]	; 4efe34 <_ZN7Jetpack12startDrivingEv+0x21c>
  4efd98:	e79f4003 	ldr	r4, [pc, r3]
  4efd9c:	e5d43000 	ldrb	r3, [r4]
  4efda0:	e3530000 	cmp	r3, #0	; 0x0
  4efda4:	1a000007 	bne	4efdc8 <_ZN7Jetpack12startDrivingEv+0x1b0>
  4efda8:	ebfa839c 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  4efdac:	eb019ad6 	bl	55690c <_ZNK13ScriptManager13isInCinematicEv>
  4efdb0:	e2505000 	subs	r5, r0, #0	; 0x0
  4efdb4:	0a000006 	beq	4efdd4 <_ZN7Jetpack12startDrivingEv+0x1bc>
  4efdb8:	e59f3078 	ldr	r3, [pc, #120]	; 4efe38 <_ZN7Jetpack12startDrivingEv+0x220>
  4efdbc:	e3a02001 	mov	r2, #1	; 0x1
  4efdc0:	e79f3003 	ldr	r3, [pc, r3]
  4efdc4:	e5c32000 	strb	r2, [r3]
  4efdc8:	e28dd0c4 	add	sp, sp, #196	; 0xc4
  4efdcc:	ecbd8b02 	vldmia	sp!, {d8}
  4efdd0:	e8bd85f0 	pop	{r4, r5, r6, r7, r8, sl, pc}
  4efdd4:	e3a03001 	mov	r3, #1	; 0x1
  4efdd8:	e5c43000 	strb	r3, [r4]
  4efddc:	ebfa830a 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  4efde0:	e5903004 	ldr	r3, [r0, #4]
  4efde4:	e3530000 	cmp	r3, #0	; 0x0
  4efde8:	0a000005 	beq	4efe04 <_ZN7Jetpack12startDrivingEv+0x1ec>
  4efdec:	ebfa8306 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  4efdf0:	e1a03005 	mov	r3, r5
  4efdf4:	e3031253 	movw	r1, #12883	; 0x3253
  4efdf8:	e3032254 	movw	r2, #12884	; 0x3254
  4efdfc:	e5900004 	ldr	r0, [r0, #4]
  4efe00:	eb033926 	bl	5be2a0 <_ZN16InGameTextLayout12showTutorialEiii>
  4efe04:	ebfa6b3b 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  4efe08:	e3a0100d 	mov	r1, #13	; 0xd
  4efe0c:	ebfcd159 	bl	424378 <_ZN11CHudManager5blinkEi>
  4efe10:	ebfa6b38 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  4efe14:	e3a01000 	mov	r1, #0	; 0x0
  4efe18:	ebfcd156 	bl	424378 <_ZN11CHudManager5blinkEi>
  4efe1c:	eaffffe9 	b	4efdc8 <_ZN7Jetpack12startDrivingEv+0x1b0>
  4efe20:	00000000 	.word	0x00000000
  4efe24:	00853eb4 	.word	0x00853eb4
  4efe28:	00853e78 	.word	0x00853e78
  4efe2c:	00853e10 	.word	0x00853e10
  4efe30:	00853dfc 	.word	0x00853dfc
  4efe34:	00999b80 	.word	0x00999b80
  4efe38:	00996edc 	.word	0x00996edc
