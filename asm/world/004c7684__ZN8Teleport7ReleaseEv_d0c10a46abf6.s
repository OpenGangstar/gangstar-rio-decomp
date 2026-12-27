/* _ZN8Teleport7ReleaseEv
 * Teleport::Release()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13401
 * Address: 0x004c7684  Size: 0x4c
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:Teleport
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 13401
 * Status: analysis listing
 */

004c7684 <_ZN8Teleport7ReleaseEv>:
  4c7684:	e92d4010 	push	{r4, lr}
  4c7688:	e1a04000 	mov	r4, r0
  4c768c:	ebfb0d19 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  4c7690:	e59000c8 	ldr	r0, [r0, #200]
  4c7694:	e3500000 	cmp	r0, #0	; 0x0
  4c7698:	0a000001 	beq	4c76a4 <_ZN8Teleport7ReleaseEv+0x20>
  4c769c:	e1a01004 	mov	r1, r4
  4c76a0:	ebfdb5f0 	bl	434e68 <_ZN7MiniMap24deregisterForMapTrackingEP11LevelObject>
  4c76a4:	e59f3020 	ldr	r3, [pc, #32]	; 4c76cc <_ZN8Teleport7ReleaseEv+0x48>
  4c76a8:	e1a00004 	mov	r0, r4
  4c76ac:	e79f3003 	ldr	r3, [pc, r3]
  4c76b0:	e5932000 	ldr	r2, [r3]
  4c76b4:	e5931004 	ldr	r1, [r3, #4]
  4c76b8:	e0621001 	rsb	r1, r2, r1
  4c76bc:	e1b01121 	lsrs	r1, r1, #2
  4c76c0:	15832004 	strne	r2, [r3, #4]
  4c76c4:	e8bd4010 	pop	{r4, lr}
  4c76c8:	eafc0d0e 	b	3cab08 <_ZN11LevelObject7ReleaseEv>
  4c76cc:	009c1b6c 	.word	0x009c1b6c
