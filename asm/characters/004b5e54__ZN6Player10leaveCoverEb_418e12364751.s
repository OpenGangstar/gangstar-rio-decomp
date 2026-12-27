/* _ZN6Player10leaveCoverEb
 * Player::leaveCover(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7814
 * Address: 0x004b5e54  Size: 0x28
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player; source candidate from embedded path
 * Source file candidate: Player.cpp
 * Section: .text
 * Alias symbol indices: 7814
 * Status: analysis listing
 */

004b5e54 <_ZN6Player10leaveCoverEb>:
  4b5e54:	e92d4070 	push	{r4, r5, r6, lr}
  4b5e58:	e2514000 	subs	r4, r1, #0	; 0x0
  4b5e5c:	e1a05000 	mov	r5, r0
  4b5e60:	0a000001 	beq	4b5e6c <_ZN6Player10leaveCoverEb+0x18>
  4b5e64:	e30f1fff 	movw	r1, #65535	; 0xffff
  4b5e68:	eb03687b 	bl	59005c <_ZN9Character16setCollisionMaskEi>
  4b5e6c:	e1a00005 	mov	r0, r5
  4b5e70:	e1a01004 	mov	r1, r4
  4b5e74:	e8bd4070 	pop	{r4, r5, r6, lr}
  4b5e78:	ea02dd25 	b	56d314 <_ZN9Character10leaveCoverEb>
