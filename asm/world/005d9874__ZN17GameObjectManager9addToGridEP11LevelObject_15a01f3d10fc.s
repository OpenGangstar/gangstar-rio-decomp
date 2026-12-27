/* _ZN17GameObjectManager9addToGridEP11LevelObject
 * GameObjectManager::addToGrid(LevelObject*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25577
 * Address: 0x005d9874  Size: 0xa4
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GameObjectManager; source candidate from embedded path
 * Source file candidate: GameObjectManager.cpp
 * Section: .text
 * Alias symbol indices: 25577
 * Status: analysis listing
 */

005d9874 <_ZN17GameObjectManager9addToGridEP11LevelObject>:
  5d9874:	e92d4070 	push	{r4, r5, r6, lr}
  5d9878:	e2515000 	subs	r5, r1, #0	; 0x0
  5d987c:	e24dd010 	sub	sp, sp, #16	; 0x10
  5d9880:	e1a04000 	mov	r4, r0
  5d9884:	0a000021 	beq	5d9910 <_ZN17GameObjectManager9addToGridEP11LevelObject+0x9c>
  5d9888:	e5953000 	ldr	r3, [r5]
  5d988c:	e28d0004 	add	r0, sp, #4	; 0x4
  5d9890:	e5956048 	ldr	r6, [r5, #72]
  5d9894:	e1a0e00f 	mov	lr, pc
  5d9898:	e593f06c 	ldr	pc, [r3, #108]
  5d989c:	ed947a38 	flds	s14, [r4, #224]
  5d98a0:	ed946a3a 	flds	s12, [r4, #232]
  5d98a4:	eddd5a02 	flds	s11, [sp, #8]
  5d98a8:	ee366a47 	fsubs	s12, s12, s14
  5d98ac:	edd47a37 	flds	s15, [r4, #220]
  5d98b0:	edd46a39 	flds	s13, [r4, #228]
  5d98b4:	e59410d0 	ldr	r1, [r4, #208]
  5d98b8:	ee357ac7 	fsubs	s14, s11, s14
  5d98bc:	eddd5a01 	flds	s11, [sp, #4]
  5d98c0:	ee766ae7 	fsubs	s13, s13, s15
  5d98c4:	ee757ae7 	fsubs	s15, s11, s15
  5d98c8:	ee877a06 	fdivs	s14, s14, s12
  5d98cc:	eec77aa6 	fdivs	s15, s15, s13
  5d98d0:	eebd7ac7 	ftosizs	s14, s14
  5d98d4:	eefd7ae7 	ftosizs	s15, s15
  5d98d8:	ee172a10 	fmrs	r2, s14
  5d98dc:	e0822082 	add	r2, r2, r2, lsl #1
  5d98e0:	e7912102 	ldr	r2, [r1, r2, lsl #2]
  5d98e4:	ee173a90 	fmrs	r3, s15
  5d98e8:	e0833083 	add	r3, r3, r3, lsl #1
  5d98ec:	e0824103 	add	r4, r2, r3, lsl #2
  5d98f0:	e1560004 	cmp	r6, r4
  5d98f4:	0a000005 	beq	5d9910 <_ZN17GameObjectManager9addToGridEP11LevelObject+0x9c>
  5d98f8:	e3560000 	cmp	r6, #0	; 0x0
  5d98fc:	0a000002 	beq	5d990c <_ZN17GameObjectManager9addToGridEP11LevelObject+0x98>
  5d9900:	e1a00006 	mov	r0, r6
  5d9904:	e1a01005 	mov	r1, r5
  5d9908:	ebfffed2 	bl	5d9458 <_ZN4Cell6removeEP11LevelObject>
  5d990c:	e5854048 	str	r4, [r5, #72]
  5d9910:	e28dd010 	add	sp, sp, #16	; 0x10
  5d9914:	e8bd8070 	pop	{r4, r5, r6, pc}
