/* _ZN11Application19UnRegisterForUpdateEP10IUpdatable
 * Application::UnRegisterForUpdate(IUpdatable*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10794
 * Address: 0x003983c8  Size: 0xb8
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:Application; source candidate from embedded path
 * Source file candidate: Application.cpp
 * Section: .text
 * Alias symbol indices: 10794
 * Status: analysis listing
 */

003983c8 <_ZN11Application19UnRegisterForUpdateEP10IUpdatable>:
  3983c8:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  3983cc:	e2513000 	subs	r3, r1, #0	; 0x0
  3983d0:	e24dd008 	sub	sp, sp, #8	; 0x8
  3983d4:	e58d1004 	str	r1, [sp, #4]
  3983d8:	0a000026 	beq	398478 <_ZN11Application19UnRegisterForUpdateEP10IUpdatable+0xb0>
  3983dc:	e3072a9c 	movw	r2, #31388	; 0x7a9c
  3983e0:	e2807b5e 	add	r7, r0, #96256	; 0x17800
  3983e4:	e3402001 	movt	r2, #1	; 0x1
  3983e8:	e2877fa7 	add	r7, r7, #668	; 0x29c
  3983ec:	e7904002 	ldr	r4, [r0, r2]
  3983f0:	e1540007 	cmp	r4, r7
  3983f4:	0a00001f 	beq	398478 <_ZN11Application19UnRegisterForUpdateEP10IUpdatable+0xb0>
  3983f8:	e1a06007 	mov	r6, r7
  3983fc:	e28d8004 	add	r8, sp, #4	; 0x4
  398400:	ea000004 	b	398418 <_ZN11Application19UnRegisterForUpdateEP10IUpdatable+0x50>
  398404:	e1570005 	cmp	r7, r5
  398408:	e1a06004 	mov	r6, r4
  39840c:	0a000012 	beq	39845c <_ZN11Application19UnRegisterForUpdateEP10IUpdatable+0x94>
  398410:	e59d3004 	ldr	r3, [sp, #4]
  398414:	e1a04005 	mov	r4, r5
  398418:	e5942008 	ldr	r2, [r4, #8]
  39841c:	e5945000 	ldr	r5, [r4]
  398420:	e1520003 	cmp	r2, r3
  398424:	11a04006 	movne	r4, r6
  398428:	1afffff5 	bne	398404 <_ZN11Application19UnRegisterForUpdateEP10IUpdatable+0x3c>
  39842c:	e2843008 	add	r3, r4, #8	; 0x8
  398430:	e1a00004 	mov	r0, r4
  398434:	e1580003 	cmp	r8, r3
  398438:	0afffff1 	beq	398404 <_ZN11Application19UnRegisterForUpdateEP10IUpdatable+0x3c>
  39843c:	eb228bfd 	bl	c3b438 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x32fc>
  398440:	e1a00004 	mov	r0, r4
  398444:	e3a01000 	mov	r1, #0	; 0x0
  398448:	e1a04006 	mov	r4, r6
  39844c:	ebffcfcb 	bl	38c380 <_Z10CustomFreePvi>
  398450:	e1570005 	cmp	r7, r5
  398454:	e1a06004 	mov	r6, r4
  398458:	1affffec 	bne	398410 <_ZN11Application19UnRegisterForUpdateEP10IUpdatable+0x48>
  39845c:	e1540007 	cmp	r4, r7
  398460:	0a000004 	beq	398478 <_ZN11Application19UnRegisterForUpdateEP10IUpdatable+0xb0>
  398464:	e1a00004 	mov	r0, r4
  398468:	eb228bf2 	bl	c3b438 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x32fc>
  39846c:	e1a00004 	mov	r0, r4
  398470:	e3a01000 	mov	r1, #0	; 0x0
  398474:	ebffcfc1 	bl	38c380 <_Z10CustomFreePvi>
  398478:	e28dd008 	add	sp, sp, #8	; 0x8
  39847c:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
