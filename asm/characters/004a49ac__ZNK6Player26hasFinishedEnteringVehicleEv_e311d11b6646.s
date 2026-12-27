/* _ZNK6Player26hasFinishedEnteringVehicleEv
 * Player::hasFinishedEnteringVehicle() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28318
 * Address: 0x004a49ac  Size: 0x40
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player; source candidate from embedded path
 * Source file candidate: Player.cpp
 * Section: .text
 * Alias symbol indices: 28318
 * Status: analysis listing
 */

004a49ac <_ZNK6Player26hasFinishedEnteringVehicleEv>:
  4a49ac:	e30028b8 	movw	r2, #2232	; 0x8b8
  4a49b0:	e3a03000 	mov	r3, #0	; 0x0
  4a49b4:	e92d00f0 	push	{r4, r5, r6, r7}
  4a49b8:	e18060d2 	ldrd	r6, [r0, r2]
  4a49bc:	e3a04b02 	mov	r4, #2048	; 0x800
  4a49c0:	e3a05000 	mov	r5, #0	; 0x0
  4a49c4:	e0060004 	and	r0, r6, r4
  4a49c8:	e0071005 	and	r1, r7, r5
  4a49cc:	e3500b02 	cmp	r0, #2048	; 0x800
  4a49d0:	0a000002 	beq	4a49e0 <_ZNK6Player26hasFinishedEnteringVehicleEv+0x34>
  4a49d4:	e2030001 	and	r0, r3, #1	; 0x1
  4a49d8:	e8bd00f0 	pop	{r4, r5, r6, r7}
  4a49dc:	e12fff1e 	bx	lr
  4a49e0:	e3510000 	cmp	r1, #0	; 0x0
  4a49e4:	03a03001 	moveq	r3, #1	; 0x1
  4a49e8:	eafffff9 	b	4a49d4 <_ZNK6Player26hasFinishedEnteringVehicleEv+0x28>
