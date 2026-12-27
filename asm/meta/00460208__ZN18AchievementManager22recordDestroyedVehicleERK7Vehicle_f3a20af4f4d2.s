/* _ZN18AchievementManager22recordDestroyedVehicleERK7Vehicle
 * AchievementManager::recordDestroyedVehicle(Vehicle const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5515
 * Address: 0x00460208  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:AchievementManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 5515
 * Status: analysis listing
 */

00460208 <_ZN18AchievementManager22recordDestroyedVehicleERK7Vehicle>:
  460208:	e92d4010 	push	{r4, lr}
  46020c:	e3a0101e 	mov	r1, #30	; 0x1e
  460210:	e3a02001 	mov	r2, #1	; 0x1
  460214:	ebfffa5c 	bl	45eb8c <_ZN18AchievementManager13incrementStatEii>
  460218:	e59f3024 	ldr	r3, [pc, #36]	; 460244 <_ZN18AchievementManager22recordDestroyedVehicleERK7Vehicle+0x3c>
  46021c:	e79f3003 	ldr	r3, [pc, r3]
  460220:	e5930000 	ldr	r0, [r3]
  460224:	e2800e43 	add	r0, r0, #1072	; 0x430
  460228:	e2800008 	add	r0, r0, #8	; 0x8
  46022c:	ebfff5e9 	bl	45d9d8 <_ZN18AchievementManager4Stat8getValueEv>
  460230:	e1a01000 	mov	r1, r0
  460234:	e59f000c 	ldr	r0, [pc, #12]	; 460248 <_ZN18AchievementManager22recordDestroyedVehicleERK7Vehicle+0x40>
  460238:	e08f0000 	add	r0, pc, r0
  46023c:	e8bd4010 	pop	{r4, lr}
  460240:	ea129330 	b	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  460244:	00a2778c 	.word	0x00a2778c
  460248:	008d7800 	.word	0x008d7800
