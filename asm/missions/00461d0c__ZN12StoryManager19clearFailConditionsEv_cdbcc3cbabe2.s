/* _ZN12StoryManager19clearFailConditionsEv
 * StoryManager::clearFailConditions()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 683
 * Address: 0x00461d0c  Size: 0x24
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:StoryManager; source candidate from embedded path
 * Source file candidate: StoryManager.cpp
 * Section: .text
 * Alias symbol indices: 683
 * Status: analysis listing
 */

00461d0c <_ZN12StoryManager19clearFailConditionsEv>:
  461d0c:	e92d4010 	push	{r4, lr}
  461d10:	e1a04000 	mov	r4, r0
  461d14:	e5900004 	ldr	r0, [r0, #4]
  461d18:	e3500000 	cmp	r0, #0	; 0x0
  461d1c:	0a000000 	beq	461d24 <_ZN12StoryManager19clearFailConditionsEv+0x18>
  461d20:	eb05aa06 	bl	5cc540 <_ZN7Mission15clearConditionsEv>
  461d24:	e1a00004 	mov	r0, r4
  461d28:	e8bd4010 	pop	{r4, lr}
  461d2c:	ea0001be 	b	46242c <_ZN12StoryManager16clearProtectListEv>
