/* _ZN9GS3DStuffC2Ev
 * GS3DStuff::GS3DStuff()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10896
 * Address: 0x003a7cc8  Size: 0x5c
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:GS3DStuff; source candidate from embedded path
 * Source file candidate: GS3DStuff.cpp
 * Section: .text
 * Alias symbol indices: 10896
 * Status: analysis listing
 */

003a7cc8 <_ZN9GS3DStuffC2Ev>:
  3a7cc8:	e59f104c 	ldr	r1, [pc, #76]	; 3a7d1c <_ZN9GS3DStuffC2Ev+0x54>
  3a7ccc:	e3a03000 	mov	r3, #0	; 0x0
  3a7cd0:	e59f2048 	ldr	r2, [pc, #72]	; 3a7d20 <_ZN9GS3DStuffC2Ev+0x58>
  3a7cd4:	e08f1001 	add	r1, pc, r1
  3a7cd8:	e92d4010 	push	{r4, lr}
  3a7cdc:	e7912002 	ldr	r2, [r1, r2]
  3a7ce0:	e1a04000 	mov	r4, r0
  3a7ce4:	e5803020 	str	r3, [r0, #32]
  3a7ce8:	e5803010 	str	r3, [r0, #16]
  3a7cec:	e2821048 	add	r1, r2, #72	; 0x48
  3a7cf0:	e2800010 	add	r0, r0, #16	; 0x10
  3a7cf4:	e2822008 	add	r2, r2, #8	; 0x8
  3a7cf8:	e5843014 	str	r3, [r4, #20]
  3a7cfc:	e5841004 	str	r1, [r4, #4]
  3a7d00:	e5843018 	str	r3, [r4, #24]
  3a7d04:	e5842000 	str	r2, [r4]
  3a7d08:	e5c4301c 	strb	r3, [r4, #28]
  3a7d0c:	e5c4301d 	strb	r3, [r4, #29]
  3a7d10:	eb01cd59 	bl	41b27c <_ZSt22__uninitialized_move_aIPN6glitch5scene15SLodSegmentInfoES3_NS0_4core10SAllocatorIS2_LNS0_6memory13E_MEMORY_HINTE0EEEET0_T_SA_S9_RT1_+0x2a64>
  3a7d14:	e1a00004 	mov	r0, r4
  3a7d18:	e8bd8010 	pop	{r4, pc}
  3a7d1c:	00add7d0 	.word	0x00add7d0
  3a7d20:	00001c50 	.word	0x00001c50
