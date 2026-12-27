/* _ZN15TouchScreenBase5getIDEl
 * TouchScreenBase::getID(long)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28357
 * Address: 0x00531690  Size: 0x1c8
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:TouchScreenBase
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 28357
 * Status: analysis listing
 */

00531690 <_ZN15TouchScreenBase5getIDEl>:
  531690:	e5902038 	ldr	r2, [r0, #56]
  531694:	e1a03000 	mov	r3, r0
  531698:	e1520001 	cmp	r2, r1
  53169c:	03a00000 	moveq	r0, #0	; 0x0
  5316a0:	012fff1e 	bxeq	lr
  5316a4:	e5d30034 	ldrb	r0, [r3, #52]
  5316a8:	e5932070 	ldr	r2, [r3, #112]
  5316ac:	e3500000 	cmp	r0, #0	; 0x0
  5316b0:	13e00000 	mvnne	r0, #0	; 0x0
  5316b4:	e1520001 	cmp	r2, r1
  5316b8:	03a00001 	moveq	r0, #1	; 0x1
  5316bc:	012fff1e 	bxeq	lr
  5316c0:	e5d3206c 	ldrb	r2, [r3, #108]
  5316c4:	e3520000 	cmp	r2, #0	; 0x0
  5316c8:	0a000030 	beq	531790 <_ZN15TouchScreenBase5getIDEl+0x100>
  5316cc:	e59320a8 	ldr	r2, [r3, #168]
  5316d0:	e1520001 	cmp	r2, r1
  5316d4:	03a00002 	moveq	r0, #2	; 0x2
  5316d8:	012fff1e 	bxeq	lr
  5316dc:	e5d320a4 	ldrb	r2, [r3, #164]
  5316e0:	e3520000 	cmp	r2, #0	; 0x0
  5316e4:	0a000031 	beq	5317b0 <_ZN15TouchScreenBase5getIDEl+0x120>
  5316e8:	e59320e0 	ldr	r2, [r3, #224]
  5316ec:	e1520001 	cmp	r2, r1
  5316f0:	03a00003 	moveq	r0, #3	; 0x3
  5316f4:	012fff1e 	bxeq	lr
  5316f8:	e5d320dc 	ldrb	r2, [r3, #220]
  5316fc:	e3520000 	cmp	r2, #0	; 0x0
  531700:	0a000031 	beq	5317cc <_ZN15TouchScreenBase5getIDEl+0x13c>
  531704:	e5932118 	ldr	r2, [r3, #280]
  531708:	e1520001 	cmp	r2, r1
  53170c:	03a00004 	moveq	r0, #4	; 0x4
  531710:	012fff1e 	bxeq	lr
  531714:	e5d32114 	ldrb	r2, [r3, #276]
  531718:	e3520000 	cmp	r2, #0	; 0x0
  53171c:	0a000031 	beq	5317e8 <_ZN15TouchScreenBase5getIDEl+0x158>
  531720:	e5932150 	ldr	r2, [r3, #336]
  531724:	e1520001 	cmp	r2, r1
  531728:	03a00005 	moveq	r0, #5	; 0x5
  53172c:	012fff1e 	bxeq	lr
  531730:	e5d3214c 	ldrb	r2, [r3, #332]
  531734:	e3520000 	cmp	r2, #0	; 0x0
  531738:	0a000031 	beq	531804 <_ZN15TouchScreenBase5getIDEl+0x174>
  53173c:	e5932188 	ldr	r2, [r3, #392]
  531740:	e1520001 	cmp	r2, r1
  531744:	03a00006 	moveq	r0, #6	; 0x6
  531748:	012fff1e 	bxeq	lr
  53174c:	e5d32184 	ldrb	r2, [r3, #388]
  531750:	e3520000 	cmp	r2, #0	; 0x0
  531754:	0a000031 	beq	531820 <_ZN15TouchScreenBase5getIDEl+0x190>
  531758:	e59321c0 	ldr	r2, [r3, #448]
  53175c:	e1520001 	cmp	r2, r1
  531760:	03a00007 	moveq	r0, #7	; 0x7
  531764:	012fff1e 	bxeq	lr
  531768:	e5d321bc 	ldrb	r2, [r3, #444]
  53176c:	e3520000 	cmp	r2, #0	; 0x0
  531770:	0a000031 	beq	53183c <_ZN15TouchScreenBase5getIDEl+0x1ac>
  531774:	e3700001 	cmn	r0, #1	; 0x1
  531778:	012fff1e 	bxeq	lr
  53177c:	e2802001 	add	r2, r0, #1	; 0x1
  531780:	e1a0c302 	lsl	ip, r2, #6
  531784:	e04c2182 	sub	r2, ip, r2, lsl #3
  531788:	e7831002 	str	r1, [r3, r2]
  53178c:	e12fff1e 	bx	lr
  531790:	e59320a8 	ldr	r2, [r3, #168]
  531794:	e3700001 	cmn	r0, #1	; 0x1
  531798:	13a00000 	movne	r0, #0	; 0x0
  53179c:	03a00001 	moveq	r0, #1	; 0x1
  5317a0:	e1520001 	cmp	r2, r1
  5317a4:	03a00002 	moveq	r0, #2	; 0x2
  5317a8:	1affffcb 	bne	5316dc <_ZN15TouchScreenBase5getIDEl+0x4c>
  5317ac:	e12fff1e 	bx	lr
  5317b0:	e59320e0 	ldr	r2, [r3, #224]
  5317b4:	e3700001 	cmn	r0, #1	; 0x1
  5317b8:	03a00002 	moveq	r0, #2	; 0x2
  5317bc:	e1520001 	cmp	r2, r1
  5317c0:	03a00003 	moveq	r0, #3	; 0x3
  5317c4:	1affffcb 	bne	5316f8 <_ZN15TouchScreenBase5getIDEl+0x68>
  5317c8:	e12fff1e 	bx	lr
  5317cc:	e5932118 	ldr	r2, [r3, #280]
  5317d0:	e3700001 	cmn	r0, #1	; 0x1
  5317d4:	03a00003 	moveq	r0, #3	; 0x3
  5317d8:	e1520001 	cmp	r2, r1
  5317dc:	03a00004 	moveq	r0, #4	; 0x4
  5317e0:	1affffcb 	bne	531714 <_ZN15TouchScreenBase5getIDEl+0x84>
  5317e4:	e12fff1e 	bx	lr
  5317e8:	e5932150 	ldr	r2, [r3, #336]
  5317ec:	e3700001 	cmn	r0, #1	; 0x1
  5317f0:	03a00004 	moveq	r0, #4	; 0x4
  5317f4:	e1520001 	cmp	r2, r1
  5317f8:	03a00005 	moveq	r0, #5	; 0x5
  5317fc:	1affffcb 	bne	531730 <_ZN15TouchScreenBase5getIDEl+0xa0>
  531800:	e12fff1e 	bx	lr
  531804:	e5932188 	ldr	r2, [r3, #392]
  531808:	e3700001 	cmn	r0, #1	; 0x1
  53180c:	03a00005 	moveq	r0, #5	; 0x5
  531810:	e1520001 	cmp	r2, r1
  531814:	03a00006 	moveq	r0, #6	; 0x6
  531818:	1affffcb 	bne	53174c <_ZN15TouchScreenBase5getIDEl+0xbc>
  53181c:	e12fff1e 	bx	lr
  531820:	e59321c0 	ldr	r2, [r3, #448]
  531824:	e3700001 	cmn	r0, #1	; 0x1
  531828:	03a00006 	moveq	r0, #6	; 0x6
  53182c:	e1520001 	cmp	r2, r1
  531830:	03a00007 	moveq	r0, #7	; 0x7
  531834:	1affffcb 	bne	531768 <_ZN15TouchScreenBase5getIDEl+0xd8>
  531838:	e12fff1e 	bx	lr
  53183c:	e3700001 	cmn	r0, #1	; 0x1
  531840:	03a00007 	moveq	r0, #7	; 0x7
  531844:	e2802001 	add	r2, r0, #1	; 0x1
  531848:	e1a0c302 	lsl	ip, r2, #6
  53184c:	e04c2182 	sub	r2, ip, r2, lsl #3
  531850:	e7831002 	str	r1, [r3, r2]
  531854:	e12fff1e 	bx	lr
