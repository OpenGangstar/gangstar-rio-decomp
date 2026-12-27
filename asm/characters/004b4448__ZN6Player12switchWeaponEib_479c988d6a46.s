/* _ZN6Player12switchWeaponEib
 * Player::switchWeapon(int, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23317
 * Address: 0x004b4448  Size: 0xcc
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player; source candidate from embedded path
 * Source file candidate: Player.cpp
 * Section: .text
 * Alias symbol indices: 23317
 * Status: analysis listing
 */

004b4448 <_ZN6Player12switchWeaponEib>:
  4b4448:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  4b444c:	e5d05cd8 	ldrb	r5, [r0, #3288]
  4b4450:	e24dd030 	sub	sp, sp, #48	; 0x30
  4b4454:	e1a04000 	mov	r4, r0
  4b4458:	e3550000 	cmp	r5, #0	; 0x0
  4b445c:	e1a07001 	mov	r7, r1
  4b4460:	e1a06002 	mov	r6, r2
  4b4464:	0a000001 	beq	4b4470 <_ZN6Player12switchWeaponEib+0x28>
  4b4468:	e28dd030 	add	sp, sp, #48	; 0x30
  4b446c:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  4b4470:	e5903000 	ldr	r3, [r0]
  4b4474:	e1a0e00f 	mov	lr, pc
  4b4478:	e593f164 	ldr	pc, [r3, #356]
  4b447c:	ebfe5626 	bl	449d1c <_ZNK6Weapon13getWeaponTypeEv>
  4b4480:	e1a08000 	mov	r8, r0
  4b4484:	ebfb7266 	bl	390e24 <_ZN13WeaponManager11getInstanceEv>
  4b4488:	e1a03007 	mov	r3, r7
  4b448c:	e1a01004 	mov	r1, r4
  4b4490:	e5942700 	ldr	r2, [r4, #1792]
  4b4494:	ebfe5ec0 	bl	44bf9c <_ZN13WeaponManager10nextWeaponER9CharacterR11WeaponInfosi>
  4b4498:	e2507000 	subs	r7, r0, #0	; 0x0
  4b449c:	bafffff1 	blt	4b4468 <_ZN6Player12switchWeaponEib+0x20>
  4b44a0:	e3560000 	cmp	r6, #0	; 0x0
  4b44a4:	0a00000d 	beq	4b44e0 <_ZN6Player12switchWeaponEib+0x98>
  4b44a8:	e1580007 	cmp	r8, r7
  4b44ac:	0a00000b 	beq	4b44e0 <_ZN6Player12switchWeaponEib+0x98>
  4b44b0:	ebfb721e 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  4b44b4:	e59f2054 	ldr	r2, [pc, #84]	; 4b4510 <_ZN6Player12switchWeaponEib+0xc8>
  4b44b8:	e28d6008 	add	r6, sp, #8	; 0x8
  4b44bc:	e1a03005 	mov	r3, r5
  4b44c0:	e08f2002 	add	r2, pc, r2
  4b44c4:	eddf7a10 	flds	s15, [pc, #64]
  4b44c8:	edcd7a00 	fsts	s15, [sp]
  4b44cc:	e1a01000 	mov	r1, r0
  4b44d0:	e1a00006 	mov	r0, r6
  4b44d4:	eb01a335 	bl	51d1b0 <_ZNSt6vectorIP8Teleport13GameAllocatorIS1_EED1Ev+0x22f4>
  4b44d8:	e1a00006 	mov	r0, r6
  4b44dc:	eb1190c5 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  4b44e0:	e1a01007 	mov	r1, r7
  4b44e4:	e5943000 	ldr	r3, [r4]
  4b44e8:	e1a00004 	mov	r0, r4
  4b44ec:	e1a0e00f 	mov	lr, pc
  4b44f0:	e593f120 	ldr	pc, [r3, #288]
  4b44f4:	e1a00004 	mov	r0, r4
  4b44f8:	eb031b6f 	bl	57b2bc <_ZNK9Character16isLockedToTargetEv>
  4b44fc:	e3500000 	cmp	r0, #0	; 0x0
  4b4500:	05c406ea 	strbeq	r0, [r4, #1770]
  4b4504:	058409c0 	streq	r0, [r4, #2496]
  4b4508:	eaffffd6 	b	4b4468 <_ZN6Player12switchWeaponEib+0x20>
  4b450c:	00000000 	.word	0x00000000
  4b4510:	008869e8 	.word	0x008869e8
