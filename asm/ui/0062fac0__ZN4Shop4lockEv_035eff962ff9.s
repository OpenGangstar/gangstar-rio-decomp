/* _ZN4Shop4lockEv
 * Shop::lock()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23800
 * Address: 0x0062fac0  Size: 0xac
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Shop
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 23800
 * Status: analysis listing
 */

0062fac0 <_ZN4Shop4lockEv>:
  62fac0:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  62fac4:	e59f408c 	ldr	r4, [pc, #140]	; 62fb58 <_ZN4Shop4lockEv+0x98>
  62fac8:	e59f308c 	ldr	r3, [pc, #140]	; 62fb5c <_ZN4Shop4lockEv+0x9c>
  62facc:	e1a05000 	mov	r5, r0
  62fad0:	e08f4004 	add	r4, pc, r4
  62fad4:	e7947003 	ldr	r7, [r4, r3]
  62fad8:	e5973000 	ldr	r3, [r7]
  62fadc:	e3130001 	tst	r3, #1	; 0x1
  62fae0:	0a00000b 	beq	62fb14 <_ZN4Shop4lockEv+0x54>
  62fae4:	e59f6074 	ldr	r6, [pc, #116]	; 62fb60 <_ZN4Shop4lockEv+0xa0>
  62fae8:	e7943006 	ldr	r3, [r4, r6]
  62faec:	e59300c8 	ldr	r0, [r3, #200]
  62faf0:	e3500000 	cmp	r0, #0	; 0x0
  62faf4:	0a000001 	beq	62fb00 <_ZN4Shop4lockEv+0x40>
  62faf8:	e1a01005 	mov	r1, r5
  62fafc:	ebf814d9 	bl	434e68 <_ZN7MiniMap24deregisterForMapTrackingEP11LevelObject>
  62fb00:	e1a00005 	mov	r0, r5
  62fb04:	e5953000 	ldr	r3, [r5]
  62fb08:	e1a0e00f 	mov	lr, pc
  62fb0c:	e593f014 	ldr	pc, [r3, #20]
  62fb10:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  62fb14:	e1a00007 	mov	r0, r7
  62fb18:	ebf504e6 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  62fb1c:	e3500000 	cmp	r0, #0	; 0x0
  62fb20:	0affffef 	beq	62fae4 <_ZN4Shop4lockEv+0x24>
  62fb24:	e59f6034 	ldr	r6, [pc, #52]	; 62fb60 <_ZN4Shop4lockEv+0xa0>
  62fb28:	e7948006 	ldr	r8, [r4, r6]
  62fb2c:	e1a00008 	mov	r0, r8
  62fb30:	ebf7c1f0 	bl	4202f8 <_ZN11CHudManagerC1Ev>
  62fb34:	e1a00007 	mov	r0, r7
  62fb38:	ebf5058c 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  62fb3c:	e59f3020 	ldr	r3, [pc, #32]	; 62fb64 <_ZN4Shop4lockEv+0xa4>
  62fb40:	e1a00008 	mov	r0, r8
  62fb44:	e7941003 	ldr	r1, [r4, r3]
  62fb48:	e59f3018 	ldr	r3, [pc, #24]	; 62fb68 <_ZN4Shop4lockEv+0xa8>
  62fb4c:	e7942003 	ldr	r2, [r4, r3]
  62fb50:	ebf503b2 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  62fb54:	eaffffe3 	b	62fae8 <_ZN4Shop4lockEv+0x28>
  62fb58:	008559d4 	.word	0x008559d4
  62fb5c:	00002200 	.word	0x00002200
  62fb60:	00002558 	.word	0x00002558
  62fb64:	00002714 	.word	0x00002714
  62fb68:	00001838 	.word	0x00001838
