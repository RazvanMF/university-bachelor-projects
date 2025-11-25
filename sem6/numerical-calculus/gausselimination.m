function x=gausselimination(A, b)
    A = [A b];
    n=length(b);
    for k=1:n-1
        [valmax, pozmax] = max(abs(A(k:n, k)));
        pozpivot = k + pozmax - 1;
        if valmax == 0
            disp("NU AVEM SOLUTIE REALA");
            return;
        elseif pozpivot~=k
            A([k pozpivot], k:end) = A([pozpivot k], k:end);
        end
        for i=k+1:1:n
            A(i, k:end) = A(i,k:end) - A(k, k:end) * A(i,k) / A(k,k);
        end
    end
    x = backwardsubs(A(1:end, 1:end-1), A(1:end, end));


