/* _ZN6Player9useNitrosEv
 * Player::useNitros()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 9121
 * Address: 0x004b92d8  Size: 0xb0
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player; source candidate from embedded path
 * Source file candidate: Player.cpp
 * Section: .text
 * Alias symbol indices: 9121
 * Status: analysis listing
 */

004b92d8 <_ZN6Player9useNitrosEv>:
  4b92d8:	e92d40d0 	push	{r4, r6, r7, lr}
  4b92dc:	e1a04000 	mov	r4, r0
  4b92e0:	ebfff03b 	bl	4b53d4 <_ZN6Player6decodeEv>
  4b92e4:	e5943b3c 	ldr	r3, [r4, #2876]
  4b92e8:	e3530000 	cmp	r3, #0	; 0x0
  4b92ec:	d8bd80d0 	pople	{r4, r6, r7, pc}
  4b92f0:	e30038b8 	movw	r3, #2232	; 0x8b8
  4b92f4:	e3a06c01 	mov	r6, #256	; 0x100
  4b92f8:	e3a07000 	mov	r7, #0	; 0x0
  4b92fc:	e18400d3 	ldrd	r0, [r4, r3]
  4b9300:	e0002006 	and	r2, r0, r6
  4b9304:	e0013007 	and	r3, r1, r7
  4b9308:	e3520c01 	cmp	r2, #256	; 0x100
  4b930c:	18bd80d0 	popne	{r4, r6, r7, pc}
  4b9310:	e3530000 	cmp	r3, #0	; 0x0
  4b9314:	18bd80d0 	popne	{r4, r6, r7, pc}
  4b9318:	e3a06502 	mov	r6, #8388608	; 0x800000
  4b931c:	e3a07000 	mov	r7, #0	; 0x0
  4b9320:	e0002006 	and	r2, r0, r6
  4b9324:	e0013007 	and	r3, r1, r7
  4b9328:	e3520502 	cmp	r2, #8388608	; 0x800000
  4b932c:	18bd80d0 	popne	{r4, r6, r7, pc}
  4b9330:	e3530000 	cmp	r3, #0	; 0x0
  4b9334:	18bd80d0 	popne	{r4, r6, r7, pc}
  4b9338:	e5943000 	ldr	r3, [r4]
  4b933c:	e1a00004 	mov	r0, r4
  4b9340:	e1a0e00f 	mov	lr, pc
  4b9344:	e593f140 	ldr	pc, [r3, #320]
  4b9348:	e5d034fc 	ldrb	r3, [r0, #1276]
  4b934c:	e3530000 	cmp	r3, #0	; 0x0
  4b9350:	18bd80d0 	popne	{r4, r6, r7, pc}
  4b9354:	e5943000 	ldr	r3, [r4]
  4b9358:	e1a00004 	mov	r0, r4
  4b935c:	e1a0e00f 	mov	lr, pc
  4b9360:	e593f140 	ldr	pc, [r3, #320]
  4b9364:	eb05d285 	bl	62dd80 <_ZN7Vehicle9useNitrosEv>
  4b9368:	e1a00004 	mov	r0, r4
  4b936c:	ebfff018 	bl	4b53d4 <_ZN6Player6decodeEv>
  4b9370:	e5943b3c 	ldr	r3, [r4, #2876]
  4b9374:	e1a00004 	mov	r0, r4
  4b9378:	e2433001 	sub	r3, r3, #1	; 0x1
  4b937c:	e5843b3c 	str	r3, [r4, #2876]
  4b9380:	e8bd40d0 	pop	{r4, r6, r7, lr}
  4b9384:	eaffefef 	b	4b5348 <_ZN6Player6encodeEv>
