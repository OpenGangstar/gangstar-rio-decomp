/* _ZN7MiniMapD1Ev
 * MiniMap::~MiniMap()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7769
 * Address: 0x00434888  Size: 0xcc
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:MiniMap; source candidate from embedded path
 * Source file candidate: MiniMap.cpp
 * Section: .text
 * Alias symbol indices: 7769
 * Status: analysis listing
 */

00434888 <_ZN7MiniMapD1Ev>:
  434888:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  43488c:	e59f70b4 	ldr	r7, [pc, #180]	; 434948 <_ZN7MiniMapD1Ev+0xc0>
  434890:	e59f30b4 	ldr	r3, [pc, #180]	; 43494c <_ZN7MiniMapD1Ev+0xc4>
  434894:	e1a05000 	mov	r5, r0
  434898:	e08f7007 	add	r7, pc, r7
  43489c:	e1a06000 	mov	r6, r0
  4348a0:	e7973003 	ldr	r3, [r7, r3]
  4348a4:	e2832080 	add	r2, r3, #128	; 0x80
  4348a8:	e580200c 	str	r2, [r0, #12]
  4348ac:	e2832008 	add	r2, r3, #8	; 0x8
  4348b0:	e2833060 	add	r3, r3, #96	; 0x60
  4348b4:	e880000c 	stm	r0, {r2, r3}
  4348b8:	e5b5407c 	ldr	r4, [r5, #124]!
  4348bc:	ea00000b 	b	4348f0 <_ZN7MiniMapD1Ev+0x68>
  4348c0:	e5948018 	ldr	r8, [r4, #24]
  4348c4:	e2580000 	subs	r0, r8, #0	; 0x0
  4348c8:	0a000002 	beq	4348d8 <_ZN7MiniMapD1Ev+0x50>
  4348cc:	eb06cab1 	bl	5e7398 <_ZN10AnimObjectD1Ev>
  4348d0:	e1a00008 	mov	r0, r8
  4348d4:	ebfd5f62 	bl	38c664 <_ZdlPv>
  4348d8:	e1a00004 	mov	r0, r4
  4348dc:	eb201ad5 	bl	c3b438 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x32fc>
  4348e0:	e1a00004 	mov	r0, r4
  4348e4:	e3a01000 	mov	r1, #0	; 0x0
  4348e8:	ebfd5ea4 	bl	38c380 <_Z10CustomFreePvi>
  4348ec:	e5944000 	ldr	r4, [r4]
  4348f0:	e1550004 	cmp	r5, r4
  4348f4:	1afffff1 	bne	4348c0 <_ZN7MiniMapD1Ev+0x38>
  4348f8:	e596007c 	ldr	r0, [r6, #124]
  4348fc:	e1500005 	cmp	r0, r5
  434900:	0a000005 	beq	43491c <_ZN7MiniMapD1Ev+0x94>
  434904:	e5904000 	ldr	r4, [r0]
  434908:	e3a01000 	mov	r1, #0	; 0x0
  43490c:	ebfd5e9b 	bl	38c380 <_Z10CustomFreePvi>
  434910:	e1540005 	cmp	r4, r5
  434914:	e1a00004 	mov	r0, r4
  434918:	1afffff9 	bne	434904 <_ZN7MiniMapD1Ev+0x7c>
  43491c:	e59f302c 	ldr	r3, [pc, #44]	; 434950 <_ZN7MiniMapD1Ev+0xc8>
  434920:	e1a00006 	mov	r0, r6
  434924:	e7973003 	ldr	r3, [r7, r3]
  434928:	e2832080 	add	r2, r3, #128	; 0x80
  43492c:	e586200c 	str	r2, [r6, #12]
  434930:	e2832008 	add	r2, r3, #8	; 0x8
  434934:	e2833060 	add	r3, r3, #96	; 0x60
  434938:	e886000c 	stm	r6, {r2, r3}
  43493c:	ebfff6ba 	bl	43242c <_ZN10HudElementD2Ev>
  434940:	e1a00006 	mov	r0, r6
  434944:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  434948:	00a50c0c 	.word	0x00a50c0c
  43494c:	0000107c 	.word	0x0000107c
  434950:	000045b4 	.word	0x000045b4
