import os

def get_parent_directory():
    dir_path = os.path.dirname(os.path.realpath(__file__))
    parent_dir_path = os.path.dirname(dir_path)
    return parent_dir_path