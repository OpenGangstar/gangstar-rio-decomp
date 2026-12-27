/* _ZN18WantedLevelManager13CleanInstanceEv
 * WantedLevelManager::CleanInstance()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4227
 * Address: 0x00450b7c  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:WantedLevelManager; source candidate from embedded path
 * Source file candidate: WantedLevelManager.cpp
 * Section: .text
 * Alias symbol indices: 4227
 * Status: analysis listing
 */

00450b7c <_ZN18WantedLevelManager13CleanInstanceEv>:
  450b7c:	e59f302c 	ldr	r3, [pc, #44]	; 450bb0 <_ZN18WantedLevelManager13CleanInstanceEv+0x34>
  450b80:	e92d4010 	push	{r4, lr}
  450b84:	e79f4003 	ldr	r4, [pc, r3]
  450b88:	e5943000 	ldr	r3, [r4]
  450b8c:	e3530000 	cmp	r3, #0	; 0x0
  450b90:	08bd8010 	popeq	{r4, pc}
  450b94:	e1a00003 	mov	r0, r3
  450b98:	e5933000 	ldr	r3, [r3]
  450b9c:	e1a0e00f 	mov	lr, pc
  450ba0:	e593f004 	ldr	pc, [r3, #4]
  450ba4:	e3a03000 	mov	r3, #0	; 0x0
  450ba8:	e5843000 	str	r3, [r4]
  450bac:	e8bd8010 	pop	{r4, pc}
  450bb0:	00a37574 	.word	0x00a37574
