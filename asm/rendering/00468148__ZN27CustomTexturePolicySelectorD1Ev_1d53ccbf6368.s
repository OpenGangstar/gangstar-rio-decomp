/* _ZN27CustomTexturePolicySelectorD1Ev
 * CustomTexturePolicySelector::~CustomTexturePolicySelector()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2645
 * Address: 0x00468148  Size: 0x4c
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CustomTexturePolicySelector
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 2645
 * Status: analysis listing
 */

00468148 <_ZN27CustomTexturePolicySelectorD1Ev>:
  468148:	e59f203c 	ldr	r2, [pc, #60]	; 46818c <_ZN27CustomTexturePolicySelectorD1Ev+0x44>
  46814c:	e59f103c 	ldr	r1, [pc, #60]	; 468190 <_ZN27CustomTexturePolicySelectorD1Ev+0x48>
  468150:	e92d4010 	push	{r4, lr}
  468154:	e08f2002 	add	r2, pc, r2
  468158:	e5903004 	ldr	r3, [r0, #4]
  46815c:	e1a04000 	mov	r4, r0
  468160:	e7921001 	ldr	r1, [r2, r1]
  468164:	e3530000 	cmp	r3, #0	; 0x0
  468168:	e2811008 	add	r1, r1, #8	; 0x8
  46816c:	e5801000 	str	r1, [r0]
  468170:	0a000003 	beq	468184 <_ZN27CustomTexturePolicySelectorD1Ev+0x3c>
  468174:	e1a00003 	mov	r0, r3
  468178:	e5933000 	ldr	r3, [r3]
  46817c:	e1a0e00f 	mov	lr, pc
  468180:	e593f004 	ldr	pc, [r3, #4]
  468184:	e1a00004 	mov	r0, r4
  468188:	e8bd8010 	pop	{r4, pc}
  46818c:	00a1d350 	.word	0x00a1d350
  468190:	00004248 	.word	0x00004248
