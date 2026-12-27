/* _ZNK6CarBar6draw2dEv
 * CarBar::draw2d() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 9793
 * Address: 0x004288a0  Size: 0x70
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CarBar
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 9793
 * Status: analysis listing
 */

004288a0 <_ZNK6CarBar6draw2dEv>:
  4288a0:	e5903024 	ldr	r3, [r0, #36]
  4288a4:	e92d00f0 	push	{r4, r5, r6, r7}
  4288a8:	e3130001 	tst	r3, #1	; 0x1
  4288ac:	e59f3058 	ldr	r3, [pc, #88]	; 42890c <_ZNK6CarBar6draw2dEv+0x6c>
  4288b0:	e79f3003 	ldr	r3, [pc, r3]
  4288b4:	e5933000 	ldr	r3, [r3]
  4288b8:	0a00000e 	beq	4288f8 <_ZNK6CarBar6draw2dEv+0x58>
  4288bc:	e3530000 	cmp	r3, #0	; 0x0
  4288c0:	0a000001 	beq	4288cc <_ZNK6CarBar6draw2dEv+0x2c>
  4288c4:	e8bd00f0 	pop	{r4, r5, r6, r7}
  4288c8:	ea0006c5 	b	42a3e4 <_ZNK5Gauge6draw2dEv>
  4288cc:	e5933884 	ldr	r3, [r3, #2180]
  4288d0:	e3530000 	cmp	r3, #0	; 0x0
  4288d4:	0a000007 	beq	4288f8 <_ZNK6CarBar6draw2dEv+0x58>
  4288d8:	e30038b8 	movw	r3, #2232	; 0x8b8
  4288dc:	e3a04c01 	mov	r4, #256	; 0x100
  4288e0:	e3a05000 	mov	r5, #0	; 0x0
  4288e4:	e1c360d0 	ldrd	r6, [r3]
  4288e8:	e0062004 	and	r2, r6, r4
  4288ec:	e0073005 	and	r3, r7, r5
  4288f0:	e3520c01 	cmp	r2, #256	; 0x100
  4288f4:	0a000001 	beq	428900 <_ZNK6CarBar6draw2dEv+0x60>
  4288f8:	e8bd00f0 	pop	{r4, r5, r6, r7}
  4288fc:	e12fff1e 	bx	lr
  428900:	e3530000 	cmp	r3, #0	; 0x0
  428904:	1afffffb 	bne	4288f8 <_ZNK6CarBar6draw2dEv+0x58>
  428908:	eaffffed 	b	4288c4 <_ZNK6CarBar6draw2dEv+0x24>
  42890c:	00a6033c 	.word	0x00a6033c
