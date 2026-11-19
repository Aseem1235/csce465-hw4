Students: Aseem and Ryan
Tool/model and date
ChatGPT (GPT-6), November 18, 2026.
Purpose
We used AI for technical guidance, code generation, debugging, experiment planning, and interpretation of experimental results for the local Docker network security lab.
AI Conversation Log files
The accompanying screenshots of our shared ChatGPT conversation document the prompts, AI responses, and terminal results. [Insert the actual screenshot filename(s) or folder name here.]
What we used
- Installation and verification commands for Docker, Nmap, TShark, and Suricata.
- AI-generated Dockerfile, Docker Compose configuration, mock skill, mock C2 receiver, and sample webpages.
- Commands for the scoped Nmap scan, packet captures, TCP stream reconstruction, and SHA-256 verification.
- AI-generated firewall and firewall-reset scripts, verification commands, and three Suricata detection rules.
- Assistance interpreting the firewall counters, kernel logs, IDS alerts, and organizing the report requirements.
- Assistance drafting this AI-use disclosure.
What we changed
We followed the supplied commands in our course VM and adjusted the execution procedure when necessary. In particular, We reran Suricata configuration validation with a writable local log directory and recovered firewall evidence after an interruption to our VM session. We did not modify the working detection rules after testing them.
How we tested it
We ran the experiments in our course VM using only the local lab containers and a fake token. We verified the three container IP addresses, compared the original and received SHA-256 hashes, confirmed TCP port 9009 with Nmap, and reconstructed the HTTP POST from the malicious PCAP. We ran all five firewall verification tests and checked packet counters and kernel logs. We tested the three Suricata rules against both PCAPs, obtaining three alerts on the malicious capture and zero alerts on the clean capture. We also confirmed that Suricata successfully loaded the configuration.
One error, limitation, or rejected suggestion
The initial AI-suggested Suricata validation command failed because the default log directory was not writable by our VM user account. We corrected this by creating a local directory and specifying -l suricata-validation. The configuration then loaded successfully. Nonfatal SYN-direction and Hyperscan cache warnings remained, but the offline detection tests produced the expected results.
