/* _ZN11ApplicationD1Ev
 * Application::~Application()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 1572
 * Address: 0x00392428  Size: 0x1a0
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:Application; source candidate from embedded path
 * Source file candidate: Application.cpp
 * Section: .text
 * Alias symbol indices: 1572
 * Status: analysis listing
 */

00392428 <_ZN11ApplicationD1Ev>:
  392428:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  39242c:	e59f8188 	ldr	r8, [pc, #392]	; 3925bc <_ZN11ApplicationD1Ev+0x194>
  392430:	e59f2188 	ldr	r2, [pc, #392]	; 3925c0 <_ZN11ApplicationD1Ev+0x198>
  392434:	e3073b54 	movw	r3, #31572	; 0x7b54
  392438:	e08f8008 	add	r8, pc, r8
  39243c:	e3403001 	movt	r3, #1	; 0x1
  392440:	e2805b5e 	add	r5, r0, #96256	; 0x17800
  392444:	e1a07000 	mov	r7, r0
  392448:	e7982002 	ldr	r2, [r8, r2]
  39244c:	e2856fd5 	add	r6, r5, #852	; 0x354
  392450:	e59fa16c 	ldr	sl, [pc, #364]	; 3925c4 <_ZN11ApplicationD1Ev+0x19c>
  392454:	e2822008 	add	r2, r2, #8	; 0x8
  392458:	e5802000 	str	r2, [r0]
  39245c:	e7904003 	ldr	r4, [r0, r3]
  392460:	e1540006 	cmp	r4, r6
  392464:	0a000009 	beq	392490 <_ZN11ApplicationD1Ev+0x68>
  392468:	e5943008 	ldr	r3, [r4, #8]
  39246c:	e2530000 	subs	r0, r3, #0	; 0x0
  392470:	0a000003 	beq	392484 <_ZN11ApplicationD1Ev+0x5c>
  392474:	e798200a 	ldr	r2, [r8, sl]
  392478:	e2822008 	add	r2, r2, #8	; 0x8
  39247c:	e5832000 	str	r2, [r3]
  392480:	ebffe877 	bl	38c664 <_ZdlPv>
  392484:	e5944000 	ldr	r4, [r4]
  392488:	e1540006 	cmp	r4, r6
  39248c:	1afffff5 	bne	392468 <_ZN11ApplicationD1Ev+0x40>
  392490:	eb065a73 	bl	528e64 <_Z14DeleteTweakersv>
  392494:	e3073abc 	movw	r3, #31420	; 0x7abc
  392498:	e3403001 	movt	r3, #1	; 0x1
  39249c:	e3a02000 	mov	r2, #0	; 0x0
  3924a0:	e7970003 	ldr	r0, [r7, r3]
  3924a4:	e7872003 	str	r2, [r7, r3]
  3924a8:	e1500002 	cmp	r0, r2
  3924ac:	0a000000 	beq	3924b4 <_ZN11ApplicationD1Ev+0x8c>
  3924b0:	ebffdc49 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  3924b4:	e5950354 	ldr	r0, [r5, #852]
  3924b8:	e1500006 	cmp	r0, r6
  3924bc:	0a000004 	beq	3924d4 <_ZN11ApplicationD1Ev+0xac>
  3924c0:	e5904000 	ldr	r4, [r0]
  3924c4:	ebffe866 	bl	38c664 <_ZdlPv>
  3924c8:	e1540006 	cmp	r4, r6
  3924cc:	e1a00004 	mov	r0, r4
  3924d0:	1afffffa 	bne	3924c0 <_ZN11ApplicationD1Ev+0x98>
  3924d4:	e3073b28 	movw	r3, #31528	; 0x7b28
  3924d8:	e3403001 	movt	r3, #1	; 0x1
  3924dc:	e7970003 	ldr	r0, [r7, r3]
  3924e0:	e3500000 	cmp	r0, #0	; 0x0
  3924e4:	0a000000 	beq	3924ec <_ZN11ApplicationD1Ev+0xc4>
  3924e8:	ebffdc3b 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  3924ec:	e2850fc9 	add	r0, r5, #804	; 0x324
  3924f0:	eb01892d 	bl	3f49ac <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEED1Ev>
  3924f4:	e3073abc 	movw	r3, #31420	; 0x7abc
  3924f8:	e3403001 	movt	r3, #1	; 0x1
  3924fc:	e7970003 	ldr	r0, [r7, r3]
  392500:	e3500000 	cmp	r0, #0	; 0x0
  392504:	0a000000 	beq	39250c <_ZN11ApplicationD1Ev+0xe4>
  392508:	ebffdc33 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  39250c:	e59502b4 	ldr	r0, [r5, #692]
  392510:	e2856fad 	add	r6, r5, #692	; 0x2b4
  392514:	e1500006 	cmp	r0, r6
  392518:	0a000005 	beq	392534 <_ZN11ApplicationD1Ev+0x10c>
  39251c:	e5904000 	ldr	r4, [r0]
  392520:	e3a01000 	mov	r1, #0	; 0x0
  392524:	ebffe795 	bl	38c380 <_Z10CustomFreePvi>
  392528:	e1540006 	cmp	r4, r6
  39252c:	e1a00004 	mov	r0, r4
  392530:	1afffff9 	bne	39251c <_ZN11ApplicationD1Ev+0xf4>
  392534:	e59502ac 	ldr	r0, [r5, #684]
  392538:	e2856fab 	add	r6, r5, #684	; 0x2ac
  39253c:	e1560000 	cmp	r6, r0
  392540:	0a000005 	beq	39255c <_ZN11ApplicationD1Ev+0x134>
  392544:	e5904000 	ldr	r4, [r0]
  392548:	e3a01000 	mov	r1, #0	; 0x0
  39254c:	ebffe78b 	bl	38c380 <_Z10CustomFreePvi>
  392550:	e1560004 	cmp	r6, r4
  392554:	e1a00004 	mov	r0, r4
  392558:	1afffff9 	bne	392544 <_ZN11ApplicationD1Ev+0x11c>
  39255c:	e59502a4 	ldr	r0, [r5, #676]
  392560:	e2856fa9 	add	r6, r5, #676	; 0x2a4
  392564:	e1500006 	cmp	r0, r6
  392568:	0a000005 	beq	392584 <_ZN11ApplicationD1Ev+0x15c>
  39256c:	e5904000 	ldr	r4, [r0]
  392570:	e3a01000 	mov	r1, #0	; 0x0
  392574:	ebffe781 	bl	38c380 <_Z10CustomFreePvi>
  392578:	e1540006 	cmp	r4, r6
  39257c:	e1a00004 	mov	r0, r4
  392580:	1afffff9 	bne	39256c <_ZN11ApplicationD1Ev+0x144>
  392584:	e595029c 	ldr	r0, [r5, #668]
  392588:	e2855fa7 	add	r5, r5, #668	; 0x29c
  39258c:	e1500005 	cmp	r0, r5
  392590:	0a000005 	beq	3925ac <_ZN11ApplicationD1Ev+0x184>
  392594:	e5904000 	ldr	r4, [r0]
  392598:	e3a01000 	mov	r1, #0	; 0x0
  39259c:	ebffe777 	bl	38c380 <_Z10CustomFreePvi>
  3925a0:	e1540005 	cmp	r4, r5
  3925a4:	e1a00004 	mov	r0, r4
  3925a8:	1afffff9 	bne	392594 <_ZN11ApplicationD1Ev+0x16c>
  3925ac:	e1a00007 	mov	r0, r7
  3925b0:	ebff898f 	bl	374bf4 <_ZN3glf3AppD2Ev>
  3925b4:	e1a00007 	mov	r0, r7
  3925b8:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  3925bc:	00af306c 	.word	0x00af306c
  3925c0:	00000dd0 	.word	0x00000dd0
  3925c4:	000035bc 	.word	0x000035bc
