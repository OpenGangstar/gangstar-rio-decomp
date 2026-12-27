/* _ZN9Character18triggerBloodSplashERKN6glitch4core8vector3dIfEES5_
 * Character::triggerBloodSplash(glitch::core::vector3d<float> const&, glitch::core::vector3d<float> const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 36166
 * Address: 0x00575084  Size: 0x64
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 36166
 * Status: analysis listing
 */

00575084 <_ZN9Character18triggerBloodSplashERKN6glitch4core8vector3dIfEES5_>:
  575084:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  575088:	e5905784 	ldr	r5, [r0, #1924]
  57508c:	e1a04000 	mov	r4, r0
  575090:	e1a06001 	mov	r6, r1
  575094:	e3550000 	cmp	r5, #0	; 0x0
  575098:	18bd81f0 	popne	{r4, r5, r6, r7, r8, pc}
  57509c:	e59f3040 	ldr	r3, [pc, #64]	; 5750e4 <_ZN9Character18triggerBloodSplashERKN6glitch4core8vector3dIfEES5_+0x60>
  5750a0:	e2807d1e 	add	r7, r0, #1920	; 0x780
  5750a4:	e2877004 	add	r7, r7, #4	; 0x4
  5750a8:	e79f3003 	ldr	r3, [pc, r3]
  5750ac:	e1a00007 	mov	r0, r7
  5750b0:	e5931000 	ldr	r1, [r3]
  5750b4:	ebf965c3 	bl	3ce7c8 <_ZN11LevelObject22AttachedParticleSystem4grabEi>
  5750b8:	e5943784 	ldr	r3, [r4, #1924]
  5750bc:	e1a01006 	mov	r1, r6
  5750c0:	e1a00003 	mov	r0, r3
  5750c4:	e5933000 	ldr	r3, [r3]
  5750c8:	e1a0e00f 	mov	lr, pc
  5750cc:	e593f0a8 	ldr	pc, [r3, #168]
  5750d0:	e1a00007 	mov	r0, r7
  5750d4:	e1a01005 	mov	r1, r5
  5750d8:	e3a02001 	mov	r2, #1	; 0x1
  5750dc:	e8bd41f0 	pop	{r4, r5, r6, r7, r8, lr}
  5750e0:	eaf96733 	b	3cedb4 <_ZN11LevelObject16startParticlesFXERNS_22AttachedParticleSystemEbb>
  5750e4:	00913bb8 	.word	0x00913bb8
