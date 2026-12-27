/* _ZN12StoryManager12missionStartEiib
 * StoryManager::missionStart(int, int, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 926
 * Address: 0x00461a90  Size: 0x40
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:StoryManager; source candidate from embedded path
 * Source file candidate: StoryManager.cpp
 * Section: .text
 * Alias symbol indices: 926
 * Status: analysis listing
 */

00461a90 <_ZN12StoryManager12missionStartEiib>:
  461a90:	e92d4010 	push	{r4, lr}
  461a94:	e1a04000 	mov	r4, r0
  461a98:	e5900004 	ldr	r0, [r0, #4]
  461a9c:	e3500000 	cmp	r0, #0	; 0x0
  461aa0:	08bd8010 	popeq	{r4, pc}
  461aa4:	eb05a681 	bl	5cb4b0 <_ZN7Mission5startEiib>
  461aa8:	e1a00004 	mov	r0, r4
  461aac:	e3a01000 	mov	r1, #0	; 0x0
  461ab0:	eb000264 	bl	462448 <_ZN12StoryManager11setDetectedEb>
  461ab4:	ebfd134e 	bl	3a67f4 <_ZN22RandomEncounterManager11getInstanceEv>
  461ab8:	e3a01001 	mov	r1, #1	; 0x1
  461abc:	eb00836c 	bl	482874 <_ZN22RandomEncounterManager4StopEb>
  461ac0:	e1a00004 	mov	r0, r4
  461ac4:	e3e01000 	mvn	r1, #0	; 0x0
  461ac8:	e8bd4010 	pop	{r4, lr}
  461acc:	ea000261 	b	462458 <_ZN12StoryManager18setFailureStringIDEi>
