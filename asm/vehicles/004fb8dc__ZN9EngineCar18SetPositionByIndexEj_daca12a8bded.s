/* _ZN9EngineCar18SetPositionByIndexEj
 * EngineCar::SetPositionByIndex(unsigned int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 31992
 * Address: 0x004fb8dc  Size: 0x30
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:EngineCar
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 31992
 * Status: analysis listing
 */

004fb8dc <_ZN9EngineCar18SetPositionByIndexEj>:
  4fb8dc:	e5903158 	ldr	r3, [r0, #344]
  4fb8e0:	e59320b4 	ldr	r2, [r3, #180]
  4fb8e4:	e59330b0 	ldr	r3, [r3, #176]
  4fb8e8:	e0632002 	rsb	r2, r3, r2
  4fb8ec:	e1a02142 	asr	r2, r2, #2
  4fb8f0:	e2422001 	sub	r2, r2, #1	; 0x1
  4fb8f4:	e1510002 	cmp	r1, r2
  4fb8f8:	9a000001 	bls	4fb904 <_ZN9EngineCar18SetPositionByIndexEj+0x28>
  4fb8fc:	e3510000 	cmp	r1, #0	; 0x0
  4fb900:	b1a01002 	movlt	r1, r2
  4fb904:	e7931101 	ldr	r1, [r3, r1, lsl #2]
  4fb908:	eaffff17 	b	4fb56c <_ZN9EngineCar11SetPositionEf>
