import datetime
import subprocess
import os

def run_tests(tags=None):
    dir_path = os.path.dirname(os.path.realpath(__file__))
    parent_dir_path = os.path.dirname(dir_path)
    print(parent_dir_path)
    # Generate a directory name based on the current date and time
    output_dir = datetime.datetime.now().strftime("robot_results\Report_%Y-%m-%d_%H-%M-%S")
    # Build the command list
    robot_listener = parent_dir_path + r'/API_Automation/custom_robot_listener.py'
    command = ['robot', '--listener', robot_listener, '--outputdir', output_dir]
    # Add tags if provided
    if tags:
        command.extend(['--include', tags])
    # Add the path to your tests
    test_file_path = parent_dir_path + r'/API_Automation/tests/movies.robot'
    command.append(test_file_path)
    print(' '.join(command))
    # Execute Robot Framework tests
    subprocess.run(command, check=True)

if __name__ == "__main__":
    # Specify tags if needed, otherwise set tags=None to run all tests
    # run_tests(tags="tag1 AND tag2")
    run_tests(tags='Movies')
