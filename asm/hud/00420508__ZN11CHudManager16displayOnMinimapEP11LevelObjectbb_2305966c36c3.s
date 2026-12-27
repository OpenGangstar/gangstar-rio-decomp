/* _ZN11CHudManager16displayOnMinimapEP11LevelObjectbb
 * CHudManager::displayOnMinimap(LevelObject*, bool, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7026
 * Address: 0x00420508  Size: 0xf0
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CHudManager; source candidate from embedded path
 * Source file candidate: CHudManager.cpp
 * Section: .text
 * Alias symbol indices: 7026
 * Status: analysis listing
 */

00420508 <_ZN11CHudManager16displayOnMinimapEP11LevelObjectbb>:
  420508:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  42050c:	e59f40d0 	ldr	r4, [pc, #208]	; 4205e4 <_ZN11CHudManager16displayOnMinimapEP11LevelObjectbb+0xdc>
  420510:	e59f30d0 	ldr	r3, [pc, #208]	; 4205e8 <_ZN11CHudManager16displayOnMinimapEP11LevelObjectbb+0xe0>
  420514:	e1a05000 	mov	r5, r0
  420518:	e08f4004 	add	r4, pc, r4
  42051c:	e1a06001 	mov	r6, r1
  420520:	e1a07002 	mov	r7, r2
  420524:	e7948003 	ldr	r8, [r4, r3]
  420528:	e5983000 	ldr	r3, [r8]
  42052c:	e3130001 	tst	r3, #1	; 0x1
  420530:	0a00001a 	beq	4205a0 <_ZN11CHudManager16displayOnMinimapEP11LevelObjectbb+0x98>
  420534:	e3560000 	cmp	r6, #0	; 0x0
  420538:	0a00000d 	beq	420574 <_ZN11CHudManager16displayOnMinimapEP11LevelObjectbb+0x6c>
  42053c:	e5953008 	ldr	r3, [r5, #8]
  420540:	e3130020 	tst	r3, #32	; 0x20
  420544:	18bd87f0 	popne	{r4, r5, r6, r7, r8, r9, sl, pc}
  420548:	e3833020 	orr	r3, r3, #32	; 0x20
  42054c:	e5853008 	str	r3, [r5, #8]
  420550:	e59f3094 	ldr	r3, [pc, #148]	; 4205ec <_ZN11CHudManager16displayOnMinimapEP11LevelObjectbb+0xe4>
  420554:	e7943003 	ldr	r3, [r4, r3]
  420558:	e59300c8 	ldr	r0, [r3, #200]
  42055c:	e3500000 	cmp	r0, #0	; 0x0
  420560:	08bd87f0 	popeq	{r4, r5, r6, r7, r8, r9, sl, pc}
  420564:	e1a01005 	mov	r1, r5
  420568:	e1a02007 	mov	r2, r7
  42056c:	e8bd47f0 	pop	{r4, r5, r6, r7, r8, r9, sl, lr}
  420570:	ea005100 	b	434978 <_ZN7MiniMap22registerForMapTrackingEP11LevelObjectb>
  420574:	e59f3070 	ldr	r3, [pc, #112]	; 4205ec <_ZN11CHudManager16displayOnMinimapEP11LevelObjectbb+0xe4>
  420578:	e5952008 	ldr	r2, [r5, #8]
  42057c:	e7943003 	ldr	r3, [r4, r3]
  420580:	e3c22020 	bic	r2, r2, #32	; 0x20
  420584:	e5852008 	str	r2, [r5, #8]
  420588:	e59300c8 	ldr	r0, [r3, #200]
  42058c:	e3500000 	cmp	r0, #0	; 0x0
  420590:	08bd87f0 	popeq	{r4, r5, r6, r7, r8, r9, sl, pc}
  420594:	e1a01005 	mov	r1, r5
  420598:	e8bd47f0 	pop	{r4, r5, r6, r7, r8, r9, sl, lr}
  42059c:	ea005231 	b	434e68 <_ZN7MiniMap24deregisterForMapTrackingEP11LevelObject>
  4205a0:	e1a00008 	mov	r0, r8
  4205a4:	ebfd4243 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  4205a8:	e3500000 	cmp	r0, #0	; 0x0
  4205ac:	0affffe0 	beq	420534 <_ZN11CHudManager16displayOnMinimapEP11LevelObjectbb+0x2c>
  4205b0:	e59f3034 	ldr	r3, [pc, #52]	; 4205ec <_ZN11CHudManager16displayOnMinimapEP11LevelObjectbb+0xe4>
  4205b4:	e794a003 	ldr	sl, [r4, r3]
  4205b8:	e1a0000a 	mov	r0, sl
  4205bc:	ebffff4d 	bl	4202f8 <_ZN11CHudManagerC1Ev>
  4205c0:	e1a00008 	mov	r0, r8
  4205c4:	ebfd42e9 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  4205c8:	e59f3020 	ldr	r3, [pc, #32]	; 4205f0 <_ZN11CHudManager16displayOnMinimapEP11LevelObjectbb+0xe8>
  4205cc:	e1a0000a 	mov	r0, sl
  4205d0:	e7941003 	ldr	r1, [r4, r3]
  4205d4:	e59f3018 	ldr	r3, [pc, #24]	; 4205f4 <_ZN11CHudManager16displayOnMinimapEP11LevelObjectbb+0xec>
  4205d8:	e7942003 	ldr	r2, [r4, r3]
  4205dc:	ebfd410f 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  4205e0:	eaffffd3 	b	420534 <_ZN11CHudManager16displayOnMinimapEP11LevelObjectbb+0x2c>
  4205e4:	00a64f8c 	.word	0x00a64f8c
  4205e8:	00002200 	.word	0x00002200
  4205ec:	00002558 	.word	0x00002558
  4205f0:	00002714 	.word	0x00002714
  4205f4:	00001838 	.word	0x00001838
