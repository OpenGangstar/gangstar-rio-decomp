/* _ZNK11Application21GetScreenScaleFactorsERfS0_
 * Application::GetScreenScaleFactors(float&, float&) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29114
 * Address: 0x00398a34  Size: 0x30
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:Application; source candidate from embedded path
 * Source file candidate: Application.cpp
 * Section: .text
 * Alias symbol indices: 29114
 * Status: analysis listing
 */

00398a34 <_ZNK11Application21GetScreenScaleFactorsERfS0_>:
  398a34:	e92d4030 	push	{r4, r5, lr}
  398a38:	e24dd00c 	sub	sp, sp, #12	; 0xc
  398a3c:	e1a05001 	mov	r5, r1
  398a40:	e1a04002 	mov	r4, r2
  398a44:	e28d1004 	add	r1, sp, #4	; 0x4
  398a48:	e1a0200d 	mov	r2, sp
  398a4c:	eb000105 	bl	398e68 <_ZNK11Application19GetScreenDimensionsERiS0_>
  398a50:	eef77a00 	fconsts	s15, #112
  398a54:	edc57a00 	fsts	s15, [r5]
  398a58:	edc47a00 	fsts	s15, [r4]
  398a5c:	e28dd00c 	add	sp, sp, #12	; 0xc
  398a60:	e8bd8030 	pop	{r4, r5, pc}
