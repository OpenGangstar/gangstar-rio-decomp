/* _ZN17GameObjectManager19ReleaseOwnedObjectsEP16LevelObjectOwner
 * GameObjectManager::ReleaseOwnedObjects(LevelObjectOwner*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2687
 * Address: 0x005dec00  Size: 0x50
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GameObjectManager; source candidate from embedded path
 * Source file candidate: GameObjectManager.cpp
 * Section: .text
 * Alias symbol indices: 2687
 * Status: analysis listing
 */

005dec00 <_ZN17GameObjectManager19ReleaseOwnedObjectsEP16LevelObjectOwner>:
  5dec00:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  5dec04:	e3a05000 	mov	r5, #0	; 0x0
  5dec08:	e1a07000 	mov	r7, r0
  5dec0c:	e1a04001 	mov	r4, r1
  5dec10:	e1a06005 	mov	r6, r5
  5dec14:	e1a00007 	mov	r0, r7
  5dec18:	e1a01005 	mov	r1, r5
  5dec1c:	ebfffc2f 	bl	5ddce0 <_ZNK17GameObjectManager8GetFirstEi>
  5dec20:	e3500000 	cmp	r0, #0	; 0x0
  5dec24:	0a000005 	beq	5dec40 <_ZN17GameObjectManager19ReleaseOwnedObjectsEP16LevelObjectOwner+0x40>
  5dec28:	e5903044 	ldr	r3, [r0, #68]
  5dec2c:	e1530004 	cmp	r3, r4
  5dec30:	05806044 	streq	r6, [r0, #68]
  5dec34:	e5900014 	ldr	r0, [r0, #20]
  5dec38:	e3500000 	cmp	r0, #0	; 0x0
  5dec3c:	1afffff9 	bne	5dec28 <_ZN17GameObjectManager19ReleaseOwnedObjectsEP16LevelObjectOwner+0x28>
  5dec40:	e2855001 	add	r5, r5, #1	; 0x1
  5dec44:	e3550005 	cmp	r5, #5	; 0x5
  5dec48:	1afffff1 	bne	5dec14 <_ZN17GameObjectManager19ReleaseOwnedObjectsEP16LevelObjectOwner+0x14>
  5dec4c:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
