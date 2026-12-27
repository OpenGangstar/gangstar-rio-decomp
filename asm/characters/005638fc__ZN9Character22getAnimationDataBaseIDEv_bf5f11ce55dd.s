/* _ZN9Character22getAnimationDataBaseIDEv
 * Character::getAnimationDataBaseID()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2600
 * Address: 0x005638fc  Size: 0x1c
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 2600
 * Status: analysis listing
 */

005638fc <_ZN9Character22getAnimationDataBaseIDEv>:
  5638fc:	e92d4010 	push	{r4, lr}
  563900:	e1a04000 	mov	r4, r0
  563904:	eb01dc2c 	bl	5da9bc <_ZN17GameObjectManager9isCritterEP11LevelObject>
  563908:	e3500000 	cmp	r0, #0	; 0x0
  56390c:	13a00002 	movne	r0, #2	; 0x2
  563910:	05940450 	ldreq	r0, [r4, #1104]
  563914:	e8bd8010 	pop	{r4, pc}
