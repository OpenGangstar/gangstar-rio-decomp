/* _ZN12PassengerCar3NewEb
 * PassengerCar::New(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 732
 * Address: 0x004fd020  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:PassengerCar
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 732
 * Status: analysis listing
 */

004fd020 <_ZN12PassengerCar3NewEb>:
  4fd020:	e59f102c 	ldr	r1, [pc, #44]	; 4fd054 <_ZN12PassengerCar3NewEb+0x34>
  4fd024:	e3a020e3 	mov	r2, #227	; 0xe3
  4fd028:	e92d4070 	push	{r4, r5, r6, lr}
  4fd02c:	e3a03001 	mov	r3, #1	; 0x1
  4fd030:	e1a04000 	mov	r4, r0
  4fd034:	e08f1001 	add	r1, pc, r1
  4fd038:	e3a00f56 	mov	r0, #344	; 0x158
  4fd03c:	ebfa3c9a 	bl	38c2ac <_Z11CustomAllocjPKcii>
  4fd040:	e1a01004 	mov	r1, r4
  4fd044:	e1a05000 	mov	r5, r0
  4fd048:	eb00003d 	bl	4fd144 <_ZN12PassengerCarC1Eb>
  4fd04c:	e1a00005 	mov	r0, r5
  4fd050:	e8bd8070 	pop	{r4, r5, r6, pc}
  4fd054:	00830878 	.word	0x00830878
