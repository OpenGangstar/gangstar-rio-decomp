/* _ZN9Character4sailEv
 * Character::sail()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7663
 * Address: 0x00576f68  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 7663
 * Status: analysis listing
 */

00576f68 <_ZN9Character4sailEv>:
  576f68:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  576f6c:	e1a04000 	mov	r4, r0
  576f70:	eb0071b4 	bl	593648 <_ZNK9Character18getDrivingManeuverEv>
  576f74:	e3500007 	cmp	r0, #7	; 0x7
  576f78:	08bd81f0 	popeq	{r4, r5, r6, r7, r8, pc}
  576f7c:	e30038b8 	movw	r3, #2232	; 0x8b8
  576f80:	e5940884 	ldr	r0, [r4, #2180]
  576f84:	e3a05000 	mov	r5, #0	; 0x0
  576f88:	e18460d3 	ldrd	r6, [r4, r3]
  576f8c:	e3a04004 	mov	r4, #4	; 0x4
  576f90:	e0062004 	and	r2, r6, r4
  576f94:	e0073005 	and	r3, r7, r5
  576f98:	e3520004 	cmp	r2, #4	; 0x4
  576f9c:	0a000002 	beq	576fac <_ZN9Character4sailEv+0x44>
  576fa0:	e3a0143f 	mov	r1, #1056964608	; 0x3f000000
  576fa4:	e8bd41f0 	pop	{r4, r5, r6, r7, r8, lr}
  576fa8:	ea02a6ee 	b	620b68 <_ZN7Vehicle10accelerateEf>
  576fac:	e3530000 	cmp	r3, #0	; 0x0
  576fb0:	03a015fe 	moveq	r1, #1065353216	; 0x3f800000
  576fb4:	0afffffa 	beq	576fa4 <_ZN9Character4sailEv+0x3c>
  576fb8:	eafffff8 	b	576fa0 <_ZN9Character4sailEv+0x38>
