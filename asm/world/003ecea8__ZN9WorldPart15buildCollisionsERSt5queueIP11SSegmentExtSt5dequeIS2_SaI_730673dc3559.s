/* _ZN9WorldPart15buildCollisionsERSt5queueIP11SSegmentExtSt5dequeIS2_SaIS2_EEEb
 * WorldPart::buildCollisions(std::queue<SSegmentExt*, std::deque<SSegmentExt*, std::allocator<SSegmentExt*> > >&, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10553
 * Address: 0x003ecea8  Size: 0xb4
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:WorldPart
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 10553
 * Status: analysis listing
 */

003ecea8 <_ZN9WorldPart15buildCollisionsERSt5queueIP11SSegmentExtSt5dequeIS2_SaIS2_EEEb>:
  3ecea8:	e92d4070 	push	{r4, r5, r6, lr}
  3eceac:	e1a04001 	mov	r4, r1
  3eceb0:	e5943008 	ldr	r3, [r4, #8]
  3eceb4:	e5942018 	ldr	r2, [r4, #24]
  3eceb8:	e2831004 	add	r1, r3, #4	; 0x4
  3ecebc:	e1520003 	cmp	r2, r3
  3ecec0:	0a000019 	beq	3ecf2c <_ZN9WorldPart15buildCollisionsERSt5queueIP11SSegmentExtSt5dequeIS2_SaIS2_EEEb+0x84>
  3ecec4:	e5942010 	ldr	r2, [r4, #16]
  3ecec8:	e5935000 	ldr	r5, [r3]
  3ececc:	e2422004 	sub	r2, r2, #4	; 0x4
  3eced0:	e1530002 	cmp	r3, r2
  3eced4:	15841008 	strne	r1, [r4, #8]
  3eced8:	0a000014 	beq	3ecf30 <_ZN9WorldPart15buildCollisionsERSt5queueIP11SSegmentExtSt5dequeIS2_SaIS2_EEEb+0x88>
  3ecedc:	e1a00005 	mov	r0, r5
  3ecee0:	eb050385 	bl	52dcfc <_ZN11SSegmentExt8LoadBodyEv>
  3ecee4:	e1d530f0 	ldrsh	r3, [r5]
  3ecee8:	e3530002 	cmp	r3, #2	; 0x2
  3eceec:	1affffef 	bne	3eceb0 <_ZN9WorldPart15buildCollisionsERSt5queueIP11SSegmentExtSt5dequeIS2_SaIS2_EEEb+0x8>
  3ecef0:	e1a00005 	mov	r0, r5
  3ecef4:	eb0503c3 	bl	52de08 <_ZN11SSegmentExt7RestoreEv>
  3ecef8:	e1d530f2 	ldrsh	r3, [r5, #2]
  3ecefc:	e2850010 	add	r0, r5, #16	; 0x10
  3ecf00:	e3a01001 	mov	r1, #1	; 0x1
  3ecf04:	e3130020 	tst	r3, #32	; 0x20
  3ecf08:	1affffe8 	bne	3eceb0 <_ZN9WorldPart15buildCollisionsERSt5queueIP11SSegmentExtSt5dequeIS2_SaIS2_EEEb+0x8>
  3ecf0c:	e3130040 	tst	r3, #64	; 0x40
  3ecf10:	1affffe6 	bne	3eceb0 <_ZN9WorldPart15buildCollisionsERSt5queueIP11SSegmentExtSt5dequeIS2_SaIS2_EEEb+0x8>
  3ecf14:	eb050588 	bl	52e53c <_ZN13SegmentHandle10SetVisibleEb>
  3ecf18:	e5943008 	ldr	r3, [r4, #8]
  3ecf1c:	e5942018 	ldr	r2, [r4, #24]
  3ecf20:	e2831004 	add	r1, r3, #4	; 0x4
  3ecf24:	e1520003 	cmp	r2, r3
  3ecf28:	1affffe5 	bne	3ecec4 <_ZN9WorldPart15buildCollisionsERSt5queueIP11SSegmentExtSt5dequeIS2_SaIS2_EEEb+0x1c>
  3ecf2c:	e8bd8070 	pop	{r4, r5, r6, pc}
  3ecf30:	e594000c 	ldr	r0, [r4, #12]
  3ecf34:	ebfe7dca 	bl	38c664 <_ZdlPv>
  3ecf38:	e5943014 	ldr	r3, [r4, #20]
  3ecf3c:	e2832004 	add	r2, r3, #4	; 0x4
  3ecf40:	e5842014 	str	r2, [r4, #20]
  3ecf44:	e5933004 	ldr	r3, [r3, #4]
  3ecf48:	e2832c02 	add	r2, r3, #512	; 0x200
  3ecf4c:	e5842010 	str	r2, [r4, #16]
  3ecf50:	e5843008 	str	r3, [r4, #8]
  3ecf54:	e584300c 	str	r3, [r4, #12]
  3ecf58:	eaffffdf 	b	3ecedc <_ZN9WorldPart15buildCollisionsERSt5queueIP11SSegmentExtSt5dequeIS2_SaIS2_EEEb+0x34>
