/* _ZN12ILevelObject2isI6PlayerEEbv
 * bool ILevelObject::is<Player>()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8028
 * Address: 0x003f7a08  Size: 0x6c
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:ILevelObject
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 8028
 * Status: analysis listing
 */

003f7a08 <_ZN12ILevelObject2isI6PlayerEEbv>:
  3f7a08:	e92d4010 	push	{r4, lr}
  3f7a0c:	e2503000 	subs	r3, r0, #0	; 0x0
  3f7a10:	e59f4054 	ldr	r4, [pc, #84]	; 3f7a6c <_ZN12ILevelObject2isI6PlayerEEbv+0x64>
  3f7a14:	e08f4004 	add	r4, pc, r4
  3f7a18:	0a00000f 	beq	3f7a5c <_ZN12ILevelObject2isI6PlayerEEbv+0x54>
  3f7a1c:	e5933000 	ldr	r3, [r3]
  3f7a20:	e1a0e00f 	mov	lr, pc
  3f7a24:	e593f000 	ldr	pc, [r3]
  3f7a28:	e3500000 	cmp	r0, #0	; 0x0
  3f7a2c:	0a00000a 	beq	3f7a5c <_ZN12ILevelObject2isI6PlayerEEbv+0x54>
  3f7a30:	e59f2038 	ldr	r2, [pc, #56]	; 3f7a70 <_ZN12ILevelObject2isI6PlayerEEbv+0x68>
  3f7a34:	e7943002 	ldr	r3, [r4, r2]
  3f7a38:	e1500003 	cmp	r0, r3
  3f7a3c:	1a000003 	bne	3f7a50 <_ZN12ILevelObject2isI6PlayerEEbv+0x48>
  3f7a40:	ea000007 	b	3f7a64 <_ZN12ILevelObject2isI6PlayerEEbv+0x5c>
  3f7a44:	e7943002 	ldr	r3, [r4, r2]
  3f7a48:	e1500003 	cmp	r0, r3
  3f7a4c:	0a000004 	beq	3f7a64 <_ZN12ILevelObject2isI6PlayerEEbv+0x5c>
  3f7a50:	e5900004 	ldr	r0, [r0, #4]
  3f7a54:	e3500000 	cmp	r0, #0	; 0x0
  3f7a58:	1afffff9 	bne	3f7a44 <_ZN12ILevelObject2isI6PlayerEEbv+0x3c>
  3f7a5c:	e3a00000 	mov	r0, #0	; 0x0
  3f7a60:	e8bd8010 	pop	{r4, pc}
  3f7a64:	e3a00001 	mov	r0, #1	; 0x1
  3f7a68:	e8bd8010 	pop	{r4, pc}
  3f7a6c:	00a8da90 	.word	0x00a8da90
  3f7a70:	00001638 	.word	0x00001638
