/* _ZN16DelayedSpawnTaskD1Ev
 * DelayedSpawnTask::~DelayedSpawnTask()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13761
 * Address: 0x005143f4  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:DelayedSpawnTask
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 13761
 * Status: analysis listing
 */

005143f4 <_ZN16DelayedSpawnTaskD1Ev>:
  5143f4:	e59f2044 	ldr	r2, [pc, #68]	; 514440 <_ZN16DelayedSpawnTaskD1Ev+0x4c>
  5143f8:	e59f1044 	ldr	r1, [pc, #68]	; 514444 <_ZN16DelayedSpawnTaskD1Ev+0x50>
  5143fc:	e92d4010 	push	{r4, lr}
  514400:	e08f2002 	add	r2, pc, r2
  514404:	e5903030 	ldr	r3, [r0, #48]
  514408:	e1a04000 	mov	r4, r0
  51440c:	e7921001 	ldr	r1, [r2, r1]
  514410:	e3530000 	cmp	r3, #0	; 0x0
  514414:	e2811008 	add	r1, r1, #8	; 0x8
  514418:	e5801000 	str	r1, [r0]
  51441c:	0a000003 	beq	514430 <_ZN16DelayedSpawnTaskD1Ev+0x3c>
  514420:	e1a00003 	mov	r0, r3
  514424:	e5933000 	ldr	r3, [r3]
  514428:	e1a0e00f 	mov	lr, pc
  51442c:	e593f004 	ldr	pc, [r3, #4]
  514430:	e1a00004 	mov	r0, r4
  514434:	eb0c2988 	bl	81ea5c <_ZN6glitch4task5ITaskD2Ev>
  514438:	e1a00004 	mov	r0, r4
  51443c:	e8bd8010 	pop	{r4, pc}
  514440:	009710a4 	.word	0x009710a4
  514444:	0000252c 	.word	0x0000252c
