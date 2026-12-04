# Libraries
library(boot)
# Imports
source("/workspaces/SML_regression_proj/Set_up_scripts/_data_creation")
source("/workspaces/SML_regression_proj/Set_up_scripts/stats_function_for_boot.R")

# Main

## TEST SIM ##
# n=10, p=3, no 0, rnorm, rho=0, nsim=100
nsim <- 100
betaVec <- c(1,-1,.5)
p <- length(betaVec)
test_sim <- project_sim(10,rnorm, betaVec,0)
x0 <- matrix(rep(1.0,p),nrow=1)
colnames(x0) <- paste0('x',1:p)
data.frame(x0)
y0 <- drop(x0%*%betaVec) + rnorm(nsim)
length(y0)

##############
## OLS under boot
### B = 100
B <- 100

ols_mat <- replicate(nsim,{
    fit <- lm(y~.,data=test_sim)
    coef(fit)

    ehat <- residuals(fit)
    yhat <- fitted.values(fit)
    yhat0 <- predict(fit, newdata=data.frame(x0))

    bs_fit <- boot(ehat, ols_stat, B, yhat=yhat, x=test_sim, x0=x0, yhat0=yhat0, parallel='multicore', ncpus=16)

    tcv <- quantile(bs_fit$t, c(1-alpha/2, alpha/2))
    yhat0 - tcv

})

## Ridge under boot
test_Ridge <- boot(test_sim, ridge_stat, R=100)
## Random Forrest under boot
