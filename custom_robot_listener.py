import logging
import os
import datetime

class custom_robot_listener:
    ROBOT_LISTENER_API_VERSION = 3

    def __init__(self):
        self.logger = None
        self.testcase_name = None
        self.log_directory = datetime.datetime.now().strftime("robot_results/Logger_%Y-%m-%d_%H-%M-%S")
        os.makedirs(self.log_directory, exist_ok=True)

    def start_test(self, name, attrs):
        self.testcase_name = name
        try:
            self.testcase_name = attrs["name"]
        except TypeError:
            self.testcase_name = attrs.name
        timestamp = datetime.datetime.now().strftime("%Y-%m-%d_%H-%M-%S")
        log_file_path = os.path.join(self.log_directory, f"{self.testcase_name}_execution_log_{timestamp}.txt")

        # Use a unique logger name to avoid recursion
        logger_name = f"TestLogger_{self.testcase_name}"
        self.logger = logging.getLogger(logger_name)
        self.logger.setLevel(logging.INFO)

        # Prevent recursive logging
        self.logger.propagate = False

        # Clear existing handlers to avoid duplicate logs
        if self.logger.hasHandlers():
            self.logger.handlers.clear()

        stream_handler = logging.StreamHandler()
        file_handler = logging.FileHandler(log_file_path)

        formatter = logging.Formatter("%(asctime)s  %(levelname)s: %(message)s")
        stream_handler.setFormatter(formatter)
        file_handler.setFormatter(formatter)

        self.logger.addHandler(stream_handler)
        self.logger.addHandler(file_handler)

        self.logger.info(f"Started test case: {self.testcase_name}")

    def end_test(self, name, attrs):
        if self.logger:
            self.logger.info(f"Ended test case: {name}")
            for handler in self.logger.handlers:
                handler.close()
            self.logger.handlers.clear()
            self.logger = None

    def start_suite(self, name, attrs):
        if self.logger:
            self.logger.info(f"Started test suite: {name}")

    def end_suite(self, name, attrs):
        if self.logger:
            self.logger.info(f"Ended test suite: {name}")

    def start_keyword(self, name, attrs):
        if self.logger:
            self.logger.info(f"Started keyword: {name}")

    def end_keyword(self, name, attrs):
        if self.logger:
            self.logger.info(f"Ended keyword: {name}")

    def log_message(self, message):
        if self.logger:
            level = message.level
            text = message.message
            if level == "INFO":
                self.logger.info(text)
            if level == "WARN":
                self.logger.warning(text)
            elif level == "ERROR":
                self.logger.error(text)
            elif level == "DEBUG":
                self.logger.debug(text)
            elif level == "CRITICAL":
                self.logger.critical(text)
            elif level == "TRACE":
                self.logger.critical(text)
            elif level == "FAIL":
                self.logger.critical(text)