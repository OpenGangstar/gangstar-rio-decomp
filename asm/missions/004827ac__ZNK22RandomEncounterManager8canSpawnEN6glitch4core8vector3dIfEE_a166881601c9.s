/* _ZNK22RandomEncounterManager8canSpawnEN6glitch4core8vector3dIfEE
 * RandomEncounterManager::canSpawn(glitch::core::vector3d<float>) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 30960
 * Address: 0x004827ac  Size: 0xc8
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:RandomEncounterManager; source candidate from embedded path
 * Source file candidate: RandomEncounterManager.cpp
 * Section: .text
 * Alias symbol indices: 30960
 * Status: analysis listing
 */

004827ac <_ZNK22RandomEncounterManager8canSpawnEN6glitch4core8vector3dIfEE>:
  4827ac:	e59f30bc 	ldr	r3, [pc, #188]	; 482870 <_ZNK22RandomEncounterManager8canSpawnEN6glitch4core8vector3dIfEE+0xc4>
  4827b0:	e92d4070 	push	{r4, r5, r6, lr}
  4827b4:	ed2d8b02 	vstmdb	sp!, {d8}
  4827b8:	e79f5003 	ldr	r5, [pc, r3]
  4827bc:	e1a00005 	mov	r0, r5
  4827c0:	e1a04001 	mov	r4, r1
  4827c4:	eb00f833 	bl	4c0898 <_ZN8SpawnMgr22GetInnerSpawnCenterCarEv>
  4827c8:	edd46a02 	flds	s13, [r4, #8]
  4827cc:	ed9f7a24 	flds	s14, [pc, #144]
  4827d0:	edd07a02 	flds	s15, [r0, #8]
  4827d4:	ee776ae6 	fsubs	s13, s15, s13
  4827d8:	e1a06000 	mov	r6, r0
  4827dc:	eefd6ae6 	ftosizs	s13, s13
  4827e0:	ee163a90 	fmrs	r3, s13
  4827e4:	e3530000 	cmp	r3, #0	; 0x0
  4827e8:	b2633000 	rsblt	r3, r3, #0	; 0x0
  4827ec:	ee063a90 	fmsr	s13, r3
  4827f0:	eef86ae6 	fsitos	s13, s13
  4827f4:	eef46ac7 	fcmpes	s13, s14
  4827f8:	eef1fa10 	fmstat
  4827fc:	ba000002 	blt	48280c <_ZNK22RandomEncounterManager8canSpawnEN6glitch4core8vector3dIfEE+0x60>
  482800:	e3a00000 	mov	r0, #0	; 0x0
  482804:	ecbd8b02 	vldmia	sp!, {d8}
  482808:	e8bd8070 	pop	{r4, r5, r6, pc}
  48280c:	edc47a02 	fsts	s15, [r4, #8]
  482810:	e1a00005 	mov	r0, r5
  482814:	eb00f82b 	bl	4c08c8 <_ZN8SpawnMgr22GetOuterSpawnCenterCarEv>
  482818:	e1a01004 	mov	r1, r4
  48281c:	e1a05000 	mov	r5, r0
  482820:	e1a00006 	mov	r0, r6
  482824:	ebfdc969 	bl	3f4dd0 <_ZNK6glitch4core8vector3dIfE17getDistanceFromSQERKS2_>
  482828:	e1a01004 	mov	r1, r4
  48282c:	ee080a10 	fmsr	s16, r0
  482830:	e1a00005 	mov	r0, r5
  482834:	ebfdc965 	bl	3f4dd0 <_ZNK6glitch4core8vector3dIfE17getDistanceFromSQERKS2_>
  482838:	eddf7a0a 	flds	s15, [pc, #40]
  48283c:	ee070a10 	fmsr	s14, r0
  482840:	eeb47ae7 	fcmpes	s14, s15
  482844:	eef1fa10 	fmstat
  482848:	caffffec 	bgt	482800 <_ZNK22RandomEncounterManager8canSpawnEN6glitch4core8vector3dIfEE+0x54>
  48284c:	eddf7a06 	flds	s15, [pc, #24]
  482850:	eeb48ae7 	fcmpes	s16, s15
  482854:	eef1fa10 	fmstat
  482858:	43a00000 	movmi	r0, #0	; 0x0
  48285c:	53a00001 	movpl	r0, #1	; 0x1
  482860:	eaffffe7 	b	482804 <_ZNK22RandomEncounterManager8canSpawnEN6glitch4core8vector3dIfEE+0x58>
  482864:	453b8000 	.word	0x453b8000
  482868:	4c095440 	.word	0x4c095440
  48286c:	4b3aeb90 	.word	0x4b3aeb90
  482870:	00a056e0 	.word	0x00a056e0
