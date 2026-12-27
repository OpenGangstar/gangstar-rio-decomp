/* _ZN6Player15setLastKillTimeEv
 * Player::setLastKillTime()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12562
 * Address: 0x004b9758  Size: 0x78
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player; source candidate from embedded path
 * Source file candidate: Player.cpp
 * Section: .text
 * Alias symbol indices: 12562
 * Status: analysis listing
 */

004b9758 <_ZN6Player15setLastKillTimeEv>:
  4b9758:	e59f206c 	ldr	r2, [pc, #108]	; 4b97cc <_ZN6Player15setLastKillTimeEv+0x74>
  4b975c:	e3073abc 	movw	r3, #31420	; 0x7abc
  4b9760:	e92d4010 	push	{r4, lr}
  4b9764:	e79f2002 	ldr	r2, [pc, r2]
  4b9768:	e3403001 	movt	r3, #1	; 0x1
  4b976c:	e1a04000 	mov	r4, r0
  4b9770:	e5922000 	ldr	r2, [r2]
  4b9774:	e7923003 	ldr	r3, [r2, r3]
  4b9778:	e593301c 	ldr	r3, [r3, #28]
  4b977c:	e1a00003 	mov	r0, r3
  4b9780:	e5933000 	ldr	r3, [r3]
  4b9784:	e1a0e00f 	mov	lr, pc
  4b9788:	e593f00c 	ldr	pc, [r3, #12]
  4b978c:	e5942b48 	ldr	r2, [r4, #2888]
  4b9790:	e5943b4c 	ldr	r3, [r4, #2892]
  4b9794:	e0622000 	rsb	r2, r2, r0
  4b9798:	e1520003 	cmp	r2, r3
  4b979c:	9a000005 	bls	4b97b8 <_ZN6Player15setLastKillTimeEv+0x60>
  4b97a0:	e5943b50 	ldr	r3, [r4, #2896]
  4b97a4:	e5840b48 	str	r0, [r4, #2888]
  4b97a8:	e3530001 	cmp	r3, #1	; 0x1
  4b97ac:	13a03001 	movne	r3, #1	; 0x1
  4b97b0:	15843b50 	strne	r3, [r4, #2896]
  4b97b4:	e8bd8010 	pop	{r4, pc}
  4b97b8:	e5943b50 	ldr	r3, [r4, #2896]
  4b97bc:	e5840b48 	str	r0, [r4, #2888]
  4b97c0:	e2833001 	add	r3, r3, #1	; 0x1
  4b97c4:	e5843b50 	str	r3, [r4, #2896]
  4b97c8:	e8bd8010 	pop	{r4, pc}
  4b97cc:	009d0520 	.word	0x009d0520
