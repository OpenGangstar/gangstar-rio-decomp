/* _ZNK13CameraManager14isActiveCameraEi
 * CameraManager::isActiveCamera(int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 27624
 * Address: 0x005021b0  Size: 0xf4
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:CameraManager; source candidate from embedded path
 * Source file candidate: CameraManager.cpp
 * Section: .text
 * Alias symbol indices: 27624
 * Status: analysis listing
 */

005021b0 <_ZNK13CameraManager14isActiveCameraEi>:
  5021b0:	e3510007 	cmp	r1, #7	; 0x7
  5021b4:	908ff101 	addls	pc, pc, r1, lsl #2
  5021b8:	ea00000d 	b	5021f4 <_ZNK13CameraManager14isActiveCameraEi+0x44>
  5021bc:	ea00000e 	b	5021fc <_ZNK13CameraManager14isActiveCameraEi+0x4c>
  5021c0:	ea000013 	b	502214 <_ZNK13CameraManager14isActiveCameraEi+0x64>
  5021c4:	ea000018 	b	50222c <_ZNK13CameraManager14isActiveCameraEi+0x7c>
  5021c8:	ea00001d 	b	502244 <_ZNK13CameraManager14isActiveCameraEi+0x94>
  5021cc:	ea000022 	b	50225c <_ZNK13CameraManager14isActiveCameraEi+0xac>
  5021d0:	ea000027 	b	502274 <_ZNK13CameraManager14isActiveCameraEi+0xc4>
  5021d4:	ea00002c 	b	50228c <_ZNK13CameraManager14isActiveCameraEi+0xdc>
  5021d8:	eaffffff 	b	5021dc <_ZNK13CameraManager14isActiveCameraEi+0x2c>
  5021dc:	e5903018 	ldr	r3, [r0, #24]
  5021e0:	e590001c 	ldr	r0, [r0, #28]
  5021e4:	e1500003 	cmp	r0, r3
  5021e8:	13a00000 	movne	r0, #0	; 0x0
  5021ec:	03a00001 	moveq	r0, #1	; 0x1
  5021f0:	e12fff1e 	bx	lr
  5021f4:	e3a00000 	mov	r0, #0	; 0x0
  5021f8:	e12fff1e 	bx	lr
  5021fc:	e590300c 	ldr	r3, [r0, #12]
  502200:	e590001c 	ldr	r0, [r0, #28]
  502204:	e1500003 	cmp	r0, r3
  502208:	13a00000 	movne	r0, #0	; 0x0
  50220c:	03a00001 	moveq	r0, #1	; 0x1
  502210:	e12fff1e 	bx	lr
  502214:	e5903010 	ldr	r3, [r0, #16]
  502218:	e590001c 	ldr	r0, [r0, #28]
  50221c:	e1500003 	cmp	r0, r3
  502220:	13a00000 	movne	r0, #0	; 0x0
  502224:	03a00001 	moveq	r0, #1	; 0x1
  502228:	e12fff1e 	bx	lr
  50222c:	e5903014 	ldr	r3, [r0, #20]
  502230:	e590001c 	ldr	r0, [r0, #28]
  502234:	e1500003 	cmp	r0, r3
  502238:	13a00000 	movne	r0, #0	; 0x0
  50223c:	03a00001 	moveq	r0, #1	; 0x1
  502240:	e12fff1e 	bx	lr
  502244:	e5903028 	ldr	r3, [r0, #40]
  502248:	e590001c 	ldr	r0, [r0, #28]
  50224c:	e1500003 	cmp	r0, r3
  502250:	13a00000 	movne	r0, #0	; 0x0
  502254:	03a00001 	moveq	r0, #1	; 0x1
  502258:	e12fff1e 	bx	lr
  50225c:	e5903020 	ldr	r3, [r0, #32]
  502260:	e590001c 	ldr	r0, [r0, #28]
  502264:	e1500003 	cmp	r0, r3
  502268:	13a00000 	movne	r0, #0	; 0x0
  50226c:	03a00001 	moveq	r0, #1	; 0x1
  502270:	e12fff1e 	bx	lr
  502274:	e5903024 	ldr	r3, [r0, #36]
  502278:	e590001c 	ldr	r0, [r0, #28]
  50227c:	e1500003 	cmp	r0, r3
  502280:	13a00000 	movne	r0, #0	; 0x0
  502284:	03a00001 	moveq	r0, #1	; 0x1
  502288:	e12fff1e 	bx	lr
  50228c:	e590302c 	ldr	r3, [r0, #44]
  502290:	e590001c 	ldr	r0, [r0, #28]
  502294:	e1500003 	cmp	r0, r3
  502298:	13a00000 	movne	r0, #0	; 0x0
  50229c:	03a00001 	moveq	r0, #1	; 0x1
  5022a0:	e12fff1e 	bx	lr
