import json, csv

with open('D:/fin_trans_analytics/mcc_codes.json') as f:
    data = json.load(f)

with open('D:/fin_trans_analytics/mcc_codes.csv', 'w', newline='') as f:
    writer = csv.writer(f)
    writer.writerow(['mcc_code', 'description'])
    for k, v in data.items():
        writer.writerow([k, v])

print('Done!')