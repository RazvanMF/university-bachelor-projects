import numpy as np
import scipy as sp
import matplotlib as mpl
import matplotlib.cm as cm
import matplotlib.pyplot as plt
import pandas as pd
from sklearn import preprocessing

import statsmodels.api as sm
import warnings
from sklearn import linear_model

import sklearn


def plotFunction(hours_raw, scores_raw, equation_points):
    plt.scatter(hours_raw, scores_raw, label=r'$student\,results$', color='blue')
    plt.plot(hours_raw, equation_points, label=r'$best\,fit\,line$', color='red', linewidth=1)

    plt.xlabel(r'$hours$', fontsize=12)
    plt.ylabel(r'$scores$', fontsize=12)
    plt.legend(loc='best', fontsize=12, fancybox=True)
    plt.show()


def computeBestFitLine(hours_raw, scores_raw):
    # bars are the mean, sets are the whole array of information
    hours_bar = np.mean(hours_raw)
    scores_bar = np.mean(scores_raw)
    hours_set = np.array(hours_raw)
    scores_set = np.array(scores_raw)

    # slope calculation
    slope_numerator = np.sum((hours_set - hours_bar) * (scores_set - scores_bar))
    slope_denominator = np.sum((hours_set - hours_bar) ** 2)
    slope = slope_numerator / slope_denominator

    # intercept calculation
    intercept = scores_bar - slope * hours_bar

    # equation points for the hours array
    equation_points = slope * hours_set.T + intercept
    return equation_points


def computeViaStatsModels(hours_raw, scores_raw):
    X = sm.add_constant(hours_raw)

    # this is the same matrix as in our scratch problem!
    print(X)

    # build the OLS model (ordinary least squares) from the training data
    toyregr_sm = sm.OLS(scores_raw, X)

    # do the fit and save regression info (parameters, etc) in results_sm
    results_sm = toyregr_sm.fit()

    # pull the beta parameters out from results_sm
    beta0_sm = results_sm.params[0]
    beta1_sm = results_sm.params[1]

    print(
        f'The regression coef from statsmodels are: beta_0 (intercept) = {beta0_sm:8.6f} and beta_1 (slope) = {beta1_sm:8.6f}')

    warnings.filterwarnings('ignore')
    print(results_sm.summary())


def computeViaLinearModel(hours_raw, scores_raw):
    # build the least squares model
    regression_model = linear_model.LinearRegression()

    # save regression info (parameters, etc) in results_skl
    results = regression_model.fit(np.array(hours_raw).reshape(-1, 1), np.array(scores_raw).reshape(-1, 1))

    # pull the beta parameters out from results_skl
    beta0_intercept = regression_model.intercept_
    beta1_slope = regression_model.coef_[0]

    print("The regression coefficients from the sklearn package are: beta_0 (intercept) = {0:8.6f} and beta_1 (slope) = {1:8.6f}".format(
        beta0_intercept[0], beta1_slope[0]))





if __name__ == '__main__':
    data = pd.read_csv("Student_Hours_Scores.csv")
    print(data)

    computeViaStatsModels(data['Hours'], data['Scores'])
    computeViaLinearModel(data['Hours'], data['Scores'])

    plotFunction(data['Hours'], data['Scores'], computeBestFitLine(data['Hours'], data['Scores']))
