/* _ZN15CinematicCamera3NewEb
 * CinematicCamera::New(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 9852
 * Address: 0x00504068  Size: 0x40
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:CinematicCamera
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 9852
 * Status: analysis listing
 */

00504068 <_ZN15CinematicCamera3NewEb>:
  504068:	e59f1034 	ldr	r1, [pc, #52]	; 5040a4 <_ZN15CinematicCamera3NewEb+0x3c>
  50406c:	e3a020e3 	mov	r2, #227	; 0xe3
  504070:	e92d4070 	push	{r4, r5, r6, lr}
  504074:	e3a03001 	mov	r3, #1	; 0x1
  504078:	e1a04000 	mov	r4, r0
  50407c:	e08f1001 	add	r1, pc, r1
  504080:	e3a00f41 	mov	r0, #260	; 0x104
  504084:	ebfa2088 	bl	38c2ac <_Z11CustomAllocjPKcii>
  504088:	e1a01004 	mov	r1, r4
  50408c:	e1a05000 	mov	r5, r0
  504090:	eb000077 	bl	504274 <_ZN15CinematicCameraC1Eb>
  504094:	e3550000 	cmp	r5, #0	; 0x0
  504098:	01a00005 	moveq	r0, r5
  50409c:	12850048 	addne	r0, r5, #72	; 0x48
  5040a0:	e8bd8070 	pop	{r4, r5, r6, pc}
  5040a4:	00829830 	.word	0x00829830
