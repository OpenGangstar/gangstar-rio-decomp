/* _ZNK7Vehicle12getTireSmokeEv
 * Vehicle::getTireSmoke() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26625
 * Address: 0x00621844  Size: 0x68
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 26625
 * Status: analysis listing
 */

00621844 <_ZNK7Vehicle12getTireSmokeEv>:
  621844:	e92d4010 	push	{r4, lr}
  621848:	e1a04000 	mov	r4, r0
  62184c:	e59002dc 	ldr	r0, [r0, #732]
  621850:	e3a03002 	mov	r3, #2	; 0x2
  621854:	e59f104c 	ldr	r1, [pc, #76]	; 6218a8 <_ZNK7Vehicle12getTireSmokeEv+0x64>
  621858:	e3002d32 	movw	r2, #3378	; 0xd32
  62185c:	e1a00310 	lsl	r0, r0, r3
  621860:	e08f1001 	add	r1, pc, r1
  621864:	ebf5aa90 	bl	38c2ac <_Z11CustomAllocjPKcii>
  621868:	e59432dc 	ldr	r3, [r4, #732]
  62186c:	e3530000 	cmp	r3, #0	; 0x0
  621870:	d8bd8010 	pople	{r4, pc}
  621874:	e3a03000 	mov	r3, #0	; 0x0
  621878:	e1a01000 	mov	r1, r0
  62187c:	e1a02003 	mov	r2, r3
  621880:	e594c2e0 	ldr	ip, [r4, #736]
  621884:	e2822001 	add	r2, r2, #1	; 0x1
  621888:	e08cc003 	add	ip, ip, r3
  62188c:	e2833050 	add	r3, r3, #80	; 0x50
  621890:	e59cc004 	ldr	ip, [ip, #4]
  621894:	e481c004 	str	ip, [r1], #4
  621898:	e594c2dc 	ldr	ip, [r4, #732]
  62189c:	e15c0002 	cmp	ip, r2
  6218a0:	cafffff6 	bgt	621880 <_ZNK7Vehicle12getTireSmokeEv+0x3c>
  6218a4:	e8bd8010 	pop	{r4, pc}
  6218a8:	007339e8 	.word	0x007339e8
