/* _ZN19CharacterSFXManager14deleteInstanceEv
 * CharacterSFXManager::deleteInstance()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26392
 * Address: 0x0053af84  Size: 0x48
 * Instruction mode: ARM
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:CharacterSFXManager; source candidate from embedded path
 * Source file candidate: CharacterSFXManager.cpp
 * Section: .text
 * Alias symbol indices: 26392
 * Status: analysis listing
 */

0053af84 <_ZN19CharacterSFXManager14deleteInstanceEv>:
  53af84:	e92d4070 	push	{r4, r5, r6, lr}
  53af88:	e59f4034 	ldr	r4, [pc, #52]	; 53afc4 <_ZN19CharacterSFXManager14deleteInstanceEv+0x40>
  53af8c:	e59f6034 	ldr	r6, [pc, #52]	; 53afc8 <_ZN19CharacterSFXManager14deleteInstanceEv+0x44>
  53af90:	e08f4004 	add	r4, pc, r4
  53af94:	e7943006 	ldr	r3, [r4, r6]
  53af98:	e5935000 	ldr	r5, [r3]
  53af9c:	e3550000 	cmp	r5, #0	; 0x0
  53afa0:	0a000004 	beq	53afb8 <_ZN19CharacterSFXManager14deleteInstanceEv+0x34>
  53afa4:	e1a00005 	mov	r0, r5
  53afa8:	eb000455 	bl	53c104 <_ZN19CharacterSFXManagerD1Ev>
  53afac:	e1a00005 	mov	r0, r5
  53afb0:	ebf945ab 	bl	38c664 <_ZdlPv>
  53afb4:	e7943006 	ldr	r3, [r4, r6]
  53afb8:	e3a02000 	mov	r2, #0	; 0x0
  53afbc:	e5832000 	str	r2, [r3]
  53afc0:	e8bd8070 	pop	{r4, r5, r6, pc}
  53afc4:	0094a514 	.word	0x0094a514
  53afc8:	00001430 	.word	0x00001430
