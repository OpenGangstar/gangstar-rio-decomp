/* _ZN18SunOcclusionVolume12CreatePointsEv
 * SunOcclusionVolume::CreatePoints()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16944
 * Address: 0x00513810  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:SunOcclusionVolume; source candidate from embedded path
 * Source file candidate: SunOcclusionVolume.cpp
 * Section: .text
 * Alias symbol indices: 16944
 * Status: analysis listing
 */

00513810 <_ZN18SunOcclusionVolume12CreatePointsEv>:
  513810:	e92d4010 	push	{r4, lr}
  513814:	e1a04000 	mov	r4, r0
  513818:	e5900034 	ldr	r0, [r0, #52]
  51381c:	e3a02087 	mov	r2, #135	; 0x87
  513820:	e594c02c 	ldr	ip, [r4, #44]
  513824:	e3a03002 	mov	r3, #2	; 0x2
  513828:	e59f1020 	ldr	r1, [pc, #32]	; 513850 <_ZN18SunOcclusionVolume12CreatePointsEv+0x40>
  51382c:	e000009c 	mul	r0, ip, r0
  513830:	e08f1001 	add	r1, pc, r1
  513834:	e290c007 	adds	ip, r0, #7	; 0x7
  513838:	4280000e 	addmi	r0, r0, #14	; 0xe
  51383c:	51a0000c 	movpl	r0, ip
  513840:	e1a001c0 	asr	r0, r0, #3
  513844:	ebf9e298 	bl	38c2ac <_Z11CustomAllocjPKcii>
  513848:	e5840000 	str	r0, [r4]
  51384c:	e8bd8010 	pop	{r4, pc}
  513850:	00830c80 	.word	0x00830c80
