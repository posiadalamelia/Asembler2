#include <stdio.h>

extern float _oblicz(float x); /* external function declaration */

float oblicz(float x); /* function prototype */

int main()
{
	float x;
	int d;
	
		while(1)
		{
			printf("Podaj wykladnik 'x' z zakresu liczb rzeczywistych, tak aby uzyskac e^x.\n");
			printf("x=");
			if (scanf("%f", &x) == 1) // sprawdzenie czy x jest zmiennoprzecinkowy
			{
                	while(1)
                	{
                		printf("Podaj, z jaka dokladnoscia calkowitoliczbowa 'd' z zakresu <0;6> chcesz uzyskac wynik.\n");
		               printf("d=");
					
					if (scanf("%d", &d) == 1) // sprawdzenie czy d jest calkowitoliczbowy
		               {
						if (d >= 0 && d <= 6)	// sprawdzenie czy d jest z poprawnego zakresu
						{
							printf("    Podane 'd' jest z poprawnego zakresu.\n");
							printf("Wynik to: %.*f\n ",d,oblicz(x));
							return 0;
						}
						else
			               {
			               	printf("    Podane 'd' jest z niepoprawnego zakresu.\n");
			               	while (getchar() != '\n');
			                    continue;
			               }
					}
					else
					{
						printf("	Podane 'd' nie jest calkowitoliczbowe!\n");
						while (getchar() != '\n');
						continue;
					}
				}
			}
			else
		     {
		          printf("    Podany 'x' nie jest zmiennoprzecinkowy!\n");
		          while (getchar() != '\n');
		          continue;
			}
		}
     return 0;      
}
		


     



