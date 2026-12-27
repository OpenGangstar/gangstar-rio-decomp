/* _ZN7Jetpack5cleanEv
 * Jetpack::clean()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16260
 * Address: 0x004ecdcc  Size: 0x88
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Jetpack; source candidate from embedded path
 * Source file candidate: Jetpack.cpp
 * Section: .text
 * Alias symbol indices: 16260
 * Status: analysis listing
 */

004ecdcc <_ZN7Jetpack5cleanEv>:
  4ecdcc:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  4ecdd0:	e1a04000 	mov	r4, r0
  4ecdd4:	eb04f54d 	bl	62a310 <_ZN7Vehicle5cleanEv>
  4ecdd8:	e59f306c 	ldr	r3, [pc, #108]	; 4ece4c <_ZN7Jetpack5cleanEv+0x80>
  4ecddc:	e79f5003 	ldr	r5, [pc, r3]
  4ecde0:	e5957000 	ldr	r7, [r5]
  4ecde4:	e3570000 	cmp	r7, #0	; 0x0
  4ecde8:	0a00000a 	beq	4ece18 <_ZN7Jetpack5cleanEv+0x4c>
  4ecdec:	e5945824 	ldr	r5, [r4, #2084]
  4ecdf0:	ea000000 	b	4ecdf8 <_ZN7Jetpack5cleanEv+0x2c>
  4ecdf4:	eb015115 	bl	541250 <_ZN12SoundManager18resetEmitterHandleERN3vox13EmitterHandleE>
  4ecdf8:	e5942828 	ldr	r2, [r4, #2088]
  4ecdfc:	e1a03005 	mov	r3, r5
  4ece00:	e1a00007 	mov	r0, r7
  4ece04:	e2855028 	add	r5, r5, #40	; 0x28
  4ece08:	e1520003 	cmp	r2, r3
  4ece0c:	e1a01003 	mov	r1, r3
  4ece10:	1afffff7 	bne	4ecdf4 <_ZN7Jetpack5cleanEv+0x28>
  4ece14:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  4ece18:	eb108e2e 	bl	9106d8 <_ZN3vox9VoxEngine12GetVoxEngineEv>
  4ece1c:	e59f102c 	ldr	r1, [pc, #44]	; 4ece50 <_ZN7Jetpack5cleanEv+0x84>
  4ece20:	e30021df 	movw	r2, #479	; 0x1df
  4ece24:	e3a03001 	mov	r3, #1	; 0x1
  4ece28:	e08f1001 	add	r1, pc, r1
  4ece2c:	e1a06000 	mov	r6, r0
  4ece30:	e3a00f56 	mov	r0, #344	; 0x158
  4ece34:	ebfa7d1c 	bl	38c2ac <_Z11CustomAllocjPKcii>
  4ece38:	e1a01006 	mov	r1, r6
  4ece3c:	e1a07000 	mov	r7, r0
  4ece40:	eb014df2 	bl	540610 <_ZN12SoundManagerC1ERN3vox9VoxEngineE>
  4ece44:	e5857000 	str	r7, [r5]
  4ece48:	eaffffe7 	b	4ecdec <_ZN7Jetpack5cleanEv+0x20>
  4ece4c:	0099a19c 	.word	0x0099a19c
  4ece50:	0083d110 	.word	0x0083d110
