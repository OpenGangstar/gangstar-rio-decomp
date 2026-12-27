/* _ZN18WantedLevelManager11getInstanceEv
 * WantedLevelManager::getInstance()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28886
 * Address: 0x00390f64  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:WantedLevelManager; source candidate from embedded path
 * Source file candidate: WantedLevelManager.cpp
 * Section: .text
 * Alias symbol indices: 28886
 * Status: analysis listing
 */

00390f64 <_ZN18WantedLevelManager11getInstanceEv>:
  390f64:	e59f3044 	ldr	r3, [pc, #68]	; 390fb0 <_ZN18WantedLevelManager11getInstanceEv+0x4c>
  390f68:	e92d4070 	push	{r4, r5, r6, lr}
  390f6c:	e79f4003 	ldr	r4, [pc, r3]
  390f70:	e5945000 	ldr	r5, [r4]
  390f74:	e3550000 	cmp	r5, #0	; 0x0
  390f78:	0a000001 	beq	390f84 <_ZN18WantedLevelManager11getInstanceEv+0x20>
  390f7c:	e1a00005 	mov	r0, r5
  390f80:	e8bd8070 	pop	{r4, r5, r6, pc}
  390f84:	e59f1028 	ldr	r1, [pc, #40]	; 390fb4 <_ZN18WantedLevelManager11getInstanceEv+0x50>
  390f88:	e3a02085 	mov	r2, #133	; 0x85
  390f8c:	e3a03001 	mov	r3, #1	; 0x1
  390f90:	e3a00080 	mov	r0, #128	; 0x80
  390f94:	e08f1001 	add	r1, pc, r1
  390f98:	ebffecc3 	bl	38c2ac <_Z11CustomAllocjPKcii>
  390f9c:	e1a05000 	mov	r5, r0
  390fa0:	eb02ffba 	bl	450e90 <_ZN18WantedLevelManagerC1Ev>
  390fa4:	e5845000 	str	r5, [r4]
  390fa8:	e1a00005 	mov	r0, r5
  390fac:	e8bd8070 	pop	{r4, r5, r6, pc}
  390fb0:	00af718c 	.word	0x00af718c
  390fb4:	00998fd0 	.word	0x00998fd0
