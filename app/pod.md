apiVersion: v1 
<!-- tells kubenetes what version of kubernetes its used -->
kind: Pod 
<!-- what kind is it (service/pod etc) -->
metadata:
<!-- information about this pods -->
  name: 
  <!-- pod's name -->
    streamlit-pod
spec:
<!-- defines what this pod doing -->
  containers:
  <!-- list of containers -->
  <!-- each container could have name/image/ports/env -->
  - name: streamlit_contnainer 
    image: streamlit:latest 
    ports:
    - port: 8080 