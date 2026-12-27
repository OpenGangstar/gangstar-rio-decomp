/* _ZN19SunOcclusionManagerD2Ev
 * SunOcclusionManager::~SunOcclusionManager()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18706
 * Address: 0x0051274c  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:SunOcclusionManager; source candidate from embedded path
 * Source file candidate: SunOcclusionManager.cpp
 * Section: .text
 * Alias symbol indices: 18706
 * Status: analysis listing
 */

0051274c <_ZN19SunOcclusionManagerD2Ev>:
  51274c:	e92d4010 	push	{r4, lr}
  512750:	e1a04000 	mov	r4, r0
  512754:	eb000052 	bl	5128a4 <_ZN19SunOcclusionManager5ClearEv>
  512758:	e594002c 	ldr	r0, [r4, #44]
  51275c:	e3500000 	cmp	r0, #0	; 0x0
  512760:	0a000000 	beq	512768 <_ZN19SunOcclusionManagerD2Ev+0x1c>
  512764:	ebf9db9c 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  512768:	e594001c 	ldr	r0, [r4, #28]
  51276c:	e3500000 	cmp	r0, #0	; 0x0
  512770:	0a000000 	beq	512778 <_ZN19SunOcclusionManagerD2Ev+0x2c>
  512774:	ebf9e7ba 	bl	38c664 <_ZdlPv>
  512778:	e1a00004 	mov	r0, r4
  51277c:	e8bd8010 	pop	{r4, pc}
