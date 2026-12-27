/* _ZN9Character11cleanPhysicEv
 * Character::cleanPhysic()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 35215
 * Address: 0x0056ee9c  Size: 0x70
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 35215
 * Status: analysis listing
 */

0056ee9c <_ZN9Character11cleanPhysicEv>:
  56ee9c:	e92d4070 	push	{r4, r5, r6, lr}
  56eea0:	e1a04000 	mov	r4, r0
  56eea4:	e3a01000 	mov	r1, #0	; 0x0
  56eea8:	eb0002f9 	bl	56fa94 <_ZN9Character16removeCollisionsEb>
  56eeac:	e594002c 	ldr	r0, [r4, #44]
  56eeb0:	e3500000 	cmp	r0, #0	; 0x0
  56eeb4:	0a000000 	beq	56eebc <_ZN9Character11cleanPhysicEv+0x20>
  56eeb8:	ebf9a1fb 	bl	3d76ac <_ZN16PhysicAttributes17ResetPlaneGroundsEv>
  56eebc:	e1a00004 	mov	r0, r4
  56eec0:	ebffef89 	bl	56acec <_ZNK9Character8isPlayerEv>
  56eec4:	e2505000 	subs	r5, r0, #0	; 0x0
  56eec8:	18bd8070 	popne	{r4, r5, r6, pc}
  56eecc:	e59f3034 	ldr	r3, [pc, #52]	; 56ef08 <_ZN9Character11cleanPhysicEv+0x6c>
  56eed0:	e2841d22 	add	r1, r4, #2176	; 0x880
  56eed4:	e3a02001 	mov	r2, #1	; 0x1
  56eed8:	e79f3003 	ldr	r3, [pc, r3]
  56eedc:	e5930000 	ldr	r0, [r3]
  56eee0:	ebf98246 	bl	3cf800 <_Z11DestroyBodyP7b2WorldRP6b2Bodyb>
  56eee4:	e594602c 	ldr	r6, [r4, #44]
  56eee8:	e3560000 	cmp	r6, #0	; 0x0
  56eeec:	08bd8070 	popeq	{r4, r5, r6, pc}
  56eef0:	e1a00006 	mov	r0, r6
  56eef4:	ebf99fd8 	bl	3d6e5c <_ZN16PhysicAttributesD1Ev>
  56eef8:	e1a00006 	mov	r0, r6
  56eefc:	ebf875d8 	bl	38c664 <_ZdlPv>
  56ef00:	e584502c 	str	r5, [r4, #44]
  56ef04:	e8bd8070 	pop	{r4, r5, r6, pc}
  56ef08:	00917ef8 	.word	0x00917ef8
