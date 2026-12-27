/* _ZN16DelayedSpawnTaskD0Ev
 * DelayedSpawnTask::~DelayedSpawnTask()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7162
 * Address: 0x00514448  Size: 0x5c
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:DelayedSpawnTask
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 7162
 * Status: analysis listing
 */

00514448 <_ZN16DelayedSpawnTaskD0Ev>:
  514448:	e59f204c 	ldr	r2, [pc, #76]	; 51449c <_ZN16DelayedSpawnTaskD0Ev+0x54>
  51444c:	e59f104c 	ldr	r1, [pc, #76]	; 5144a0 <_ZN16DelayedSpawnTaskD0Ev+0x58>
  514450:	e92d4010 	push	{r4, lr}
  514454:	e08f2002 	add	r2, pc, r2
  514458:	e5903030 	ldr	r3, [r0, #48]
  51445c:	e1a04000 	mov	r4, r0
  514460:	e7921001 	ldr	r1, [r2, r1]
  514464:	e3530000 	cmp	r3, #0	; 0x0
  514468:	e2811008 	add	r1, r1, #8	; 0x8
  51446c:	e5801000 	str	r1, [r0]
  514470:	0a000003 	beq	514484 <_ZN16DelayedSpawnTaskD0Ev+0x3c>
  514474:	e1a00003 	mov	r0, r3
  514478:	e5933000 	ldr	r3, [r3]
  51447c:	e1a0e00f 	mov	lr, pc
  514480:	e593f004 	ldr	pc, [r3, #4]
  514484:	e1a00004 	mov	r0, r4
  514488:	eb0c2973 	bl	81ea5c <_ZN6glitch4task5ITaskD2Ev>
  51448c:	e1a00004 	mov	r0, r4
  514490:	ebf9e073 	bl	38c664 <_ZdlPv>
  514494:	e1a00004 	mov	r0, r4
  514498:	e8bd8010 	pop	{r4, pc}
  51449c:	00971050 	.word	0x00971050
  5144a0:	0000252c 	.word	0x0000252c
