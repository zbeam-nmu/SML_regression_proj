# Libraries
library(boot)
# Imports
source("/workspaces/SML_regression_proj/Set_up_scripts/_data_creation")
source("/workspaces/SML_regression_proj/Set_up_scripts/stats_function_for_boot.R")

# Main

## Data generation
### Seed
set.seed(20261203)
# 500 observations, 11 betas, no 0 coefs, normal error distribution, rho=0
#sim_one <- project_sim()
# 
#sim_two <- project_sim()
#
#sim_three <- project_sim()
#
#sim_four <- project_sim()
#
#sim_five <- project_sim()

## TEST SIM ##
# n=10, p=3, no 0, rnorm, rho=0
test_sim <- project_sim(10,rnorm, c(1,-1,.5),0)

## OLS under boot
test_ols <- boot(test_sim, ols_stat, R=100)
cat("MSE for test sim:", mean(test_ols$t[,4]^2),"\n")