/* _ZN7MiniMapD2Ev
 * MiniMap::~MiniMap()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19764
 * Address: 0x004347b4  Size: 0xcc
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:MiniMap; source candidate from embedded path
 * Source file candidate: MiniMap.cpp
 * Section: .text
 * Alias symbol indices: 19764
 * Status: analysis listing
 */

004347b4 <_ZN7MiniMapD2Ev>:
  4347b4:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  4347b8:	e59f70b4 	ldr	r7, [pc, #180]	; 434874 <_ZN7MiniMapD2Ev+0xc0>
  4347bc:	e59f30b4 	ldr	r3, [pc, #180]	; 434878 <_ZN7MiniMapD2Ev+0xc4>
  4347c0:	e1a05000 	mov	r5, r0
  4347c4:	e08f7007 	add	r7, pc, r7
  4347c8:	e1a06000 	mov	r6, r0
  4347cc:	e7973003 	ldr	r3, [r7, r3]
  4347d0:	e2832080 	add	r2, r3, #128	; 0x80
  4347d4:	e580200c 	str	r2, [r0, #12]
  4347d8:	e2832008 	add	r2, r3, #8	; 0x8
  4347dc:	e2833060 	add	r3, r3, #96	; 0x60
  4347e0:	e880000c 	stm	r0, {r2, r3}
  4347e4:	e5b5407c 	ldr	r4, [r5, #124]!
  4347e8:	ea00000b 	b	43481c <_ZN7MiniMapD2Ev+0x68>
  4347ec:	e5948018 	ldr	r8, [r4, #24]
  4347f0:	e2580000 	subs	r0, r8, #0	; 0x0
  4347f4:	0a000002 	beq	434804 <_ZN7MiniMapD2Ev+0x50>
  4347f8:	eb06cae6 	bl	5e7398 <_ZN10AnimObjectD1Ev>
  4347fc:	e1a00008 	mov	r0, r8
  434800:	ebfd5f97 	bl	38c664 <_ZdlPv>
  434804:	e1a00004 	mov	r0, r4
  434808:	eb201b0a 	bl	c3b438 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x32fc>
  43480c:	e1a00004 	mov	r0, r4
  434810:	e3a01000 	mov	r1, #0	; 0x0
  434814:	ebfd5ed9 	bl	38c380 <_Z10CustomFreePvi>
  434818:	e5944000 	ldr	r4, [r4]
  43481c:	e1550004 	cmp	r5, r4
  434820:	1afffff1 	bne	4347ec <_ZN7MiniMapD2Ev+0x38>
  434824:	e596007c 	ldr	r0, [r6, #124]
  434828:	e1500005 	cmp	r0, r5
  43482c:	0a000005 	beq	434848 <_ZN7MiniMapD2Ev+0x94>
  434830:	e5904000 	ldr	r4, [r0]
  434834:	e3a01000 	mov	r1, #0	; 0x0
  434838:	ebfd5ed0 	bl	38c380 <_Z10CustomFreePvi>
  43483c:	e1540005 	cmp	r4, r5
  434840:	e1a00004 	mov	r0, r4
  434844:	1afffff9 	bne	434830 <_ZN7MiniMapD2Ev+0x7c>
  434848:	e59f302c 	ldr	r3, [pc, #44]	; 43487c <_ZN7MiniMapD2Ev+0xc8>
  43484c:	e1a00006 	mov	r0, r6
  434850:	e7973003 	ldr	r3, [r7, r3]
  434854:	e2832080 	add	r2, r3, #128	; 0x80
  434858:	e586200c 	str	r2, [r6, #12]
  43485c:	e2832008 	add	r2, r3, #8	; 0x8
  434860:	e2833060 	add	r3, r3, #96	; 0x60
  434864:	e886000c 	stm	r6, {r2, r3}
  434868:	ebfff6ef 	bl	43242c <_ZN10HudElementD2Ev>
  43486c:	e1a00006 	mov	r0, r6
  434870:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  434874:	00a50ce0 	.word	0x00a50ce0
  434878:	0000107c 	.word	0x0000107c
  43487c:	000045b4 	.word	0x000045b4
