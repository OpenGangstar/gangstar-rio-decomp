/* _ZN19SunOcclusionManager5ClearEv
 * SunOcclusionManager::Clear()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33650
 * Address: 0x005128a4  Size: 0x48
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:SunOcclusionManager; source candidate from embedded path
 * Source file candidate: SunOcclusionManager.cpp
 * Section: .text
 * Alias symbol indices: 33650
 * Status: analysis listing
 */

005128a4 <_ZN19SunOcclusionManager5ClearEv>:
  5128a4:	e92d4070 	push	{r4, r5, r6, lr}
  5128a8:	e5903020 	ldr	r3, [r0, #32]
  5128ac:	e590501c 	ldr	r5, [r0, #28]
  5128b0:	e1a06000 	mov	r6, r0
  5128b4:	e1530005 	cmp	r3, r5
  5128b8:	0a000008 	beq	5128e0 <_ZN19SunOcclusionManager5ClearEv+0x3c>
  5128bc:	e4954004 	ldr	r4, [r5], #4
  5128c0:	e2540000 	subs	r0, r4, #0	; 0x0
  5128c4:	0afffffa 	beq	5128b4 <_ZN19SunOcclusionManager5ClearEv+0x10>
  5128c8:	eb0002a7 	bl	51336c <_ZN18SunOcclusionVolumeD1Ev>
  5128cc:	e1a00004 	mov	r0, r4
  5128d0:	ebf9e763 	bl	38c664 <_ZdlPv>
  5128d4:	e5963020 	ldr	r3, [r6, #32]
  5128d8:	e1530005 	cmp	r3, r5
  5128dc:	1afffff6 	bne	5128bc <_ZN19SunOcclusionManager5ClearEv+0x18>
  5128e0:	e596301c 	ldr	r3, [r6, #28]
  5128e4:	e5863020 	str	r3, [r6, #32]
  5128e8:	e8bd8070 	pop	{r4, r5, r6, pc}
