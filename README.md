
<!-- README.md is generated from README.Rmd. Please edit that file -->

## Installation

``` r
devtools::install_github("seonghyeonkiim42/krrAssignment2")
```

## Example

``` r
library(krrAssignment2)
set.seed(1)
n = 200
X = matrix(runif(n, -1, 1), ncol = 1)
f = function(x) sin(2 * pi * x)
y = f(X[, 1]) + rnorm(n, sd = 0.2)

fit = krr_fit(X, y, rho = 10, lambda = 1e-3)

Xnew = matrix(seq(-1, 1, length.out = 200), ncol = 1)
pred = predict(fit, Xnew)

plot(X, y, pch = 16, col = "black")
lines(Xnew, pred, col = "red", lwd = 2)
lines(Xnew, f(Xnew[, 1]), col = "blue", lty = 2)
```

<img src="man/figures/README-example-1.png" alt="" width="100%" />
