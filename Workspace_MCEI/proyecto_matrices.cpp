#include <iostream>
#include <vector>
#include <cmath>
#include <cstdlib>
#include <ctime>
#include <chrono>

using namespace std;

typedef vector<vector<double>> Matrix;
typedef vector<double> Vector;

int n = 50;

/* -------- GENERAR MATRIZ -------- */

Matrix generar_matriz(int n)
{
    Matrix A(n, Vector(n));

    for(int i=0;i<n;i++)
        for(int j=0;j<n;j++)
            A[i][j] = (double)rand()/RAND_MAX;

    return A;
}

/* -------- GENERAR VECTOR -------- */

Vector generar_vector(int n)
{
    Vector b(n);

    for(int i=0;i<n;i++)
        b[i] = (double)rand()/RAND_MAX;

    return b;
}

/* -------- MULTIPLICAR MATRIZ VECTOR -------- */

Vector multiplicar(Matrix A, Vector x)
{
    Vector r(n);

    for(int i=0;i<n;i++)
    {
        r[i]=0;

        for(int j=0;j<n;j++)
            r[i]+=A[i][j]*x[j];
    }

    return r;
}

/* -------- NORMA VECTOR -------- */

double norma(Vector v)
{
    double suma=0;

    for(int i=0;i<v.size();i++)
        suma+=v[i]*v[i];

    return sqrt(suma);
}

/* -------- ERROR RESIDUAL -------- */

double error_residual(Matrix A, Vector x, Vector b)
{
    Vector Ax = multiplicar(A,x);

    Vector r(n);

    for(int i=0;i<n;i++)
        r[i] = Ax[i]-b[i];

    return norma(r);
}

/* -------- GAUSS JORDAN -------- */

Vector gauss_jordan(Matrix A, Vector b)
{
    for(int k=0;k<n;k++)
    {
        double pivote = A[k][k];

        for(int j=0;j<n;j++)
            A[k][j] /= pivote;

        b[k] /= pivote;

        for(int i=0;i<n;i++)
        {
            if(i!=k)
            {
                double factor = A[i][k];

                for(int j=0;j<n;j++)
                    A[i][j] -= factor*A[k][j];

                b[i] -= factor*b[k];
            }
        }
    }

    return b;
}

/* -------- LU -------- */

Vector resolver_LU(Matrix A, Vector b)
{
    Matrix L(n, Vector(n,0));
    Matrix U(n, Vector(n,0));
    Vector y(n), x(n);

    for(int i=0;i<n;i++)
    {
        for(int k=i;k<n;k++)
        {
            double suma=0;

            for(int j=0;j<i;j++)
                suma+=L[i][j]*U[j][k];

            U[i][k]=A[i][k]-suma;
        }

        for(int k=i;k<n;k++)
        {
            if(i==k)
                L[i][i]=1;
            else
            {
                double suma=0;

                for(int j=0;j<i;j++)
                    suma+=L[k][j]*U[j][i];

                L[k][i]=(A[k][i]-suma)/U[i][i];
            }
        }
    }

    for(int i=0;i<n;i++)
    {
        double suma=0;

        for(int j=0;j<i;j++)
            suma+=L[i][j]*y[j];

        y[i]=b[i]-suma;
    }

    for(int i=n-1;i>=0;i--)
    {
        double suma=0;

        for(int j=i+1;j<n;j++)
            suma+=U[i][j]*x[j];

        x[i]=(y[i]-suma)/U[i][i];
    }

    return x;
}

/* -------- QR (Gram-Schmidt) -------- */

Vector resolver_QR(Matrix A, Vector b)
{
    Matrix Q(n, Vector(n,0));
    Matrix R(n, Vector(n,0));

    for(int j=0;j<n;j++)
    {
        Vector v(n);

        for(int i=0;i<n;i++)
            v[i]=A[i][j];

        for(int i=0;i<j;i++)
        {
            double r=0;

            for(int k=0;k<n;k++)
                r+=Q[k][i]*A[k][j];

            R[i][j]=r;

            for(int k=0;k<n;k++)
                v[k]-=r*Q[k][i];
        }

        double norm=0;

        for(int k=0;k<n;k++)
            norm+=v[k]*v[k];

        norm=sqrt(norm);

        R[j][j]=norm;

        for(int k=0;k<n;k++)
            Q[k][j]=v[k]/norm;
    }

    Vector y(n);

    for(int i=0;i<n;i++)
    {
        y[i]=0;

        for(int j=0;j<n;j++)
            y[i]+=Q[j][i]*b[j];
    }

    Vector x(n);

    for(int i=n-1;i>=0;i--)
    {
        double suma=0;

        for(int j=i+1;j<n;j++)
            suma+=R[i][j]*x[j];

        x[i]=(y[i]-suma)/R[i][i];
    }

    return x;
}

/* -------- OPERADOR \ -------- */

Vector operador_backslash(Matrix A, Vector b)
{
    return resolver_LU(A,b);
}

/* -------- NORMA MATRIZ -------- */

double norma_matriz(Matrix A)
{
    double max=0;

    for(int i=0;i<n;i++)
    {
        double suma=0;

        for(int j=0;j<n;j++)
            suma+=fabs(A[i][j]);

        if(suma>max)
            max=suma;
    }

    return max;
}

/* -------- INVERSA MATRIZ -------- */

Matrix inversa(Matrix A)
{
    Matrix I(n, Vector(n,0));

    for(int i=0;i<n;i++)
        I[i][i]=1;

    for(int k=0;k<n;k++)
    {
        double pivote=A[k][k];

        for(int j=0;j<n;j++)
        {
            A[k][j]/=pivote;
            I[k][j]/=pivote;
        }

        for(int i=0;i<n;i++)
        {
            if(i!=k)
            {
                double factor=A[i][k];

                for(int j=0;j<n;j++)
                {
                    A[i][j]-=factor*A[k][j];
                    I[i][j]-=factor*I[k][j];
                }
            }
        }
    }

    return I;
}

/* -------- NUMERO CONDICION -------- */

double numero_condicion(Matrix A)
{
    Matrix Ainv=inversa(A);

    double normA=norma_matriz(A);
    double normInv=norma_matriz(Ainv);

    return normA*normInv;
}

/* -------- MAIN -------- */

int main()
{
    srand(time(0));

    Matrix A = generar_matriz(n);
    Vector b = generar_vector(n);

    cout<<"Resolviendo sistema Kx = F"<<endl<<endl;

/* -------- GAUSS JORDAN -------- */

    auto inicio = chrono::high_resolution_clock::now();

    Vector x1 = gauss_jordan(A,b);

    auto fin = chrono::high_resolution_clock::now();

    chrono::duration<double> tiempo = fin-inicio;

    cout<<"Tiempo Gauss-Jordan: "<<tiempo.count()<<endl;

    cout<<"Error residual: "<<error_residual(A,x1,b)<<endl<<endl;

/* -------- LU -------- */

    inicio = chrono::high_resolution_clock::now();

    Vector x2 = resolver_LU(A,b);

    fin = chrono::high_resolution_clock::now();

    tiempo = fin-inicio;

    cout<<"Tiempo LU: "<<tiempo.count()<<endl;

    cout<<"Error residual LU: "<<error_residual(A,x2,b)<<endl<<endl;

/* -------- QR -------- */

    inicio = chrono::high_resolution_clock::now();

    Vector x3 = resolver_QR(A,b);

    fin = chrono::high_resolution_clock::now();

    tiempo = fin-inicio;

    cout<<"Tiempo QR: "<<tiempo.count()<<endl;

    cout<<"Error residual QR: "<<error_residual(A,x3,b)<<endl<<endl;

/* -------- OPERADOR \ -------- */

    inicio = chrono::high_resolution_clock::now();

    Vector x4 = operador_backslash(A,b);

    fin = chrono::high_resolution_clock::now();

    tiempo = fin-inicio;

    cout<<"Tiempo operador \\ : "<<tiempo.count()<<endl;

    cout<<"Error residual operador \\ : "<<error_residual(A,x4,b)<<endl<<endl;

/* -------- NUMERO CONDICION -------- */

    cout<<"Numero de condicion: "<<numero_condicion(A)<<endl;

    return 0;
}
