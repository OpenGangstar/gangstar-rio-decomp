/* AndroidOS_JNIOnload
 * AndroidOS_JNIOnload
 * Annotated retail objdump listing for analysis.
 * Symbol index: 451
 * Address: 0x00377534  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: Android platform glue
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 451
 * Status: analysis listing
 */

00377534 <AndroidOS_JNIOnload>:
  377534:	e59f302c 	ldr	r3, [pc, #44]	; 377568 <AndroidOS_JNIOnload+0x34>
  377538:	e92d4010 	push	{r4, lr}
  37753c:	e79f3003 	ldr	r3, [pc, r3]
  377540:	e1a04000 	mov	r4, r0
  377544:	e5830000 	str	r0, [r3]
  377548:	eb000013 	bl	37759c <AndroidOS_GetEnv>
  37754c:	e3500000 	cmp	r0, #0	; 0x0
  377550:	0a000003 	beq	377564 <AndroidOS_JNIOnload+0x30>
  377554:	eb000055 	bl	3776b0 <_ZN9AndroidOS4InitEv>
  377558:	e1a00004 	mov	r0, r4
  37755c:	e8bd4010 	pop	{r4, lr}
  377560:	ea000256 	b	377ec0 <InAppBilling_setJavaVM>
  377564:	ebffe3fb 	bl	370558 <_ZN3glf11GlobalsBaseD1Ev-0xff0>
  377568:	00b1102c 	.word	0x00b1102c
