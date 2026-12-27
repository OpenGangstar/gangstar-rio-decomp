/* _ZN12StoryManager11missionStopEb
 * StoryManager::missionStop(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7234
 * Address: 0x00461ad0  Size: 0x4c
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:StoryManager; source candidate from embedded path
 * Source file candidate: StoryManager.cpp
 * Section: .text
 * Alias symbol indices: 7234
 * Status: analysis listing
 */

00461ad0 <_ZN12StoryManager11missionStopEb>:
  461ad0:	e92d4010 	push	{r4, lr}
  461ad4:	e1a04000 	mov	r4, r0
  461ad8:	e5900004 	ldr	r0, [r0, #4]
  461adc:	e3500000 	cmp	r0, #0	; 0x0
  461ae0:	08bd8010 	popeq	{r4, pc}
  461ae4:	eb05a848 	bl	5cbc0c <_ZN7Mission3endEb>
  461ae8:	e1a00004 	mov	r0, r4
  461aec:	eb00024e 	bl	46242c <_ZN12StoryManager16clearProtectListEv>
  461af0:	e59f2020 	ldr	r2, [pc, #32]	; 461b18 <_ZN12StoryManager11missionStopEb+0x48>
  461af4:	e3a03001 	mov	r3, #1	; 0x1
  461af8:	e79f2002 	ldr	r2, [pc, r2]
  461afc:	e5921000 	ldr	r1, [r2]
  461b00:	e5c13621 	strb	r3, [r1, #1569]
  461b04:	e5922000 	ldr	r2, [r2]
  461b08:	e5c23622 	strb	r3, [r2, #1570]
  461b0c:	ebfd1338 	bl	3a67f4 <_ZN22RandomEncounterManager11getInstanceEv>
  461b10:	e8bd4010 	pop	{r4, lr}
  461b14:	ea008363 	b	4828a8 <_ZN22RandomEncounterManager5StartEv>
  461b18:	00a270f4 	.word	0x00a270f4
