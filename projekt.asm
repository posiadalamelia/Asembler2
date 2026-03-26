section .text use32

global	_oblicz

_oblicz:

	%idefine	x	[ebp+8]

		push	ebp
		mov	ebp, esp

		finit
		
		fld dword x				; st0 = x
		fldl2e 					; st0 = log2(e)		st1 = x
		fmulp st1, st0	 		; st0 = x * log2(e) = log2(e^x)
		fld st0					; st0 = log2(e^x)	st1 = log2(e^x)
		frndint 				; st0 = trunc(log2(e^x))	st1 = log2(e^x)
		fsub st1, st0			; st0 = trunc(log2(e^x))	st1 = log2(e^x)-trunc(log2(e^x))
		fxch 					; st0 = log2(e^x)-trunc(log2(e^x))	st1 = trunc(log2(e^x))
		f2xm1 					; st0 = 2 ^ (log2(e^x)-trunc(log2(e^x)))-1	st1 = trunc(log2(e^x)) ## tutaj podnosimy mantyse do potegi 2
		fld1 					; st0 = 1	st1 = 2 ^ (log2(e^x)-trunc(log2(e^x)))-1	st2 = trunc(log2(e^x))
		faddp st1, st0			; st0 = 2 ^ (log2(e^x)-trunc(log2(e^x))) st1 = trunc(log2(e^x))
		fscale 					; st0 = 2 ^ trunc(log2(e^x)) * 2 ^ (log2(e^x)-trunc(log2(e^x))) = 2 ^ (log2(e^x)) = e^x
		
		jmp koniec
		koniec:
			fxch st0
			leave				
			ret
			
		; obchodzimy instrukcje f2xm1 ktora jako argumenty przyjmuje liczby z zakresu od -1 do 1 