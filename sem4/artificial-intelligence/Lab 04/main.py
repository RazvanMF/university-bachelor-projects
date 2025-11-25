import torch
import torch.nn as nn
import torch.optim as optim

def activation_function(x):
    return torch.tensor([[alpha > 0.33] for alpha in x])
class Perceptron(torch.nn.Module):
    def __init__(self):
        super(Perceptron, self).__init__()
        self.linear = nn.Linear(2, 1)

    def forward(self, x):
        x = self.linear(x)
        x = torch.sigmoid(x)
        # x = activation_function(x)
        return x

model = Perceptron()

# Define loss function and optimizer
criterion = nn.BCEWithLogitsLoss()
optimizer = torch.optim.SGD(model.parameters(), lr=0.1)

input_data = torch.tensor([[1.0, 1.0], [1.0, 0.0], [0.0, 1.0], [0.0, 0.0]])
labels = torch.tensor([[1.0], [1.0], [1.0], [0.0]]).float()

# Train the model
epochs = 1000
for epoch in range(epochs):
    # Forward pass
    outputs = model(input_data)
    loss = criterion(outputs, labels)

    # Backward pass and optimization
    optimizer.zero_grad()
    loss.backward()
    optimizer.step()

    # Print loss every 100 epochs
    if (epoch+1) % 100 == 0:
        print(f'Epoch [{epoch+1}/{epochs}], Loss: {loss.item():.4f}')

# Evaluation
with torch.no_grad():
    predicted = model(input_data)
    predicted_class = predicted.round()
    accuracy = (predicted_class == labels).sum().item() / len(labels)
    print(f'Accuracy: {(accuracy * 100):.2f}%')
