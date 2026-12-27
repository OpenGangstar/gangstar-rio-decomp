/* _ZNK7EnvZoneeqERKS_
 * EnvZone::operator==(EnvZone const&) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22916
 * Address: 0x0048907c  Size: 0x84
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:EnvZone; source candidate from embedded path
 * Source file candidate: EnvZone.cpp
 * Section: .text
 * Alias symbol indices: 22916
 * Status: analysis listing
 */

0048907c <_ZNK7EnvZoneeqERKS_>:
  48907c:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  489080:	e59020ac 	ldr	r2, [r0, #172]
  489084:	e59130ac 	ldr	r3, [r1, #172]
  489088:	e1a05000 	mov	r5, r0
  48908c:	e1a04001 	mov	r4, r1
  489090:	e1a00002 	mov	r0, r2
  489094:	e512700c 	ldr	r7, [r2, #-12]
  489098:	e1a01003 	mov	r1, r3
  48909c:	e513600c 	ldr	r6, [r3, #-12]
  4890a0:	e1560007 	cmp	r6, r7
  4890a4:	31a02006 	movcc	r2, r6
  4890a8:	21a02007 	movcs	r2, r7
  4890ac:	ebfb9f18 	bl	370d14 <_ZN3glf11GlobalsBaseD1Ev-0x834>
  4890b0:	e3500000 	cmp	r0, #0	; 0x0
  4890b4:	1a000005 	bne	4890d0 <_ZNK7EnvZoneeqERKS_+0x54>
  4890b8:	e1570006 	cmp	r7, r6
  4890bc:	1a000003 	bne	4890d0 <_ZNK7EnvZoneeqERKS_+0x54>
  4890c0:	e59520a0 	ldr	r2, [r5, #160]
  4890c4:	e59430a0 	ldr	r3, [r4, #160]
  4890c8:	e1520003 	cmp	r2, r3
  4890cc:	0a000001 	beq	4890d8 <_ZNK7EnvZoneeqERKS_+0x5c>
  4890d0:	e3a00000 	mov	r0, #0	; 0x0
  4890d4:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  4890d8:	e59520a4 	ldr	r2, [r5, #164]
  4890dc:	e59430a4 	ldr	r3, [r4, #164]
  4890e0:	e1520003 	cmp	r2, r3
  4890e4:	1afffff9 	bne	4890d0 <_ZNK7EnvZoneeqERKS_+0x54>
  4890e8:	e59500a8 	ldr	r0, [r5, #168]
  4890ec:	e59430a8 	ldr	r3, [r4, #168]
  4890f0:	e1500003 	cmp	r0, r3
  4890f4:	13a00000 	movne	r0, #0	; 0x0
  4890f8:	03a00001 	moveq	r0, #1	; 0x1
  4890fc:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
