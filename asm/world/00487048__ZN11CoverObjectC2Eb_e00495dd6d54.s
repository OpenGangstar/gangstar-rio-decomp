/* _ZN11CoverObjectC2Eb
 * CoverObject::CoverObject(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 27091
 * Address: 0x00487048  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:CoverObject; source candidate from embedded path
 * Source file candidate: CoverObject.cpp
 * Section: .text
 * Alias symbol indices: 27091
 * Status: analysis listing
 */

00487048 <_ZN11CoverObjectC2Eb>:
  487048:	e92d4070 	push	{r4, r5, r6, lr}
  48704c:	e59f5030 	ldr	r5, [pc, #48]	; 487084 <_ZN11CoverObjectC2Eb+0x3c>
  487050:	e1a04000 	mov	r4, r0
  487054:	ebfd0de4 	bl	3ca7ec <_ZN11LevelObjectC2Eb>
  487058:	e59f3028 	ldr	r3, [pc, #40]	; 487088 <_ZN11CoverObjectC2Eb+0x40>
  48705c:	e08f5005 	add	r5, pc, r5
  487060:	e3a02000 	mov	r2, #0	; 0x0
  487064:	e1a00004 	mov	r0, r4
  487068:	e584206c 	str	r2, [r4, #108]
  48706c:	e7953003 	ldr	r3, [r5, r3]
  487070:	e2832f45 	add	r2, r3, #276	; 0x114
  487074:	e2833008 	add	r3, r3, #8	; 0x8
  487078:	e5842004 	str	r2, [r4, #4]
  48707c:	e5843000 	str	r3, [r4]
  487080:	e8bd8070 	pop	{r4, r5, r6, pc}
  487084:	009fe448 	.word	0x009fe448
  487088:	00003148 	.word	0x00003148
