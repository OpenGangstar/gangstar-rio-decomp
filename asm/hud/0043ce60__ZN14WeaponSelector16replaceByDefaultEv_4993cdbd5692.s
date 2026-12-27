/* _ZN14WeaponSelector16replaceByDefaultEv
 * WeaponSelector::replaceByDefault()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19632
 * Address: 0x0043ce60  Size: 0xdc
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:WeaponSelector
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 19632
 * Status: analysis listing
 */

0043ce60 <_ZN14WeaponSelector16replaceByDefaultEv>:
  43ce60:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  43ce64:	e59f40b8 	ldr	r4, [pc, #184]	; 43cf24 <_ZN14WeaponSelector16replaceByDefaultEv+0xc4>
  43ce68:	e59f30b8 	ldr	r3, [pc, #184]	; 43cf28 <_ZN14WeaponSelector16replaceByDefaultEv+0xc8>
  43ce6c:	e24dd018 	sub	sp, sp, #24	; 0x18
  43ce70:	e08f4004 	add	r4, pc, r4
  43ce74:	e1a06000 	mov	r6, r0
  43ce78:	e7947003 	ldr	r7, [r4, r3]
  43ce7c:	e5973000 	ldr	r3, [r7]
  43ce80:	e3130001 	tst	r3, #1	; 0x1
  43ce84:	0a000015 	beq	43cee0 <_ZN14WeaponSelector16replaceByDefaultEv+0x80>
  43ce88:	e59f509c 	ldr	r5, [pc, #156]	; 43cf2c <_ZN14WeaponSelector16replaceByDefaultEv+0xcc>
  43ce8c:	e5961068 	ldr	r1, [r6, #104]
  43ce90:	e1a00006 	mov	r0, r6
  43ce94:	ebffffe8 	bl	43ce3c <_ZNK14WeaponSelector20translateWeaponFrameEi>
  43ce98:	e59f3090 	ldr	r3, [pc, #144]	; 43cf30 <_ZN14WeaponSelector16replaceByDefaultEv+0xd0>
  43ce9c:	e1a0100d 	mov	r1, sp
  43cea0:	e3a0200d 	mov	r2, #13	; 0xd
  43cea4:	e58d2004 	str	r2, [sp, #4]
  43cea8:	e3a02002 	mov	r2, #2	; 0x2
  43ceac:	e7943003 	ldr	r3, [r4, r3]
  43ceb0:	e58d2008 	str	r2, [sp, #8]
  43ceb4:	e3a02007 	mov	r2, #7	; 0x7
  43ceb8:	e2833008 	add	r3, r3, #8	; 0x8
  43cebc:	e58d200c 	str	r2, [sp, #12]
  43cec0:	e58d3000 	str	r3, [sp]
  43cec4:	e3a02000 	mov	r2, #0	; 0x0
  43cec8:	e58d2014 	str	r2, [sp, #20]
  43cecc:	e58d0010 	str	r0, [sp, #16]
  43ced0:	e7940005 	ldr	r0, [r4, r5]
  43ced4:	eb062ff7 	bl	5c8eb8 <_ZN12EventManager5raiseERK6IEvent>
  43ced8:	e28dd018 	add	sp, sp, #24	; 0x18
  43cedc:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  43cee0:	e1a00007 	mov	r0, r7
  43cee4:	ebfccff3 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  43cee8:	e3500000 	cmp	r0, #0	; 0x0
  43ceec:	0affffe5 	beq	43ce88 <_ZN14WeaponSelector16replaceByDefaultEv+0x28>
  43cef0:	e59f5034 	ldr	r5, [pc, #52]	; 43cf2c <_ZN14WeaponSelector16replaceByDefaultEv+0xcc>
  43cef4:	e7948005 	ldr	r8, [r4, r5]
  43cef8:	e1a00008 	mov	r0, r8
  43cefc:	eb062c9c 	bl	5c8174 <_ZN12EventManagerC1Ev>
  43cf00:	e1a00007 	mov	r0, r7
  43cf04:	ebfcd099 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  43cf08:	e59f3024 	ldr	r3, [pc, #36]	; 43cf34 <_ZN14WeaponSelector16replaceByDefaultEv+0xd4>
  43cf0c:	e1a00008 	mov	r0, r8
  43cf10:	e7941003 	ldr	r1, [r4, r3]
  43cf14:	e59f301c 	ldr	r3, [pc, #28]	; 43cf38 <_ZN14WeaponSelector16replaceByDefaultEv+0xd8>
  43cf18:	e7942003 	ldr	r2, [r4, r3]
  43cf1c:	ebfccebf 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  43cf20:	eaffffd9 	b	43ce8c <_ZN14WeaponSelector16replaceByDefaultEv+0x2c>
  43cf24:	00a48634 	.word	0x00a48634
  43cf28:	000045cc 	.word	0x000045cc
  43cf2c:	000007b0 	.word	0x000007b0
  43cf30:	00001fc8 	.word	0x00001fc8
  43cf34:	000039e0 	.word	0x000039e0
  43cf38:	00001838 	.word	0x00001838
