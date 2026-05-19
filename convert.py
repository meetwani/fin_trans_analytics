import json, csv

with open('D:/fin_trans_analytics/train_fraud_labels.json') as f:
    data = json.load(f)

target = data['target']

with open('D:/fin_trans_analytics/fraud_labels.csv', 'w', newline='') as f:
    writer = csv.writer(f)
    writer.writerow(['transaction_id', 'is_fraud'])
    for k, v in target.items():
        writer.writerow([k, v])

print('Done!')