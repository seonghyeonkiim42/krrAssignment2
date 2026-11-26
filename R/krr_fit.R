#' Fit KRR
#' @description
#' \eqn{K(x, x')=\exp(-\rho\|x - x'\|^2)} and returns the estimated
#' coefficient vector \eqn{\hat\alpha = (K + \lambda I)^{-1} y}
#'
#' @param X numeric matrix (n x d) of training inputs
#' @param y numeric vector of length n (responses)
#' @param rho positive number, bandwidth parameter of the Gaussian kernel
#' @param lambda positive number, ridge penalty parameter
#'
#' @return An object of class \code{"krr"}, a list with
#'  \item{coefficients}{estimated coefficients (alpha hat)}
#'  \item{fitted_values}{fitted values at the training inputs}
#'  \item{rho, lambda}{parameters used}
#'  \item{X,y}{training data}
#'
#' @examples
#' set.seed(1)
#' X=matrix(runif(100,-1,1), ncol=1)
#' y=sin(2*pi*X[,1])+rnorm(100, sd=0.1)
#' fit=krr_fit(X, y, rho=10, lambda=1e-2)
#' @rdname fit
#' @export
krr_fit=function(X, y, rho=1, lambda=1e-4){
  X=as.matrix(X)
  n=nrow(X)
  K=gauss_kernel(X,X,rho)
  coef_hat=solve(K+diag(lambda, n), y)
  structure(
    list(coefficients=as.vector(coef_hat),
         fitted_values=as.vector(K%*% coef_hat),
         rho=rho, lambda=lambda, X=X, y=y),
    class="krr"
  )
}

gauss_kernel=function(X1, X2, rho){
  sq=outer(rowSums(X1^2), rowSums(X2^2),"+")-2*X1 %*% t(X2)
  exp(-rho*pmax(sq,0))
}
