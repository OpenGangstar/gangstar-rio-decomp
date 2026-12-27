/* _ZNK22IterationConditionName11IsRespectedER11LevelObjecti
 * IterationConditionName::IsRespected(LevelObject&, int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14090
 * Address: 0x003ca4a4  Size: 0x28
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:IterationConditionName
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 14090
 * Status: analysis listing
 */

003ca4a4 <_ZNK22IterationConditionName11IsRespectedER11LevelObjecti>:
  3ca4a4:	e92d4010 	push	{r4, lr}
  3ca4a8:	e5911030 	ldr	r1, [r1, #48]
  3ca4ac:	e3510000 	cmp	r1, #0	; 0x0
  3ca4b0:	01a00001 	moveq	r0, r1
  3ca4b4:	08bd8010 	popeq	{r4, pc}
  3ca4b8:	e5900004 	ldr	r0, [r0, #4]
  3ca4bc:	ebfe995d 	bl	370a38 <_ZN3glf11GlobalsBaseD1Ev-0xb10>
  3ca4c0:	e2700001 	rsbs	r0, r0, #1	; 0x1
  3ca4c4:	33a00000 	movcc	r0, #0	; 0x0
  3ca4c8:	e8bd8010 	pop	{r4, pc}
