/* _ZN4Shop7ReleaseEv
 * Shop::Release()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28115
 * Address: 0x0062f94c  Size: 0xa4
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Shop
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 28115
 * Status: analysis listing
 */

0062f94c <_ZN4Shop7ReleaseEv>:
  62f94c:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  62f950:	e59f4084 	ldr	r4, [pc, #132]	; 62f9dc <_ZN4Shop7ReleaseEv+0x90>
  62f954:	e59f3084 	ldr	r3, [pc, #132]	; 62f9e0 <_ZN4Shop7ReleaseEv+0x94>
  62f958:	e1a05000 	mov	r5, r0
  62f95c:	e08f4004 	add	r4, pc, r4
  62f960:	e7947003 	ldr	r7, [r4, r3]
  62f964:	e5973000 	ldr	r3, [r7]
  62f968:	e3130001 	tst	r3, #1	; 0x1
  62f96c:	0a000009 	beq	62f998 <_ZN4Shop7ReleaseEv+0x4c>
  62f970:	e59f606c 	ldr	r6, [pc, #108]	; 62f9e4 <_ZN4Shop7ReleaseEv+0x98>
  62f974:	e7943006 	ldr	r3, [r4, r6]
  62f978:	e59300c8 	ldr	r0, [r3, #200]
  62f97c:	e3500000 	cmp	r0, #0	; 0x0
  62f980:	0a000001 	beq	62f98c <_ZN4Shop7ReleaseEv+0x40>
  62f984:	e1a01005 	mov	r1, r5
  62f988:	ebf81536 	bl	434e68 <_ZN7MiniMap24deregisterForMapTrackingEP11LevelObject>
  62f98c:	e1a00005 	mov	r0, r5
  62f990:	e8bd41f0 	pop	{r4, r5, r6, r7, r8, lr}
  62f994:	eaf66c5b 	b	3cab08 <_ZN11LevelObject7ReleaseEv>
  62f998:	e1a00007 	mov	r0, r7
  62f99c:	ebf50545 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  62f9a0:	e3500000 	cmp	r0, #0	; 0x0
  62f9a4:	0afffff1 	beq	62f970 <_ZN4Shop7ReleaseEv+0x24>
  62f9a8:	e59f6034 	ldr	r6, [pc, #52]	; 62f9e4 <_ZN4Shop7ReleaseEv+0x98>
  62f9ac:	e7948006 	ldr	r8, [r4, r6]
  62f9b0:	e1a00008 	mov	r0, r8
  62f9b4:	ebf7c24f 	bl	4202f8 <_ZN11CHudManagerC1Ev>
  62f9b8:	e1a00007 	mov	r0, r7
  62f9bc:	ebf505eb 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  62f9c0:	e59f3020 	ldr	r3, [pc, #32]	; 62f9e8 <_ZN4Shop7ReleaseEv+0x9c>
  62f9c4:	e1a00008 	mov	r0, r8
  62f9c8:	e7941003 	ldr	r1, [r4, r3]
  62f9cc:	e59f3018 	ldr	r3, [pc, #24]	; 62f9ec <_ZN4Shop7ReleaseEv+0xa0>
  62f9d0:	e7942003 	ldr	r2, [r4, r3]
  62f9d4:	ebf50411 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  62f9d8:	eaffffe5 	b	62f974 <_ZN4Shop7ReleaseEv+0x28>
  62f9dc:	00855b48 	.word	0x00855b48
  62f9e0:	00002200 	.word	0x00002200
  62f9e4:	00002558 	.word	0x00002558
  62f9e8:	00002714 	.word	0x00002714
  62f9ec:	00001838 	.word	0x00001838
