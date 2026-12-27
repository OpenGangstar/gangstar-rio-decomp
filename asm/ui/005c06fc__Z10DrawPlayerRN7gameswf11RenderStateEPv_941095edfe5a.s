/* _Z10DrawPlayerRN7gameswf11RenderStateEPv
 * DrawPlayer(gameswf::RenderState&, void*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 3396
 * Address: 0x005c06fc  Size: 0xb0
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:DrawPlayer
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 3396
 * Status: analysis listing
 */

005c06fc <_Z10DrawPlayerRN7gameswf11RenderStateEPv>:
  5c06fc:	e92d4070 	push	{r4, r5, r6, lr}
  5c0700:	e24dd008 	sub	sp, sp, #8	; 0x8
  5c0704:	e1a05001 	mov	r5, r1
  5c0708:	ebf743a6 	bl	3915a8 <_Z9GetDevicev>
  5c070c:	ebf743ad 	bl	3915c8 <_Z14GetVideoDriverv>
  5c0710:	e5903000 	ldr	r3, [r0]
  5c0714:	e1a04000 	mov	r4, r0
  5c0718:	e1a0e00f 	mov	lr, pc
  5c071c:	e593f018 	ldr	pc, [r3, #24]
  5c0720:	e59f2080 	ldr	r2, [pc, #128]	; 5c07a8 <_Z10DrawPlayerRN7gameswf11RenderStateEPv+0xac>
  5c0724:	e595300c 	ldr	r3, [r5, #12]
  5c0728:	e79f2002 	ldr	r2, [pc, r2]
  5c072c:	e5926000 	ldr	r6, [r2]
  5c0730:	e5933024 	ldr	r3, [r3, #36]
  5c0734:	e5962000 	ldr	r2, [r6]
  5c0738:	e3530000 	cmp	r3, #0	; 0x0
  5c073c:	e5925040 	ldr	r5, [r2, #64]
  5c0740:	e58d3004 	str	r3, [sp, #4]
  5c0744:	0a000005 	beq	5c0760 <_Z10DrawPlayerRN7gameswf11RenderStateEPv+0x64>
  5c0748:	e5932000 	ldr	r2, [r3]
  5c074c:	e3a01001 	mov	r1, #1	; 0x1
  5c0750:	e512000c 	ldr	r0, [r2, #-12]
  5c0754:	e2800004 	add	r0, r0, #4	; 0x4
  5c0758:	e0830000 	add	r0, r3, r0
  5c075c:	ebf71937 	bl	386c40 <__aeabi_uwrite8+0x610>
  5c0760:	e3a03001 	mov	r3, #1	; 0x1
  5c0764:	e1a00006 	mov	r0, r6
  5c0768:	e28d1004 	add	r1, sp, #4	; 0x4
  5c076c:	e3a02000 	mov	r2, #0	; 0x0
  5c0770:	e12fff35 	blx	r5
  5c0774:	e59d3004 	ldr	r3, [sp, #4]
  5c0778:	e3530000 	cmp	r3, #0	; 0x0
  5c077c:	0a000003 	beq	5c0790 <_Z10DrawPlayerRN7gameswf11RenderStateEPv+0x94>
  5c0780:	e5932000 	ldr	r2, [r3]
  5c0784:	e512000c 	ldr	r0, [r2, #-12]
  5c0788:	e0830000 	add	r0, r3, r0
  5c078c:	ebf72392 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  5c0790:	e1a00004 	mov	r0, r4
  5c0794:	e5943000 	ldr	r3, [r4]
  5c0798:	e1a0e00f 	mov	lr, pc
  5c079c:	e593f014 	ldr	pc, [r3, #20]
  5c07a0:	e28dd008 	add	sp, sp, #8	; 0x8
  5c07a4:	e8bd8070 	pop	{r4, r5, r6, pc}
  5c07a8:	008c5394 	.word	0x008c5394
