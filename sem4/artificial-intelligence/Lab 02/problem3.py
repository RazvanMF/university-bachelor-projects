import numpy as np
import pandas as pd

from sklearn.linear_model import LinearRegression
from sklearn.model_selection import train_test_split

from sklearn.linear_model import Ridge
from sklearn.linear_model import Lasso
from sklearn.linear_model import ElasticNet

if __name__ == '__main__':
    data = pd.read_csv("Student_Hours_Scores.csv")
    print(data)

    hours_set = np.array(data["Hours"])
    scores_set = np.array(data["Scores"])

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

    print("Initial training results:", training_regression_model.score(hours_train, scores_train))
    print("Initial test results:", training_regression_model.score(hours_test, scores_test), '\n')

    ridge = Ridge(alpha=5.0).fit(hours_train, scores_train)
    print(f"Ridge Regression-Training results: {ridge.score(hours_train, scores_train)}")
    print(f"Ridge Regression-Test results: {ridge.score(hours_test, scores_test)}\n")

    lasso = Lasso(alpha=1.0).fit(hours_train, scores_train)
    print(f"Lasso Regression-Training set score: {lasso.score(hours_train, scores_train)}")
    print(f"Lasso Regression-Test set score: {lasso.score(hours_test, scores_test)}\n")

    elastic_net = ElasticNet(alpha=0.01, l1_ratio=0.01).fit(hours_train, scores_train)
    print(f"Elastic Net-Training set score: {elastic_net.score(hours_train, scores_train)}")
    print(f"Elastic Net-Test set score: {elastic_net.score(hours_test, scores_test)}")

