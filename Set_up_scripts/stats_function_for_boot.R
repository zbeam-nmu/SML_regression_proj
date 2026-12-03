## List of function to use for the stats argument in boot

## Example: boot(data, ols_stat, 100)

### OLS
ols_stat <- function(data, indices){
    d <- data[indices,]
    ols_fit <- lm(y~., data=d) 
    return(coef(ols_fit))
}

### Ridge

ridge_stat <- function(data, indices){
    d <- data[indices,]
    lambda <- 10^seq(10,-2,length=100)
    ridge_fit <- cv.glment(x1,y, lambda=lambda, alpha=1)
    return(coef(ridge_fit))
}

