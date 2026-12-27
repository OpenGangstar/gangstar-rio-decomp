/* _ZN17SceneAnimationSet22destroyColladaDatabaseEv
 * SceneAnimationSet::destroyColladaDatabase()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4561
 * Address: 0x004cee54  Size: 0x100
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:SceneAnimationSet; source candidate from embedded path
 * Source file candidate: SceneAnimationSet.cpp
 * Section: .text
 * Alias symbol indices: 4561
 * Status: analysis listing
 */

004cee54 <_ZN17SceneAnimationSet22destroyColladaDatabaseEv>:
  4cee54:	e59f30f0 	ldr	r3, [pc, #240]	; 4cef4c <_ZN17SceneAnimationSet22destroyColladaDatabaseEv+0xf8>
  4cee58:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  4cee5c:	e79f5003 	ldr	r5, [pc, r3]
  4cee60:	e24dd028 	sub	sp, sp, #40	; 0x28
  4cee64:	e59f30e4 	ldr	r3, [pc, #228]	; 4cef50 <_ZN17SceneAnimationSet22destroyColladaDatabaseEv+0xfc>
  4cee68:	e3a04000 	mov	r4, #0	; 0x0
  4cee6c:	e28d7014 	add	r7, sp, #20	; 0x14
  4cee70:	e79f6003 	ldr	r6, [pc, r3]
  4cee74:	e58d6018 	str	r6, [sp, #24]
  4cee78:	e5952000 	ldr	r2, [r5]
  4cee7c:	e1a0000d 	mov	r0, sp
  4cee80:	e5953004 	ldr	r3, [r5, #4]
  4cee84:	e1a0800d 	mov	r8, sp
  4cee88:	e58d4014 	str	r4, [sp, #20]
  4cee8c:	e88d000c 	stm	sp, {r2, r3}
  4cee90:	e58d401c 	str	r4, [sp, #28]
  4cee94:	e58d4020 	str	r4, [sp, #32]
  4cee98:	e58d4024 	str	r4, [sp, #36]
  4cee9c:	e58d4008 	str	r4, [sp, #8]
  4ceea0:	e58d400c 	str	r4, [sp, #12]
  4ceea4:	e58d4010 	str	r4, [sp, #16]
  4ceea8:	e8850050 	stm	r5, {r4, r6}
  4ceeac:	eb0b89aa 	bl	7b155c <_ZN6glitch7collada16CColladaDatabaseD1Ev>
  4ceeb0:	e1a00007 	mov	r0, r7
  4ceeb4:	eb0b89a8 	bl	7b155c <_ZN6glitch7collada16CColladaDatabaseD1Ev>
  4ceeb8:	e5952014 	ldr	r2, [r5, #20]
  4ceebc:	e5953018 	ldr	r3, [r5, #24]
  4ceec0:	e1a0000d 	mov	r0, sp
  4ceec4:	e58d4014 	str	r4, [sp, #20]
  4ceec8:	e88d000c 	stm	sp, {r2, r3}
  4ceecc:	e58d6018 	str	r6, [sp, #24]
  4ceed0:	e58d401c 	str	r4, [sp, #28]
  4ceed4:	e58d4020 	str	r4, [sp, #32]
  4ceed8:	e58d4024 	str	r4, [sp, #36]
  4ceedc:	e58d4008 	str	r4, [sp, #8]
  4ceee0:	e58d400c 	str	r4, [sp, #12]
  4ceee4:	e58d4010 	str	r4, [sp, #16]
  4ceee8:	e5854014 	str	r4, [r5, #20]
  4ceeec:	e5856018 	str	r6, [r5, #24]
  4ceef0:	eb0b8999 	bl	7b155c <_ZN6glitch7collada16CColladaDatabaseD1Ev>
  4ceef4:	e1a00007 	mov	r0, r7
  4ceef8:	eb0b8997 	bl	7b155c <_ZN6glitch7collada16CColladaDatabaseD1Ev>
  4ceefc:	e5952028 	ldr	r2, [r5, #40]
  4cef00:	e595302c 	ldr	r3, [r5, #44]
  4cef04:	e1a0000d 	mov	r0, sp
  4cef08:	e585602c 	str	r6, [r5, #44]
  4cef0c:	e58d2000 	str	r2, [sp]
  4cef10:	e5854028 	str	r4, [r5, #40]
  4cef14:	e58d3004 	str	r3, [sp, #4]
  4cef18:	e58d4014 	str	r4, [sp, #20]
  4cef1c:	e58d6018 	str	r6, [sp, #24]
  4cef20:	e58d401c 	str	r4, [sp, #28]
  4cef24:	e58d4020 	str	r4, [sp, #32]
  4cef28:	e58d4024 	str	r4, [sp, #36]
  4cef2c:	e58d4008 	str	r4, [sp, #8]
  4cef30:	e58d400c 	str	r4, [sp, #12]
  4cef34:	e58d4010 	str	r4, [sp, #16]
  4cef38:	eb0b8987 	bl	7b155c <_ZN6glitch7collada16CColladaDatabaseD1Ev>
  4cef3c:	e1a00007 	mov	r0, r7
  4cef40:	eb0b8985 	bl	7b155c <_ZN6glitch7collada16CColladaDatabaseD1Ev>
  4cef44:	e28dd028 	add	sp, sp, #40	; 0x28
  4cef48:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  4cef4c:	009b7808 	.word	0x009b7808
  4cef50:	009bac98 	.word	0x009bac98
