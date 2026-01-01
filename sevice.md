apiVersion: v1 
kind: Service  
metadata:
  name: streamlit-service
spec:
  type: NodePort
  <!-- what kind of exposing the communication -->
  selector: 
  <!-- the selector will m -->
    app: streamlit-pod 
  ports:
  - protocol: TCP 
    port: 8080
    targetport: 8080