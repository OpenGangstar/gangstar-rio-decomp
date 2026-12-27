/* _ZN11CHudManager19setMissionObjectiveEii
 * CHudManager::setMissionObjective(int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14370
 * Address: 0x004249fc  Size: 0x108
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CHudManager; source candidate from embedded path
 * Source file candidate: CHudManager.cpp
 * Section: .text
 * Alias symbol indices: 14370
 * Status: analysis listing
 */

004249fc <_ZN11CHudManager19setMissionObjectiveEii>:
  4249fc:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  424a00:	e59f40e8 	ldr	r4, [pc, #232]	; 424af0 <_ZN11CHudManager19setMissionObjectiveEii+0xf4>
  424a04:	e59f50e8 	ldr	r5, [pc, #232]	; 424af4 <_ZN11CHudManager19setMissionObjectiveEii+0xf8>
  424a08:	e1a08001 	mov	r8, r1
  424a0c:	e08f4004 	add	r4, pc, r4
  424a10:	e1a07002 	mov	r7, r2
  424a14:	e794a005 	ldr	sl, [r4, r5]
  424a18:	e59a3000 	ldr	r3, [sl]
  424a1c:	e3130001 	tst	r3, #1	; 0x1
  424a20:	0a00000c 	beq	424a58 <_ZN11CHudManager19setMissionObjectiveEii+0x5c>
  424a24:	e59f60cc 	ldr	r6, [pc, #204]	; 424af8 <_ZN11CHudManager19setMissionObjectiveEii+0xfc>
  424a28:	e7946006 	ldr	r6, [r4, r6]
  424a2c:	e5960004 	ldr	r0, [r6, #4]
  424a30:	e3500000 	cmp	r0, #0	; 0x0
  424a34:	08bd87f0 	popeq	{r4, r5, r6, r7, r8, r9, sl, pc}
  424a38:	e7945005 	ldr	r5, [r4, r5]
  424a3c:	e5953000 	ldr	r3, [r5]
  424a40:	e3130001 	tst	r3, #1	; 0x1
  424a44:	0a000018 	beq	424aac <_ZN11CHudManager19setMissionObjectiveEii+0xb0>
  424a48:	e1a01008 	mov	r1, r8
  424a4c:	e1a02007 	mov	r2, r7
  424a50:	e8bd47f0 	pop	{r4, r5, r6, r7, r8, r9, sl, lr}
  424a54:	ea065f3a 	b	5bc744 <_ZN16InGameTextLayout15setNewObjectiveEii>
  424a58:	e1a0000a 	mov	r0, sl
  424a5c:	ebfd3115 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  424a60:	e3500000 	cmp	r0, #0	; 0x0
  424a64:	0affffee 	beq	424a24 <_ZN11CHudManager19setMissionObjectiveEii+0x28>
  424a68:	e59f6088 	ldr	r6, [pc, #136]	; 424af8 <_ZN11CHudManager19setMissionObjectiveEii+0xfc>
  424a6c:	e7949006 	ldr	r9, [r4, r6]
  424a70:	e1a00009 	mov	r0, r9
  424a74:	eb065573 	bl	5ba048 <_ZN7MenuMgrC1Ev>
  424a78:	e1a0000a 	mov	r0, sl
  424a7c:	ebfd31bb 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  424a80:	e59f3074 	ldr	r3, [pc, #116]	; 424afc <_ZN11CHudManager19setMissionObjectiveEii+0x100>
  424a84:	e1a00009 	mov	r0, r9
  424a88:	e7941003 	ldr	r1, [r4, r3]
  424a8c:	e59f306c 	ldr	r3, [pc, #108]	; 424b00 <_ZN11CHudManager19setMissionObjectiveEii+0x104>
  424a90:	e7942003 	ldr	r2, [r4, r3]
  424a94:	ebfd2fe1 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  424a98:	e7946006 	ldr	r6, [r4, r6]
  424a9c:	e5960004 	ldr	r0, [r6, #4]
  424aa0:	e3500000 	cmp	r0, #0	; 0x0
  424aa4:	1affffe3 	bne	424a38 <_ZN11CHudManager19setMissionObjectiveEii+0x3c>
  424aa8:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  424aac:	e1a00005 	mov	r0, r5
  424ab0:	ebfd3100 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  424ab4:	e3500000 	cmp	r0, #0	; 0x0
  424ab8:	05960004 	ldreq	r0, [r6, #4]
  424abc:	0affffe1 	beq	424a48 <_ZN11CHudManager19setMissionObjectiveEii+0x4c>
  424ac0:	e1a00006 	mov	r0, r6
  424ac4:	eb06555f 	bl	5ba048 <_ZN7MenuMgrC1Ev>
  424ac8:	e1a00005 	mov	r0, r5
  424acc:	ebfd31a7 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  424ad0:	e59f3024 	ldr	r3, [pc, #36]	; 424afc <_ZN11CHudManager19setMissionObjectiveEii+0x100>
  424ad4:	e1a00006 	mov	r0, r6
  424ad8:	e7941003 	ldr	r1, [r4, r3]
  424adc:	e59f301c 	ldr	r3, [pc, #28]	; 424b00 <_ZN11CHudManager19setMissionObjectiveEii+0x104>
  424ae0:	e7942003 	ldr	r2, [r4, r3]
  424ae4:	ebfd2fcd 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  424ae8:	e5960004 	ldr	r0, [r6, #4]
  424aec:	eaffffd5 	b	424a48 <_ZN11CHudManager19setMissionObjectiveEii+0x4c>
  424af0:	00a60a98 	.word	0x00a60a98
  424af4:	00000fd4 	.word	0x00000fd4
  424af8:	00002a7c 	.word	0x00002a7c
  424afc:	00003998 	.word	0x00003998
  424b00:	00001838 	.word	0x00001838
