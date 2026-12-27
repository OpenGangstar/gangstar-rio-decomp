/* _ZN16CLightFactoryVBO11getInstanceEv
 * CLightFactoryVBO::getInstance()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13753
 * Address: 0x0038a9f4  Size: 0xa0
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CLightFactoryVBO
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 13753
 * Status: analysis listing
 */

0038a9f4 <_ZN16CLightFactoryVBO11getInstanceEv>:
  38a9f4:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  38a9f8:	e59f407c 	ldr	r4, [pc, #124]	; 38aa7c <_ZN16CLightFactoryVBO11getInstanceEv+0x88>
  38a9fc:	e59f307c 	ldr	r3, [pc, #124]	; 38aa80 <_ZN16CLightFactoryVBO11getInstanceEv+0x8c>
  38aa00:	e08f4004 	add	r4, pc, r4
  38aa04:	e7946003 	ldr	r6, [r4, r3]
  38aa08:	e5967000 	ldr	r7, [r6]
  38aa0c:	e2177001 	ands	r7, r7, #1	; 0x1
  38aa10:	0a000002 	beq	38aa20 <_ZN16CLightFactoryVBO11getInstanceEv+0x2c>
  38aa14:	e59f5068 	ldr	r5, [pc, #104]	; 38aa84 <_ZN16CLightFactoryVBO11getInstanceEv+0x90>
  38aa18:	e7940005 	ldr	r0, [r4, r5]
  38aa1c:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  38aa20:	e1a00006 	mov	r0, r6
  38aa24:	ebff9923 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  38aa28:	e3500000 	cmp	r0, #0	; 0x0
  38aa2c:	0afffff8 	beq	38aa14 <_ZN16CLightFactoryVBO11getInstanceEv+0x20>
  38aa30:	e59f504c 	ldr	r5, [pc, #76]	; 38aa84 <_ZN16CLightFactoryVBO11getInstanceEv+0x90>
  38aa34:	e1a01007 	mov	r1, r7
  38aa38:	e7947005 	ldr	r7, [r4, r5]
  38aa3c:	e1a00007 	mov	r0, r7
  38aa40:	eb038761 	bl	46c7cc <_ZN13CLightFactoryC2Eb>
  38aa44:	e59f303c 	ldr	r3, [pc, #60]	; 38aa88 <_ZN16CLightFactoryVBO11getInstanceEv+0x94>
  38aa48:	e1a00006 	mov	r0, r6
  38aa4c:	e7943003 	ldr	r3, [r4, r3]
  38aa50:	e2833008 	add	r3, r3, #8	; 0x8
  38aa54:	e5873000 	str	r3, [r7]
  38aa58:	ebff99c4 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  38aa5c:	e59f3028 	ldr	r3, [pc, #40]	; 38aa8c <_ZN16CLightFactoryVBO11getInstanceEv+0x98>
  38aa60:	e1a00007 	mov	r0, r7
  38aa64:	e7941003 	ldr	r1, [r4, r3]
  38aa68:	e59f3020 	ldr	r3, [pc, #32]	; 38aa90 <_ZN16CLightFactoryVBO11getInstanceEv+0x9c>
  38aa6c:	e7942003 	ldr	r2, [r4, r3]
  38aa70:	ebff97ea 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  38aa74:	e7940005 	ldr	r0, [r4, r5]
  38aa78:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  38aa7c:	00afaaa4 	.word	0x00afaaa4
  38aa80:	000044e0 	.word	0x000044e0
  38aa84:	0000153c 	.word	0x0000153c
  38aa88:	00004040 	.word	0x00004040
  38aa8c:	00003fc0 	.word	0x00003fc0
  38aa90:	00001838 	.word	0x00001838
