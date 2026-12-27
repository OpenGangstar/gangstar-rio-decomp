/* _ZN22ExtraDataHandlingThing13loadExtraDataER14SSegmentExtPtrR10ReadStreamj
 * ExtraDataHandlingThing::loadExtraData(SSegmentExtPtr&, ReadStream&, unsigned int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24441
 * Address: 0x0052df20  Size: 0xac
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:ExtraDataHandlingThing
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 24441
 * Status: analysis listing
 */

0052df20 <_ZN22ExtraDataHandlingThing13loadExtraDataER14SSegmentExtPtrR10ReadStreamj>:
  52df20:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  52df24:	e24dd00c 	sub	sp, sp, #12	; 0xc
  52df28:	e28d3008 	add	r3, sp, #8	; 0x8
  52df2c:	e1a05000 	mov	r5, r0
  52df30:	e1a04001 	mov	r4, r1
  52df34:	e3a00000 	mov	r0, #0	; 0x0
  52df38:	e5630001 	strb	r0, [r3, #-1]!
  52df3c:	e1a01003 	mov	r1, r3
  52df40:	e5850000 	str	r0, [r5]
  52df44:	e1a00004 	mov	r0, r4
  52df48:	e1a06002 	mov	r6, r2
  52df4c:	ebfff226 	bl	52a7ec <_ZrsIbER10ReadStreamS1_RT_>
  52df50:	e5dd3007 	ldrb	r3, [sp, #7]
  52df54:	e3530000 	cmp	r3, #0	; 0x0
  52df58:	1a000001 	bne	52df64 <_ZN22ExtraDataHandlingThing13loadExtraDataER14SSegmentExtPtrR10ReadStreamj+0x44>
  52df5c:	e28dd00c 	add	sp, sp, #12	; 0xc
  52df60:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  52df64:	e59f105c 	ldr	r1, [pc, #92]	; 52dfc8 <_ZN22ExtraDataHandlingThing13loadExtraDataER14SSegmentExtPtrR10ReadStreamj+0xa8>
  52df68:	e3002251 	movw	r2, #593	; 0x251
  52df6c:	e3a03001 	mov	r3, #1	; 0x1
  52df70:	e3a0002c 	mov	r0, #44	; 0x2c
  52df74:	e08f1001 	add	r1, pc, r1
  52df78:	ebf978cb 	bl	38c2ac <_Z11CustomAllocjPKcii>
  52df7c:	e1a07000 	mov	r7, r0
  52df80:	ebfff732 	bl	52bc50 <_ZN11SSegmentExtC1Ev>
  52df84:	e5943004 	ldr	r3, [r4, #4]
  52df88:	e1a00004 	mov	r0, r4
  52df8c:	e5876014 	str	r6, [r7, #20]
  52df90:	e1a01007 	mov	r1, r7
  52df94:	e5873010 	str	r3, [r7, #16]
  52df98:	ebfff5eb 	bl	52b74c <_ZrsI11SSegmentExtER10ReadStreamS2_RT_>
  52df9c:	e1d730f2 	ldrsh	r3, [r7, #2]
  52dfa0:	e3130080 	tst	r3, #128	; 0x80
  52dfa4:	1a000005 	bne	52dfc0 <_ZN22ExtraDataHandlingThing13loadExtraDataER14SSegmentExtPtrR10ReadStreamj+0xa0>
  52dfa8:	e597301c 	ldr	r3, [r7, #28]
  52dfac:	e3530000 	cmp	r3, #0	; 0x0
  52dfb0:	0a000002 	beq	52dfc0 <_ZN22ExtraDataHandlingThing13loadExtraDataER14SSegmentExtPtrR10ReadStreamj+0xa0>
  52dfb4:	e593302c 	ldr	r3, [r3, #44]
  52dfb8:	e3530000 	cmp	r3, #0	; 0x0
  52dfbc:	15837010 	strne	r7, [r3, #16]
  52dfc0:	e5857000 	str	r7, [r5]
  52dfc4:	eaffffe4 	b	52df5c <_ZN22ExtraDataHandlingThing13loadExtraDataER14SSegmentExtPtrR10ReadStreamj+0x3c>
  52dfc8:	00817f9c 	.word	0x00817f9c
