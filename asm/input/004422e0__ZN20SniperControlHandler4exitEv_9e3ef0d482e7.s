/* _ZN20SniperControlHandler4exitEv
 * SniperControlHandler::exit()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34889
 * Address: 0x004422e0  Size: 0x40
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:SniperControlHandler
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 34889
 * Status: analysis listing
 */

004422e0 <_ZN20SniperControlHandler4exitEv>:
  4422e0:	e92d4010 	push	{r4, lr}
  4422e4:	e1a04000 	mov	r4, r0
  4422e8:	e5900004 	ldr	r0, [r0, #4]
  4422ec:	eb04e3f2 	bl	57b2bc <_ZNK9Character16isLockedToTargetEv>
  4422f0:	e3500000 	cmp	r0, #0	; 0x0
  4422f4:	0a000003 	beq	442308 <_ZN20SniperControlHandler4exitEv+0x28>
  4422f8:	e3a01000 	mov	r1, #0	; 0x0
  4422fc:	e5940004 	ldr	r0, [r4, #4]
  442300:	e1a02001 	mov	r2, r1
  442304:	eb04d76e 	bl	5780c4 <_ZN9Character3aimEff>
  442308:	e59f300c 	ldr	r3, [pc, #12]	; 44231c <_ZN20SniperControlHandler4exitEv+0x3c>
  44230c:	e3a02000 	mov	r2, #0	; 0x0
  442310:	e79f3003 	ldr	r3, [pc, r3]
  442314:	e5c32000 	strb	r2, [r3]
  442318:	e8bd8010 	pop	{r4, pc}
  44231c:	00a473f4 	.word	0x00a473f4
