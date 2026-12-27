/* _Z8buyMoneyb
 * buyMoney(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25739
 * Address: 0x003ba914  Size: 0x20
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:buyMoney
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 25739
 * Status: analysis listing
 */

003ba914 <_Z8buyMoneyb>:
  3ba914:	e59f3014 	ldr	r3, [pc, #20]	; 3ba930 <_Z8buyMoneyb+0x1c>
  3ba918:	e30816a0 	movw	r1, #34464	; 0x86a0
  3ba91c:	e3401001 	movt	r1, #1	; 0x1
  3ba920:	e3002bb8 	movw	r2, #3000	; 0xbb8
  3ba924:	e79f3003 	ldr	r3, [pc, r3]
  3ba928:	e5930000 	ldr	r0, [r3]
  3ba92c:	ea03e9d5 	b	4b5088 <_ZN6Player7addCashEii>
  3ba930:	00ace2c8 	.word	0x00ace2c8
