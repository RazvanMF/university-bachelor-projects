import numpy as np
import scipy as sp
import matplotlib as mpl
import matplotlib.cm as cm
import matplotlib.pyplot as plt
import pandas as pd
from sklearn import preprocessing

import statsmodels.api as sm
import warnings

import sklearn

from sklearn.linear_model import LinearRegression
from sklearn.model_selection import train_test_split


def plotFunction(x_values, y_values, intercept, slope):
    best_fit_y = slope * x_values + intercept

    plt.scatter(x_values, y_values, c='blue', marker='o')
    plt.plot(x_values, best_fit_y, c='red', linewidth=1)

def plotPredictions(predicted_hours, predicted_scores):
    plt.scatter(predicted_hours, predicted_scores, c='orange', marker='D', s=100, zorder=10)


def plotTestVars(x_test, y_test, intercept, slope):
    best_fit_y = slope * x_test + intercept

    plt.scatter(x_test, y_test, c='green', marker='o')
    plt.plot(x_test, best_fit_y, c='orange', linewidth=1, linestyle='dashed', dashes=(2, 20))


if __name__ == "__main__":
    data = pd.read_csv("Student_Hours_Scores.csv")
    print(data)

    hours_set = np.array(data["Hours"])
    scores_set = np.array(data["Scores"])

    initial_regression_model = LinearRegression()
    initial_regression_model.fit(hours_set.reshape(-1, 1), scores_set.reshape(-1, 1))

    hours_train, hours_test, scores_train, scores_test = train_test_split(hours_set, scores_set,
                                                                          test_size=0.25, random_state=0)

    hours_train = hours_train.reshape(-1, 1)
    hours_test = hours_test.reshape(-1, 1)
    scores_train = scores_train.reshape(-1, 1)
    scores_test = scores_test.reshape(-1, 1)


    training_regression_model = LinearRegression()
    training_regression_model.fit(hours_train, scores_train)

    intercept = training_regression_model.intercept_[0]
    slope = training_regression_model.coef_[0][0]

    print("Training results:", training_regression_model.score(hours_train, scores_train))
    print("Test results:", training_regression_model.score(hours_test, scores_test))
    print("beta0 (intercept):", intercept)
    print("beta1 (slope):", slope)

    prediction_1hour = training_regression_model.predict([[1]])
    prediction_6hours = training_regression_model.predict([[6]])
    prediction_9hours = training_regression_model.predict([[9]])

    plotFunction(hours_train, scores_train, intercept, slope)
    plotTestVars(hours_test, scores_test, intercept, slope)
    plotPredictions([1, 6, 9], [prediction_1hour[0], prediction_6hours[0], prediction_9hours[0]])
    plt.show()



