/* _ZN19SunOcclusionManagerD1Ev
 * SunOcclusionManager::~SunOcclusionManager()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 21669
 * Address: 0x00512780  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:SunOcclusionManager; source candidate from embedded path
 * Source file candidate: SunOcclusionManager.cpp
 * Section: .text
 * Alias symbol indices: 21669
 * Status: analysis listing
 */

00512780 <_ZN19SunOcclusionManagerD1Ev>:
  512780:	e92d4010 	push	{r4, lr}
  512784:	e1a04000 	mov	r4, r0
  512788:	eb000045 	bl	5128a4 <_ZN19SunOcclusionManager5ClearEv>
  51278c:	e594002c 	ldr	r0, [r4, #44]
  512790:	e3500000 	cmp	r0, #0	; 0x0
  512794:	0a000000 	beq	51279c <_ZN19SunOcclusionManagerD1Ev+0x1c>
  512798:	ebf9db8f 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  51279c:	e594001c 	ldr	r0, [r4, #28]
  5127a0:	e3500000 	cmp	r0, #0	; 0x0
  5127a4:	0a000000 	beq	5127ac <_ZN19SunOcclusionManagerD1Ev+0x2c>
  5127a8:	ebf9e7ad 	bl	38c664 <_ZdlPv>
  5127ac:	e1a00004 	mov	r0, r4
  5127b0:	e8bd8010 	pop	{r4, pc}
