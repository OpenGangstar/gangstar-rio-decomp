/* _ZN17AccelerometerBase7OnEventERKN3glf9CoreEventE
 * AccelerometerBase::OnEvent(glf::CoreEvent const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18875
 * Address: 0x0052e9fc  Size: 0x64
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:AccelerometerBase
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 18875
 * Status: analysis listing
 */

0052e9fc <_ZN17AccelerometerBase7OnEventERKN3glf9CoreEventE>:
  52e9fc:	e1a02001 	mov	r2, r1
  52ea00:	e59f1054 	ldr	r1, [pc, #84]	; 52ea5c <_ZN17AccelerometerBase7OnEventERKN3glf9CoreEventE+0x60>
  52ea04:	e92d4010 	push	{r4, lr}
  52ea08:	e79f1001 	ldr	r1, [pc, r1]
  52ea0c:	e5d11000 	ldrb	r1, [r1]
  52ea10:	e3510000 	cmp	r1, #0	; 0x0
  52ea14:	1a000009 	bne	52ea40 <_ZN17AccelerometerBase7OnEventERKN3glf9CoreEventE+0x44>
  52ea18:	e1d210b0 	ldrh	r1, [r2]
  52ea1c:	e35100d4 	cmp	r1, #212	; 0xd4
  52ea20:	18bd8010 	popne	{r4, pc}
  52ea24:	e592301c 	ldr	r3, [r2, #28]
  52ea28:	e5921014 	ldr	r1, [r2, #20]
  52ea2c:	e590c000 	ldr	ip, [r0]
  52ea30:	e5922018 	ldr	r2, [r2, #24]
  52ea34:	e1a0e00f 	mov	lr, pc
  52ea38:	e59cf010 	ldr	pc, [ip, #16]
  52ea3c:	e8bd8010 	pop	{r4, pc}
  52ea40:	e3a01000 	mov	r1, #0	; 0x0
  52ea44:	e590c000 	ldr	ip, [r0]
  52ea48:	e1a02001 	mov	r2, r1
  52ea4c:	e1a03001 	mov	r3, r1
  52ea50:	e1a0e00f 	mov	lr, pc
  52ea54:	e59cf010 	ldr	pc, [ip, #16]
  52ea58:	e8bd8010 	pop	{r4, pc}
  52ea5c:	0095a6c4 	.word	0x0095a6c4
