# Networking

92 questions

1. A web app hosted in India is slow for users abroad. How do you reduce that latency, and which service helps?
   Sources: Arbor_ques/Networking.pdf (Q62)
2. Can a domain have multiple DNS aliases?
   Sources: Arbor_ques/Networking.pdf (Q21)
3. Can you explain VPN tunnelling?
   Sources: ALL-INTERVIEW-QUESTIONS.md (L179); final ques.md (L363)
4. DNS records have changed, but some users still reach the old service. How would you troubleshoot this?
   Sources: awesome-uptime-engineer-resources/README.md (L64)
5. Does the IP address 10.11.7.44 fall inside the CIDR block 10.11.0.0/16?
   Sources: Arbor_ques/Networking.pdf (Q39)
6. Explain the different types of load balancers.
   Sources: ALL-INTERVIEW-QUESTIONS.md (L178); final ques.md (L362)
7. Frontend, backend, and PostgreSQL run in one Kubernetes namespace. How would you allow frontend-to-backend and backend-to-database traffic while blocking direct frontend-to-database connections?
   Sources: AWS-LINUX_Real-Production-Issues/Kubernetes_Network_Policies.md (L7)
8. How did you manage security at the application level?
   Sources: Arbor_ques/Security.pdf (Q29)
9. How do Kubernetes NetworkPolicies select Pods and control ingress and egress traffic?
   Sources: AWS-LINUX_Real-Production-Issues/Kubernetes_Network_Policies.md (L9)
10. How do Linux servers establish a network connection with each other?
   Sources: Arbor_ques/Networking.pdf (Q19)
11. How do TLS handshakes work, including the difference between TLS 1.2 and TLS 1.3?
   Sources: Arbor_ques/Networking.pdf (Q18)
12. How do you check whether firewall protection is enabled and which traffic it allows?
   Sources: Arbor_ques/Networking.pdf (Q4)
13. How do you combine the responses of three separate APIs into one result?
   Sources: Arbor_ques/Networking.pdf (Q56)
14. How do you configure Nginx to route / to your React/Next.js frontend and /api to your Django or Flask backend?
   Sources: final ques.md (L74)
15. How do you customize a web application firewall with your own rules?
   Sources: Arbor_ques/Security.pdf (Q34)
16. How do you design a web application for fluctuating traffic and low latency, and how does traffic flow through it?
   Sources: Arbor_ques/Networking.pdf (Q57)
17. How do you determine whether a given IP address is public or private?
   Sources: Arbor_ques/Networking.pdf (Q11)
18. How do you determine whether an IP address falls inside a given CIDR block?
   Sources: Arbor_ques/Networking.pdf (Q38)
19. How do you enable communication between two different domains?
   Sources: Arbor_ques/Networking.pdf (Q59)
20. How do you establish network connectivity from an on-premises data center to the cloud?
   Sources: Arbor_ques/Networking.pdf (Q68)
21. How do you implement a retry mechanism for a failed API call?
   Sources: Arbor_ques/Networking.pdf (Q55)
22. How do you redirect HTTP traffic to HTTPS without installing a certificate on each application server?
   Sources: Arbor_ques/Networking.pdf (Q65)
23. How do you secure a public API that runs in an on-premises environment?
   Sources: Arbor_ques/Security.pdf (Q30)
24. How do you secure an environment that runs many microservices and several websites?
   Sources: Arbor_ques/Security.pdf (Q38)
25. How do you secure AWS environments, including security groups and network ACLs?
   Sources: Arbor_ques/Security.pdf (Q12)
26. How do you secure internal communication between microservices?
   Sources: Arbor_ques/Security.pdf (Q50)
27. How do you use nslookup to test DNS when a site fails, and what does a successful lookup prove?
   Sources: Arbor_ques/Networking.pdf (Q8)
28. How does a global server load balancer (GSLB) work?
   Sources: Arbor_ques/Networking.pdf (Q66)
29. How does a load balancer fail over when a backend target or an Availability Zone becomes unhealthy?
   Sources: Arbor_ques/Networking.pdf (Q35)
30. How does a real-time application such as a multiplayer game or a streaming service handle many concurrent user sessions at once while keeping latency low?
   Sources: Arbor_ques/Networking.pdf (Q64)
31. How does an application behind a reverse proxy identify the original client IP?
   Sources: DevOps_Concepts.pdf (p21)
32. How does BGP reroute traffic after a network failure?
   Sources: awesome-uptime-engineer-resources/README.md (L63)
33. How does DNS fail over when one IP address is unreachable?
   Sources: Arbor_ques/Networking.pdf (Q54)
34. How does DNS TTL work, when do you change it, and what is the lookup flow?
   Sources: Arbor_ques/Networking.pdf (Q47)
35. How does VPN tunneling work?
   Sources: DevOps Interview Questions for 2-3.pdf (Q10)
36. How does weighted routing work on a load balancer?
   Sources: Arbor_ques/Networking.pdf (Q48)
37. How would you configure a reverse proxy in front of a web application?
   Sources: Arbor_ques/Networking.pdf (Q23)
38. How would you configure and manage TLS for a web application exposed to clients?
   Sources: Arbor_ques/Networking.pdf (Q25)
39. How would you configure DNS to expose a web application to clients?
   Sources: Arbor_ques/Networking.pdf (Q24)
40. How would you design the architecture so that a request to www.application.com is resolved and routed to the backend service?
   Sources: Arbor_ques/Networking.pdf (Q44)
41. If a DDoS attack drives your EKS nodes or services to 100 percent resource use, what do you do to recover, and what do you change so it does not happen again?
   Sources: Arbor_ques/Security.pdf (Q59)
42. In which situations do DevOps systems return an HTTP 503 status code?
   Sources: Arbor_ques/Networking.pdf (Q53)
43. In your project, what domain name did you use, and how did you connect that domain name to the service?
   Sources: Arbor_ques/Networking.pdf (Q33)
44. Is “00.9/0” valid IPv4 CIDR notation? What information would you need to classify it as public or private?
   Sources: Arbor_ques/Networking.pdf (Q10)
45. Is “90.88/12” an unambiguous IPv4 network or host address? How would you determine whether the intended range is public or private?
   Sources: Arbor_ques/Networking.pdf (Q12)
46. Walk through every component from a user action in the UI until the request reaches the backend pod, including how Route 53, CloudFront, the ALB, security groups, NACLs, and route tables connect inbound and outbound.
   Sources: Arbor_ques/Networking.pdf (Q63)
47. What address does the IPv4 range start from?
   Sources: Arbor_ques/Networking.pdf (Q3)
48. What are five common infrastructure attacks, and how do you mitigate each one?
   Sources: Arbor_ques/Security.pdf (Q64)
49. What are HTTP request headers and the standard HTTP methods?
   Sources: Arbor_ques/Networking.pdf (Q14)
50. What are IPv4 and IPv6?
   Sources: Arbor_ques/Networking.pdf (Q7)
51. What are load balancers used for?
   Sources: Arbor_ques/Networking.pdf (Q31); Arbor_ques/Networking.pdf (Q49)
52. What are sticky sessions in load balancing?
   Sources: DevOps_Concepts.pdf (p19)
53. What are TCP and UDP, and when would you choose each?
   Sources: Arbor_ques/Networking.pdf (Q6)
54. What do you check when a configured load balancer is not accepting HTTPS requests?
   Sources: Arbor_ques/Networking.pdf (Q45)
55. What do you know about gateways?
   Sources: ALL-INTERVIEW-QUESTIONS.md (L180); final ques.md (L364)
56. What does a load balancer do?
   Sources: DevOps_Concepts.pdf (p19)
57. What does a three-tier architecture look like, and how does it compare with a two-tier architecture?
   Sources: Arbor_ques/Networking.pdf (Q61)
58. What does an IPv4 /32 CIDR represent, how many addresses does it contain, and which address is it?
   Sources: Arbor_ques/Networking.pdf (Q37); Arbor_ques/Networking.pdf (Q40); Arbor_ques/Networking.pdf (Q41)
59. What happens during an SSL/TLS handshake?
   Sources: Arbor_ques/Networking.pdf (Q16)
60. What happens in DNS resolution when you enter a hostname in the browser?
   Sources: Arbor_ques/Networking.pdf (Q29)
61. What happens in the browser and on the network when a user opens a website such as google.com with an empty cache, from DNS resolution through the response?
   Sources: Arbor_ques/Networking.pdf (Q15); Arbor_ques/Networking.pdf (Q52); Arbor_ques/Networking.pdf (Q60); Arbor_ques/Networking.pdf (Q9)
62. What happens when a load balancer has no healthy backends?
   Sources: DevOps_Concepts.pdf (p19)
63. What is a DNS A record and what does it do?
   Sources: Arbor_ques/Networking.pdf (Q26); Arbor_ques/Networking.pdf (Q27)
64. What is a DNS custom resolver, and when should you use one?
   Sources: Arbor_ques/Networking.pdf (Q34)
65. What is a network gateway, and what does it do?
   Sources: DevOps Interview Questions for 2-3.pdf (Q11)
66. What is a REST API?
   Sources: Arbor_ques/Networking.pdf (Q42)
67. What is a reverse proxy?
   Sources: Arbor_ques/Networking.pdf (Q2); DevOps_Concepts.pdf (p21)
68. What is a WAF (Web Application Firewall), and what is an AAF (Application Access Firewall)?
   Sources: Arbor_ques/Security.pdf (Q31)
69. What is a Web Application Firewall?
   Sources: Arbor_ques/Security.pdf (Q39)
70. What is an API?
   Sources: Arbor_ques/Networking.pdf (Q67)
71. What is an MX record in DNS?
   Sources: Arbor_ques/Networking.pdf (Q28)
72. What is Cross-Origin Resource Sharing (CORS)?
   Sources: Arbor_ques/Networking.pdf (Q58)
73. What is DNS resolution, and what happens step by step on a new system with an empty cache?
   Sources: Arbor_ques/Networking.pdf (Q17)
74. What is load balancing?
   Sources: ALL-INTERVIEW-QUESTIONS.md (L177); FreshersDevops_InterviewQuestionAnswers.pdf (Q27); final ques.md (L361)
75. What is the difference between a forward proxy and a reverse proxy?
   Sources: DevOps_Concepts.pdf (p21)
76. What is the difference between a private IP address and a public IP address?
   Sources: Arbor_ques/Networking.pdf (Q13)
77. What is the difference between a reverse proxy and a forward proxy?
   Sources: Arbor_ques/Networking.pdf (Q20)
78. What is the difference between an A record and a CNAME record when pointing a client's domain to an AWS EC2 IP or Application Load Balancer?
   Sources: final ques.md (L102)
79. What is the difference between an AAAA record and a CNAME record in DNS?
   Sources: Arbor_ques/Networking.pdf (Q1)
80. What is the difference between HTTP 502 and 504 errors at a reverse proxy?
   Sources: DevOps_Concepts.pdf (p21)
81. What is the difference between HTTP and HTTPS, and how would you install a free SSL certificate (like Let's Encrypt) on a Linux server?
   Sources: final ques.md (L82)
82. What is the difference between HTTP and HTTPS?
   Sources: Arbor_ques/Networking.pdf (Q30)
83. What is the difference between Layer 4 and Layer 7 load balancing?
   Sources: DevOps_Concepts.pdf (p19)
84. What is the OSI model, and what does each of its seven layers do?
   Sources: Arbor_ques/Networking.pdf (Q46); Arbor_ques/Networking.pdf (Q5)
85. What is the purpose of DNS in your project?
   Sources: Arbor_ques/Networking.pdf (Q32)
86. What is your understanding of the main software architecture components: load balancers, web servers, application servers, databases, and integrations?
   Sources: Arbor_ques/Networking.pdf (Q51)
87. When clients report HTTP 504 Gateway Timeout errors, how do you debug the issue?
   Sources: Arbor_ques/Networking.pdf (Q43)
88. When exposing a web application to clients, how do you decide whether it needs a load balancer?
   Sources: Arbor_ques/Networking.pdf (Q22)
89. Which API errors show up most often in production, and what do HTTP 504 and 501 mean?
   Sources: Arbor_ques/Networking.pdf (Q50)
90. Which security protocols and controls would you use for a highly available three-tier application?
   Sources: Arbor_ques/Security.pdf (Q24); Arbor_ques/Security.pdf (Q65)
91. Why does an EKS cluster need a NAT Gateway, and where must you place it so private nodes can use it as intended?
   Sources: Arbor_ques/Networking.pdf (Q36)
92. Why put an Nginx reverse proxy in front of an application?
   Sources: awesome-uptime-engineer-resources/README.md (L62)
