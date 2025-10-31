import urllib3
import os.path
from openpyxl import load_workbook
import requests
from requests.auth import HTTPBasicAuth
import json
from genson import SchemaBuilder

#Exception Handling
urllib3.disable_warnings(urllib3.exceptions.InsecureRequestWarning)

#Get Parent Directory
dir_path = os.path.dirname(os.path.realpath(__file__))
parent_dir_path = os.path.dirname(dir_path)

#Get Endpoint List
def read_excel_data(test_data_file,sheet_name):
    wb = load_workbook(test_data_file)
    sheet = wb[sheet_name]
    excel_data = [[cell.value for cell in row] for row in sheet.iter_rows(min_row=2)]
    return excel_data

#Write JSON into a file
def get_response(uri,file_name):
    request_url =  uri
    response = requests.get(request_url, verify=False)
    json_file_path = parent_dir_path + '/json/'
    json_file = json_file_path + file_name + '_json.json'
    data = response.json()
    with open (json_file,'w') as file:
        json_string = json.dumps(data, indent=4)
        file.write(json_string)
    return json_file

#Write Schema into a File
def json_to_schema(json_file_name,schema_file_name):
    with open(json_file_name) as f:
        data = json.load(f)
    # Build the schema
    builder = SchemaBuilder()
    builder.add_object(data)
    # Save the schema to a file
    schema = builder.to_schema()
    schema_file_path = parent_dir_path + '/schema/'
    schema_file = schema_file_path + schema_file_name + '_schema.json'
    with open(schema_file, 'w') as f:
        json.dump(schema, f, indent=4)

def get_schema_files():
    test_data_file = parent_dir_path + '/resources/data/movies_endpoints.xlsx'
    sheet_name = 'API'
    list = read_excel_data(test_data_file,sheet_name)
    for item in list:
         json_file = get_response(item[1],item[0])
         json_to_schema(json_file, item[0])
    print('Test Passed')

get_schema_files()


