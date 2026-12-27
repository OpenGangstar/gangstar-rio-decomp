/* _ZN11FileManager4InitEv
 * FileManager::Init()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 15794
 * Address: 0x0038f8c8  Size: 0x40
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:FileManager; source candidate from embedded path
 * Source file candidate: FileManager.cpp
 * Section: .text
 * Alias symbol indices: 15794
 * Status: analysis listing
 */

0038f8c8 <_ZN11FileManager4InitEv>:
  38f8c8:	e59f1030 	ldr	r1, [pc, #48]	; 38f900 <_ZN11FileManager4InitEv+0x38>
  38f8cc:	e3a03001 	mov	r3, #1	; 0x1
  38f8d0:	e92d4010 	push	{r4, lr}
  38f8d4:	e3a02030 	mov	r2, #48	; 0x30
  38f8d8:	e08f1001 	add	r1, pc, r1
  38f8dc:	e3a0000c 	mov	r0, #12	; 0xc
  38f8e0:	ebfff271 	bl	38c2ac <_Z11CustomAllocjPKcii>
  38f8e4:	e3a01000 	mov	r1, #0	; 0x0
  38f8e8:	e1a04000 	mov	r4, r0
  38f8ec:	eb0000b1 	bl	38fbb8 <_ZN11FileManagerC1Eb>
  38f8f0:	e59f300c 	ldr	r3, [pc, #12]	; 38f904 <_ZN11FileManager4InitEv+0x3c>
  38f8f4:	e79f3003 	ldr	r3, [pc, r3]
  38f8f8:	e5834000 	str	r4, [r3]
  38f8fc:	e8bd8010 	pop	{r4, pc}
  38f900:	0099a5dc 	.word	0x0099a5dc
  38f904:	00af9400 	.word	0x00af9400
