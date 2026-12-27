/* _ZN11SceneCamera10NewAndLoadERKN7Structs11SceneCameraEb
 * SceneCamera::NewAndLoad(Structs::SceneCamera const&, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8906
 * Address: 0x00509334  Size: 0x40
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:SceneCamera
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 8906
 * Status: analysis listing
 */

00509334 <_ZN11SceneCamera10NewAndLoadERKN7Structs11SceneCameraEb>:
  509334:	e92d4070 	push	{r4, r5, r6, lr}
  509338:	e1a05000 	mov	r5, r0
  50933c:	e1a00001 	mov	r0, r1
  509340:	ebffffb6 	bl	509220 <_ZN11SceneCamera3NewEb>
  509344:	e1a01005 	mov	r1, r5
  509348:	e2504000 	subs	r4, r0, #0	; 0x0
  50934c:	12444048 	subne	r4, r4, #72	; 0x48
  509350:	e1a00004 	mov	r0, r4
  509354:	e2845048 	add	r5, r4, #72	; 0x48
  509358:	eb0000a6 	bl	5095f8 <_ZN11SceneCamera4LoadERKN7Structs11SceneCameraE>
  50935c:	e1a00005 	mov	r0, r5
  509360:	e5943048 	ldr	r3, [r4, #72]
  509364:	e1a0e00f 	mov	lr, pc
  509368:	e593f03c 	ldr	pc, [r3, #60]
  50936c:	e1a00005 	mov	r0, r5
  509370:	e8bd8070 	pop	{r4, r5, r6, pc}
