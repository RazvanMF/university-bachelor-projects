import pandas as pd
from sklearn import preprocessing


def isNumeric(numberstring) -> bool:
    if isinstance(numberstring, str):
        numberstring.replace(".", "")
        return numberstring.isnumeric()
    return True


if __name__ == "__main__":
        # read csv via pandas and display types, so we know at least what we should be working with
    # !!! not always reliable, since some columns will be treated as object-type if we have empty cells
    data = pd.read_csv("WA_Fn-UseC_-Telco-Customer-Churn.csv")
    print('[i] DATA LOADED')
    print(data)
    print('[i] DATA TYPES')
    print(data.dtypes)

        # go through each column, check if we are working with non-numeric types (excluding empty cells), and if we do,
    # we encode them to numbers and convert everything to numeric, for scaling later
    for columnName in data.columns:
        print(f'[i] CURRENTLY ANALYZING COLUMN {columnName}')
        if all(not isNumeric(n) for n in data[columnName]):
            print(f'[!] COLUMN {columnName} NEEDS ENCODING')
            labelEncoder = preprocessing.LabelEncoder()
            labelEncoder.fit(data[columnName])
            data[columnName] = pd.to_numeric(labelEncoder.transform(data[columnName]), errors='coerce')
        else:
            print(f'[+] COLUMN {columnName} IS VALID')
            data[columnName] = pd.to_numeric(data[columnName], errors='coerce')

        # lastly, scale the dataset to values between 0 and 1 via sklearn's preprocessing minmaxscaler function
    # in the end, we should have obtained a dataset fit to build a model from
    min_max_scaler = preprocessing.MinMaxScaler()
    data_scaled = min_max_scaler.fit_transform(data)
    print(data_scaled)
