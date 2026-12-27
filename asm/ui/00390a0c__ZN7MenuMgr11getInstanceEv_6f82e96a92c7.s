/* _ZN7MenuMgr11getInstanceEv
 * MenuMgr::getInstance()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24780
 * Address: 0x00390a0c  Size: 0x88
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:MenuMgr
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 24780
 * Status: analysis listing
 */

00390a0c <_ZN7MenuMgr11getInstanceEv>:
  390a0c:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  390a10:	e59f4068 	ldr	r4, [pc, #104]	; 390a80 <_ZN7MenuMgr11getInstanceEv+0x74>
  390a14:	e59f3068 	ldr	r3, [pc, #104]	; 390a84 <_ZN7MenuMgr11getInstanceEv+0x78>
  390a18:	e08f4004 	add	r4, pc, r4
  390a1c:	e7946003 	ldr	r6, [r4, r3]
  390a20:	e5963000 	ldr	r3, [r6]
  390a24:	e3130001 	tst	r3, #1	; 0x1
  390a28:	0a000002 	beq	390a38 <_ZN7MenuMgr11getInstanceEv+0x2c>
  390a2c:	e59f5054 	ldr	r5, [pc, #84]	; 390a88 <_ZN7MenuMgr11getInstanceEv+0x7c>
  390a30:	e7940005 	ldr	r0, [r4, r5]
  390a34:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  390a38:	e1a00006 	mov	r0, r6
  390a3c:	ebff811d 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  390a40:	e3500000 	cmp	r0, #0	; 0x0
  390a44:	0afffff8 	beq	390a2c <_ZN7MenuMgr11getInstanceEv+0x20>
  390a48:	e59f5038 	ldr	r5, [pc, #56]	; 390a88 <_ZN7MenuMgr11getInstanceEv+0x7c>
  390a4c:	e7947005 	ldr	r7, [r4, r5]
  390a50:	e1a00007 	mov	r0, r7
  390a54:	eb08a57b 	bl	5ba048 <_ZN7MenuMgrC1Ev>
  390a58:	e1a00006 	mov	r0, r6
  390a5c:	ebff81c3 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  390a60:	e59f3024 	ldr	r3, [pc, #36]	; 390a8c <_ZN7MenuMgr11getInstanceEv+0x80>
  390a64:	e1a00007 	mov	r0, r7
  390a68:	e7941003 	ldr	r1, [r4, r3]
  390a6c:	e59f301c 	ldr	r3, [pc, #28]	; 390a90 <_ZN7MenuMgr11getInstanceEv+0x84>
  390a70:	e7942003 	ldr	r2, [r4, r3]
  390a74:	ebff7fe9 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  390a78:	e7940005 	ldr	r0, [r4, r5]
  390a7c:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  390a80:	00af4a8c 	.word	0x00af4a8c
  390a84:	00000fd4 	.word	0x00000fd4
  390a88:	00002a7c 	.word	0x00002a7c
  390a8c:	00003998 	.word	0x00003998
  390a90:	00001838 	.word	0x00001838
