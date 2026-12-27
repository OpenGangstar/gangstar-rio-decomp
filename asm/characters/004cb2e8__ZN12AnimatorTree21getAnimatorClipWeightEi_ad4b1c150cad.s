/* _ZN12AnimatorTree21getAnimatorClipWeightEi
 * AnimatorTree::getAnimatorClipWeight(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25138
 * Address: 0x004cb2e8  Size: 0x90
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:AnimatorTree; source candidate from embedded path
 * Source file candidate: AnimatorTree.cpp
 * Section: .text
 * Alias symbol indices: 25138
 * Status: analysis listing
 */

004cb2e8 <_ZN12AnimatorTree21getAnimatorClipWeightEi>:
  4cb2e8:	e92d4010 	push	{r4, lr}
  4cb2ec:	e3510004 	cmp	r1, #4	; 0x4
  4cb2f0:	908ff101 	addls	pc, pc, r1, lsl #2
  4cb2f4:	ea000009 	b	4cb320 <_ZN12AnimatorTree21getAnimatorClipWeightEi+0x38>
  4cb2f8:	ea00000a 	b	4cb328 <_ZN12AnimatorTree21getAnimatorClipWeightEi+0x40>
  4cb2fc:	ea00000e 	b	4cb33c <_ZN12AnimatorTree21getAnimatorClipWeightEi+0x54>
  4cb300:	ea000012 	b	4cb350 <_ZN12AnimatorTree21getAnimatorClipWeightEi+0x68>
  4cb304:	ea000016 	b	4cb364 <_ZN12AnimatorTree21getAnimatorClipWeightEi+0x7c>
  4cb308:	eaffffff 	b	4cb30c <_ZN12AnimatorTree21getAnimatorClipWeightEi+0x24>
  4cb30c:	e3a01003 	mov	r1, #3	; 0x3
  4cb310:	ebffff27 	bl	4cafb4 <_ZNK12AnimatorTree10getBlenderEi>
  4cb314:	e5903028 	ldr	r3, [r0, #40]
  4cb318:	e5930004 	ldr	r0, [r3, #4]
  4cb31c:	e8bd8010 	pop	{r4, pc}
  4cb320:	e3a00000 	mov	r0, #0	; 0x0
  4cb324:	e8bd8010 	pop	{r4, pc}
  4cb328:	e3a01003 	mov	r1, #3	; 0x3
  4cb32c:	ebffff20 	bl	4cafb4 <_ZNK12AnimatorTree10getBlenderEi>
  4cb330:	e5903028 	ldr	r3, [r0, #40]
  4cb334:	e5930000 	ldr	r0, [r3]
  4cb338:	e8bd8010 	pop	{r4, pc}
  4cb33c:	e3a01001 	mov	r1, #1	; 0x1
  4cb340:	ebffff1b 	bl	4cafb4 <_ZNK12AnimatorTree10getBlenderEi>
  4cb344:	e5903028 	ldr	r3, [r0, #40]
  4cb348:	e5930004 	ldr	r0, [r3, #4]
  4cb34c:	e8bd8010 	pop	{r4, pc}
  4cb350:	e3a01002 	mov	r1, #2	; 0x2
  4cb354:	ebffff16 	bl	4cafb4 <_ZNK12AnimatorTree10getBlenderEi>
  4cb358:	e5903028 	ldr	r3, [r0, #40]
  4cb35c:	e5930000 	ldr	r0, [r3]
  4cb360:	e8bd8010 	pop	{r4, pc}
  4cb364:	e3a01002 	mov	r1, #2	; 0x2
  4cb368:	ebffff11 	bl	4cafb4 <_ZNK12AnimatorTree10getBlenderEi>
  4cb36c:	e5903028 	ldr	r3, [r0, #40]
  4cb370:	e5930004 	ldr	r0, [r3, #4]
  4cb374:	e8bd8010 	pop	{r4, pc}
