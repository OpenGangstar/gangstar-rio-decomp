/* _ZN12AnimatorTree16setBlenderWeightEiif
 * AnimatorTree::setBlenderWeight(int, int, float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17694
 * Address: 0x004cb1f8  Size: 0x78
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:AnimatorTree; source candidate from embedded path
 * Source file candidate: AnimatorTree.cpp
 * Section: .text
 * Alias symbol indices: 17694
 * Status: analysis listing
 */

004cb1f8 <_ZN12AnimatorTree16setBlenderWeightEiif>:
  4cb1f8:	e92d4010 	push	{r4, lr}
  4cb1fc:	ed2d8b02 	vstmdb	sp!, {d8}
  4cb200:	e1a04002 	mov	r4, r2
  4cb204:	ee083a10 	fmsr	s16, r3
  4cb208:	ebffff69 	bl	4cafb4 <_ZNK12AnimatorTree10getBlenderEi>
  4cb20c:	e5903028 	ldr	r3, [r0, #40]
  4cb210:	e0832104 	add	r2, r3, r4, lsl #2
  4cb214:	edd27a00 	flds	s15, [r2]
  4cb218:	eef57a40 	fcmpzs	s15
  4cb21c:	ee182a10 	fmrs	r2, s16
  4cb220:	e7832104 	str	r2, [r3, r4, lsl #2]
  4cb224:	eef1fa10 	fmstat
  4cb228:	1a000002 	bne	4cb238 <_ZN12AnimatorTree16setBlenderWeightEiif+0x40>
  4cb22c:	eeb58a40 	fcmpzs	s16
  4cb230:	eef1fa10 	fmstat
  4cb234:	1a000009 	bne	4cb260 <_ZN12AnimatorTree16setBlenderWeightEiif+0x68>
  4cb238:	eef57a40 	fcmpzs	s15
  4cb23c:	eef1fa10 	fmstat
  4cb240:	0a000004 	beq	4cb258 <_ZN12AnimatorTree16setBlenderWeightEiif+0x60>
  4cb244:	eeb58a40 	fcmpzs	s16
  4cb248:	eef1fa10 	fmstat
  4cb24c:	05903040 	ldreq	r3, [r0, #64]
  4cb250:	02433001 	subeq	r3, r3, #1	; 0x1
  4cb254:	05803040 	streq	r3, [r0, #64]
  4cb258:	ecbd8b02 	vldmia	sp!, {d8}
  4cb25c:	e8bd8010 	pop	{r4, pc}
  4cb260:	e5903040 	ldr	r3, [r0, #64]
  4cb264:	e2833001 	add	r3, r3, #1	; 0x1
  4cb268:	e5803040 	str	r3, [r0, #64]
  4cb26c:	eafffff9 	b	4cb258 <_ZN12AnimatorTree16setBlenderWeightEiif+0x60>
