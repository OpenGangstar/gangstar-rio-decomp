/* _ZN9EngineCar15ChangeDirectionEv
 * EngineCar::ChangeDirection()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 6330
 * Address: 0x004fb924  Size: 0x60
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:EngineCar
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 6330
 * Status: analysis listing
 */

004fb924 <_ZN9EngineCar15ChangeDirectionEv>:
  4fb924:	e92d4010 	push	{r4, lr}
  4fb928:	e5d0315c 	ldrb	r3, [r0, #348]
  4fb92c:	e1a04000 	mov	r4, r0
  4fb930:	e3002bb8 	movw	r2, #3000	; 0xbb8
  4fb934:	e2233001 	eor	r3, r3, #1	; 0x1
  4fb938:	e5802160 	str	r2, [r0, #352]
  4fb93c:	e5c0315c 	strb	r3, [r0, #348]
  4fb940:	e3a02000 	mov	r2, #0	; 0x0
  4fb944:	e5802164 	str	r2, [r0, #356]
  4fb948:	eb000def 	bl	4ff10c <_ZN12TrainManager11getInstanceEv>
  4fb94c:	eb000dd1 	bl	4ff098 <_ZN12TrainManager11switchTrainEv>
  4fb950:	e5d4317c 	ldrb	r3, [r4, #380]
  4fb954:	e3530000 	cmp	r3, #0	; 0x0
  4fb958:	18bd8010 	popne	{r4, pc}
  4fb95c:	e5943158 	ldr	r3, [r4, #344]
  4fb960:	e1a00004 	mov	r0, r4
  4fb964:	e59320b4 	ldr	r2, [r3, #180]
  4fb968:	e59330b0 	ldr	r3, [r3, #176]
  4fb96c:	e0632002 	rsb	r2, r3, r2
  4fb970:	e1a02142 	asr	r2, r2, #2
  4fb974:	e2422001 	sub	r2, r2, #1	; 0x1
  4fb978:	e7931102 	ldr	r1, [r3, r2, lsl #2]
  4fb97c:	e8bd4010 	pop	{r4, lr}
  4fb980:	eafffef9 	b	4fb56c <_ZN9EngineCar11SetPositionEf>
