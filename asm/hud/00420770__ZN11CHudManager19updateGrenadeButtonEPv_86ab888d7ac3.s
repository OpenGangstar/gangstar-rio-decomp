/* _ZN11CHudManager19updateGrenadeButtonEPv
 * CHudManager::updateGrenadeButton(void*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 1136
 * Address: 0x00420770  Size: 0x100
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CHudManager; source candidate from embedded path
 * Source file candidate: CHudManager.cpp
 * Section: .text
 * Alias symbol indices: 1136
 * Status: analysis listing
 */

00420770 <_ZN11CHudManager19updateGrenadeButtonEPv>:
  420770:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  420774:	e59f40dc 	ldr	r4, [pc, #220]	; 420858 <_ZN11CHudManager19updateGrenadeButtonEPv+0xe8>
  420778:	e59f30dc 	ldr	r3, [pc, #220]	; 42085c <_ZN11CHudManager19updateGrenadeButtonEPv+0xec>
  42077c:	e1a06000 	mov	r6, r0
  420780:	e08f4004 	add	r4, pc, r4
  420784:	e7945003 	ldr	r5, [r4, r3]
  420788:	e5951000 	ldr	r1, [r5]
  42078c:	e3510000 	cmp	r1, #0	; 0x0
  420790:	08bd87f0 	popeq	{r4, r5, r6, r7, r8, r9, sl, pc}
  420794:	e59f30c4 	ldr	r3, [pc, #196]	; 420860 <_ZN11CHudManager19updateGrenadeButtonEPv+0xf0>
  420798:	e7948003 	ldr	r8, [r4, r3]
  42079c:	e5983000 	ldr	r3, [r8]
  4207a0:	e3130001 	tst	r3, #1	; 0x1
  4207a4:	0a000013 	beq	4207f8 <_ZN11CHudManager19updateGrenadeButtonEPv+0x88>
  4207a8:	e59f70b4 	ldr	r7, [pc, #180]	; 420864 <_ZN11CHudManager19updateGrenadeButtonEPv+0xf4>
  4207ac:	e3a02004 	mov	r2, #4	; 0x4
  4207b0:	e7940007 	ldr	r0, [r4, r7]
  4207b4:	eb00b3d6 	bl	44d714 <_ZNK13WeaponManager16getWeaponOfClassEP9Characteri>
  4207b8:	e3500000 	cmp	r0, #0	; 0x0
  4207bc:	08bd87f0 	popeq	{r4, r5, r6, r7, r8, r9, sl, pc}
  4207c0:	e5901050 	ldr	r1, [r0, #80]
  4207c4:	e3510f43 	cmp	r1, #268	; 0x10c
  4207c8:	03a010d3 	moveq	r1, #211	; 0xd3
  4207cc:	0a000006 	beq	4207ec <_ZN11CHudManager19updateGrenadeButtonEPv+0x7c>
  4207d0:	e3003146 	movw	r3, #326	; 0x146
  4207d4:	e1510003 	cmp	r1, r3
  4207d8:	03a010d4 	moveq	r1, #212	; 0xd4
  4207dc:	0a000002 	beq	4207ec <_ZN11CHudManager19updateGrenadeButtonEPv+0x7c>
  4207e0:	e35100f8 	cmp	r1, #248	; 0xf8
  4207e4:	03a010d5 	moveq	r1, #213	; 0xd5
  4207e8:	13a010d0 	movne	r1, #208	; 0xd0
  4207ec:	e1a00006 	mov	r0, r6
  4207f0:	e8bd47f0 	pop	{r4, r5, r6, r7, r8, r9, sl, lr}
  4207f4:	ea00492c 	b	432cac <_ZN10HudElement8SetFrameEi>
  4207f8:	e1a00008 	mov	r0, r8
  4207fc:	ebfd41ad 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  420800:	e3500000 	cmp	r0, #0	; 0x0
  420804:	05951000 	ldreq	r1, [r5]
  420808:	0affffe6 	beq	4207a8 <_ZN11CHudManager19updateGrenadeButtonEPv+0x38>
  42080c:	e59f7050 	ldr	r7, [pc, #80]	; 420864 <_ZN11CHudManager19updateGrenadeButtonEPv+0xf4>
  420810:	e794a007 	ldr	sl, [r4, r7]
  420814:	e1a0000a 	mov	r0, sl
  420818:	eb00a9f9 	bl	44b004 <_ZN13WeaponManagerC1Ev>
  42081c:	e1a00008 	mov	r0, r8
  420820:	ebfd4252 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  420824:	e59f303c 	ldr	r3, [pc, #60]	; 420868 <_ZN11CHudManager19updateGrenadeButtonEPv+0xf8>
  420828:	e1a0000a 	mov	r0, sl
  42082c:	e7941003 	ldr	r1, [r4, r3]
  420830:	e59f3034 	ldr	r3, [pc, #52]	; 42086c <_ZN11CHudManager19updateGrenadeButtonEPv+0xfc>
  420834:	e7942003 	ldr	r2, [r4, r3]
  420838:	ebfd4078 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  42083c:	e5951000 	ldr	r1, [r5]
  420840:	e7940007 	ldr	r0, [r4, r7]
  420844:	e3a02004 	mov	r2, #4	; 0x4
  420848:	eb00b3b1 	bl	44d714 <_ZNK13WeaponManager16getWeaponOfClassEP9Characteri>
  42084c:	e3500000 	cmp	r0, #0	; 0x0
  420850:	1affffda 	bne	4207c0 <_ZN11CHudManager19updateGrenadeButtonEPv+0x50>
  420854:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  420858:	00a64d24 	.word	0x00a64d24
  42085c:	00003748 	.word	0x00003748
  420860:	000021d8 	.word	0x000021d8
  420864:	000020f0 	.word	0x000020f0
  420868:	00001e00 	.word	0x00001e00
  42086c:	00001838 	.word	0x00001838
