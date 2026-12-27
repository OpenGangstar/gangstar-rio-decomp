/* _ZNK6Player12inCoverRangeEv
 * Player::inCoverRange() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23983
 * Address: 0x004b5e80  Size: 0x24
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player; source candidate from embedded path
 * Source file candidate: Player.cpp
 * Section: .text
 * Alias symbol indices: 23983
 * Status: analysis listing
 */

004b5e80 <_ZNK6Player12inCoverRangeEv>:
  4b5e80:	e59005ac 	ldr	r0, [r0, #1452]
  4b5e84:	e3500000 	cmp	r0, #0	; 0x0
  4b5e88:	012fff1e 	bxeq	lr
  4b5e8c:	e5903020 	ldr	r3, [r0, #32]
  4b5e90:	e59330a4 	ldr	r3, [r3, #164]
  4b5e94:	e593000c 	ldr	r0, [r3, #12]
  4b5e98:	e2700001 	rsbs	r0, r0, #1	; 0x1
  4b5e9c:	33a00000 	movcc	r0, #0	; 0x0
  4b5ea0:	e12fff1e 	bx	lr
