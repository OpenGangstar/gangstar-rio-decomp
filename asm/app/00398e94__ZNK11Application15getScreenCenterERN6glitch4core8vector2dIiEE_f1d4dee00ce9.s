/* _ZNK11Application15getScreenCenterERN6glitch4core8vector2dIiEE
 * Application::getScreenCenter(glitch::core::vector2d<int>&) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 15323
 * Address: 0x00398e94  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:Application; source candidate from embedded path
 * Source file candidate: Application.cpp
 * Section: .text
 * Alias symbol indices: 15323
 * Status: analysis listing
 */

00398e94 <_ZNK11Application15getScreenCenterERN6glitch4core8vector2dIiEE>:
  398e94:	e92d4010 	push	{r4, lr}
  398e98:	e24dd008 	sub	sp, sp, #8	; 0x8
  398e9c:	e1a04001 	mov	r4, r1
  398ea0:	e1a0200d 	mov	r2, sp
  398ea4:	e28d1004 	add	r1, sp, #4	; 0x4
  398ea8:	ebffffee 	bl	398e68 <_ZNK11Application19GetScreenDimensionsERiS0_>
  398eac:	e89d000c 	ldm	sp, {r2, r3}
  398eb0:	e1a030c3 	asr	r3, r3, #1
  398eb4:	e5843000 	str	r3, [r4]
  398eb8:	e1a020c2 	asr	r2, r2, #1
  398ebc:	e5842004 	str	r2, [r4, #4]
  398ec0:	e28dd008 	add	sp, sp, #8	; 0x8
  398ec4:	e8bd8010 	pop	{r4, pc}
