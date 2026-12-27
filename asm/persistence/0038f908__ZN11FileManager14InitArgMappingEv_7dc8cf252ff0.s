/* _ZN11FileManager14InitArgMappingEv
 * FileManager::InitArgMapping()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13256
 * Address: 0x0038f908  Size: 0x40
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:FileManager; source candidate from embedded path
 * Source file candidate: FileManager.cpp
 * Section: .text
 * Alias symbol indices: 13256
 * Status: analysis listing
 */

0038f908 <_ZN11FileManager14InitArgMappingEv>:
  38f908:	e59f1030 	ldr	r1, [pc, #48]	; 38f940 <_ZN11FileManager14InitArgMappingEv+0x38>
  38f90c:	e3a03001 	mov	r3, #1	; 0x1
  38f910:	e92d4010 	push	{r4, lr}
  38f914:	e3a02035 	mov	r2, #53	; 0x35
  38f918:	e08f1001 	add	r1, pc, r1
  38f91c:	e3a0000c 	mov	r0, #12	; 0xc
  38f920:	ebfff261 	bl	38c2ac <_Z11CustomAllocjPKcii>
  38f924:	e3a01001 	mov	r1, #1	; 0x1
  38f928:	e1a04000 	mov	r4, r0
  38f92c:	eb0000a1 	bl	38fbb8 <_ZN11FileManagerC1Eb>
  38f930:	e59f300c 	ldr	r3, [pc, #12]	; 38f944 <_ZN11FileManager14InitArgMappingEv+0x3c>
  38f934:	e79f3003 	ldr	r3, [pc, r3]
  38f938:	e5834000 	str	r4, [r3]
  38f93c:	e8bd8010 	pop	{r4, pc}
  38f940:	0099a59c 	.word	0x0099a59c
  38f944:	00af93c0 	.word	0x00af93c0
