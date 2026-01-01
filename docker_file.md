FROM python:11-slim 
<!-- tells the docker what progrom language will be in this program
it help the docker th know what to expect to -->

WORKDIR /app
<!-- tells docker where the dockerfile staies within the file structure -->

COPY requirements.txt . 
<!-- tells docker to copy the program dependensies to the container 
(the '.' says docker the path - where to install it )
for installing all libraries before the program running -->

RUN pip install --no-cache-dir -r requirements.txt 
<!-- tells docker to run this command - for installing all libraries nedded
 '--no-cache-dir' - tells docker for not using the cache 
 -r install all within the requirements - -r means recursive (within this file enter another file for installing all) -->

COPY . . 
<!-- copy all the program file after the dependesies installed yet -->

EXPOSE 8051
<!-- expose the port for telling the program whitch port it will use
Im not sure yet what why should the program needs to know it (because it will 
run the CMD and you can run the port there if you want to -->

CMD ["streamlit", "main.py" ]
<!-- run this command to run the program -->