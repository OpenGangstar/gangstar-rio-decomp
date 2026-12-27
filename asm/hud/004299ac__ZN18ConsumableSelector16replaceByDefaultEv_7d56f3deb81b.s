/* _ZN18ConsumableSelector16replaceByDefaultEv
 * ConsumableSelector::replaceByDefault()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 20322
 * Address: 0x004299ac  Size: 0xdc
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:ConsumableSelector
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 20322
 * Status: analysis listing
 */

004299ac <_ZN18ConsumableSelector16replaceByDefaultEv>:
  4299ac:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  4299b0:	e59f40b8 	ldr	r4, [pc, #184]	; 429a70 <_ZN18ConsumableSelector16replaceByDefaultEv+0xc4>
  4299b4:	e59f30b8 	ldr	r3, [pc, #184]	; 429a74 <_ZN18ConsumableSelector16replaceByDefaultEv+0xc8>
  4299b8:	e24dd018 	sub	sp, sp, #24	; 0x18
  4299bc:	e08f4004 	add	r4, pc, r4
  4299c0:	e1a06000 	mov	r6, r0
  4299c4:	e7947003 	ldr	r7, [r4, r3]
  4299c8:	e5973000 	ldr	r3, [r7]
  4299cc:	e3130001 	tst	r3, #1	; 0x1
  4299d0:	0a000015 	beq	429a2c <_ZN18ConsumableSelector16replaceByDefaultEv+0x80>
  4299d4:	e59f509c 	ldr	r5, [pc, #156]	; 429a78 <_ZN18ConsumableSelector16replaceByDefaultEv+0xcc>
  4299d8:	e5961068 	ldr	r1, [r6, #104]
  4299dc:	e1a00006 	mov	r0, r6
  4299e0:	ebffffe8 	bl	429988 <_ZNK18ConsumableSelector24translateConsumableFrameEi>
  4299e4:	e59f3090 	ldr	r3, [pc, #144]	; 429a7c <_ZN18ConsumableSelector16replaceByDefaultEv+0xd0>
  4299e8:	e3a0200d 	mov	r2, #13	; 0xd
  4299ec:	e1a0100d 	mov	r1, sp
  4299f0:	e58d2004 	str	r2, [sp, #4]
  4299f4:	e3a02002 	mov	r2, #2	; 0x2
  4299f8:	e7943003 	ldr	r3, [r4, r3]
  4299fc:	e58d2008 	str	r2, [sp, #8]
  429a00:	e3a02008 	mov	r2, #8	; 0x8
  429a04:	e0833002 	add	r3, r3, r2
  429a08:	e58d200c 	str	r2, [sp, #12]
  429a0c:	e58d3000 	str	r3, [sp]
  429a10:	e3a02000 	mov	r2, #0	; 0x0
  429a14:	e58d2014 	str	r2, [sp, #20]
  429a18:	e58d0010 	str	r0, [sp, #16]
  429a1c:	e7940005 	ldr	r0, [r4, r5]
  429a20:	eb067d24 	bl	5c8eb8 <_ZN12EventManager5raiseERK6IEvent>
  429a24:	e28dd018 	add	sp, sp, #24	; 0x18
  429a28:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  429a2c:	e1a00007 	mov	r0, r7
  429a30:	ebfd1d20 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  429a34:	e3500000 	cmp	r0, #0	; 0x0
  429a38:	0affffe5 	beq	4299d4 <_ZN18ConsumableSelector16replaceByDefaultEv+0x28>
  429a3c:	e59f5034 	ldr	r5, [pc, #52]	; 429a78 <_ZN18ConsumableSelector16replaceByDefaultEv+0xcc>
  429a40:	e7948005 	ldr	r8, [r4, r5]
  429a44:	e1a00008 	mov	r0, r8
  429a48:	eb0679c9 	bl	5c8174 <_ZN12EventManagerC1Ev>
  429a4c:	e1a00007 	mov	r0, r7
  429a50:	ebfd1dc6 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  429a54:	e59f3024 	ldr	r3, [pc, #36]	; 429a80 <_ZN18ConsumableSelector16replaceByDefaultEv+0xd4>
  429a58:	e1a00008 	mov	r0, r8
  429a5c:	e7941003 	ldr	r1, [r4, r3]
  429a60:	e59f301c 	ldr	r3, [pc, #28]	; 429a84 <_ZN18ConsumableSelector16replaceByDefaultEv+0xd8>
  429a64:	e7942003 	ldr	r2, [r4, r3]
  429a68:	ebfd1bec 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  429a6c:	eaffffd9 	b	4299d8 <_ZN18ConsumableSelector16replaceByDefaultEv+0x2c>
  429a70:	00a5bae8 	.word	0x00a5bae8
  429a74:	000045cc 	.word	0x000045cc
  429a78:	000007b0 	.word	0x000007b0
  429a7c:	00001fc8 	.word	0x00001fc8
  429a80:	000039e0 	.word	0x000039e0
  429a84:	00001838 	.word	0x00001838
