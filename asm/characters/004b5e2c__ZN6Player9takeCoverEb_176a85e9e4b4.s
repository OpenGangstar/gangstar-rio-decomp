/* _ZN6Player9takeCoverEb
 * Player::takeCover(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19056
 * Address: 0x004b5e2c  Size: 0x28
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player; source candidate from embedded path
 * Source file candidate: Player.cpp
 * Section: .text
 * Alias symbol indices: 19056
 * Status: analysis listing
 */

004b5e2c <_ZN6Player9takeCoverEb>:
  4b5e2c:	e92d4070 	push	{r4, r5, r6, lr}
  4b5e30:	e2514000 	subs	r4, r1, #0	; 0x0
  4b5e34:	e1a05000 	mov	r5, r0
  4b5e38:	0a000001 	beq	4b5e44 <_ZN6Player9takeCoverEb+0x18>
  4b5e3c:	e30f1ffb 	movw	r1, #65531	; 0xfffb
  4b5e40:	eb036885 	bl	59005c <_ZN9Character16setCollisionMaskEi>
  4b5e44:	e1a00005 	mov	r0, r5
  4b5e48:	e1a01004 	mov	r1, r4
  4b5e4c:	e8bd4070 	pop	{r4, r5, r6, lr}
  4b5e50:	ea02dcc0 	b	56d158 <_ZN9Character9takeCoverEb>
