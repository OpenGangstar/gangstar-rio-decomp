/* _ZN11ApplicationD2Ev
 * Application::~Application()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 35076
 * Address: 0x00392288  Size: 0x1a0
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:Application; source candidate from embedded path
 * Source file candidate: Application.cpp
 * Section: .text
 * Alias symbol indices: 35076
 * Status: analysis listing
 */

00392288 <_ZN11ApplicationD2Ev>:
  392288:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  39228c:	e59f8188 	ldr	r8, [pc, #392]	; 39241c <_ZN11ApplicationD2Ev+0x194>
  392290:	e59f2188 	ldr	r2, [pc, #392]	; 392420 <_ZN11ApplicationD2Ev+0x198>
  392294:	e3073b54 	movw	r3, #31572	; 0x7b54
  392298:	e08f8008 	add	r8, pc, r8
  39229c:	e3403001 	movt	r3, #1	; 0x1
  3922a0:	e2805b5e 	add	r5, r0, #96256	; 0x17800
  3922a4:	e1a07000 	mov	r7, r0
  3922a8:	e7982002 	ldr	r2, [r8, r2]
  3922ac:	e2856fd5 	add	r6, r5, #852	; 0x354
  3922b0:	e59fa16c 	ldr	sl, [pc, #364]	; 392424 <_ZN11ApplicationD2Ev+0x19c>
  3922b4:	e2822008 	add	r2, r2, #8	; 0x8
  3922b8:	e5802000 	str	r2, [r0]
  3922bc:	e7904003 	ldr	r4, [r0, r3]
  3922c0:	e1540006 	cmp	r4, r6
  3922c4:	0a000009 	beq	3922f0 <_ZN11ApplicationD2Ev+0x68>
  3922c8:	e5943008 	ldr	r3, [r4, #8]
  3922cc:	e2530000 	subs	r0, r3, #0	; 0x0
  3922d0:	0a000003 	beq	3922e4 <_ZN11ApplicationD2Ev+0x5c>
  3922d4:	e798200a 	ldr	r2, [r8, sl]
  3922d8:	e2822008 	add	r2, r2, #8	; 0x8
  3922dc:	e5832000 	str	r2, [r3]
  3922e0:	ebffe8df 	bl	38c664 <_ZdlPv>
  3922e4:	e5944000 	ldr	r4, [r4]
  3922e8:	e1540006 	cmp	r4, r6
  3922ec:	1afffff5 	bne	3922c8 <_ZN11ApplicationD2Ev+0x40>
  3922f0:	eb065adb 	bl	528e64 <_Z14DeleteTweakersv>
  3922f4:	e3073abc 	movw	r3, #31420	; 0x7abc
  3922f8:	e3403001 	movt	r3, #1	; 0x1
  3922fc:	e3a02000 	mov	r2, #0	; 0x0
  392300:	e7970003 	ldr	r0, [r7, r3]
  392304:	e7872003 	str	r2, [r7, r3]
  392308:	e1500002 	cmp	r0, r2
  39230c:	0a000000 	beq	392314 <_ZN11ApplicationD2Ev+0x8c>
  392310:	ebffdcb1 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  392314:	e5950354 	ldr	r0, [r5, #852]
  392318:	e1500006 	cmp	r0, r6
  39231c:	0a000004 	beq	392334 <_ZN11ApplicationD2Ev+0xac>
  392320:	e5904000 	ldr	r4, [r0]
  392324:	ebffe8ce 	bl	38c664 <_ZdlPv>
  392328:	e1540006 	cmp	r4, r6
  39232c:	e1a00004 	mov	r0, r4
  392330:	1afffffa 	bne	392320 <_ZN11ApplicationD2Ev+0x98>
  392334:	e3073b28 	movw	r3, #31528	; 0x7b28
  392338:	e3403001 	movt	r3, #1	; 0x1
  39233c:	e7970003 	ldr	r0, [r7, r3]
  392340:	e3500000 	cmp	r0, #0	; 0x0
  392344:	0a000000 	beq	39234c <_ZN11ApplicationD2Ev+0xc4>
  392348:	ebffdca3 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  39234c:	e2850fc9 	add	r0, r5, #804	; 0x324
  392350:	eb018995 	bl	3f49ac <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEED1Ev>
  392354:	e3073abc 	movw	r3, #31420	; 0x7abc
  392358:	e3403001 	movt	r3, #1	; 0x1
  39235c:	e7970003 	ldr	r0, [r7, r3]
  392360:	e3500000 	cmp	r0, #0	; 0x0
  392364:	0a000000 	beq	39236c <_ZN11ApplicationD2Ev+0xe4>
  392368:	ebffdc9b 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  39236c:	e59502b4 	ldr	r0, [r5, #692]
  392370:	e2856fad 	add	r6, r5, #692	; 0x2b4
  392374:	e1500006 	cmp	r0, r6
  392378:	0a000005 	beq	392394 <_ZN11ApplicationD2Ev+0x10c>
  39237c:	e5904000 	ldr	r4, [r0]
  392380:	e3a01000 	mov	r1, #0	; 0x0
  392384:	ebffe7fd 	bl	38c380 <_Z10CustomFreePvi>
  392388:	e1540006 	cmp	r4, r6
  39238c:	e1a00004 	mov	r0, r4
  392390:	1afffff9 	bne	39237c <_ZN11ApplicationD2Ev+0xf4>
  392394:	e59502ac 	ldr	r0, [r5, #684]
  392398:	e2856fab 	add	r6, r5, #684	; 0x2ac
  39239c:	e1560000 	cmp	r6, r0
  3923a0:	0a000005 	beq	3923bc <_ZN11ApplicationD2Ev+0x134>
  3923a4:	e5904000 	ldr	r4, [r0]
  3923a8:	e3a01000 	mov	r1, #0	; 0x0
  3923ac:	ebffe7f3 	bl	38c380 <_Z10CustomFreePvi>
  3923b0:	e1560004 	cmp	r6, r4
  3923b4:	e1a00004 	mov	r0, r4
  3923b8:	1afffff9 	bne	3923a4 <_ZN11ApplicationD2Ev+0x11c>
  3923bc:	e59502a4 	ldr	r0, [r5, #676]
  3923c0:	e2856fa9 	add	r6, r5, #676	; 0x2a4
  3923c4:	e1500006 	cmp	r0, r6
  3923c8:	0a000005 	beq	3923e4 <_ZN11ApplicationD2Ev+0x15c>
  3923cc:	e5904000 	ldr	r4, [r0]
  3923d0:	e3a01000 	mov	r1, #0	; 0x0
  3923d4:	ebffe7e9 	bl	38c380 <_Z10CustomFreePvi>
  3923d8:	e1540006 	cmp	r4, r6
  3923dc:	e1a00004 	mov	r0, r4
  3923e0:	1afffff9 	bne	3923cc <_ZN11ApplicationD2Ev+0x144>
  3923e4:	e595029c 	ldr	r0, [r5, #668]
  3923e8:	e2855fa7 	add	r5, r5, #668	; 0x29c
  3923ec:	e1500005 	cmp	r0, r5
  3923f0:	0a000005 	beq	39240c <_ZN11ApplicationD2Ev+0x184>
  3923f4:	e5904000 	ldr	r4, [r0]
  3923f8:	e3a01000 	mov	r1, #0	; 0x0
  3923fc:	ebffe7df 	bl	38c380 <_Z10CustomFreePvi>
  392400:	e1540005 	cmp	r4, r5
  392404:	e1a00004 	mov	r0, r4
  392408:	1afffff9 	bne	3923f4 <_ZN11ApplicationD2Ev+0x16c>
  39240c:	e1a00007 	mov	r0, r7
  392410:	ebff89f7 	bl	374bf4 <_ZN3glf3AppD2Ev>
  392414:	e1a00007 	mov	r0, r7
  392418:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  39241c:	00af320c 	.word	0x00af320c
  392420:	00000dd0 	.word	0x00000dd0
  392424:	000035bc 	.word	0x000035bc
