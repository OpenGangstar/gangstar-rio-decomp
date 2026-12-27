/* _ZNK6Player20showUnlockedItemAnimEv
 * Player::showUnlockedItemAnim() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 15976
 * Address: 0x004b7390  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player; source candidate from embedded path
 * Source file candidate: Player.cpp
 * Section: .text
 * Alias symbol indices: 15976
 * Status: analysis listing
 */

004b7390 <_ZNK6Player20showUnlockedItemAnimEv>:
  4b7390:	e92d4010 	push	{r4, lr}
  4b7394:	e24dd008 	sub	sp, sp, #8	; 0x8
  4b7398:	e1a04000 	mov	r4, r0
  4b739c:	ebfb659a 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  4b73a0:	e5903004 	ldr	r3, [r0, #4]
  4b73a4:	e3530000 	cmp	r3, #0	; 0x0
  4b73a8:	0a000007 	beq	4b73cc <_ZNK6Player20showUnlockedItemAnimEv+0x3c>
  4b73ac:	ebfb6596 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  4b73b0:	e3e0c000 	mvn	ip, #0	; 0x0
  4b73b4:	e594167c 	ldr	r1, [r4, #1660]
  4b73b8:	e3a02001 	mov	r2, #1	; 0x1
  4b73bc:	e1a0300c 	mov	r3, ip
  4b73c0:	e5900004 	ldr	r0, [r0, #4]
  4b73c4:	e58dc000 	str	ip, [sp]
  4b73c8:	eb041b01 	bl	5bdfd4 <_ZN16InGameTextLayout19setUnlockedItemInfoEibii>
  4b73cc:	e28dd008 	add	sp, sp, #8	; 0x8
  4b73d0:	e8bd8010 	pop	{r4, pc}
