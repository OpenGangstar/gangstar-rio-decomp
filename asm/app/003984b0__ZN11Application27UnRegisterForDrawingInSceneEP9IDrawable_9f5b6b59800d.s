/* _ZN11Application27UnRegisterForDrawingInSceneEP9IDrawable
 * Application::UnRegisterForDrawingInScene(IDrawable*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24359
 * Address: 0x003984b0  Size: 0xb8
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:Application; source candidate from embedded path
 * Source file candidate: Application.cpp
 * Section: .text
 * Alias symbol indices: 24359
 * Status: analysis listing
 */

003984b0 <_ZN11Application27UnRegisterForDrawingInSceneEP9IDrawable>:
  3984b0:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  3984b4:	e2513000 	subs	r3, r1, #0	; 0x0
  3984b8:	e24dd008 	sub	sp, sp, #8	; 0x8
  3984bc:	e58d1004 	str	r1, [sp, #4]
  3984c0:	0a000026 	beq	398560 <_ZN11Application27UnRegisterForDrawingInSceneEP9IDrawable+0xb0>
  3984c4:	e3072aa4 	movw	r2, #31396	; 0x7aa4
  3984c8:	e2807b5e 	add	r7, r0, #96256	; 0x17800
  3984cc:	e3402001 	movt	r2, #1	; 0x1
  3984d0:	e2877fa9 	add	r7, r7, #676	; 0x2a4
  3984d4:	e7904002 	ldr	r4, [r0, r2]
  3984d8:	e1540007 	cmp	r4, r7
  3984dc:	0a00001f 	beq	398560 <_ZN11Application27UnRegisterForDrawingInSceneEP9IDrawable+0xb0>
  3984e0:	e1a06007 	mov	r6, r7
  3984e4:	e28d8004 	add	r8, sp, #4	; 0x4
  3984e8:	ea000004 	b	398500 <_ZN11Application27UnRegisterForDrawingInSceneEP9IDrawable+0x50>
  3984ec:	e1570005 	cmp	r7, r5
  3984f0:	e1a06004 	mov	r6, r4
  3984f4:	0a000012 	beq	398544 <_ZN11Application27UnRegisterForDrawingInSceneEP9IDrawable+0x94>
  3984f8:	e59d3004 	ldr	r3, [sp, #4]
  3984fc:	e1a04005 	mov	r4, r5
  398500:	e5942008 	ldr	r2, [r4, #8]
  398504:	e5945000 	ldr	r5, [r4]
  398508:	e1520003 	cmp	r2, r3
  39850c:	11a04006 	movne	r4, r6
  398510:	1afffff5 	bne	3984ec <_ZN11Application27UnRegisterForDrawingInSceneEP9IDrawable+0x3c>
  398514:	e2843008 	add	r3, r4, #8	; 0x8
  398518:	e1a00004 	mov	r0, r4
  39851c:	e1580003 	cmp	r8, r3
  398520:	0afffff1 	beq	3984ec <_ZN11Application27UnRegisterForDrawingInSceneEP9IDrawable+0x3c>
  398524:	eb228bc3 	bl	c3b438 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x32fc>
  398528:	e1a00004 	mov	r0, r4
  39852c:	e3a01000 	mov	r1, #0	; 0x0
  398530:	e1a04006 	mov	r4, r6
  398534:	ebffcf91 	bl	38c380 <_Z10CustomFreePvi>
  398538:	e1570005 	cmp	r7, r5
  39853c:	e1a06004 	mov	r6, r4
  398540:	1affffec 	bne	3984f8 <_ZN11Application27UnRegisterForDrawingInSceneEP9IDrawable+0x48>
  398544:	e1540007 	cmp	r4, r7
  398548:	0a000004 	beq	398560 <_ZN11Application27UnRegisterForDrawingInSceneEP9IDrawable+0xb0>
  39854c:	e1a00004 	mov	r0, r4
  398550:	eb228bb8 	bl	c3b438 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x32fc>
  398554:	e1a00004 	mov	r0, r4
  398558:	e3a01000 	mov	r1, #0	; 0x0
  39855c:	ebffcf87 	bl	38c380 <_Z10CustomFreePvi>
  398560:	e28dd008 	add	sp, sp, #8	; 0x8
  398564:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
