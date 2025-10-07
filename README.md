## To Run the application -- 
1. Changes required in Backend -
   * Inside the file application.properties inside resources folder change the "spring.datasource.url" with your own MySQL server URL, username and password of the MySQL Database.
   * Inside the command Prompt, type ipconfig and note down the IPV4 address of your device which will be required if you run the flutter app in other device.
2. Changes required in Frontend -
   * Go the the employeeRepo.dart file which is present inside repositories folder which is inside lib folder. Change the IP address part in the _baseURL variable with the previously noted IPV4 address(if you are using other device).
   * Change the IP address part in the _baseURL variable with "10.0.2.2"(if you are using emulator in the same device where backend is running).
