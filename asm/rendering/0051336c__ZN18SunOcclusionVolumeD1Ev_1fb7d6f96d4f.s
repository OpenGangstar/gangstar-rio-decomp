/* _ZN18SunOcclusionVolumeD1Ev
 * SunOcclusionVolume::~SunOcclusionVolume()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 1213
 * Address: 0x0051336c  Size: 0x20
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:SunOcclusionVolume; source candidate from embedded path
 * Source file candidate: SunOcclusionVolume.cpp
 * Section: .text
 * Alias symbol indices: 1213
 * Status: analysis listing
 */

0051336c <_ZN18SunOcclusionVolumeD1Ev>:
  51336c:	e92d4010 	push	{r4, lr}
  513370:	e1a04000 	mov	r4, r0
  513374:	e5900000 	ldr	r0, [r0]
  513378:	e3500000 	cmp	r0, #0	; 0x0
  51337c:	0a000000 	beq	513384 <_ZN18SunOcclusionVolumeD1Ev+0x18>
  513380:	ebf9e4b9 	bl	38c66c <_ZdaPv>
  513384:	e1a00004 	mov	r0, r4
  513388:	e8bd8010 	pop	{r4, pc}
