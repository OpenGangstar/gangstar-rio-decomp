/* _ZN7Vehicle10stopTurretEv
 * Vehicle::stopTurret()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4433
 * Address: 0x00626f18  Size: 0x9c
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 4433
 * Status: analysis listing
 */

00626f18 <_ZN7Vehicle10stopTurretEv>:
  626f18:	e59f308c 	ldr	r3, [pc, #140]	; 626fac <_ZN7Vehicle10stopTurretEv+0x94>
  626f1c:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  626f20:	e79f5003 	ldr	r5, [pc, r3]
  626f24:	e1a04000 	mov	r4, r0
  626f28:	e5957000 	ldr	r7, [r5]
  626f2c:	e3570000 	cmp	r7, #0	; 0x0
  626f30:	0a000010 	beq	626f78 <_ZN7Vehicle10stopTurretEv+0x60>
  626f34:	e2845e62 	add	r5, r4, #1568	; 0x620
  626f38:	e1a00007 	mov	r0, r7
  626f3c:	e1a01005 	mov	r1, r5
  626f40:	ebfc6d26 	bl	5423e0 <_ZN12SoundManager14isSoundPlayingERN3vox13EmitterHandleE>
  626f44:	e3500000 	cmp	r0, #0	; 0x0
  626f48:	0a000006 	beq	626f68 <_ZN7Vehicle10stopTurretEv+0x50>
  626f4c:	ebf5a777 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  626f50:	e1a01005 	mov	r1, r5
  626f54:	e3a0243f 	mov	r2, #1056964608	; 0x3f000000
  626f58:	ebfc6959 	bl	5414c4 <_ZN12SoundManager4stopERN3vox13EmitterHandleEf>
  626f5c:	ebf5a773 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  626f60:	e1a01005 	mov	r1, r5
  626f64:	ebfc68b9 	bl	541250 <_ZN12SoundManager18resetEmitterHandleERN3vox13EmitterHandleE>
  626f68:	e5943518 	ldr	r3, [r4, #1304]
  626f6c:	e3c33902 	bic	r3, r3, #32768	; 0x8000
  626f70:	e5843518 	str	r3, [r4, #1304]
  626f74:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  626f78:	eb0ba5d6 	bl	9106d8 <_ZN3vox9VoxEngine12GetVoxEngineEv>
  626f7c:	e59f102c 	ldr	r1, [pc, #44]	; 626fb0 <_ZN7Vehicle10stopTurretEv+0x98>
  626f80:	e30021df 	movw	r2, #479	; 0x1df
  626f84:	e3a03001 	mov	r3, #1	; 0x1
  626f88:	e08f1001 	add	r1, pc, r1
  626f8c:	e1a06000 	mov	r6, r0
  626f90:	e3a00f56 	mov	r0, #344	; 0x158
  626f94:	ebf594c4 	bl	38c2ac <_Z11CustomAllocjPKcii>
  626f98:	e1a01006 	mov	r1, r6
  626f9c:	e1a07000 	mov	r7, r0
  626fa0:	ebfc659a 	bl	540610 <_ZN12SoundManagerC1ERN3vox9VoxEngineE>
  626fa4:	e5857000 	str	r7, [r5]
  626fa8:	eaffffe1 	b	626f34 <_ZN7Vehicle10stopTurretEv+0x1c>
  626fac:	00860058 	.word	0x00860058
  626fb0:	00702fb0 	.word	0x00702fb0
