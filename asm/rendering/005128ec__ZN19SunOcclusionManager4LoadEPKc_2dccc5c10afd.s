/* _ZN19SunOcclusionManager4LoadEPKc
 * SunOcclusionManager::Load(char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22885
 * Address: 0x005128ec  Size: 0x98
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:SunOcclusionManager; source candidate from embedded path
 * Source file candidate: SunOcclusionManager.cpp
 * Section: .text
 * Alias symbol indices: 22885
 * Status: analysis listing
 */

005128ec <_ZN19SunOcclusionManager4LoadEPKc>:
  5128ec:	e92d4030 	push	{r4, r5, lr}
  5128f0:	e24dd00c 	sub	sp, sp, #12	; 0xc
  5128f4:	e1a05001 	mov	r5, r1
  5128f8:	e1a04000 	mov	r4, r0
  5128fc:	ebffffe8 	bl	5128a4 <_ZN19SunOcclusionManager5ClearEv>
  512900:	ebf9fb28 	bl	3915a8 <_Z9GetDevicev>
  512904:	e1a02005 	mov	r2, r5
  512908:	e590302c 	ldr	r3, [r0, #44]
  51290c:	e28d0004 	add	r0, sp, #4	; 0x4
  512910:	e1a01003 	mov	r1, r3
  512914:	e5933000 	ldr	r3, [r3]
  512918:	e1a0e00f 	mov	lr, pc
  51291c:	e593f00c 	ldr	pc, [r3, #12]
  512920:	e59d5004 	ldr	r5, [sp, #4]
  512924:	e3550000 	cmp	r5, #0	; 0x0
  512928:	0a000002 	beq	512938 <_ZN19SunOcclusionManager4LoadEPKc+0x4c>
  51292c:	e2850004 	add	r0, r5, #4	; 0x4
  512930:	e3a01001 	mov	r1, #1	; 0x1
  512934:	ebf9d0c1 	bl	386c40 <__aeabi_uwrite8+0x610>
  512938:	e594002c 	ldr	r0, [r4, #44]
  51293c:	e584502c 	str	r5, [r4, #44]
  512940:	e3500000 	cmp	r0, #0	; 0x0
  512944:	0a000000 	beq	51294c <_ZN19SunOcclusionManager4LoadEPKc+0x60>
  512948:	ebf9db23 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  51294c:	e59d0004 	ldr	r0, [sp, #4]
  512950:	e3500000 	cmp	r0, #0	; 0x0
  512954:	0a000000 	beq	51295c <_ZN19SunOcclusionManager4LoadEPKc+0x70>
  512958:	ebf9db1f 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  51295c:	e1a00004 	mov	r0, r4
  512960:	eb000007 	bl	512984 <_ZN19SunOcclusionManager4LoadEv>
  512964:	e594002c 	ldr	r0, [r4, #44]
  512968:	e3a03000 	mov	r3, #0	; 0x0
  51296c:	e584302c 	str	r3, [r4, #44]
  512970:	e1500003 	cmp	r0, r3
  512974:	0a000000 	beq	51297c <_ZN19SunOcclusionManager4LoadEPKc+0x90>
  512978:	ebf9db17 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  51297c:	e28dd00c 	add	sp, sp, #12	; 0xc
  512980:	e8bd8030 	pop	{r4, r5, pc}
