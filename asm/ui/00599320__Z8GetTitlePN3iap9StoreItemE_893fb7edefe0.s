/* _Z8GetTitlePN3iap9StoreItemE
 * GetTitle(iap::StoreItem*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18471
 * Address: 0x00599320  Size: 0x94
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:GetTitle
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 18471
 * Status: analysis listing
 */

00599320 <_Z8GetTitlePN3iap9StoreItemE>:
  599320:	e92d4010 	push	{r4, lr}
  599324:	e1a04000 	mov	r4, r0
  599328:	eb131307 	bl	a5df4c <_ZNK3iap9StoreItem7GetNameEv>
  59932c:	e3500000 	cmp	r0, #0	; 0x0
  599330:	0a000004 	beq	599348 <_Z8GetTitlePN3iap9StoreItemE+0x28>
  599334:	e1a00004 	mov	r0, r4
  599338:	eb131303 	bl	a5df4c <_ZNK3iap9StoreItem7GetNameEv>
  59933c:	e1d030d0 	ldrsb	r3, [r0]
  599340:	e3530000 	cmp	r3, #0	; 0x0
  599344:	1a000015 	bne	5993a0 <_Z8GetTitlePN3iap9StoreItemE+0x80>
  599348:	e1a00004 	mov	r0, r4
  59934c:	eb131347 	bl	a5e070 <_ZNK3iap9StoreItem6GetUidEv>
  599350:	e2503000 	subs	r3, r0, #0	; 0x0
  599354:	0a000014 	beq	5993ac <_Z8GetTitlePN3iap9StoreItemE+0x8c>
  599358:	e5d32000 	ldrb	r2, [r3]
  59935c:	e3520000 	cmp	r2, #0	; 0x0
  599360:	11a00003 	movne	r0, r3
  599364:	01a00003 	moveq	r0, r3
  599368:	12833001 	addne	r3, r3, #1	; 0x1
  59936c:	08bd8010 	popeq	{r4, pc}
  599370:	e352002e 	cmp	r2, #46	; 0x2e
  599374:	01a00003 	moveq	r0, r3
  599378:	e3530000 	cmp	r3, #0	; 0x0
  59937c:	0a000006 	beq	59939c <_Z8GetTitlePN3iap9StoreItemE+0x7c>
  599380:	e4d32001 	ldrb	r2, [r3], #1
  599384:	e3520000 	cmp	r2, #0	; 0x0
  599388:	08bd8010 	popeq	{r4, pc}
  59938c:	e352002e 	cmp	r2, #46	; 0x2e
  599390:	01a00003 	moveq	r0, r3
  599394:	e3530000 	cmp	r3, #0	; 0x0
  599398:	1afffff8 	bne	599380 <_Z8GetTitlePN3iap9StoreItemE+0x60>
  59939c:	e8bd8010 	pop	{r4, pc}
  5993a0:	e1a00004 	mov	r0, r4
  5993a4:	e8bd4010 	pop	{r4, lr}
  5993a8:	ea1312e7 	b	a5df4c <_ZNK3iap9StoreItem7GetNameEv>
  5993ac:	e1a00003 	mov	r0, r3
  5993b0:	e8bd8010 	pop	{r4, pc}
