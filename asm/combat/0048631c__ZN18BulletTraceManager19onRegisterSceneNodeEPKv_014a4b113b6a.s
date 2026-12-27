/* _ZN18BulletTraceManager19onRegisterSceneNodeEPKv
 * BulletTraceManager::onRegisterSceneNode(void const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12445
 * Address: 0x0048631c  Size: 0x60
 * Instruction mode: ARM
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:BulletTraceManager; source candidate from embedded path
 * Source file candidate: BulletTraceManager.cpp
 * Section: .text
 * Alias symbol indices: 12445
 * Status: analysis listing
 */

0048631c <_ZN18BulletTraceManager19onRegisterSceneNodeEPKv>:
  48631c:	e92d4010 	push	{r4, lr}
  486320:	e59032e8 	ldr	r3, [r0, #744]
  486324:	e24dd010 	sub	sp, sp, #16	; 0x10
  486328:	e3530000 	cmp	r3, #0	; 0x0
  48632c:	da00000f 	ble	486370 <_ZN18BulletTraceManager19onRegisterSceneNodeEPKv+0x54>
  486330:	e59030f0 	ldr	r3, [r0, #240]
  486334:	e3a0e000 	mov	lr, #0	; 0x0
  486338:	e3a04008 	mov	r4, #8	; 0x8
  48633c:	e1a01000 	mov	r1, r0
  486340:	e1a0200e 	mov	r2, lr
  486344:	e593c02c 	ldr	ip, [r3, #44]
  486348:	e2803fbb 	add	r3, r0, #748	; 0x2ec
  48634c:	e1a0000c 	mov	r0, ip
  486350:	e59cc000 	ldr	ip, [ip]
  486354:	e58d4004 	str	r4, [sp, #4]
  486358:	e3e04102 	mvn	r4, #-2147483648	; 0x80000000
  48635c:	e58de000 	str	lr, [sp]
  486360:	e58d400c 	str	r4, [sp, #12]
  486364:	e58de008 	str	lr, [sp, #8]
  486368:	e1a0e00f 	mov	lr, pc
  48636c:	e59cf008 	ldr	pc, [ip, #8]
  486370:	e3a00001 	mov	r0, #1	; 0x1
  486374:	e28dd010 	add	sp, sp, #16	; 0x10
  486378:	e8bd8010 	pop	{r4, pc}
