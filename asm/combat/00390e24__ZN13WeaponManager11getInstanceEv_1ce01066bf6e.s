/* _ZN13WeaponManager11getInstanceEv
 * WeaponManager::getInstance()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33258
 * Address: 0x00390e24  Size: 0x88
 * Instruction mode: ARM
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:WeaponManager; source candidate from embedded path
 * Source file candidate: WeaponManager.cpp
 * Section: .text
 * Alias symbol indices: 33258
 * Status: analysis listing
 */

00390e24 <_ZN13WeaponManager11getInstanceEv>:
  390e24:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  390e28:	e59f4068 	ldr	r4, [pc, #104]	; 390e98 <_ZN13WeaponManager11getInstanceEv+0x74>
  390e2c:	e59f3068 	ldr	r3, [pc, #104]	; 390e9c <_ZN13WeaponManager11getInstanceEv+0x78>
  390e30:	e08f4004 	add	r4, pc, r4
  390e34:	e7946003 	ldr	r6, [r4, r3]
  390e38:	e5963000 	ldr	r3, [r6]
  390e3c:	e3130001 	tst	r3, #1	; 0x1
  390e40:	0a000002 	beq	390e50 <_ZN13WeaponManager11getInstanceEv+0x2c>
  390e44:	e59f5054 	ldr	r5, [pc, #84]	; 390ea0 <_ZN13WeaponManager11getInstanceEv+0x7c>
  390e48:	e7940005 	ldr	r0, [r4, r5]
  390e4c:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  390e50:	e1a00006 	mov	r0, r6
  390e54:	ebff8017 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  390e58:	e3500000 	cmp	r0, #0	; 0x0
  390e5c:	0afffff8 	beq	390e44 <_ZN13WeaponManager11getInstanceEv+0x20>
  390e60:	e59f5038 	ldr	r5, [pc, #56]	; 390ea0 <_ZN13WeaponManager11getInstanceEv+0x7c>
  390e64:	e7947005 	ldr	r7, [r4, r5]
  390e68:	e1a00007 	mov	r0, r7
  390e6c:	eb02e864 	bl	44b004 <_ZN13WeaponManagerC1Ev>
  390e70:	e1a00006 	mov	r0, r6
  390e74:	ebff80bd 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  390e78:	e59f3024 	ldr	r3, [pc, #36]	; 390ea4 <_ZN13WeaponManager11getInstanceEv+0x80>
  390e7c:	e1a00007 	mov	r0, r7
  390e80:	e7941003 	ldr	r1, [r4, r3]
  390e84:	e59f301c 	ldr	r3, [pc, #28]	; 390ea8 <_ZN13WeaponManager11getInstanceEv+0x84>
  390e88:	e7942003 	ldr	r2, [r4, r3]
  390e8c:	ebff7ee3 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  390e90:	e7940005 	ldr	r0, [r4, r5]
  390e94:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  390e98:	00af4674 	.word	0x00af4674
  390e9c:	000021d8 	.word	0x000021d8
  390ea0:	000020f0 	.word	0x000020f0
  390ea4:	00001e00 	.word	0x00001e00
  390ea8:	00001838 	.word	0x00001838
