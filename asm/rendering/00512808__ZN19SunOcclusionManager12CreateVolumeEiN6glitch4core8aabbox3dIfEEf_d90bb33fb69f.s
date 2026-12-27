/* _ZN19SunOcclusionManager12CreateVolumeEiN6glitch4core8aabbox3dIfEEf
 * SunOcclusionManager::CreateVolume(int, glitch::core::aabbox3d<float>, float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33533
 * Address: 0x00512808  Size: 0x9c
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:SunOcclusionManager; source candidate from embedded path
 * Source file candidate: SunOcclusionManager.cpp
 * Section: .text
 * Alias symbol indices: 33533
 * Status: analysis listing
 */

00512808 <_ZN19SunOcclusionManager12CreateVolumeEiN6glitch4core8aabbox3dIfEEf>:
  512808:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  51280c:	e1a07001 	mov	r7, r1
  512810:	e59f1088 	ldr	r1, [pc, #136]	; 5128a0 <_ZN19SunOcclusionManager12CreateVolumeEiN6glitch4core8aabbox3dIfEEf+0x98>
  512814:	e24dd02c 	sub	sp, sp, #44	; 0x2c
  512818:	e1a0c002 	mov	ip, r2
  51281c:	e1a04000 	mov	r4, r0
  512820:	e1a06003 	mov	r6, r3
  512824:	e08f1001 	add	r1, pc, r1
  512828:	e3a0202e 	mov	r2, #46	; 0x2e
  51282c:	e3a03001 	mov	r3, #1	; 0x1
  512830:	e3a00038 	mov	r0, #56	; 0x38
  512834:	eddc7a05 	flds	s15, [ip, #20]
  512838:	edcd7a08 	fsts	s15, [sp, #32]
  51283c:	eddc7a00 	flds	s15, [ip]
  512840:	edcd7a03 	fsts	s15, [sp, #12]
  512844:	eddc7a01 	flds	s15, [ip, #4]
  512848:	edcd7a04 	fsts	s15, [sp, #16]
  51284c:	eddc7a02 	flds	s15, [ip, #8]
  512850:	edcd7a05 	fsts	s15, [sp, #20]
  512854:	eddc7a03 	flds	s15, [ip, #12]
  512858:	edcd7a06 	fsts	s15, [sp, #24]
  51285c:	eddc7a04 	flds	s15, [ip, #16]
  512860:	edcd7a07 	fsts	s15, [sp, #28]
  512864:	ebf9e690 	bl	38c2ac <_Z11CustomAllocjPKcii>
  512868:	e594c008 	ldr	ip, [r4, #8]
  51286c:	e1a01007 	mov	r1, r7
  512870:	e1a03006 	mov	r3, r6
  512874:	e28d200c 	add	r2, sp, #12	; 0xc
  512878:	e58dc000 	str	ip, [sp]
  51287c:	e1a05000 	mov	r5, r0
  512880:	eb000276 	bl	513260 <_ZN18SunOcclusionVolumeC1EiN6glitch4core8aabbox3dIfEEfi>
  512884:	e28d1028 	add	r1, sp, #40	; 0x28
  512888:	e284001c 	add	r0, r4, #28	; 0x1c
  51288c:	e5215004 	str	r5, [r1, #-4]!
  512890:	eb000f42 	bl	5165a0 <_ZNSt6vectorIP18SunOcclusionVolumeSaIS1_EE9push_backERKS1_>
  512894:	e59d0024 	ldr	r0, [sp, #36]
  512898:	e28dd02c 	add	sp, sp, #44	; 0x2c
  51289c:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  5128a0:	00831c34 	.word	0x00831c34
