/* _ZN18SunOcclusionVolumeD2Ev
 * SunOcclusionVolume::~SunOcclusionVolume()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 27305
 * Address: 0x0051334c  Size: 0x20
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:SunOcclusionVolume; source candidate from embedded path
 * Source file candidate: SunOcclusionVolume.cpp
 * Section: .text
 * Alias symbol indices: 27305
 * Status: analysis listing
 */

0051334c <_ZN18SunOcclusionVolumeD2Ev>:
  51334c:	e92d4010 	push	{r4, lr}
  513350:	e1a04000 	mov	r4, r0
  513354:	e5900000 	ldr	r0, [r0]
  513358:	e3500000 	cmp	r0, #0	; 0x0
  51335c:	0a000000 	beq	513364 <_ZN18SunOcclusionVolumeD2Ev+0x18>
  513360:	ebf9e4c1 	bl	38c66c <_ZdaPv>
  513364:	e1a00004 	mov	r0, r4
  513368:	e8bd8010 	pop	{r4, pc}
