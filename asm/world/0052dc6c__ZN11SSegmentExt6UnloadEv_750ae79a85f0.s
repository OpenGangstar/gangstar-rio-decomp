/* _ZN11SSegmentExt6UnloadEv
 * SSegmentExt::Unload()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2078
 * Address: 0x0052dc6c  Size: 0x90
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SSegmentExt
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 2078
 * Status: analysis listing
 */

0052dc6c <_ZN11SSegmentExt6UnloadEv>:
  52dc6c:	e92d4070 	push	{r4, r5, r6, lr}
  52dc70:	e59f3080 	ldr	r3, [pc, #128]	; 52dcf8 <_ZN11SSegmentExt6UnloadEv+0x8c>
  52dc74:	e1a04000 	mov	r4, r0
  52dc78:	e5900020 	ldr	r0, [r0, #32]
  52dc7c:	e79f3003 	ldr	r3, [pc, r3]
  52dc80:	e3500000 	cmp	r0, #0	; 0x0
  52dc84:	e5935000 	ldr	r5, [r3]
  52dc88:	0a000000 	beq	52dc90 <_ZN11SSegmentExt6UnloadEv+0x24>
  52dc8c:	ebfa8727 	bl	3cf930 <_Z19ReleaseDestructibleP16DestructibleInfo>
  52dc90:	e1d430f2 	ldrsh	r3, [r4, #2]
  52dc94:	e3130080 	tst	r3, #128	; 0x80
  52dc98:	1a000009 	bne	52dcc4 <_ZN11SSegmentExt6UnloadEv+0x58>
  52dc9c:	e594501c 	ldr	r5, [r4, #28]
  52dca0:	e3550000 	cmp	r5, #0	; 0x0
  52dca4:	08bd8070 	popeq	{r4, r5, r6, pc}
  52dca8:	e1a00005 	mov	r0, r5
  52dcac:	ebffef29 	bl	529958 <_ZN16CollisionBodyDefD1Ev>
  52dcb0:	e1a00005 	mov	r0, r5
  52dcb4:	ebf97a6a 	bl	38c664 <_ZdlPv>
  52dcb8:	e3a03000 	mov	r3, #0	; 0x0
  52dcbc:	e584301c 	str	r3, [r4, #28]
  52dcc0:	e8bd8070 	pop	{r4, r5, r6, pc}
  52dcc4:	e1a00005 	mov	r0, r5
  52dcc8:	e3a02000 	mov	r2, #0	; 0x0
  52dccc:	e2841018 	add	r1, r4, #24	; 0x18
  52dcd0:	ebfa86ca 	bl	3cf800 <_Z11DestroyBodyP7b2WorldRP6b2Bodyb>
  52dcd4:	e594501c 	ldr	r5, [r4, #28]
  52dcd8:	e1d430b2 	ldrh	r3, [r4, #2]
  52dcdc:	e3a02000 	mov	r2, #0	; 0x0
  52dce0:	e3550000 	cmp	r5, #0	; 0x0
  52dce4:	e5842018 	str	r2, [r4, #24]
  52dce8:	e3c33080 	bic	r3, r3, #128	; 0x80
  52dcec:	e1c430b2 	strh	r3, [r4, #2]
  52dcf0:	1affffec 	bne	52dca8 <_ZN11SSegmentExt6UnloadEv+0x3c>
  52dcf4:	e8bd8070 	pop	{r4, r5, r6, pc}
  52dcf8:	00959154 	.word	0x00959154
