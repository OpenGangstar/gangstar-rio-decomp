/* _ZN9Character10fireUpdateEv
 * Character::fireUpdate()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 27945
 * Address: 0x0056af70  Size: 0xa0
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 27945
 * Status: analysis listing
 */

0056af70 <_ZN9Character10fireUpdateEv>:
  56af70:	e92d4010 	push	{r4, lr}
  56af74:	e5d03a64 	ldrb	r3, [r0, #2660]
  56af78:	e24dd008 	sub	sp, sp, #8	; 0x8
  56af7c:	e1a04000 	mov	r4, r0
  56af80:	e3530000 	cmp	r3, #0	; 0x0
  56af84:	1a000001 	bne	56af90 <_ZN9Character10fireUpdateEv+0x20>
  56af88:	e28dd008 	add	sp, sp, #8	; 0x8
  56af8c:	e8bd8010 	pop	{r4, pc}
  56af90:	e3a01000 	mov	r1, #0	; 0x0
  56af94:	e590c000 	ldr	ip, [r0]
  56af98:	e1a03001 	mov	r3, r1
  56af9c:	e3e0e000 	mvn	lr, #0	; 0x0
  56afa0:	e3a02006 	mov	r2, #6	; 0x6
  56afa4:	e58de000 	str	lr, [sp]
  56afa8:	e1a0e00f 	mov	lr, pc
  56afac:	e59cf0d0 	ldr	pc, [ip, #208]
  56afb0:	e59f2054 	ldr	r2, [pc, #84]	; 56b00c <_ZN9Character10fireUpdateEv+0x9c>
  56afb4:	e3073abc 	movw	r3, #31420	; 0x7abc
  56afb8:	e79f2002 	ldr	r2, [pc, r2]
  56afbc:	e3403001 	movt	r3, #1	; 0x1
  56afc0:	e5922000 	ldr	r2, [r2]
  56afc4:	e7923003 	ldr	r3, [r2, r3]
  56afc8:	e593301c 	ldr	r3, [r3, #28]
  56afcc:	e1a00003 	mov	r0, r3
  56afd0:	e5933000 	ldr	r3, [r3]
  56afd4:	e1a0e00f 	mov	lr, pc
  56afd8:	e593f010 	ldr	pc, [r3, #16]
  56afdc:	e5943a6c 	ldr	r3, [r4, #2668]
  56afe0:	e3002bb8 	movw	r2, #3000	; 0xbb8
  56afe4:	e0633000 	rsb	r3, r3, r0
  56afe8:	e1530002 	cmp	r3, r2
  56afec:	9affffe5 	bls	56af88 <_ZN9Character10fireUpdateEv+0x18>
  56aff0:	e2840e7a 	add	r0, r4, #1952	; 0x7a0
  56aff4:	e3a03000 	mov	r3, #0	; 0x0
  56aff8:	e2800004 	add	r0, r0, #4	; 0x4
  56affc:	e5c43a64 	strb	r3, [r4, #2660]
  56b000:	e28dd008 	add	sp, sp, #8	; 0x8
  56b004:	e8bd4010 	pop	{r4, lr}
  56b008:	eaf98fb1 	b	3ceed4 <_ZN11LevelObject15stopParticlesFXERNS_22AttachedParticleSystemE>
  56b00c:	0091eccc 	.word	0x0091eccc
