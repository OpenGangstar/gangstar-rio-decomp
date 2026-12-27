/* _ZN5Gauge16setBarWidthScaleEf
 * Gauge::setBarWidthScale(float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 11937
 * Address: 0x0042a718  Size: 0x8c
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:Gauge
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 11937
 * Status: analysis listing
 */

0042a718 <_ZN5Gauge16setBarWidthScaleEf>:
  42a718:	e92d4010 	push	{r4, lr}
  42a71c:	ed907a31 	flds	s14, [r0, #196]
  42a720:	edd07a2f 	flds	s15, [r0, #188]
  42a724:	ee777a67 	fsubs	s15, s14, s15
  42a728:	ee071a10 	fmsr	s14, r1
  42a72c:	e1a04000 	mov	r4, r0
  42a730:	e590002c 	ldr	r0, [r0, #44]
  42a734:	e59410b0 	ldr	r1, [r4, #176]
  42a738:	ee677a27 	fmuls	s15, s14, s15
  42a73c:	eefd7ae7 	ftosizs	s15, s15
  42a740:	edc47a1a 	fsts	s15, [r4, #104]
  42a744:	eb0702ac 	bl	5eb1fc <_ZNK7ASprite8GetFrameEi>
  42a748:	e1a03000 	mov	r3, r0
  42a74c:	e594002c 	ldr	r0, [r4, #44]
  42a750:	e5d31015 	ldrb	r1, [r3, #21]
  42a754:	e5d33014 	ldrb	r3, [r3, #20]
  42a758:	e1831401 	orr	r1, r3, r1, lsl #8
  42a75c:	e6bf1071 	sxth	r1, r1
  42a760:	eb0702ac 	bl	5eb218 <_ZNK7ASprite10GetFModuleEi>
  42a764:	e5943068 	ldr	r3, [r4, #104]
  42a768:	ee073a10 	fmsr	s14, r3
  42a76c:	eef87ac7 	fsitos	s15, s14
  42a770:	edd46a31 	flds	s13, [r4, #196]
  42a774:	ee767ae7 	fsubs	s15, s13, s15
  42a778:	e5d01003 	ldrb	r1, [r0, #3]
  42a77c:	e5d02002 	ldrb	r2, [r0, #2]
  42a780:	e5843088 	str	r3, [r4, #136]
  42a784:	e1823401 	orr	r3, r2, r1, lsl #8
  42a788:	e6bf3073 	sxth	r3, r3
  42a78c:	ee073a10 	fmsr	s14, r3
  42a790:	eeb87ac7 	fsitos	s14, s14
  42a794:	ee777ac7 	fsubs	s15, s15, s14
  42a798:	eefd7ae7 	ftosizs	s15, s15
  42a79c:	edc47a24 	fsts	s15, [r4, #144]
  42a7a0:	e8bd8010 	pop	{r4, pc}
