Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.59
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797505411;
	b=UpVPAltbWVczpJHFWWuEJfe3eTGpQijx5qvdUghIDTqZ96zgVEfq+t5h6+W10Zi0bXVE
	 167a5kbrpCervTye8dpAXVvvMQqBavOHVzEZXAMy0gn4zZSwhShpRUB4LIyuY8b2+2qTi
	 Ct5DCqDJ+Sf/tQp/GKhd5u+z4YGsF9TT6YEeC4Sbz/WBh9JLwkv45UyOrLrCx6u/kyYFk
	 51YMtBzAfLfOTabcBR1IaFi8j8AzhMEEjG/QWbhJe7Zu6AmruXAmVS3+tTUBTbuueHzIt
	 k1LmoWaVuo7h8ZAbNh6lUGNndA+SB3PZBcCfuWlSW877Luc9gGav9iGg9JCIi8z8r8Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797505411;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:Content-Type:
	 X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=3T4RJX+wsziTvGlNvp1bAuTndZDYTsTiquL0PlAZnWM=;
	b=EAK2xPYAOU7ZqPF2TJl/Xbfye/o09pJnkqWl7JV1eJBeVMCPGxRtzOAe3f4cR683pkrj
	 IdKMm/RQhCH7mox/mVUvrNwi+pELn7eZ7SXGeADgDqLqsRLRbw9tKjDUayJ8gY1+HRCc5
	 kps0w0LMggJQVrwTRI0yv4gQhQBxhaFyK7Q/6WNEqv83YQPq0v6+0FCJYUFJA+woq4EXB
	 uWJWa7OzI9B3hN27UZJt3yHQhXUT10tgDPwhSjjqY3NRySKnQjAMUT+9bZ0AA20lvbURt
	 Uns1bufErQfAdWe84G9z2aAMAl2OrvgNalomN4uFakI9ZDemQXSPr8j44CaRPI6reEA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=nh1jIJu8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.59
Received: from CO1PR03CU002.outbound.protection.outlook.com (mail-westus2azon11010059.outbound.protection.outlook.com [52.101.46.59])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFEFC606A32D;
	Thu, 17 Dec 2026 11:03:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFEFC606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=nh1jIJu8
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=j9z06TT+Q3KmWQD17KqygjGC4NpliQk3bNDfcmaVgfsoYeTeHRhpdcVVFQNqPfN+vqHcSg1YwoExduVIXnU2donSzQYM1dGcKKox3ICQSg4WkyivGWstyNVz+IFHnonyeqj78HllU3uIqPnd7NhfuhAniv5/x0H570EKG5VsEcI1EQCF0frTUMqALE7xvuSBJTPUweugxOKjeVkpCWdryhbg1iKcnTh6By/yMUTsjWleUqY9rkatMkPlTmADt/dngq6fcaMgfjj+ksUqDLW/xr/A69dQ0LwhFGz2Gsr3olc9/P1SCDWPFU0BeihG7TI+GB48IAOtVP0dXy2ztHjQ2A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=3T4RJX+wsziTvGlNvp1bAuTndZDYTsTiquL0PlAZnWM=;
 b=PsAP+8YRBr/AarmMIpzJuBpXjqcN2h0M3sZc9P+Tc/4D7yZMGBvOlYme7e7bFO0XjaOxscwaRFwKVaTayyFocJop0F25dljnm0dpW7rIQOnMqy11wpkBcWN7oKWYt27WPCxl7uMHSI9eElj96JuNoGinDg2ffmhud6TlETFYULyEJ++XkQGqcqU2/kHUkHzTsRaIuiqn0n/qhZ2iiy20bwfDSMsj1aqtI9o58a3U9QGQHM8Cxg6wWuK5xAZlf7+a0lSjcH6JA1hRwJzwqRkpBKTK8bk/+0p+jFuIA5U+Rm9h0ILP7thqenyDX5VrNwkOzOCdkf7sLwOhLYLeNsx5MQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=3T4RJX+wsziTvGlNvp1bAuTndZDYTsTiquL0PlAZnWM=;
 b=nh1jIJu84haqr3jJGEg0mf8eCabfkYhMSNIR/n67ZosD73zUbYdvhZ6tpRAPisfxDJ0rLhzrqvile1PYVBXQJiGIV5VkeQ9PoibRnyUWThWREI8dtXhX5aXq3kob2H43AOPcaaKWShCPY8anAh/aoCCbysJTocCZ24hWPgdYyOo=
Received: from CH2PR18CA0017.namprd18.prod.outlook.com (2603:10b6:610:4f::27)
 by CH3PR12MB7692.namprd12.prod.outlook.com (2603:10b6:610:145::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.17; Thu, 17 Dec
 2026 11:03:22 +0000
Received: from CH1PEPF0005BD5C.namprd02.prod.outlook.com
 (2603:10b6:610:4f:cafe::7d) by CH2PR18CA0017.outlook.office365.com
 (2603:10b6:610:4f::27) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 17 Dec 2026 11:03:22 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 CH1PEPF0005BD5C.mail.protection.outlook.com (10.167.244.245) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Thu, 17 Dec 2026 11:03:22 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 17 Dec
 2026 05:03:14 -0600
Received: from amd-System-Product-Name.amd.com (10.180.168.240) by
 Satlexmb09.amd.com (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57
 via Frontend Transport; Thu, 17 Dec 2026 05:03:11 -0600
From: Vijendar Mukunda <Vijendar.Mukunda@amd.com>
To: <vkoul@kernel.org>
CC: <yung-chuan.liao@linux.intel.com>, <pierre-louis.bossart@linux.dev>,
	<Sunil-kumar.Dommati@amd.com>, <venkataprasad.potturu@amd.com>,
	<Syed.SabaKareem@amd.com>, <Mario.Limonciello@amd.com>, <Poojitha.N@amd.com>,
	<deep.harsora@dell.com>, <lee@kernel.org>, <Richard.Gong@amd.com>,
	<linux-sound@vger.kernel.org>, <linux-kernel@vger.kernel.org>, "Vijendar
 Mukunda" <Vijendar.Mukunda@amd.com>
Subject: [PATCH v10 09/23] soundwire: amd: fix SDW command timeout return value handling
Date: Thu, 17 Dec 2026 16:25:51 +0530
Message-ID: <20261217110108.3531886-10-Vijendar.Mukunda@amd.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217110108.3531886-1-Vijendar.Mukunda@amd.com>
References: <20261217110108.3531886-1-Vijendar.Mukunda@amd.com>
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH1PEPF0005BD5C:EE_|CH3PR12MB7692:EE_
X-MS-Office365-Filtering-Correlation-Id: 21d2c518-ba01-48a2-f06d-08df5c2d5dc0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|82310400026|1800799024|23010399003|36860700016|11063799006|56012099006|13003099007|261009223027099003|18002099003|22082099003|261022075727099003|261022105027099003|261022113327099003|261022115727099003|261026121527099003|261102123227099003|261021123027099003|261028144727099003|261021121427099003|261021130227099003|261021135927099003|261021133027099003|261026140227099003|261026130827099003|261026135527099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	qtTXmGtI0lK9kirup7fu6D0xwtxj6eGKIOFf9POq+LWkP5WiCxKqIttqyu/pPF+8NKZTB1euZS5wPjUesbdr6pF8zbeBW2C2bG5ePi8KXjm9TAw818WAYagS0LIZSpSD4/PnGVQv6FYutHg6mPwu6XWDoLgu1SqvlODuWVDPJfhJsYt9ZPSSC8BnplscUsykny9sj5WOv7mSYncIri85ljevET+vMzQ0T/nieFWYl/tOsnQWaSiZGtj89aLZq1r7O2vkfDtC8lwan9y9SZo0Ozk57t6QjAKhOopUY7DwyiuFYL0+5TwaST94dTkQWUNeQ0q4kI9rsRNwmxSfmX0yIiHSGjQFHmFARfASDtSlGCCTt+HiWhuxwl7Gs/qWAnJSOx06ZIEtExF6EjvBvV6MSb6JXc6zOUwJPtxOfFRzpWsjy+9Mt8hkwfH6/NP1VN/30pTsYTBwy7BZQxlDhp1QpGwP0rHgXDLk5zpHxUwJgkCqPF0tXSgu6rPhIdXgyAybrHwb+TRTbnwRxxKe5sMfEYA7ZLc5m9kzG+AUExMCVIeyfK4VnRxAqn5vxJceaoGE3u+w9i0jEbuA4PZvg3v2u2ck3YKkr8exkUo9bQBMmQqUyN/yvXOqV9dxu0bFMlQCP5LLRrlvPjITXGC2mbWSQA==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb10.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(82310400026)(1800799024)(23010399003)(36860700016)(11063799006)(56012099006)(13003099007)(261009223027099003)(18002099003)(22082099003)(261022075727099003)(261022105027099003)(261022113327099003)(261022115727099003)(261026121527099003)(261102123227099003)(261021123027099003)(261028144727099003)(261021121427099003)(261021130227099003)(261021135927099003)(261021133027099003)(261026140227099003)(261026130827099003)(261026135527099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	Vz2lbpMej3IYlLa889G/vBUt+xj+HQuiCriy/KPypiWyH9ztJm9RO18e7IfkixvuxIeU+kotefA/gypdlyG3Q3T6xLiySYcRBeAes5EIvShAx2RtJCQ4OW9bcNBNGpC5poBV4wQLgIVN8fgMj3r1j7h4KvUw98jJd4uyoSSG8RlaxdpEv0aaNLwcaDRdvRK9wTZU72szMPdFIADeu75MXtcbdDOwngQlxkoRnQE5/yOWnmIZyl3c0AIGKDhBClit3yMfCvUElKQLydAeeJH088KuGAdY7nVEFxu5uXAY9U5sDpJpHT1QkxHPcpjBwsYDBKLtg575HQ+tH2cDiSRX+Cc3P99ZZYDRXx/cx+JsLYDKKAUlY/U0t1xdg0vTiRupQvMV958IaO/QSzjGLc+p6fXnMkd41II9wJOOZ0ofoEjWwvlmL7ZN2Gi4z5O+LVMa
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 11:03:22.5823
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 21d2c518-ba01-48a2-f06d-08df5c2d5dc0
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CH1PEPF0005BD5C.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB7692

amd_sdw_send_cmd_get_resp() returned u64 but was returning -ETIMEDOUT
(a negative int) on readl_poll_timeout() failures, which silently
widens to a large u64 value.

Change the return type to int and pass the raw u64 response through an
out-parameter. Timeout is detected directly from readl_poll_timeout()
return value.

Update all callers: amd_program_scp_addr(), _amd_sdw_xfer_msg(),
amd_sdw_read_and_process_ping_status(), and amd_sdw_read_ping_status()
to check the return value and handle timeout explicitly.

Fixes: d8f48fbdfd9a ("soundwire: amd: Add support for AMD Manager driver")
Reported-by: Lee Jones <lee@kernel.org>
Closes: https://sashiko.dev/#/bug/linux-c3a53ed5-eb8f-4982-a3b6-db189e009b68
Tested-by: Deep Harsora <deep.harsora@dell.com>
Signed-off-by: Vijendar Mukunda <Vijendar.Mukunda@amd.com>
---
 drivers/soundwire/amd_manager.c | 49 ++++++++++++++++++---------------
 1 file changed, 27 insertions(+), 22 deletions(-)

diff --git a/drivers/soundwire/amd_manager.c b/drivers/soundwire/amd_manager.c
index 66cd11779a85..85763082b664 100644
--- a/drivers/soundwire/amd_manager.c
+++ b/drivers/soundwire/amd_manager.c
@@ -348,10 +348,9 @@ static void amd_sdw_ctl_word_prep(u32 *lower_word, u32 *upper_word, struct sdw_m
 	*lower_word = lower_data;
 }
 
-static u64 amd_sdw_send_cmd_get_resp(struct amd_sdw_manager *amd_manager, u32 lower_data,
-				     u32 upper_data)
+static int amd_sdw_send_cmd_get_resp(struct amd_sdw_manager *amd_manager, u32 lower_data,
+				     u32 upper_data, u64 *response)
 {
-	u64 resp;
 	u32 lower_resp, upper_resp;
 	u32 sts;
 	int ret;
@@ -389,9 +388,8 @@ static u64 amd_sdw_send_cmd_get_resp(struct amd_sdw_manager *amd_manager, u32 lo
 			amd_manager->instance);
 		return ret;
 	}
-	resp = upper_resp;
-	resp = (resp << 32) | lower_resp;
-	return resp;
+	*response = ((u64)upper_resp << 32) | lower_resp;
+	return 0;
 }
 
 static enum sdw_command_response
@@ -407,19 +405,22 @@ amd_program_scp_addr(struct amd_sdw_manager *amd_manager, struct sdw_msg *msg)
 	scp_msg.buf = &msg->addr_page1;
 	scp_msg.flags = SDW_MSG_FLAG_WRITE;
 	amd_sdw_ctl_word_prep(&lower_data, &upper_data, &scp_msg, 0);
-	response_buf[0] = amd_sdw_send_cmd_get_resp(amd_manager, lower_data, upper_data);
+	if (amd_sdw_send_cmd_get_resp(amd_manager, lower_data, upper_data, &response_buf[0])) {
+		dev_err_ratelimited(amd_manager->dev,
+				    "SCP_addrpage command timeout for Slave %d\n", msg->dev_num);
+		return SDW_CMD_TIMEOUT;
+	}
 	scp_msg.addr = SDW_SCP_ADDRPAGE2;
 	scp_msg.buf = &msg->addr_page2;
 	amd_sdw_ctl_word_prep(&lower_data, &upper_data, &scp_msg, 0);
-	response_buf[1] = amd_sdw_send_cmd_get_resp(amd_manager, lower_data, upper_data);
+	if (amd_sdw_send_cmd_get_resp(amd_manager, lower_data, upper_data, &response_buf[1])) {
+		dev_err_ratelimited(amd_manager->dev,
+				    "SCP_addrpage command timeout for Slave %d\n", msg->dev_num);
+		return SDW_CMD_TIMEOUT;
+	}
 
 	for (index = 0; index < 2; index++) {
-		if (response_buf[index] == -ETIMEDOUT) {
-			dev_err_ratelimited(amd_manager->dev,
-					    "SCP_addrpage command timeout for Slave %d\n",
-					    msg->dev_num);
-			return SDW_CMD_TIMEOUT;
-		} else if (!(response_buf[index] & AMD_SDW_MCP_RESP_ACK)) {
+		if (!(response_buf[index] & AMD_SDW_MCP_RESP_ACK)) {
 			if (response_buf[index] & AMD_SDW_MCP_RESP_NACK) {
 				dev_err_ratelimited(amd_manager->dev,
 						    "SCP_addrpage NACKed for Slave %d\n",
@@ -464,11 +465,7 @@ static enum sdw_command_response amd_sdw_fill_msg_resp(struct amd_sdw_manager *a
 		if (msg->flags == SDW_MSG_FLAG_READ)
 			msg->buf[offset] = FIELD_GET(AMD_SDW_MCP_RESP_RDATA, response);
 	} else {
-		if (response == -ETIMEDOUT) {
-			dev_err_ratelimited(amd_manager->dev, "command timeout for Slave %d\n",
-					    msg->dev_num);
-			return SDW_CMD_TIMEOUT;
-		} else if (response & AMD_SDW_MCP_RESP_NACK) {
+		if (response & AMD_SDW_MCP_RESP_NACK) {
 			dev_err_ratelimited(amd_manager->dev,
 					    "command response NACK received for Slave %d\n",
 					    msg->dev_num);
@@ -488,7 +485,11 @@ static unsigned int _amd_sdw_xfer_msg(struct amd_sdw_manager *amd_manager, struc
 	u32 upper_data = 0, lower_data = 0;
 
 	amd_sdw_ctl_word_prep(&lower_data, &upper_data, msg, cmd_offset);
-	response = amd_sdw_send_cmd_get_resp(amd_manager, lower_data, upper_data);
+	if (amd_sdw_send_cmd_get_resp(amd_manager, lower_data, upper_data, &response)) {
+		dev_err_ratelimited(amd_manager->dev, "command timeout for Slave %d\n",
+				    msg->dev_num);
+		return SDW_CMD_TIMEOUT;
+	}
 	return amd_sdw_fill_msg_resp(amd_manager, msg, response, cmd_offset);
 }
 
@@ -544,7 +545,10 @@ static void amd_sdw_read_and_process_ping_status(struct amd_sdw_manager *amd_man
 	u64 response;
 
 	mutex_lock(&amd_manager->bus.msg_lock);
-	response = amd_sdw_send_cmd_get_resp(amd_manager, 0, 0);
+	if (amd_sdw_send_cmd_get_resp(amd_manager, 0, 0, &response)) {
+		mutex_unlock(&amd_manager->bus.msg_lock);
+		return;
+	}
 	mutex_unlock(&amd_manager->bus.msg_lock);
 	amd_sdw_process_ping_status(response, amd_manager);
 }
@@ -555,7 +559,8 @@ static u32 amd_sdw_read_ping_status(struct sdw_bus *bus)
 	u64 response;
 	u32 slave_stat;
 
-	response = amd_sdw_send_cmd_get_resp(amd_manager, 0, 0);
+	if (amd_sdw_send_cmd_get_resp(amd_manager, 0, 0, &response))
+		return 0;
 	/* slave status from ping response */
 	slave_stat = FIELD_GET(AMD_SDW_MCP_SLAVE_STAT_0_3, response);
 	slave_stat |= FIELD_GET(AMD_SDW_MCP_SLAVE_STAT_4_11, response) << 8;
-- 
2.53.0

