function x = eliminacion_gauss(A, b)
    n = length(b);
    Ab = [A b];

    % Eliminación hacia adelante con pivoteo parcial
    for k = 1:n-1
        [~, maxidx] = max(abs(Ab(k:n, k)));
        maxidx = maxidx + k - 1;

        if maxidx ~= k
            temp = Ab(k, :);
            Ab(k, :) = Ab(maxidx, :);
            Ab(maxidx, :) = temp;
        end

        if abs(Ab(k,k)) < 1e-12
            error('La matriz es singular o casi singular.');
        end

        for i = k+1:n
            factor = Ab(i,k) / Ab(k,k);
            Ab(i, k:end) = Ab(i, k:end) - factor * Ab(k, k:end);
        end
    end

    % Sustitución hacia atrás
    x = zeros(n,1);
    for i = n:-1:1
        suma = Ab(i, i+1:n) * x(i+1:n);
        x(i) = (Ab(i,end) - suma) / Ab(i,i);
    end
end
