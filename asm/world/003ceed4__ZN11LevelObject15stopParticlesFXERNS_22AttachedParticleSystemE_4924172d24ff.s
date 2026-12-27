/* _ZN11LevelObject15stopParticlesFXERNS_22AttachedParticleSystemE
 * LevelObject::stopParticlesFX(LevelObject::AttachedParticleSystem&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 27517
 * Address: 0x003ceed4  Size: 0x8c
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:LevelObject; source candidate from embedded path
 * Source file candidate: LevelObject.cpp
 * Section: .text
 * Alias symbol indices: 27517
 * Status: analysis listing
 */

003ceed4 <_ZN11LevelObject15stopParticlesFXERNS_22AttachedParticleSystemE>:
  3ceed4:	e92d4010 	push	{r4, lr}
  3ceed8:	e5900000 	ldr	r0, [r0]
  3ceedc:	e3500000 	cmp	r0, #0	; 0x0
  3ceee0:	08bd8010 	popeq	{r4, pc}
  3ceee4:	eb0b25e8 	bl	69868c <_ZNK6glitch5scene10ISceneNode12getAnimatorsEv>
  3ceee8:	e5904000 	ldr	r4, [r0]
  3ceeec:	e5943008 	ldr	r3, [r4, #8]
  3ceef0:	e3530000 	cmp	r3, #0	; 0x0
  3ceef4:	0a00000c 	beq	3cef2c <_ZN11LevelObject15stopParticlesFXERNS_22AttachedParticleSystemE+0x58>
  3ceef8:	e1a00003 	mov	r0, r3
  3ceefc:	e5933000 	ldr	r3, [r3]
  3cef00:	e1a0e00f 	mov	lr, pc
  3cef04:	e593f044 	ldr	pc, [r3, #68]
  3cef08:	e5903000 	ldr	r3, [r0]
  3cef0c:	e3530000 	cmp	r3, #0	; 0x0
  3cef10:	08bd8010 	popeq	{r4, pc}
  3cef14:	e1a00003 	mov	r0, r3
  3cef18:	e3a01000 	mov	r1, #0	; 0x0
  3cef1c:	e5933000 	ldr	r3, [r3]
  3cef20:	e1a0e00f 	mov	lr, pc
  3cef24:	e593f044 	ldr	pc, [r3, #68]
  3cef28:	e8bd8010 	pop	{r4, pc}
  3cef2c:	e59f0020 	ldr	r0, [pc, #32]	; 3cef54 <_ZN11LevelObject15stopParticlesFXERNS_22AttachedParticleSystemE+0x80>
  3cef30:	e3a010a6 	mov	r1, #166	; 0xa6
  3cef34:	e59f201c 	ldr	r2, [pc, #28]	; 3cef58 <_ZN11LevelObject15stopParticlesFXERNS_22AttachedParticleSystemE+0x84>
  3cef38:	e59f301c 	ldr	r3, [pc, #28]	; 3cef5c <_ZN11LevelObject15stopParticlesFXERNS_22AttachedParticleSystemE+0x88>
  3cef3c:	e08f0000 	add	r0, pc, r0
  3cef40:	e08f2002 	add	r2, pc, r2
  3cef44:	e08f3003 	add	r3, pc, r3
  3cef48:	ebfe890c 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3cef4c:	e5943008 	ldr	r3, [r4, #8]
  3cef50:	eaffffe8 	b	3ceef8 <_ZN11LevelObject15stopParticlesFXERNS_22AttachedParticleSystemE+0x24>
  3cef54:	0095ae58 	.word	0x0095ae58
  3cef58:	0096710c 	.word	0x0096710c
  3cef5c:	0095ae8c 	.word	0x0095ae8c
