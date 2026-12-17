Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.9
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797506271;
	b=FyLqwLNd10TQ531XIqaSbGHN7pS1DNy5kmZwkzoPaqvUs2b3ibvUUtvMQMLKb6LgZqlU
	 7oE9OwygMsAtzoAgJCwGvPolUfeqSzuGzg/yxABkecQxe7641Fu7peO/7+L82/C6F2mwQ
	 2yW7Qi4GgJ3c0fK5JWfpE8RjkQZSXIGIh6zqHGVisAy3tRZq/6zPMvBDrYrh9O9acwvV2
	 RipxlmBd0uqZjXUqz49WH+HCi9GmZTKYT+/FgCaG1HtBDmeds/PUxCKlJZGBgtUmBLtma
	 vUG1xYZvKwGY6emeefrz+di7qe2MDwWwwCkRTk6I9X+Ewtm7GB2YfZGiiHWbzk1rd7Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797506271;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-EOPAttributedMessage:X-MS-PublicTrafficType:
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
	bh=7IrUzk/RzyBlKu4U/C+wQtDACOQSctSYWwLX4u+alAM=;
	b=tY+m+sKBLS+FkUMXLgcTIg02PFkVWyi8cjWf5hfou5nHOOJM5zMuB5y37xOOW2N6gPJ6
	 sR0teMkh9aIFPRwbjZkj2EHCbKKQ/cj7EDlsHXChWhYhQW+YenTUucO+/h1ChVwtrWjeQ
	 yU+mrcUZqLsTEP9X1/iAbWWjzBHmolfIXKEpXbbrHSKYg7575q9tfx7Hppt1rEdJ3L/Tk
	 lFC3C+GQnLLewJ3ixh39gmxj41hobN7ppdpgMTryW8fHYiVXVJukHUskwHbZRFbFXhaD7
	 dEnMb408OwhyXMl4zYZB1XMexIoDzZGd5+ueexj1eZctFkRJbjenrCwo8iU5qqI7/UQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=kWIlqqrL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.9
Received: from SA9PR02CU001.outbound.protection.outlook.com (mail-southcentralusazon11013009.outbound.protection.outlook.com [40.93.196.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C691B606A33B;
	Thu, 17 Dec 2026 11:17:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C691B606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=kWIlqqrL
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=cCzfiYzSt8iuhSu6k/dSj/XHEWton/fU0RXWfDAaPZtn6bVZSYemrZJzCv4CIkJZ1jFPaws+Phxo1wUwcoTZaL09orUL3hvbi/Bd/33A8Z7g/FE2dhM9y9dTsuQRPVrw/ZNtEJ61olVKWdMlqO2X3uxGwLDHm+MJrtllAoAWftGZcm/SSpCqVpl5Oq3CaMlfvduVT0K32eeOJBKXD/TWxe4u8efy6TnYot4cRCbwAlFrtSPnJ3dSvNPwMXRzp2UnpsAVwULQYrkcQ70Z+2D8kCRZx7U1T21A0nuaBoogxnPU82jy95UxWgoQHkDDnpWXD7YtGxYk2XpBeaW31qLTHA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7IrUzk/RzyBlKu4U/C+wQtDACOQSctSYWwLX4u+alAM=;
 b=OfCLkpmopUt4QgLAOpz+5CYy//UwdRhhH9JTJmd4+kREjimjE/heQ/2x4kRigiFJ4PAs0RQhe13Ch9Laaoj5HHGx16SUPyGPVLe5wIpvIq45WqStC5kyu3zsNcsxwWSrTUYueJ1qiuod8sSmfPlqFPKhM7FTtRVJhwN4MlVgeicUDqwUPVTCPWca6SWFgg2OzCDVUoVr3hVqcgVNmu4SAmT5C6D0xoyIC/3ilcXSjF5MsWerVGemgOKIL0+KVtbKOzbrd8Y5dQPIYOWCIoovTfotH8H1R48j6gnfdyxvoqGz0LvhWOudsm9Wny3pC8d58GO2vIiY0otDR5bQlBjWCw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7IrUzk/RzyBlKu4U/C+wQtDACOQSctSYWwLX4u+alAM=;
 b=kWIlqqrLgMPA7YzZGN2SFxKIQNw8k2yAZQu3ehiU+sTLL+ua8et7JQ5xXsINNOf//PVQJhfLKBFhSBpLK8dwHpQsXGmNKKg9IkmKu3obcrjezEyjScNaFzzQqnc5bXhHQf6GViIoMPjbCmXmrFHVjLbiPjKpxB9UGUeqU+mbbS0=
Received: from CH0PR13CA0011.namprd13.prod.outlook.com (2603:10b6:610:b1::16)
 by DSVPR12MB999307.namprd12.prod.outlook.com (2603:10b6:8:41a::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Thu, 17 Dec
 2026 11:17:46 +0000
Received: from LV8PEPF0000005A.namprd02.prod.outlook.com
 (2603:10b6:610:b1:cafe::9d) by CH0PR13CA0011.outlook.office365.com
 (2603:10b6:610:b1::16) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.4 via Frontend Transport; Thu, 17
 Dec 2026 11:17:45 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 LV8PEPF0000005A.mail.protection.outlook.com (10.167.245.135) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Thu, 17 Dec 2026 11:17:44 +0000
Received: from SATLEXMB11.amd.com (10.181.35.170) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 17 Dec
 2026 05:17:44 -0600
Received: from Satlexmb09.amd.com (10.181.42.218) by SATLEXMB11.amd.com
 (10.181.35.170) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.17; Thu, 17 Dec
 2026 03:17:44 -0800
Received: from amd-System-Product-Name.amd.com (10.180.168.240) by
 Satlexmb09.amd.com (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57
 via Frontend Transport; Thu, 17 Dec 2026 05:17:41 -0600
From: Vijendar Mukunda <Vijendar.Mukunda@amd.com>
To: <vkoul@kernel.org>
CC: <yung-chuan.liao@linux.intel.com>, <pierre-louis.bossart@linux.dev>,
	<Sunil-kumar.Dommati@amd.com>, <venkataprasad.potturu@amd.com>,
	<Syed.SabaKareem@amd.com>, <Mario.Limonciello@amd.com>, <Poojitha.N@amd.com>,
	<deep.harsora@dell.com>, <Richard.Gong@amd.com>,
	<linux-sound@vger.kernel.org>, <linux-kernel@vger.kernel.org>, "Vijendar
 Mukunda" <Vijendar.Mukunda@amd.com>
Subject: [PATCH v3 03/11] soundwire: amd: extend ctl_word_prep to set SSP_TAG for ACP7B/7E/7F
Date: Thu, 17 Dec 2026 16:44:55 +0530
Message-ID: <20261217111601.3595292-4-Vijendar.Mukunda@amd.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217111601.3595292-1-Vijendar.Mukunda@amd.com>
References: <20261217111601.3595292-1-Vijendar.Mukunda@amd.com>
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
X-MS-TrafficTypeDiagnostic: LV8PEPF0000005A:EE_|DSVPR12MB999307:EE_
X-MS-Office365-Filtering-Correlation-Id: 4ab1bbec-cfc9-4af8-c3f8-08df5c2f5fc9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|376014|36860700016|82310400026|23010399003|11063799006|56012099006|261009223027099003|18002099003|22082099003|261022105027099003|261022075727099003|261102123227099003|261026121527099003|261026135527099003|261026140227099003|261021130227099003|261022113327099003|261021135927099003|261021121427099003|261021133027099003|261028144727099003|261021123027099003|261022115727099003|261026130827099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	vDpZ4SZnsCOgm0m6ocpijzqwB8GcpXhV6vcVCXdSM1eyii8XXHVkdZrla6wmFmq6gNLPVMm9TXnNOGeEG2IPIa8mqFMFheMfETqsmzN7q63XEz7JQImb4ybGA3u/CU6LW2trPmaywbdh1gxRfcLnie1Rybggm8gXt9SIF19HAfjJ1+jLc6zsp5pA5feT/6rd0Q8I4PcWt4cgYEh28XgB4yRoyGYzQdDCmUDhHiexeGYGDW4luCm4w0Kw0wGmay3p8i9k15DPa2Py1jbNs6pW/SVGszMhGMHu6yJMsPBOm+l7+BUCH1RPW620V2fNZ1EAn3nYyIiCxa7GcuT9yw7XFKv8fzzChdOKy0Fh0VUrJvu0TFzVGxvF9EDQFTXvQiQweZG9y72ABU4K1lj6anHAPTYz1OcQNacCSqZvZhwPOPd8Nn4ptJkIDzqNqf0yne+j/vJ6p5i0NnA+B2zf8k/s96e1aDJUOGxm37/nMs2ADEqwMKDr7llyVzkEnlPHNk+Vkaa/JCcb0NXgs21TOcqpjgXIb5gy72XU68t4/PJp9ItdKkQwvbr/VHkXVYKzK/P8LU4vOl0NpVVnJNq0IORyESOAIPXcEoTxuC+yAbhSIhu2cnHhWt4vLuxTkHIGotH+JAx23YCQeFSZbUMoayP5hoaQgG3MMCl/jx2eU2x0NRTubdvoYtRzOyWZm4zRHAljzi1fnqLp4nfgQCFWeLY18Q==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb10.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(1800799024)(376014)(36860700016)(82310400026)(23010399003)(11063799006)(56012099006)(261009223027099003)(18002099003)(22082099003)(261022105027099003)(261022075727099003)(261102123227099003)(261026121527099003)(261026135527099003)(261026140227099003)(261021130227099003)(261022113327099003)(261021135927099003)(261021121427099003)(261021133027099003)(261028144727099003)(261021123027099003)(261022115727099003)(261026130827099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	vFjPKE7QofTcWxlZz2V9QAc6Hrl/k1Ki7S6r2tN/NTDtgV2XkMhqiunk24qyrgdUvyLFZMK4VTuXQecXGEsbUhGSN3Mdk9drue8Yx9swdKSJhDhTxK4yojba5UpQNqgOUAzLoec5fG7zScAIm6Utu0HG2DMfyz/7keraxZd3WonDJKpUSXZXSgRwF9CVQJprToE2XmAPbJMHNIhVVktAuKTEYLLp1FSPXOwMAtkRJlEsXCGN54cg+zHqO5rsBucVXDuHYNqfvRYBPJuUNx00WYGx/S3b7V6QZIUVEnb5M8KjSLtOVGBUXsxTP5ki4mh2lEJenolrifTYSHfrhd/0+7x+qUEWD9Q4kitwXsl30BjgUwd4kcwuRKrEI2A0nS7Z4gR9u8Xs/W8BIfLI0ps84OFekcvCzWEVRUqFEPcFGhF6UlhhjcnM4GYIketFj3hi
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 11:17:44.9751
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 4ab1bbec-cfc9-4af8-c3f8-08df5c2f5fc9
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	LV8PEPF0000005A.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DSVPR12MB999307

ACP7B/7E/7F SoundWire hardware requires the SSP_TAG field in the
upper command word to be set from msg->ssp_sync for each transfer.

Add an acp_rev parameter to amd_sdw_ctl_word_prep() and use a
switch/case to conditionally set AMD_SDW_MCP_CMD_SSP_TAG only for
ACP7B/7E/7F revisions. ACP6.3/7.0/7.1/7.2 do not use this field.
Update the three call sites to pass amd_manager->acp_rev.

Tested-by: Deep Harsora <deep.harsora@dell.com>
Signed-off-by: Vijendar Mukunda <Vijendar.Mukunda@amd.com>
---
 drivers/soundwire/amd_manager_common.c | 22 ++++++++++++++++++----
 1 file changed, 18 insertions(+), 4 deletions(-)

diff --git a/drivers/soundwire/amd_manager_common.c b/drivers/soundwire/amd_manager_common.c
index f9c362fd6337..4c1765cac1e7 100644
--- a/drivers/soundwire/amd_manager_common.c
+++ b/drivers/soundwire/amd_manager_common.c
@@ -28,7 +28,7 @@
 #define to_amd_sdw(b)	container_of(b, struct amd_sdw_manager, bus)
 
 static void amd_sdw_ctl_word_prep(u32 *lower_word, u32 *upper_word, struct sdw_msg *msg,
-				  int cmd_offset)
+				  int cmd_offset, u32 acp_rev)
 {
 	u32 upper_data;
 	u32 lower_data = 0;
@@ -45,6 +45,20 @@ static void amd_sdw_ctl_word_prep(u32 *lower_word, u32 *upper_word, struct sdw_m
 
 	upper_data = FIELD_PREP(AMD_SDW_MCP_CMD_DEV_ADDR, msg->dev_num);
 	upper_data |= FIELD_PREP(AMD_SDW_MCP_CMD_COMMAND, msg->flags + 2);
+	switch (acp_rev) {
+	case ACP7B_PCI_REV_ID:
+	case ACP7E_PCI_REV_ID:
+	case ACP7F_PCI_REV_ID:
+		upper_data |= FIELD_PREP(AMD_SDW_MCP_CMD_SSP_TAG, msg->ssp_sync);
+		break;
+	case ACP63_PCI_REV_ID:
+	case ACP70_PCI_REV_ID:
+	case ACP71_PCI_REV_ID:
+	case ACP72_PCI_REV_ID:
+		break;
+	default:
+		return;
+	}
 	upper_data |= FIELD_PREP(AMD_SDW_MCP_CMD_REG_ADDR_HIGH, upper_addr);
 	lower_data |= FIELD_PREP(AMD_SDW_MCP_CMD_REG_ADDR_LOW, lower_addr);
 	lower_data |= FIELD_PREP(AMD_SDW_MCP_CMD_REG_DATA, data);
@@ -65,7 +79,7 @@ amd_program_scp_addr(struct amd_sdw_manager *amd_manager, struct sdw_msg *msg)
 	scp_msg.addr = SDW_SCP_ADDRPAGE1;
 	scp_msg.buf = &msg->addr_page1;
 	scp_msg.flags = SDW_MSG_FLAG_WRITE;
-	amd_sdw_ctl_word_prep(&lower_data, &upper_data, &scp_msg, 0);
+	amd_sdw_ctl_word_prep(&lower_data, &upper_data, &scp_msg, 0, amd_manager->acp_rev);
 	if (acp_sdw_send_cmd_get_resp(amd_manager, lower_data, upper_data, &response_buf[0])) {
 		dev_err_ratelimited(amd_manager->dev,
 				    "SCP_addrpage command timeout for Slave %d\n", msg->dev_num);
@@ -73,7 +87,7 @@ amd_program_scp_addr(struct amd_sdw_manager *amd_manager, struct sdw_msg *msg)
 	}
 	scp_msg.addr = SDW_SCP_ADDRPAGE2;
 	scp_msg.buf = &msg->addr_page2;
-	amd_sdw_ctl_word_prep(&lower_data, &upper_data, &scp_msg, 0);
+	amd_sdw_ctl_word_prep(&lower_data, &upper_data, &scp_msg, 0, amd_manager->acp_rev);
 	if (acp_sdw_send_cmd_get_resp(amd_manager, lower_data, upper_data, &response_buf[1])) {
 		dev_err_ratelimited(amd_manager->dev,
 				    "SCP_addrpage command timeout for Slave %d\n", msg->dev_num);
@@ -146,7 +160,7 @@ static unsigned int _amd_sdw_xfer_msg(struct amd_sdw_manager *amd_manager, struc
 	u64 response;
 	u32 upper_data = 0, lower_data = 0;
 
-	amd_sdw_ctl_word_prep(&lower_data, &upper_data, msg, cmd_offset);
+	amd_sdw_ctl_word_prep(&lower_data, &upper_data, msg, cmd_offset, amd_manager->acp_rev);
 	if (acp_sdw_send_cmd_get_resp(amd_manager, lower_data, upper_data, &response)) {
 		dev_err_ratelimited(amd_manager->dev, "command timeout for Slave %d\n",
 				    msg->dev_num);
-- 
2.53.0

