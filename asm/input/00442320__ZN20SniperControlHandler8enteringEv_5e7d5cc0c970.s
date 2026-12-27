/* _ZN20SniperControlHandler8enteringEv
 * SniperControlHandler::entering()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29713
 * Address: 0x00442320  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:SniperControlHandler
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 29713
 * Status: analysis listing
 */

00442320 <_ZN20SniperControlHandler8enteringEv>:
  442320:	e92d4010 	push	{r4, lr}
  442324:	eb02fc9e 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  442328:	e3a01004 	mov	r1, #4	; 0x4
  44232c:	eb02ff9f 	bl	5021b0 <_ZNK13CameraManager14isActiveCameraEi>
  442330:	e2504000 	subs	r4, r0, #0	; 0x0
  442334:	0a000002 	beq	442344 <_ZN20SniperControlHandler8enteringEv+0x24>
  442338:	eb02fc99 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  44233c:	e8bd4010 	pop	{r4, lr}
  442340:	ea02ffd9 	b	5022ac <_ZNK13CameraManager10hasEnteredEv>
  442344:	e59f0024 	ldr	r0, [pc, #36]	; 442370 <_ZN20SniperControlHandler8enteringEv+0x50>
  442348:	e3073af4 	movw	r3, #31476	; 0x7af4
  44234c:	e3403001 	movt	r3, #1	; 0x1
  442350:	e1a01004 	mov	r1, r4
  442354:	e79f0000 	ldr	r0, [pc, r0]
  442358:	e3a02001 	mov	r2, #1	; 0x1
  44235c:	e5900000 	ldr	r0, [r0]
  442360:	e7900003 	ldr	r0, [r0, r3]
  442364:	ebffefde 	bl	43e2e4 <_ZN15CControlManager11exitSnipingEbb>
  442368:	e1a00004 	mov	r0, r4
  44236c:	e8bd8010 	pop	{r4, pc}
  442370:	00a47930 	.word	0x00a47930
