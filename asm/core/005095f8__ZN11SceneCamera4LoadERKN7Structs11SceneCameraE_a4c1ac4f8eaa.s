/* _ZN11SceneCamera4LoadERKN7Structs11SceneCameraE
 * SceneCamera::Load(Structs::SceneCamera const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 35819
 * Address: 0x005095f8  Size: 0x84
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:SceneCamera
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 35819
 * Status: analysis listing
 */

005095f8 <_ZN11SceneCamera4LoadERKN7Structs11SceneCameraE>:
  5095f8:	e92d4070 	push	{r4, r5, r6, lr}
  5095fc:	e1a04000 	mov	r4, r0
  509600:	e2806048 	add	r6, r0, #72	; 0x48
  509604:	e24dd010 	sub	sp, sp, #16	; 0x10
  509608:	e3a02000 	mov	r2, #0	; 0x0
  50960c:	e1a00006 	mov	r0, r6
  509610:	e1a05001 	mov	r5, r1
  509614:	ebfb05bf 	bl	3cad18 <_ZN11LevelObject4LoadERKN7Structs15GameObjectBasicEPN6glitch7collada15CColladaFactoryE>
  509618:	e1a01006 	mov	r1, r6
  50961c:	e5943048 	ldr	r3, [r4, #72]
  509620:	e28d0004 	add	r0, sp, #4	; 0x4
  509624:	e1a0e00f 	mov	lr, pc
  509628:	e593f06c 	ldr	pc, [r3, #108]
  50962c:	eddd7a01 	flds	s15, [sp, #4]
  509630:	edc47a02 	fsts	s15, [r4, #8]
  509634:	eddd7a02 	flds	s15, [sp, #8]
  509638:	edc47a03 	fsts	s15, [r4, #12]
  50963c:	eddd7a03 	flds	s15, [sp, #12]
  509640:	edc47a04 	fsts	s15, [r4, #16]
  509644:	edd56a1f 	flds	s13, [r5, #124]
  509648:	ed957a1d 	flds	s14, [r5, #116]
  50964c:	edd57a1e 	flds	s15, [r5, #120]
  509650:	eef86ae6 	fsitos	s13, s13
  509654:	eeb87ac7 	fsitos	s14, s14
  509658:	edc46a07 	fsts	s13, [r4, #28]
  50965c:	edc46a37 	fsts	s13, [r4, #220]
  509660:	eef87ae7 	fsitos	s15, s15
  509664:	ed847a05 	fsts	s14, [r4, #20]
  509668:	ed847a35 	fsts	s14, [r4, #212]
  50966c:	edc47a06 	fsts	s15, [r4, #24]
  509670:	edc47a36 	fsts	s15, [r4, #216]
  509674:	e28dd010 	add	sp, sp, #16	; 0x10
  509678:	e8bd8070 	pop	{r4, r5, r6, pc}
