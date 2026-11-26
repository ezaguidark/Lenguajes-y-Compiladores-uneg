#include <iostream>
#include <string>

using namespace std;

const int tamano_pila = 20;

bool validarDelimitadores(const string& formula) {

    char pila[tamano_pila];
    int tope = -1;

    for (char caracter : formula) {

        if (caracter == '(' || caracter == '[' || caracter == '{') {

            if (tope == tamano_pila - 1) {
                cout << "Error: la pila esta llena." << endl;
                return false;
            }

            pila[++tope] = caracter;

            cout << "Apilando: " << caracter << endl;
        }

        else if (caracter == ')' || caracter == ']' || caracter == '}') {

            if (tope == -1) {
                cout << "Error: cierre sin apertura previa." << endl;
                return false;
            }

            char aperturaEsperada;

            if (caracter == ')')
                aperturaEsperada = '(';
            else if (caracter == ']')
                aperturaEsperada = '[';
            else
                aperturaEsperada = '{';

            if (pila[tope] != aperturaEsperada) {
                cout << "Error: delimitadores incompatibles." << endl;
                return false;
            }

            cout << "Emparejado: " << pila[tope]
                 << " con " << caracter << endl;

            tope--;
        }
    }

    // Al finalizar, la pila debe estar vacia
    return tope == -1;
}

int main() {

    string formula = "2*[(5+2)-(4-7) {5*3}]";

    if (validarDelimitadores(formula)) {
        cout << "\nTodos los delimitadores estan emparejados."
             << endl;
    }
    else {
        cout << "\nLa expresion no esta balanceada."
             << endl;
    }

    return 0;
}