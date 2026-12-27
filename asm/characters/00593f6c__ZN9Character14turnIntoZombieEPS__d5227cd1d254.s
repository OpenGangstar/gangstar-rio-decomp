/* _ZN9Character14turnIntoZombieEPS_
 * Character::turnIntoZombie(Character*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8095
 * Address: 0x00593f6c  Size: 0x7c
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 8095
 * Status: analysis listing
 */

00593f6c <_ZN9Character14turnIntoZombieEPS_>:
  593f6c:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  593f70:	e5903008 	ldr	r3, [r0, #8]
  593f74:	e1a05000 	mov	r5, r0
  593f78:	e59f405c 	ldr	r4, [pc, #92]	; 593fdc <_ZN9Character14turnIntoZombieEPS_+0x70>
  593f7c:	e3130702 	tst	r3, #524288	; 0x80000
  593f80:	e1a06001 	mov	r6, r1
  593f84:	e58516f8 	str	r1, [r5, #1784]
  593f88:	13833b02 	orrne	r3, r3, #2048	; 0x800
  593f8c:	15803008 	strne	r3, [r0, #8]
  593f90:	e08f4004 	add	r4, pc, r4
  593f94:	e59f3044 	ldr	r3, [pc, #68]	; 593fe0 <_ZN9Character14turnIntoZombieEPS_+0x74>
  593f98:	e3a00010 	mov	r0, #16	; 0x10
  593f9c:	e7943003 	ldr	r3, [r4, r3]
  593fa0:	e5937000 	ldr	r7, [r3]
  593fa4:	ebf7e1ac 	bl	38c65c <_Znwj>
  593fa8:	e59f2034 	ldr	r2, [pc, #52]	; 593fe4 <_ZN9Character14turnIntoZombieEPS_+0x78>
  593fac:	e3a0c000 	mov	ip, #0	; 0x0
  593fb0:	e7942002 	ldr	r2, [r4, r2]
  593fb4:	e2822008 	add	r2, r2, #8	; 0x8
  593fb8:	e1a03000 	mov	r3, r0
  593fbc:	e1a00007 	mov	r0, r7
  593fc0:	e1a01003 	mov	r1, r3
  593fc4:	e5835008 	str	r5, [r3, #8]
  593fc8:	e583c004 	str	ip, [r3, #4]
  593fcc:	e583600c 	str	r6, [r3, #12]
  593fd0:	e5832000 	str	r2, [r3]
  593fd4:	e8bd41f0 	pop	{r4, r5, r6, r7, r8, lr}
  593fd8:	eaf82f26 	b	39fc78 <_ZN11Application14addDelayedTaskEP11DelayedTask>
  593fdc:	008f1514 	.word	0x008f1514
  593fe0:	000047e0 	.word	0x000047e0
  593fe4:	000029e0 	.word	0x000029e0
