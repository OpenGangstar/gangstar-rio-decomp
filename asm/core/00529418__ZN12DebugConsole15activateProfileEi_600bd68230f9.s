/* _ZN12DebugConsole15activateProfileEi
 * DebugConsole::activateProfile(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24099
 * Address: 0x00529418  Size: 0xa4
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:DebugConsole
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 24099
 * Status: analysis listing
 */

00529418 <_ZN12DebugConsole15activateProfileEi>:
  529418:	e92d4070 	push	{r4, r5, r6, lr}
  52941c:	e2515000 	subs	r5, r1, #0	; 0x0
  529420:	e59f4084 	ldr	r4, [pc, #132]	; 5294ac <_ZN12DebugConsole15activateProfileEi+0x94>
  529424:	e08f4004 	add	r4, pc, r4
  529428:	d8bd8070 	pople	{r4, r5, r6, pc}
  52942c:	e59f307c 	ldr	r3, [pc, #124]	; 5294b0 <_ZN12DebugConsole15activateProfileEi+0x98>
  529430:	e7943003 	ldr	r3, [r4, r3]
  529434:	e5932004 	ldr	r2, [r3, #4]
  529438:	e5933000 	ldr	r3, [r3]
  52943c:	e0632002 	rsb	r2, r3, r2
  529440:	e1550142 	cmp	r5, r2, asr #2
  529444:	28bd8070 	popcs	{r4, r5, r6, pc}
  529448:	e7933105 	ldr	r3, [r3, r5, lsl #2]
  52944c:	e5d32004 	ldrb	r2, [r3, #4]
  529450:	e3520000 	cmp	r2, #0	; 0x0
  529454:	0a00000c 	beq	52948c <_ZN12DebugConsole15activateProfileEi+0x74>
  529458:	e59f2054 	ldr	r2, [pc, #84]	; 5294b4 <_ZN12DebugConsole15activateProfileEi+0x9c>
  52945c:	e7942002 	ldr	r2, [r4, r2]
  529460:	e5d26000 	ldrb	r6, [r2]
  529464:	e3560000 	cmp	r6, #0	; 0x0
  529468:	1a000007 	bne	52948c <_ZN12DebugConsole15activateProfileEi+0x74>
  52946c:	e1a00003 	mov	r0, r3
  529470:	e5933000 	ldr	r3, [r3]
  529474:	e1a0e00f 	mov	lr, pc
  529478:	e593f004 	ldr	pc, [r3, #4]
  52947c:	e59f3034 	ldr	r3, [pc, #52]	; 5294b8 <_ZN12DebugConsole15activateProfileEi+0xa0>
  529480:	e7943003 	ldr	r3, [r4, r3]
  529484:	e5836000 	str	r6, [r3]
  529488:	e8bd8070 	pop	{r4, r5, r6, pc}
  52948c:	e1a00003 	mov	r0, r3
  529490:	e5933000 	ldr	r3, [r3]
  529494:	e1a0e00f 	mov	lr, pc
  529498:	e593f000 	ldr	pc, [r3]
  52949c:	e59f3014 	ldr	r3, [pc, #20]	; 5294b8 <_ZN12DebugConsole15activateProfileEi+0xa0>
  5294a0:	e7943003 	ldr	r3, [r4, r3]
  5294a4:	e5835000 	str	r5, [r3]
  5294a8:	e8bd8070 	pop	{r4, r5, r6, pc}
  5294ac:	0095c080 	.word	0x0095c080
  5294b0:	00002a68 	.word	0x00002a68
  5294b4:	00001de4 	.word	0x00001de4
  5294b8:	0000459c 	.word	0x0000459c
