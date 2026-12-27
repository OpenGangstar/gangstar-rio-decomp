/* _Z15RegisterNativesv
 * RegisterNatives()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4644
 * Address: 0x005b294c  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:RegisterNatives
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 4644
 * Status: analysis listing
 */

005b294c <_Z15RegisterNativesv>:
  5b294c:	e59f302c 	ldr	r3, [pc, #44]	; 5b2980 <_Z15RegisterNativesv+0x34>
  5b2950:	e92d4070 	push	{r4, r5, r6, lr}
  5b2954:	e3a04000 	mov	r4, #0	; 0x0
  5b2958:	e30065b8 	movw	r6, #1464	; 0x5b8
  5b295c:	e79f5003 	ldr	r5, [pc, r3]
  5b2960:	e0843005 	add	r3, r4, r5
  5b2964:	e7950004 	ldr	r0, [r5, r4]
  5b2968:	e2844008 	add	r4, r4, #8	; 0x8
  5b296c:	e5931004 	ldr	r1, [r3, #4]
  5b2970:	eb107700 	bl	9d0578 <_ZN7gameswf22registerNativeFunctionEPKcPFvRKNS_12FunctionCallEE>
  5b2974:	e1540006 	cmp	r4, r6
  5b2978:	1afffff8 	bne	5b2960 <_Z15RegisterNativesv+0x14>
  5b297c:	e8bd8070 	pop	{r4, r5, r6, pc}
  5b2980:	008d41e0 	.word	0x008d41e0
