/* _ZN11CHudManagerD2Ev
 * CHudManager::~CHudManager()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10762
 * Address: 0x00420450  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CHudManager; source candidate from embedded path
 * Source file candidate: CHudManager.cpp
 * Section: .text
 * Alias symbol indices: 10762
 * Status: analysis listing
 */

00420450 <_ZN11CHudManagerD2Ev>:
  420450:	e59f3034 	ldr	r3, [pc, #52]	; 42048c <_ZN11CHudManagerD2Ev+0x3c>
  420454:	e59f2034 	ldr	r2, [pc, #52]	; 420490 <_ZN11CHudManagerD2Ev+0x40>
  420458:	e92d4010 	push	{r4, lr}
  42045c:	e08f3003 	add	r3, pc, r3
  420460:	e1a04000 	mov	r4, r0
  420464:	e5900100 	ldr	r0, [r0, #256]
  420468:	e7932002 	ldr	r2, [r3, r2]
  42046c:	e3500000 	cmp	r0, #0	; 0x0
  420470:	e2822008 	add	r2, r2, #8	; 0x8
  420474:	e5842000 	str	r2, [r4]
  420478:	0a000001 	beq	420484 <_ZN11CHudManagerD2Ev+0x34>
  42047c:	e3a01000 	mov	r1, #0	; 0x0
  420480:	ebfdafbe 	bl	38c380 <_Z10CustomFreePvi>
  420484:	e1a00004 	mov	r0, r4
  420488:	e8bd8010 	pop	{r4, pc}
  42048c:	00a65048 	.word	0x00a65048
  420490:	00001624 	.word	0x00001624
