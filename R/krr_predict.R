#' Predict for KRR
#'
#' @description Computes KRR predictions for new data
#' @param object an object of class \code{"krr"} returned by \code{krr_fit()}
#' @param newdata numeric matrix (m x d) of new inputs
#' @param ... unused
#' @return numeric vector of length m with predicted values
#' @examples
#' set.seed(1)
#' X=matrix(runif(100, -1, 1), ncol=1)
#' y=sin(2*pi*X[,1])+rnorm(100, sd=0.1)
#' fit=krr_fit(X, y, rho=10, lambda=1e-2)
#' predict(fit, matrix(seq(-1,1,length.out=5), ncol=1))
#' @rdname predict
#' @export
predict.krr=function(object, newdata, ...){
  newdata=as.matrix(newdata)
  as.vector(gauss_kernel(newdata, object$X, object$rho) %*% object$coefficients)
}
