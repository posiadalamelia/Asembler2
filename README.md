# Projekt – Obliczanie e^x (C + Asembler)

## Opis projektu

Projekt składa się z programu w języku C i funkcji w asemblerze NASM, który oblicza wartość funkcji wykładniczej \( e^x \) dla podanego przez użytkownika argumentu `x`.  

Program pozwala użytkownikowi określić także dokładność wyniku w liczbie miejsc po przecinku (0–6). Funkcja `_oblicz` w asemblerze korzysta z instrukcji FPU do obliczenia wartości `e^x` za pomocą transformacji logarytmu i funkcji potęgi.

## Technologie

- Język C (kompilacja w trybie 32-bitowym)  
- NASM (x86, instrukcje FPU)  
- Kompilator: GCC 
- Emulator / środowisko: DOSBox lub natywne Linux/Windows (32-bit)  

## Działanie programu

1. Program prosi użytkownika o podanie liczby rzeczywistej `x` – wykładnika funkcji `e^x`.  
2. Następnie użytkownik wybiera dokładność `d` w zakresie od 0 do 6.  
3. Program sprawdza poprawność wprowadzonych danych:  
   - `x` musi być liczbą zmiennoprzecinkową  
   - `d` musi być liczbą całkowitą w przedziale 0–6  
4. Funkcja `_oblicz` w asemblerze oblicza `e^x` za pomocą FPU:  
   - przekształca `x` do logarytmu w bazie 2  
   - podnosi mantysę do potęgi 2 przy użyciu `f2xm1`  
   - skaluje wynik, aby uzyskać faktyczną wartość `e^x`  
5. Wynik jest wyświetlany z dokładnością `d` miejsc po przecinku.  

## Obsługa błędów

Program wykrywa i obsługuje:

- Nieprawidłowy format liczby `x`  
- Nieprawidłowy format liczby całkowitej `d`  
- Liczbę `d` spoza zakresu 0–6  

W przypadku błędu program informuje użytkownika i prosi o ponowne wprowadzenie danych.  

## Kompilacja i uruchomienie

### Kompilacja (Linux / Windows 32-bit)

```bash
nasm -f elf32 projekt.asm -o oblicz.o
gcc -m32 projekt.c oblicz.o -o oblicz
```

### Uruchomienie
```
./oblicz
```

