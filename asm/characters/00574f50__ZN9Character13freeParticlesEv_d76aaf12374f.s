/* _ZN9Character13freeParticlesEv
 * Character::freeParticles()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 20183
 * Address: 0x00574f50  Size: 0x134
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 20183
 * Status: analysis listing
 */

00574f50 <_ZN9Character13freeParticlesEv>:
  574f50:	e92d4070 	push	{r4, r5, r6, lr}
  574f54:	ebf9c223 	bl	3e57e8 <_ZN16SceneNodeManager11getInstanceEv>
  574f58:	e59f50f8 	ldr	r5, [pc, #248]	; 575058 <_ZN9Character13freeParticlesEv+0x108>
  574f5c:	e59f30f8 	ldr	r3, [pc, #248]	; 57505c <_ZN9Character13freeParticlesEv+0x10c>
  574f60:	e3a02000 	mov	r2, #0	; 0x0
  574f64:	e08f5005 	add	r5, pc, r5
  574f68:	e7953003 	ldr	r3, [r5, r3]
  574f6c:	e5931000 	ldr	r1, [r3]
  574f70:	e1a04000 	mov	r4, r0
  574f74:	ebf9c64e 	bl	3e68b4 <_ZN16SceneNodeManager4dropEiPN6glitch5scene10ISceneNodeE>
  574f78:	e59f30e0 	ldr	r3, [pc, #224]	; 575060 <_ZN9Character13freeParticlesEv+0x110>
  574f7c:	e3a02000 	mov	r2, #0	; 0x0
  574f80:	e1a00004 	mov	r0, r4
  574f84:	e7953003 	ldr	r3, [r5, r3]
  574f88:	e5931000 	ldr	r1, [r3]
  574f8c:	ebf9c648 	bl	3e68b4 <_ZN16SceneNodeManager4dropEiPN6glitch5scene10ISceneNodeE>
  574f90:	e59f30cc 	ldr	r3, [pc, #204]	; 575064 <_ZN9Character13freeParticlesEv+0x114>
  574f94:	e3a02000 	mov	r2, #0	; 0x0
  574f98:	e1a00004 	mov	r0, r4
  574f9c:	e7953003 	ldr	r3, [r5, r3]
  574fa0:	e5931000 	ldr	r1, [r3]
  574fa4:	ebf9c642 	bl	3e68b4 <_ZN16SceneNodeManager4dropEiPN6glitch5scene10ISceneNodeE>
  574fa8:	e59f30b8 	ldr	r3, [pc, #184]	; 575068 <_ZN9Character13freeParticlesEv+0x118>
  574fac:	e3a02000 	mov	r2, #0	; 0x0
  574fb0:	e1a00004 	mov	r0, r4
  574fb4:	e7953003 	ldr	r3, [r5, r3]
  574fb8:	e5931000 	ldr	r1, [r3]
  574fbc:	ebf9c63c 	bl	3e68b4 <_ZN16SceneNodeManager4dropEiPN6glitch5scene10ISceneNodeE>
  574fc0:	e59f30a4 	ldr	r3, [pc, #164]	; 57506c <_ZN9Character13freeParticlesEv+0x11c>
  574fc4:	e3a02000 	mov	r2, #0	; 0x0
  574fc8:	e1a00004 	mov	r0, r4
  574fcc:	e7953003 	ldr	r3, [r5, r3]
  574fd0:	e5931000 	ldr	r1, [r3]
  574fd4:	ebf9c636 	bl	3e68b4 <_ZN16SceneNodeManager4dropEiPN6glitch5scene10ISceneNodeE>
  574fd8:	e59f3090 	ldr	r3, [pc, #144]	; 575070 <_ZN9Character13freeParticlesEv+0x120>
  574fdc:	e3a02000 	mov	r2, #0	; 0x0
  574fe0:	e1a00004 	mov	r0, r4
  574fe4:	e7953003 	ldr	r3, [r5, r3]
  574fe8:	e5931000 	ldr	r1, [r3]
  574fec:	ebf9c630 	bl	3e68b4 <_ZN16SceneNodeManager4dropEiPN6glitch5scene10ISceneNodeE>
  574ff0:	e59f307c 	ldr	r3, [pc, #124]	; 575074 <_ZN9Character13freeParticlesEv+0x124>
  574ff4:	e3a02000 	mov	r2, #0	; 0x0
  574ff8:	e1a00004 	mov	r0, r4
  574ffc:	e7953003 	ldr	r3, [r5, r3]
  575000:	e5931000 	ldr	r1, [r3]
  575004:	ebf9c62a 	bl	3e68b4 <_ZN16SceneNodeManager4dropEiPN6glitch5scene10ISceneNodeE>
  575008:	e59f3068 	ldr	r3, [pc, #104]	; 575078 <_ZN9Character13freeParticlesEv+0x128>
  57500c:	e3a02000 	mov	r2, #0	; 0x0
  575010:	e1a00004 	mov	r0, r4
  575014:	e79f1003 	ldr	r1, [pc, r3]
  575018:	ebf9c625 	bl	3e68b4 <_ZN16SceneNodeManager4dropEiPN6glitch5scene10ISceneNodeE>
  57501c:	e1a00004 	mov	r0, r4
  575020:	e3e01000 	mvn	r1, #0	; 0x0
  575024:	e3a02000 	mov	r2, #0	; 0x0
  575028:	ebf9c621 	bl	3e68b4 <_ZN16SceneNodeManager4dropEiPN6glitch5scene10ISceneNodeE>
  57502c:	e59f3048 	ldr	r3, [pc, #72]	; 57507c <_ZN9Character13freeParticlesEv+0x12c>
  575030:	e3a02000 	mov	r2, #0	; 0x0
  575034:	e1a00004 	mov	r0, r4
  575038:	e79f1003 	ldr	r1, [pc, r3]
  57503c:	ebf9c61c 	bl	3e68b4 <_ZN16SceneNodeManager4dropEiPN6glitch5scene10ISceneNodeE>
  575040:	e59f3038 	ldr	r3, [pc, #56]	; 575080 <_ZN9Character13freeParticlesEv+0x130>
  575044:	e1a00004 	mov	r0, r4
  575048:	e3a02000 	mov	r2, #0	; 0x0
  57504c:	e79f1003 	ldr	r1, [pc, r3]
  575050:	e8bd4070 	pop	{r4, r5, r6, lr}
  575054:	eaf9c616 	b	3e68b4 <_ZN16SceneNodeManager4dropEiPN6glitch5scene10ISceneNodeE>
  575058:	00910540 	.word	0x00910540
  57505c:	000037bc 	.word	0x000037bc
  575060:	000010a8 	.word	0x000010a8
  575064:	00001f64 	.word	0x00001f64
  575068:	00003b0c 	.word	0x00003b0c
  57506c:	000044e8 	.word	0x000044e8
  575070:	000026b4 	.word	0x000026b4
  575074:	00003b74 	.word	0x00003b74
  575078:	00917548 	.word	0x00917548
  57507c:	00917528 	.word	0x00917528
  575080:	00917518 	.word	0x00917518
