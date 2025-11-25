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

if __name__ == "__main__":
    data = pd.read_csv("Salary_dataset.csv")
    print(data)

    X = np.array(data['YearsExperience'])
    y = np.array(data['Salary'])

    X_train, X_test, y_train, y_test = train_test_split(X, y, test_size=0.25, random_state=0)

    X_train = X_train.reshape(-1, 1)
    X_test = X_test.reshape(-1, 1)
    y_train = y_train.reshape(-1, 1)
    y_test = y_test.reshape(-1, 1)

    # we perform the regression
    lr = LinearRegression().fit(X_train, y_train)

    print(f"Linear Regression-Training set score: {lr.score(X_train, y_train):.2f}")
    print(f"Linear Regression-Test set score: {lr.score(X_test, y_test):.2f}")

    a = lr.coef_[0]  # we ahve one feature with index 0

    b = lr.intercept_  # a scalar

    print(a, "* x +", b, "= y")


    pred = lr.predict([[20]])
    fig_scat, ax_scat = plt.subplots(1, 1, figsize=(10, 6))

    x = X.T

    best_fit = b + a * (np.append(x, [20]))

    ax_scat.scatter(x, y, s=300, label='Training Data')
    ax_scat.plot(np.append(x, [20]), best_fit, ls='--', label='Best Fit Line')

    ax_scat.plot([20], pred, "ys", label="LinearRegression")
    ax_scat.set_xlabel(r'$x$')
    ax_scat.set_ylabel(r'$y$')
    plt.show()
