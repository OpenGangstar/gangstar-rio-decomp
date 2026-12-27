/* _ZN13ScriptManager11getInstanceEv
 * ScriptManager::getInstance()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7229
 * Address: 0x00390c20  Size: 0x88
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptManager; source candidate from embedded path
 * Source file candidate: ScriptManager.cpp
 * Section: .text
 * Alias symbol indices: 7229
 * Status: analysis listing
 */

00390c20 <_ZN13ScriptManager11getInstanceEv>:
  390c20:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  390c24:	e59f4068 	ldr	r4, [pc, #104]	; 390c94 <_ZN13ScriptManager11getInstanceEv+0x74>
  390c28:	e59f3068 	ldr	r3, [pc, #104]	; 390c98 <_ZN13ScriptManager11getInstanceEv+0x78>
  390c2c:	e08f4004 	add	r4, pc, r4
  390c30:	e7946003 	ldr	r6, [r4, r3]
  390c34:	e5963000 	ldr	r3, [r6]
  390c38:	e3130001 	tst	r3, #1	; 0x1
  390c3c:	0a000002 	beq	390c4c <_ZN13ScriptManager11getInstanceEv+0x2c>
  390c40:	e59f5054 	ldr	r5, [pc, #84]	; 390c9c <_ZN13ScriptManager11getInstanceEv+0x7c>
  390c44:	e7940005 	ldr	r0, [r4, r5]
  390c48:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  390c4c:	e1a00006 	mov	r0, r6
  390c50:	ebff8098 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  390c54:	e3500000 	cmp	r0, #0	; 0x0
  390c58:	0afffff8 	beq	390c40 <_ZN13ScriptManager11getInstanceEv+0x20>
  390c5c:	e59f5038 	ldr	r5, [pc, #56]	; 390c9c <_ZN13ScriptManager11getInstanceEv+0x7c>
  390c60:	e7947005 	ldr	r7, [r4, r5]
  390c64:	e1a00007 	mov	r0, r7
  390c68:	eb07015c 	bl	5511e0 <_ZN13ScriptManagerC1Ev>
  390c6c:	e1a00006 	mov	r0, r6
  390c70:	ebff813e 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  390c74:	e59f3024 	ldr	r3, [pc, #36]	; 390ca0 <_ZN13ScriptManager11getInstanceEv+0x80>
  390c78:	e1a00007 	mov	r0, r7
  390c7c:	e7941003 	ldr	r1, [r4, r3]
  390c80:	e59f301c 	ldr	r3, [pc, #28]	; 390ca4 <_ZN13ScriptManager11getInstanceEv+0x84>
  390c84:	e7942003 	ldr	r2, [r4, r3]
  390c88:	ebff7f64 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  390c8c:	e7940005 	ldr	r0, [r4, r5]
  390c90:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  390c94:	00af4878 	.word	0x00af4878
  390c98:	00001684 	.word	0x00001684
  390c9c:	00000e9c 	.word	0x00000e9c
  390ca0:	00004830 	.word	0x00004830
  390ca4:	00001838 	.word	0x00001838
