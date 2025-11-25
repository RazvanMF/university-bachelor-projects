#include "BioBacTableModel.h"

int BioBacTableModel::rowCount(const QModelIndex& parent) const
{
    return bact_repo->getAllData().size();
}

int BioBacTableModel::columnCount(const QModelIndex& parent) const
{
    return 4;
}

QVariant BioBacTableModel::data(const QModelIndex& index, int role) const
{
    int row = index.row();
    int column = index.column();
    if (role == Qt::DisplayRole) {
        Bacterium current = bact_repo->getAllData()[row];
        switch (column) {
        case 0:
            return QString::fromStdString(current.getName());
        case 1:
            return QString::fromStdString(current.getSpecies());
        case 2:
            return QString::number(current.getSize());
        case 3:
            return QString::fromStdString(current.getFormalizedDiseases());
        }
    }
    return QVariant();
}

QVariant BioBacTableModel::headerData(int section, Qt::Orientation orientation, int role) const 
{
    if (role == Qt::DisplayRole) {
        if (orientation == Qt::Horizontal) {
            switch (section) {
            case 0:
                return QString::fromStdString("Name");
            case 1:
                return QString::fromStdString("Species");
            case 2:
                return QString::fromStdString("Size");
            case 3:
                return QString::fromStdString("Diseases");
            }
        }
        else if (orientation == Qt::Vertical) {
            return QString::fromStdString("*");
        }
    }
    return QVariant();
}

bool BioBacTableModel::setData(const QModelIndex& index, const QVariant& value, int role)
{
    if (role == Qt::DisplayRole || role == Qt::EditRole) {
        Bacterium& bact_to_change = bact_repo->getAllData()[index.row()];
        switch (index.column()) {
        case 0:
            //name change
            bact_to_change.setName(value.toString().toStdString());
            dataChanged(this->index(0, 0), this->index(rowCount(), columnCount()));
            return true;
        case 1:
            //species change
            bact_to_change.setSpecies(value.toString().toStdString());
            dataChanged(this->index(0, 0), this->index(rowCount(), columnCount()));
            return true;
        case 2:
            //size change
            bact_to_change.setSize(value.toString().toInt());
            dataChanged(this->index(0, 0), this->index(rowCount(), columnCount()));
            return true;
        }
    }
    return false;
}

Qt::ItemFlags BioBacTableModel::flags(const QModelIndex& index) const
{
    if (index.column() == 3)
        return Qt::ItemIsSelectable | Qt::ItemIsEnabled;
    else
        return Qt::ItemIsSelectable | Qt::ItemIsEnabled | Qt::ItemIsEditable;
    return Qt::ItemFlags();
}
