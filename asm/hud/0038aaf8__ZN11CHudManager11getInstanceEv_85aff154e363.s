/* _ZN11CHudManager11getInstanceEv
 * CHudManager::getInstance()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 256
 * Address: 0x0038aaf8  Size: 0x88
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CHudManager; source candidate from embedded path
 * Source file candidate: CHudManager.cpp
 * Section: .text
 * Alias symbol indices: 256
 * Status: analysis listing
 */

0038aaf8 <_ZN11CHudManager11getInstanceEv>:
  38aaf8:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  38aafc:	e59f4068 	ldr	r4, [pc, #104]	; 38ab6c <_ZN11CHudManager11getInstanceEv+0x74>
  38ab00:	e59f3068 	ldr	r3, [pc, #104]	; 38ab70 <_ZN11CHudManager11getInstanceEv+0x78>
  38ab04:	e08f4004 	add	r4, pc, r4
  38ab08:	e7946003 	ldr	r6, [r4, r3]
  38ab0c:	e5963000 	ldr	r3, [r6]
  38ab10:	e3130001 	tst	r3, #1	; 0x1
  38ab14:	0a000002 	beq	38ab24 <_ZN11CHudManager11getInstanceEv+0x2c>
  38ab18:	e59f5054 	ldr	r5, [pc, #84]	; 38ab74 <_ZN11CHudManager11getInstanceEv+0x7c>
  38ab1c:	e7940005 	ldr	r0, [r4, r5]
  38ab20:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  38ab24:	e1a00006 	mov	r0, r6
  38ab28:	ebff98e2 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  38ab2c:	e3500000 	cmp	r0, #0	; 0x0
  38ab30:	0afffff8 	beq	38ab18 <_ZN11CHudManager11getInstanceEv+0x20>
  38ab34:	e59f5038 	ldr	r5, [pc, #56]	; 38ab74 <_ZN11CHudManager11getInstanceEv+0x7c>
  38ab38:	e7947005 	ldr	r7, [r4, r5]
  38ab3c:	e1a00007 	mov	r0, r7
  38ab40:	eb0255ec 	bl	4202f8 <_ZN11CHudManagerC1Ev>
  38ab44:	e1a00006 	mov	r0, r6
  38ab48:	ebff9988 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  38ab4c:	e59f3024 	ldr	r3, [pc, #36]	; 38ab78 <_ZN11CHudManager11getInstanceEv+0x80>
  38ab50:	e1a00007 	mov	r0, r7
  38ab54:	e7941003 	ldr	r1, [r4, r3]
  38ab58:	e59f301c 	ldr	r3, [pc, #28]	; 38ab7c <_ZN11CHudManager11getInstanceEv+0x84>
  38ab5c:	e7942003 	ldr	r2, [r4, r3]
  38ab60:	ebff97ae 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  38ab64:	e7940005 	ldr	r0, [r4, r5]
  38ab68:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  38ab6c:	00afa9a0 	.word	0x00afa9a0
  38ab70:	00002200 	.word	0x00002200
  38ab74:	00002558 	.word	0x00002558
  38ab78:	00002714 	.word	0x00002714
  38ab7c:	00001838 	.word	0x00001838
