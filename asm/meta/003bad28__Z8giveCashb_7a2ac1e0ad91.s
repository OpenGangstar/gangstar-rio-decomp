/* _Z8giveCashb
 * giveCash(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14497
 * Address: 0x003bad28  Size: 0x1c
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:giveCash
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 14497
 * Status: analysis listing
 */

003bad28 <_Z8giveCashb>:
  3bad28:	e59f3010 	ldr	r3, [pc, #16]	; 3bad40 <_Z8giveCashb+0x18>
  3bad2c:	e3021710 	movw	r1, #10000	; 0x2710
  3bad30:	e3002bb8 	movw	r2, #3000	; 0xbb8
  3bad34:	e79f3003 	ldr	r3, [pc, r3]
  3bad38:	e5930000 	ldr	r0, [r3]
  3bad3c:	ea03e8d1 	b	4b5088 <_ZN6Player7addCashEii>
  3bad40:	00acdeb8 	.word	0x00acdeb8
