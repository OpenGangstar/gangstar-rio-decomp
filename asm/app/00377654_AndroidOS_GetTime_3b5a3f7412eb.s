/* AndroidOS_GetTime
 * AndroidOS_GetTime
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13828
 * Address: 0x00377654  Size: 0x50
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: Android platform glue
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 13828
 * Status: analysis listing
 */

00377654 <AndroidOS_GetTime>:
  377654:	e52de004 	push	{lr}		; (str lr, [sp, #-4]!)
  377658:	e24dd00c 	sub	sp, sp, #12	; 0xc
  37765c:	e3a01000 	mov	r1, #0	; 0x0
  377660:	e1a0000d 	mov	r0, sp
  377664:	ebffe5fb 	bl	370e58 <_ZN3glf11GlobalsBaseD1Ev-0x6f0>
  377668:	e59d2004 	ldr	r2, [sp, #4]
  37766c:	e3043dd3 	movw	r3, #19923	; 0x4dd3
  377670:	e59d0000 	ldr	r0, [sp]
  377674:	e3413062 	movt	r3, #4194	; 0x1062
  377678:	e1a0cfc2 	asr	ip, r2, #31
  37767c:	e0c31293 	smull	r1, r3, r3, r2
  377680:	e3a02ffa 	mov	r2, #1000	; 0x3e8
  377684:	e0c10290 	smull	r0, r1, r0, r2
  377688:	e06cc343 	rsb	ip, ip, r3, asr #6
  37768c:	e090200c 	adds	r2, r0, ip
  377690:	e1a00002 	mov	r0, r2
  377694:	e0a13fcc 	adc	r3, r1, ip, asr #31
  377698:	e1a01003 	mov	r1, r3
  37769c:	e28dd00c 	add	sp, sp, #12	; 0xc
  3776a0:	e8bd8000 	pop	{pc}
