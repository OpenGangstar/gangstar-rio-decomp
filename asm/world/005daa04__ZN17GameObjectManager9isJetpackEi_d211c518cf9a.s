/* _ZN17GameObjectManager9isJetpackEi
 * GameObjectManager::isJetpack(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67
 * Address: 0x005daa04  Size: 0x30
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GameObjectManager; source candidate from embedded path
 * Source file candidate: GameObjectManager.cpp
 * Section: .text
 * Alias symbol indices: 67
 * Status: analysis listing
 */

005daa04 <_ZN17GameObjectManager9isJetpackEi>:
  5daa04:	e59f2024 	ldr	r2, [pc, #36]	; 5daa30 <_ZN17GameObjectManager9isJetpackEi+0x2c>
  5daa08:	e1a03180 	lsl	r3, r0, #3
  5daa0c:	e0633300 	rsb	r3, r3, r0, lsl #6
  5daa10:	e79f2002 	ldr	r2, [pc, r2]
  5daa14:	e5922010 	ldr	r2, [r2, #16]
  5daa18:	e0823003 	add	r3, r2, r3
  5daa1c:	e5930010 	ldr	r0, [r3, #16]
  5daa20:	e3500029 	cmp	r0, #41	; 0x29
  5daa24:	13a00000 	movne	r0, #0	; 0x0
  5daa28:	03a00001 	moveq	r0, #1	; 0x1
  5daa2c:	e12fff1e 	bx	lr
  5daa30:	008ae094 	.word	0x008ae094
