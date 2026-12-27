/* _ZN7Vehicle10playTurretEv
 * Vehicle::playTurret()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 3362
 * Address: 0x00626de0  Size: 0x138
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 3362
 * Status: analysis listing
 */

00626de0 <_ZN7Vehicle10playTurretEv>:
  626de0:	e92d45f0 	push	{r4, r5, r6, r7, r8, sl, lr}
  626de4:	e59f4118 	ldr	r4, [pc, #280]	; 626f04 <_ZN7Vehicle10playTurretEv+0x124>
  626de8:	e59f3118 	ldr	r3, [pc, #280]	; 626f08 <_ZN7Vehicle10playTurretEv+0x128>
  626dec:	e24dd054 	sub	sp, sp, #84	; 0x54
  626df0:	e08f4004 	add	r4, pc, r4
  626df4:	e1a06000 	mov	r6, r0
  626df8:	e2808e62 	add	r8, r0, #1568	; 0x620
  626dfc:	e7947003 	ldr	r7, [r4, r3]
  626e00:	e5975000 	ldr	r5, [r7]
  626e04:	e3550000 	cmp	r5, #0	; 0x0
  626e08:	0a000030 	beq	626ed0 <_ZN7Vehicle10playTurretEv+0xf0>
  626e0c:	e28da044 	add	sl, sp, #68	; 0x44
  626e10:	e1a01006 	mov	r1, r6
  626e14:	e1a0000a 	mov	r0, sl
  626e18:	e5963000 	ldr	r3, [r6]
  626e1c:	e1a0e00f 	mov	lr, pc
  626e20:	e593f06c 	ldr	pc, [r3, #108]
  626e24:	ebfc6e2b 	bl	5426d8 <_ZN12SoundManager11isSuspendedEv>
  626e28:	e2507000 	subs	r7, r0, #0	; 0x0
  626e2c:	1a000018 	bne	626e94 <_ZN7Vehicle10playTurretEv+0xb4>
  626e30:	eef77a00 	fconsts	s15, #112
  626e34:	e3a0c001 	mov	ip, #1	; 0x1
  626e38:	e5c5c13c 	strb	ip, [r5, #316]
  626e3c:	e28d6018 	add	r6, sp, #24	; 0x18
  626e40:	e59f20c4 	ldr	r2, [pc, #196]	; 626f0c <_ZN7Vehicle10playTurretEv+0x12c>
  626e44:	e1a0300a 	mov	r3, sl
  626e48:	e1a00006 	mov	r0, r6
  626e4c:	e1a01005 	mov	r1, r5
  626e50:	e08f2002 	add	r2, pc, r2
  626e54:	e58dc00c 	str	ip, [sp, #12]
  626e58:	e58dc000 	str	ip, [sp]
  626e5c:	e58d7014 	str	r7, [sp, #20]
  626e60:	edcd7a04 	fsts	s15, [sp, #16]
  626e64:	edcd7a01 	fsts	s15, [sp, #4]
  626e68:	eef57a00 	fconsts	s15, #80
  626e6c:	edcd7a02 	fsts	s15, [sp, #8]
  626e70:	ebfc6871 	bl	54103c <_ZN12SoundManager6playExEPKcPKN6glitch4core8vector3dIfEEbffbfPFvRN3vox13EmitterHandleEPvNS8_18EmitterExternStateEE>
  626e74:	e5c5713c 	strb	r7, [r5, #316]
  626e78:	e1a00008 	mov	r0, r8
  626e7c:	e1a01006 	mov	r1, r6
  626e80:	eb0bc6bf 	bl	918984 <_ZN3vox13EmitterHandleaSERKS0_>
  626e84:	e1a00006 	mov	r0, r6
  626e88:	eb0bc65a 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  626e8c:	e28dd054 	add	sp, sp, #84	; 0x54
  626e90:	e8bd85f0 	pop	{r4, r5, r6, r7, r8, sl, pc}
  626e94:	e59f2074 	ldr	r2, [pc, #116]	; 626f10 <_ZN7Vehicle10playTurretEv+0x130>
  626e98:	e28d6050 	add	r6, sp, #80	; 0x50
  626e9c:	e3a03000 	mov	r3, #0	; 0x0
  626ea0:	e3e00000 	mvn	r0, #0	; 0x0
  626ea4:	e3e01000 	mvn	r1, #0	; 0x0
  626ea8:	e58d3038 	str	r3, [sp, #56]
  626eac:	e7942002 	ldr	r2, [r4, r2]
  626eb0:	e58d3028 	str	r3, [sp, #40]
  626eb4:	e2822008 	add	r2, r2, #8	; 0x8
  626eb8:	e1cd02f0 	strd	r0, [sp, #32]
  626ebc:	e5262038 	str	r2, [r6, #-56]!
  626ec0:	e58d302c 	str	r3, [sp, #44]
  626ec4:	e58d3030 	str	r3, [sp, #48]
  626ec8:	e58d3034 	str	r3, [sp, #52]
  626ecc:	eaffffe9 	b	626e78 <_ZN7Vehicle10playTurretEv+0x98>
  626ed0:	eb0ba600 	bl	9106d8 <_ZN3vox9VoxEngine12GetVoxEngineEv>
  626ed4:	e59f1038 	ldr	r1, [pc, #56]	; 626f14 <_ZN7Vehicle10playTurretEv+0x134>
  626ed8:	e30021df 	movw	r2, #479	; 0x1df
  626edc:	e3a03001 	mov	r3, #1	; 0x1
  626ee0:	e08f1001 	add	r1, pc, r1
  626ee4:	e1a0a000 	mov	sl, r0
  626ee8:	e3a00f56 	mov	r0, #344	; 0x158
  626eec:	ebf594ee 	bl	38c2ac <_Z11CustomAllocjPKcii>
  626ef0:	e1a0100a 	mov	r1, sl
  626ef4:	e1a05000 	mov	r5, r0
  626ef8:	ebfc65c4 	bl	540610 <_ZN12SoundManagerC1ERN3vox9VoxEngineE>
  626efc:	e5875000 	str	r5, [r7]
  626f00:	eaffffc1 	b	626e0c <_ZN7Vehicle10playTurretEv+0x2c>
  626f04:	0085e6b4 	.word	0x0085e6b4
  626f08:	00001ad4 	.word	0x00001ad4
  626f0c:	0072e554 	.word	0x0072e554
  626f10:	00002e28 	.word	0x00002e28
  626f14:	00703058 	.word	0x00703058
