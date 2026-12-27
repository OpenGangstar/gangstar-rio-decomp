/* _ZNK6Player15showLevelUpAnimEv
 * Player::showLevelUpAnim() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 11863
 * Address: 0x004b73d4  Size: 0x30
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player; source candidate from embedded path
 * Source file candidate: Player.cpp
 * Section: .text
 * Alias symbol indices: 11863
 * Status: analysis listing
 */

004b73d4 <_ZNK6Player15showLevelUpAnimEv>:
  4b73d4:	e92d4010 	push	{r4, lr}
  4b73d8:	ebfb658b 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  4b73dc:	e5903004 	ldr	r3, [r0, #4]
  4b73e0:	e3530000 	cmp	r3, #0	; 0x0
  4b73e4:	08bd8010 	popeq	{r4, pc}
  4b73e8:	ebfb6587 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  4b73ec:	e59f100c 	ldr	r1, [pc, #12]	; 4b7400 <_ZNK6Player15showLevelUpAnimEv+0x2c>
  4b73f0:	e08f1001 	add	r1, pc, r1
  4b73f4:	e5900004 	ldr	r0, [r0, #4]
  4b73f8:	e8bd4010 	pop	{r4, lr}
  4b73fc:	ea041ac8 	b	5bdf24 <_ZN16InGameTextLayout10setlevelUpEPKc>
  4b7400:	00883b70 	.word	0x00883b70
