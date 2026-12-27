/* _ZN9Character16stopAllParticlesEb
 * Character::stopAllParticles(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13202
 * Address: 0x00575920  Size: 0x9c
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 13202
 * Status: analysis listing
 */

00575920 <_ZN9Character16stopAllParticlesEb>:
  575920:	e92d4070 	push	{r4, r5, r6, lr}
  575924:	e1a04000 	mov	r4, r0
  575928:	e2800d1e 	add	r0, r0, #1920	; 0x780
  57592c:	e1a05001 	mov	r5, r1
  575930:	e2800004 	add	r0, r0, #4	; 0x4
  575934:	ebf963b1 	bl	3ce800 <_ZN11LevelObject22AttachedParticleSystem4dropEv>
  575938:	e2840e79 	add	r0, r4, #1936	; 0x790
  57593c:	e2800004 	add	r0, r0, #4	; 0x4
  575940:	ebf963ae 	bl	3ce800 <_ZN11LevelObject22AttachedParticleSystem4dropEv>
  575944:	e2840e7a 	add	r0, r4, #1952	; 0x7a0
  575948:	e2800004 	add	r0, r0, #4	; 0x4
  57594c:	ebf963ab 	bl	3ce800 <_ZN11LevelObject22AttachedParticleSystem4dropEv>
  575950:	e2840e7b 	add	r0, r4, #1968	; 0x7b0
  575954:	e2800004 	add	r0, r0, #4	; 0x4
  575958:	ebf963a8 	bl	3ce800 <_ZN11LevelObject22AttachedParticleSystem4dropEv>
  57595c:	e2840d1f 	add	r0, r4, #1984	; 0x7c0
  575960:	e2800004 	add	r0, r0, #4	; 0x4
  575964:	ebf963a5 	bl	3ce800 <_ZN11LevelObject22AttachedParticleSystem4dropEv>
  575968:	e2840e7d 	add	r0, r4, #2000	; 0x7d0
  57596c:	e2800004 	add	r0, r0, #4	; 0x4
  575970:	ebf963a2 	bl	3ce800 <_ZN11LevelObject22AttachedParticleSystem4dropEv>
  575974:	e2840e7e 	add	r0, r4, #2016	; 0x7e0
  575978:	e2800004 	add	r0, r0, #4	; 0x4
  57597c:	ebf9639f 	bl	3ce800 <_ZN11LevelObject22AttachedParticleSystem4dropEv>
  575980:	e2840e7f 	add	r0, r4, #2032	; 0x7f0
  575984:	e2800004 	add	r0, r0, #4	; 0x4
  575988:	ebf9639c 	bl	3ce800 <_ZN11LevelObject22AttachedParticleSystem4dropEv>
  57598c:	e2840b02 	add	r0, r4, #2048	; 0x800
  575990:	e2800004 	add	r0, r0, #4	; 0x4
  575994:	ebf96399 	bl	3ce800 <_ZN11LevelObject22AttachedParticleSystem4dropEv>
  575998:	e3550000 	cmp	r5, #0	; 0x0
  57599c:	08bd8070 	popeq	{r4, r5, r6, pc}
  5759a0:	e2840e81 	add	r0, r4, #2064	; 0x810
  5759a4:	e2800004 	add	r0, r0, #4	; 0x4
  5759a8:	ebf96394 	bl	3ce800 <_ZN11LevelObject22AttachedParticleSystem4dropEv>
  5759ac:	e2840e82 	add	r0, r4, #2080	; 0x820
  5759b0:	e2800004 	add	r0, r0, #4	; 0x4
  5759b4:	e8bd4070 	pop	{r4, r5, r6, lr}
  5759b8:	eaf96390 	b	3ce800 <_ZN11LevelObject22AttachedParticleSystem4dropEv>
