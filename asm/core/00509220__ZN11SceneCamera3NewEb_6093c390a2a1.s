/* _ZN11SceneCamera3NewEb
 * SceneCamera::New(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 31227
 * Address: 0x00509220  Size: 0x40
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:SceneCamera
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 31227
 * Status: analysis listing
 */

00509220 <_ZN11SceneCamera3NewEb>:
  509220:	e59f1034 	ldr	r1, [pc, #52]	; 50925c <_ZN11SceneCamera3NewEb+0x3c>
  509224:	e3a020e3 	mov	r2, #227	; 0xe3
  509228:	e92d4070 	push	{r4, r5, r6, lr}
  50922c:	e3a03001 	mov	r3, #1	; 0x1
  509230:	e1a04000 	mov	r4, r0
  509234:	e08f1001 	add	r1, pc, r1
  509238:	e3a000f8 	mov	r0, #248	; 0xf8
  50923c:	ebfa0c1a 	bl	38c2ac <_Z11CustomAllocjPKcii>
  509240:	e1a01004 	mov	r1, r4
  509244:	e1a05000 	mov	r5, r0
  509248:	eb000070 	bl	509410 <_ZN11SceneCameraC1Eb>
  50924c:	e3550000 	cmp	r5, #0	; 0x0
  509250:	01a00005 	moveq	r0, r5
  509254:	12850048 	addne	r0, r5, #72	; 0x48
  509258:	e8bd8070 	pop	{r4, r5, r6, pc}
  50925c:	00824678 	.word	0x00824678
