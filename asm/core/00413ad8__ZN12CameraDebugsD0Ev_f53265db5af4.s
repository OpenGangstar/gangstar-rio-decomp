/* _ZN12CameraDebugsD0Ev
 * CameraDebugs::~CameraDebugs()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 325
 * Address: 0x00413ad8  Size: 0x3c
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:CameraDebugs
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 325
 * Status: analysis listing
 */

00413ad8 <_ZN12CameraDebugsD0Ev>:
  413ad8:	e59f302c 	ldr	r3, [pc, #44]	; 413b0c <_ZN12CameraDebugsD0Ev+0x34>
  413adc:	e59f202c 	ldr	r2, [pc, #44]	; 413b10 <_ZN12CameraDebugsD0Ev+0x38>
  413ae0:	e08f3003 	add	r3, pc, r3
  413ae4:	e92d4010 	push	{r4, lr}
  413ae8:	e7932002 	ldr	r2, [r3, r2]
  413aec:	e1a04000 	mov	r4, r0
  413af0:	e2822008 	add	r2, r2, #8	; 0x8
  413af4:	e5802000 	str	r2, [r0]
  413af8:	eb13ebf5 	bl	90ead4 <_ZN3glf8debugger9TweakableD2Ev>
  413afc:	e1a00004 	mov	r0, r4
  413b00:	ebfde2d7 	bl	38c664 <_ZdlPv>
  413b04:	e1a00004 	mov	r0, r4
  413b08:	e8bd8010 	pop	{r4, pc}
  413b0c:	00a719c4 	.word	0x00a719c4
  413b10:	00003e54 	.word	0x00003e54
