/* _ZN12CharacterTabD1Ev
 * CharacterTab::~CharacterTab()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29642
 * Address: 0x00595fdc  Size: 0x138
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:CharacterTab
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 29642
 * Status: analysis listing
 */

00595fdc <_ZN12CharacterTabD1Ev>:
  595fdc:	e92d45f0 	push	{r4, r5, r6, r7, r8, sl, lr}
  595fe0:	e59fa118 	ldr	sl, [pc, #280]	; 596100 <_ZN12CharacterTabD1Ev+0x124>
  595fe4:	e59f2118 	ldr	r2, [pc, #280]	; 596104 <_ZN12CharacterTabD1Ev+0x128>
  595fe8:	e24dd00c 	sub	sp, sp, #12	; 0xc
  595fec:	e08fa00a 	add	sl, pc, sl
  595ff0:	e59f3110 	ldr	r3, [pc, #272]	; 596108 <_ZN12CharacterTabD1Ev+0x12c>
  595ff4:	e59051dc 	ldr	r5, [r0, #476]
  595ff8:	e1a08000 	mov	r8, r0
  595ffc:	e79a4002 	ldr	r4, [sl, r2]
  596000:	e245500c 	sub	r5, r5, #12	; 0xc
  596004:	e79a3003 	ldr	r3, [sl, r3]
  596008:	e1550004 	cmp	r5, r4
  59600c:	e2833008 	add	r3, r3, #8	; 0x8
  596010:	e5803000 	str	r3, [r0]
  596014:	1a000030 	bne	5960dc <_ZN12CharacterTabD1Ev+0x100>
  596018:	e59851d8 	ldr	r5, [r8, #472]
  59601c:	e245500c 	sub	r5, r5, #12	; 0xc
  596020:	e1540005 	cmp	r4, r5
  596024:	1a000023 	bne	5960b8 <_ZN12CharacterTabD1Ev+0xdc>
  596028:	e5984058 	ldr	r4, [r8, #88]
  59602c:	e598605c 	ldr	r6, [r8, #92]
  596030:	e1540006 	cmp	r4, r6
  596034:	0a000008 	beq	59605c <_ZN12CharacterTabD1Ev+0x80>
  596038:	e59f30cc 	ldr	r3, [pc, #204]	; 59610c <_ZN12CharacterTabD1Ev+0x130>
  59603c:	e79a7003 	ldr	r7, [sl, r3]
  596040:	e5945000 	ldr	r5, [r4]
  596044:	e2844008 	add	r4, r4, #8	; 0x8
  596048:	e245500c 	sub	r5, r5, #12	; 0xc
  59604c:	e1550007 	cmp	r5, r7
  596050:	1a00000f 	bne	596094 <_ZN12CharacterTabD1Ev+0xb8>
  596054:	e1560004 	cmp	r6, r4
  596058:	1afffff8 	bne	596040 <_ZN12CharacterTabD1Ev+0x64>
  59605c:	e5980058 	ldr	r0, [r8, #88]
  596060:	e3500000 	cmp	r0, #0	; 0x0
  596064:	0a000001 	beq	596070 <_ZN12CharacterTabD1Ev+0x94>
  596068:	e3a01000 	mov	r1, #0	; 0x0
  59606c:	ebf7d8c3 	bl	38c380 <_Z10CustomFreePvi>
  596070:	e59f3098 	ldr	r3, [pc, #152]	; 596110 <_ZN12CharacterTabD1Ev+0x134>
  596074:	e1a00008 	mov	r0, r8
  596078:	e79a3003 	ldr	r3, [sl, r3]
  59607c:	e2833008 	add	r3, r3, #8	; 0x8
  596080:	e5883000 	str	r3, [r8]
  596084:	eb0de292 	bl	90ead4 <_ZN3glf8debugger9TweakableD2Ev>
  596088:	e1a00008 	mov	r0, r8
  59608c:	e28dd00c 	add	sp, sp, #12	; 0xc
  596090:	e8bd85f0 	pop	{r4, r5, r6, r7, r8, sl, pc}
  596094:	e3e01000 	mvn	r1, #0	; 0x0
  596098:	e2850008 	add	r0, r5, #8	; 0x8
  59609c:	eb1bb78f 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  5960a0:	e3500000 	cmp	r0, #0	; 0x0
  5960a4:	caffffea 	bgt	596054 <_ZN12CharacterTabD1Ev+0x78>
  5960a8:	e1a00005 	mov	r0, r5
  5960ac:	e3a01000 	mov	r1, #0	; 0x0
  5960b0:	ebf7d8b2 	bl	38c380 <_Z10CustomFreePvi>
  5960b4:	eaffffe6 	b	596054 <_ZN12CharacterTabD1Ev+0x78>
  5960b8:	e2850008 	add	r0, r5, #8	; 0x8
  5960bc:	e3e01000 	mvn	r1, #0	; 0x0
  5960c0:	eb1bb786 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  5960c4:	e3500000 	cmp	r0, #0	; 0x0
  5960c8:	caffffd6 	bgt	596028 <_ZN12CharacterTabD1Ev+0x4c>
  5960cc:	e1a00005 	mov	r0, r5
  5960d0:	e1a0100d 	mov	r1, sp
  5960d4:	eb1b5fa6 	bl	c6df74 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e38>
  5960d8:	eaffffd2 	b	596028 <_ZN12CharacterTabD1Ev+0x4c>
  5960dc:	e2850008 	add	r0, r5, #8	; 0x8
  5960e0:	e3e01000 	mvn	r1, #0	; 0x0
  5960e4:	eb1bb77d 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  5960e8:	e3500000 	cmp	r0, #0	; 0x0
  5960ec:	caffffc9 	bgt	596018 <_ZN12CharacterTabD1Ev+0x3c>
  5960f0:	e1a00005 	mov	r0, r5
  5960f4:	e28d1004 	add	r1, sp, #4	; 0x4
  5960f8:	eb1b5f9d 	bl	c6df74 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e38>
  5960fc:	eaffffc5 	b	596018 <_ZN12CharacterTabD1Ev+0x3c>
  596100:	008ef4b8 	.word	0x008ef4b8
  596104:	00004b4c 	.word	0x00004b4c
  596108:	00002538 	.word	0x00002538
  59610c:	000041b8 	.word	0x000041b8
  596110:	00003e54 	.word	0x00003e54
