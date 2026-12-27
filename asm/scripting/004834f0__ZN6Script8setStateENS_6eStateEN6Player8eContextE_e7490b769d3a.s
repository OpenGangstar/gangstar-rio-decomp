/* _ZN6Script8setStateENS_6eStateEN6Player8eContextE
 * Script::setState(Script::eState, Player::eContext)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16153
 * Address: 0x004834f0  Size: 0x60
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:Script; source candidate from embedded path
 * Source file candidate: Script.cpp
 * Section: .text
 * Alias symbol indices: 16153
 * Status: analysis listing
 */

004834f0 <_ZN6Script8setStateENS_6eStateEN6Player8eContextE>:
  4834f0:	e3510002 	cmp	r1, #2	; 0x2
  4834f4:	0a000001 	beq	483500 <_ZN6Script8setStateENS_6eStateEN6Player8eContextE+0x10>
  4834f8:	e580101c 	str	r1, [r0, #28]
  4834fc:	e12fff1e 	bx	lr
  483500:	e3720001 	cmn	r2, #1	; 0x1
  483504:	0a000009 	beq	483530 <_ZN6Script8setStateENS_6eStateEN6Player8eContextE+0x40>
  483508:	e59f3038 	ldr	r3, [pc, #56]	; 483548 <_ZN6Script8setStateENS_6eStateEN6Player8eContextE+0x58>
  48350c:	e79f3003 	ldr	r3, [pc, r3]
  483510:	e5933000 	ldr	r3, [r3]
  483514:	e5931c14 	ldr	r1, [r3, #3092]
  483518:	e5802024 	str	r2, [r0, #36]
  48351c:	e1520001 	cmp	r2, r1
  483520:	03a01002 	moveq	r1, #2	; 0x2
  483524:	13a01001 	movne	r1, #1	; 0x1
  483528:	e580101c 	str	r1, [r0, #28]
  48352c:	e12fff1e 	bx	lr
  483530:	e59f3014 	ldr	r3, [pc, #20]	; 48354c <_ZN6Script8setStateENS_6eStateEN6Player8eContextE+0x5c>
  483534:	e79f3003 	ldr	r3, [pc, r3]
  483538:	e5933000 	ldr	r3, [r3]
  48353c:	e5932c14 	ldr	r2, [r3, #3092]
  483540:	e5802024 	str	r2, [r0, #36]
  483544:	eafffff7 	b	483528 <_ZN6Script8setStateENS_6eStateEN6Player8eContextE+0x38>
  483548:	00a056e0 	.word	0x00a056e0
  48354c:	00a056b8 	.word	0x00a056b8
