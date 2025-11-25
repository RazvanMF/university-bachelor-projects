# the imports:

# pandas for handling the data
import pandas as pd

import matplotlib.pyplot as plt

# Seaborn is a Python data visualization library that offers a user-friendly interface
#    for generating visually appealing and informative statistical graphics.
import seaborn as sns

# From sklearn we import some classes and functions for data handling, the tree classifier,
#    the accuracy and the plot function to depict the tree
from sklearn.preprocessing import LabelEncoder
from sklearn.model_selection import train_test_split
from sklearn.tree import DecisionTreeClassifier
from sklearn.metrics import accuracy_score
from sklearn.tree import plot_tree

import dtreeviz

# This class we use it to search exhaustive over specified parameter values for an estimator.
from sklearn.model_selection import GridSearchCV

'''
PRELUDE
'''

df_iris = pd.read_csv("iris_teach_2.csv")
print(df_iris.head())

for column in df_iris.columns:
    print(f"{column}:", df_iris[column].isnull().values.sum())

df_iris.dropna(inplace=True)


X = df_iris[['sepal length (cm)', 'sepal width (cm)', 'petal length (cm)', 'petal width (cm)']]
y = df_iris['iris_name']

encoder = LabelEncoder()
encoder.fit(y)
y = encoder.transform(y)

X_train, X_test, y_train, y_test = train_test_split(X, y)


'''
NOT REAL ACTION
'''

# Create a decision tree classifier object
tree_clf = DecisionTreeClassifier(criterion='entropy', random_state=42)
# Fit the classifier to the training data
tree_clf.fit(X_train, y_train)

# Make predictions on the test set
y_pred = tree_clf.predict(X_test)
# Calculate the accuracy of the model
accuracy = accuracy_score(y_test, y_pred)
print("Accuracy: {:.3f}".format(accuracy))

# Visualize the decision tree
print(plot_tree(tree_clf))
plt.show()

# Define the hyperparameters to search over
param_grid = {"max_depth": [1, 2, 3, 4, 5, 6, 7]}
# Create a grid search object
grid_search = GridSearchCV(tree_clf, param_grid, cv=5)
# Fit the grid search object to the training data
grid_search.fit(X_train, y_train)
# Print the best hyperparameters found by the grid search
print("Best hyperparameters:", grid_search.best_params_)

# Create a new decision tree classifier object with the best hyperparameters
tree_clf_tuned = DecisionTreeClassifier(criterion='entropy', max_depth=2, random_state=42)
# Fit the classifier to the training data
tree_clf_tuned.fit(X_train, y_train)

# Visualize the decision tree
plot_tree(tree_clf_tuned)

df_clean_iris_set = X.copy()
df_clean_iris_set['iris_name']=y
df_clean_iris_set.head()

import seaborn as sns
colormap = plt.cm.viridis
plt.figure(figsize=(12,12))
plt.title('Pearson Correlation of Features', y=1.05, size=15)
sns.heatmap(df_clean_iris_set.astype(float).corr(),linewidths=0.1,vmax=1.0, square=True, cmap=colormap, linecolor='white', annot=True)
plt.show()

'''
ACTUAL WORK
'''



X = X.drop(columns=['petal width (cm)'])
print(X)

encoder = LabelEncoder()
encoder.fit(y)
y = encoder.transform(y)

X_train, X_test, y_train, y_test = train_test_split(X, y)

# Create a decision tree classifier object
tree_clf = DecisionTreeClassifier(criterion='entropy', random_state=42)
# Fit the classifier to the training data
tree_clf.fit(X_train, y_train)

# Make predictions on the test set
y_pred = tree_clf.predict(X_test)
# Calculate the accuracy of the model
accuracy = accuracy_score(y_test, y_pred)
print("Accuracy: {:.3f}".format(accuracy))

# Visualize the decision tree
print(plot_tree(tree_clf))
plt.show()

# Define the hyperparameters to search over
param_grid = {"max_depth": [1, 2, 3, 4, 5, 6, 7]}
# Create a grid search object
grid_search = GridSearchCV(tree_clf, param_grid, cv=5)
# Fit the grid search object to the training data
grid_search.fit(X_train, y_train)
# Print the best hyperparameters found by the grid search
print("Best hyperparameters:", grid_search.best_params_)

# Create a new decision tree classifier object with the best hyperparameters
tree_clf_tuned = DecisionTreeClassifier(criterion='entropy', max_depth=2, random_state=42)
# Fit the classifier to the training data
tree_clf_tuned.fit(X_train, y_train)

# Visualize the decision tree
plot_tree(tree_clf_tuned)

df_clean_iris_set = X.copy()
df_clean_iris_set['iris_name']=y
df_clean_iris_set.head()

import seaborn as sns
colormap = plt.cm.viridis
plt.figure(figsize=(12,12))
plt.title('Pearson Correlation of Features', y=1.05, size=15)
sns.heatmap(df_clean_iris_set.astype(float).corr(),linewidths=0.1,vmax=1.0, square=True, cmap=colormap, linecolor='white', annot=True)
plt.show()


