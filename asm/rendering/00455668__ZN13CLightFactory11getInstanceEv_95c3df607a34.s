/* _ZN13CLightFactory11getInstanceEv
 * CLightFactory::getInstance()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22331
 * Address: 0x00455668  Size: 0x8c
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CLightFactory
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 22331
 * Status: analysis listing
 */

00455668 <_ZN13CLightFactory11getInstanceEv>:
  455668:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  45566c:	e59f406c 	ldr	r4, [pc, #108]	; 4556e0 <_ZN13CLightFactory11getInstanceEv+0x78>
  455670:	e59f306c 	ldr	r3, [pc, #108]	; 4556e4 <_ZN13CLightFactory11getInstanceEv+0x7c>
  455674:	e08f4004 	add	r4, pc, r4
  455678:	e7946003 	ldr	r6, [r4, r3]
  45567c:	e5967000 	ldr	r7, [r6]
  455680:	e2177001 	ands	r7, r7, #1	; 0x1
  455684:	0a000002 	beq	455694 <_ZN13CLightFactory11getInstanceEv+0x2c>
  455688:	e59f5058 	ldr	r5, [pc, #88]	; 4556e8 <_ZN13CLightFactory11getInstanceEv+0x80>
  45568c:	e7940005 	ldr	r0, [r4, r5]
  455690:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  455694:	e1a00006 	mov	r0, r6
  455698:	ebfc6e06 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  45569c:	e3500000 	cmp	r0, #0	; 0x0
  4556a0:	0afffff8 	beq	455688 <_ZN13CLightFactory11getInstanceEv+0x20>
  4556a4:	e59f503c 	ldr	r5, [pc, #60]	; 4556e8 <_ZN13CLightFactory11getInstanceEv+0x80>
  4556a8:	e1a01007 	mov	r1, r7
  4556ac:	e7947005 	ldr	r7, [r4, r5]
  4556b0:	e1a00007 	mov	r0, r7
  4556b4:	eb005c4e 	bl	46c7f4 <_ZN13CLightFactoryC1Eb>
  4556b8:	e1a00006 	mov	r0, r6
  4556bc:	ebfc6eab 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  4556c0:	e59f3024 	ldr	r3, [pc, #36]	; 4556ec <_ZN13CLightFactory11getInstanceEv+0x84>
  4556c4:	e1a00007 	mov	r0, r7
  4556c8:	e7941003 	ldr	r1, [r4, r3]
  4556cc:	e59f301c 	ldr	r3, [pc, #28]	; 4556f0 <_ZN13CLightFactory11getInstanceEv+0x88>
  4556d0:	e7942003 	ldr	r2, [r4, r3]
  4556d4:	ebfc6cd1 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  4556d8:	e7940005 	ldr	r0, [r4, r5]
  4556dc:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  4556e0:	00a2fe30 	.word	0x00a2fe30
  4556e4:	00000f54 	.word	0x00000f54
  4556e8:	00004470 	.word	0x00004470
  4556ec:	000045e4 	.word	0x000045e4
  4556f0:	00001838 	.word	0x00001838
