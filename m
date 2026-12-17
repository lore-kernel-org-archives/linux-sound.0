Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.208.68
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797505402;
	b=fS6jIMX22dzNUJrXQs5RVV2xoCYw8d6X8lWXJKfd9KtVzsbUCOkx1C1wkUGeNcAO1mbc
	 aZE6Xi9LLBkoTZR4gVCSERE6UkWAWOZXNJfbhkf9vgsP7WYYQowoUWuL29eagCqpQwvN8
	 PHfb7K2CqM+G2WSlnNfL7xAsD9ReRS8zE5IcGCO8u0JRGVKgOTSk3XE35TJfKBoBNzCsZ
	 20jL0F2hjRvY6RHk8/yNkgX4RMhQpJ179cwqjtfUgFDEvZRnQLhZGNrQIcwdMz2uCt3v+
	 o3wN9rpaYHO6lfcrk7VYTN82DvgssMlDEcXqxjzWAm1J9cq6z5iM+TEu+sdus3RmBQw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797505402;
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
	bh=8g93WSIieha0XuH56ovP1NCrshDG27/MVu21KbfnmAg=;
	b=JFwXZhJ9b5Brm/79ZQKTBwqb4MppHFuRUAQ6EhIzyCGsCE7QfcjllCRMsvYBIvgQb+Tm
	 gCde+7oBrjoav+pz3OTdGx0uhMSLtwsH46U9v/CUBKzmnSoDGQrMu/MzSsfhl7867flxy
	 JGvedqnyOWGo7Kfqw3dNe8QIyCRJ4IKRSdBV7aCQZ+Ui4j+0Klz85CjJRi4jkjgiiS39d
	 c2EIbO45w+XcemzRvGE2hRo2RlsQCjHPgytA9lOw0IiO+NfpjcsnjpwM7DZAFnfeJWUW3
	 p98kT/agZB7/tu3knqG+6fZUfsMyn/yKFCtwXJAz0XiLfOfBN+CT2ETeBqub+BVOfdg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Pm+YcJmL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.208.68
Received: from PH0PR06CU001.outbound.protection.outlook.com (mail-westus3azon11011068.outbound.protection.outlook.com [40.107.208.68])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9063D606A31D;
	Thu, 17 Dec 2026 11:03:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9063D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Pm+YcJmL
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=agVBVq+M0G9c2u8OvigbZ/Pgn5APACxJjO2CmEwbvN/YwQLUjox5JFGv2L2CBEP3B5mzkMJm+nNnapYLm1OMZQIOwDqVNZCg/Rjju8E79vdKAPsi/eF2Fe6Kol4i5WE64heNS3LskUmH4FOBFSVurmDMYNMvYlSnNAL71ktzNookxPCRXhEgLHc4qQ5nObJ63ny9FqBsKRGp7VJXroATA5664R/DDCiFTkbHu5J5/wRaXgMB0yEwk0nO4RwGkRZ8IecfI1wGsSzaRrdWjEPx8GBXn+rYcvZGj/+CfvdK8L8KJ8GxPuQOQBzbYthQG/yFC67UWBSdwI2ECZF/PuJvTg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=8g93WSIieha0XuH56ovP1NCrshDG27/MVu21KbfnmAg=;
 b=Ko/hTtaB16Oz/xxKNHLY0qZPKiMPU4kr8S3tnNHDXhJ1wowgMNkOtjtf89kcgLeuwVdq57w2EumXtfyy4ZUctTx5qCfTCvZsuDWPJxeU7bO+EIc/sVhpBsbi5YjQi+z/KpZxQf5S0U44+PiVtm9TnqntxWXAokyXdfXc56Z+vREMgumibcK02r3lLjbHGpQ6m/NzgN+v2mhSaFwChtTsfyCgcBPPLe9Y3S4eIBhrLm7o4yA8ZliK0ToFWenzYQ/fH4iOfRmpYes5Ewz+16cmYbkx9bTDJOgHQTXKZtNqNqmbIl9dAhe9K1bPH45cN17JiVBMaHa+S9L9PlzalCWIng==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=8g93WSIieha0XuH56ovP1NCrshDG27/MVu21KbfnmAg=;
 b=Pm+YcJmLlymIKoXQmWwPGnQiP9Qk0vY8i82GBMlsJ8aAn240rh57vyW5dS+E4gKy6Ym0+o2sxkxNIbCiwpheYRBCsYPM6zR8nKuxume36714ORbOo1Vhey5s43sgtOZKXEoIePpLSTwE+WkoV6/dtM9J2TRUzKc0qSZILMzu6d4=
Received: from CH0PR03CA0113.namprd03.prod.outlook.com (2603:10b6:610:cd::28)
 by SA0PR12MB7089.namprd12.prod.outlook.com (2603:10b6:806:2d5::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Thu, 17 Dec
 2026 11:03:18 +0000
Received: from CH1PEPF0005BD60.namprd02.prod.outlook.com
 (2603:10b6:610:cd:cafe::91) by CH0PR03CA0113.outlook.office365.com
 (2603:10b6:610:cd::28) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 17 Dec 2026 11:03:18 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 CH1PEPF0005BD60.mail.protection.outlook.com (10.167.244.249) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Thu, 17 Dec 2026 11:03:18 +0000
Received: from SATLEXMB12.amd.com (10.181.35.171) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 17 Dec
 2026 05:03:11 -0600
Received: from Satlexmb09.amd.com (10.181.42.218) by SATLEXMB12.amd.com
 (10.181.35.171) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.17; Thu, 17 Dec
 2026 03:03:10 -0800
Received: from amd-System-Product-Name.amd.com (10.180.168.240) by
 Satlexmb09.amd.com (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57
 via Frontend Transport; Thu, 17 Dec 2026 05:03:07 -0600
From: Vijendar Mukunda <Vijendar.Mukunda@amd.com>
To: <vkoul@kernel.org>
CC: <yung-chuan.liao@linux.intel.com>, <pierre-louis.bossart@linux.dev>,
	<Sunil-kumar.Dommati@amd.com>, <venkataprasad.potturu@amd.com>,
	<Syed.SabaKareem@amd.com>, <Mario.Limonciello@amd.com>, <Poojitha.N@amd.com>,
	<deep.harsora@dell.com>, <lee@kernel.org>, <Richard.Gong@amd.com>,
	<linux-sound@vger.kernel.org>, <linux-kernel@vger.kernel.org>, "Vijendar
 Mukunda" <Vijendar.Mukunda@amd.com>
Subject: [PATCH v10 08/23] soundwire: amd: fix missing wake interrupt for ACP6.3 in POWER_OFF suspend
Date: Thu, 17 Dec 2026 16:25:50 +0530
Message-ID: <20261217110108.3531886-9-Vijendar.Mukunda@amd.com>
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
X-MS-TrafficTypeDiagnostic: CH1PEPF0005BD60:EE_|SA0PR12MB7089:EE_
X-MS-Office365-Filtering-Correlation-Id: 1a09eaf5-5c51-4abb-9fb0-08df5c2d5b32
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|36860700016|1800799024|376014|82310400026|22082099003|18002099003|10067099003|261021121427099003|261021123027099003|261009223027099003|261026140227099003|261022105027099003|261028144727099003|261102123227099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	H7GYTl1CBzEGClLdAC6ulVFaZPlaxUIPHPKXiac7bqJ3S5Au5BgR+lOYWGRUytSQhrwGBzZXHUjMrdMNovLKJQd8v8uXZkq5nkf5Jwlw72xJQHP1xdyl36ofgAJ81kc3bZt4095aoaFYutiPOnKmIwlAmyGVZTvONWYPONg/o1I6ggjoCVM3lBRdLxzUif0ub3tREywiblGlWcRXF0BDz19x5KVjZK7LnhpS1IMrM0ahAIBwjJN1olUH/YTDReB+gNntaDCTpkgaxoih+W4FavW2E+E6ZlzYqVIXDAFVfN2VDf5/p0bYGKi717oIrQpegvA/fKVnZwh4Mv05WhPQVAgtNrr8UhKq/4R/Xr+lfICsXcifVL5hbTMoA/D9DNGQ4L664pTKEcbu+YxILDb0QnpVrkpt5i0B+5BBqpKnlh90PXqoGhzEveqeTO9KtEHoBhPpbFsmTAhphOOw9gK4H4c7WwgO4SRZbTEJQeYjCKzb/G+P/pdxxm5TCAnAwNsbCwPU9hcCR4FxzQN32zX0OJF+4XrMGVejeGL5wPWU8piG8CrgUJ/Pwwic0MB87VdsNGLj7psko7YELgpzYAdq2MGfRkG8HoxniEyfnm2WTayXWKXDvLLu+cY1NF5loCvrM3LL55iF2xBHROWJa3Ys6xBtDzVeoUKJMyYXDXAViS0tcl+Pr0A89ekRlNnmqaKzuMHien8TdyMVJ419rm2NlQ==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb10.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(36860700016)(1800799024)(376014)(82310400026)(22082099003)(18002099003)(10067099003)(261021121427099003)(261021123027099003)(261009223027099003)(261026140227099003)(261022105027099003)(261028144727099003)(261102123227099003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	SIew/PUpqJr6Uj2o1XL2j9R+vL3cC9jc9Lf+XEGTB54CQbKVX6+NyizBsSE8vnkke6CglMuL4TZ1XkFah38/bq9sm1fB3DC8E0GVPyJgTYtd6VzHRZFBsre4ENO8sIVIpbmyJkhL9/2Kz2/1I5Frv2tUjc5W9qQ/eWW3hmakWzrM+CTg1wq4NiZeXfeHxot/La404bkVPQKq6iOL+RjGYQoZnt60K9m4WBSA12Ya7PiZwxp/MdyGWMVp78zN3xiucdjwn4YL5boarT1RyULuVxFt1tfhQ00q4dMlq1ppM4VyzidWDIA97k2BjSxacrzbzpAn9ZKCmCtD8X0IaYzGtR7wWlQzbF3Kf7w5lEhSj87NEPT0W1ExYT8fELSR0AeQIjJwln/qSbmxEEzXtDXngM+AyNMqEYmDvOmDeR0f99ezoFN90BcKxvGObLdxWO73
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 11:03:18.2926
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 1a09eaf5-5c51-4abb-9fb0-08df5c2d5b32
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CH1PEPF0005BD60.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA0PR12MB7089

On some OEM platforms based on ACP 6.3, with a SoundWire topology
where the UAJ peripheral is on one instance and the speaker peripheral
is on the other, wake events from the UAJ instance are silently lost
every time it enters POWER_OFF runtime suspend (D3) while speaker
playback keeps ACP in D0.

On ACP6.3, unlike ACP7.0/7.1/7.2, there is no dedicated host wake
interrupt path (no ACP_EXTERNAL_INTR_CNTL1 host wake mask bits and no
PME wake mechanism). The wake event from a suspended SoundWire instance
is delivered solely through the standard SoundWire interrupt bit in
ACP_EXTERNAL_INTR_CNTL.

In the POWER_OFF_MODE runtime suspend path, amd_deinit_sdw_manager()
calls amd_disable_sdw_interrupts() which clears the SoundWire instance
bit in ACP_EXTERNAL_INTR_CNTL. After this, the wake interrupt has no
delivery path to the CPU.

Fix this by re-enabling the SoundWire instance bit in
ACP_EXTERNAL_INTR_CNTL after amd_deinit_sdw_manager() and
amd_sdw_wake_enable() complete, when acp_rev is ACP63_PCI_REV_ID and
wake_en_mask is set. The acp_sdw_lock mutex is held around the
read-modify-write to prevent a race when both instances suspend or
resume concurrently.

Fixes: dcc48a73eae7 ("soundwire: amd: change the soundwire wake enable/disable sequence")
Tested-by: Deep Harsora <deep.harsora@dell.com>
Signed-off-by: Vijendar Mukunda <Vijendar.Mukunda@amd.com>
---
 drivers/soundwire/amd_manager.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/soundwire/amd_manager.c b/drivers/soundwire/amd_manager.c
index 6bac8ea3387b..66cd11779a85 100644
--- a/drivers/soundwire/amd_manager.c
+++ b/drivers/soundwire/amd_manager.c
@@ -1468,6 +1468,13 @@ static int __maybe_unused amd_suspend_runtime(struct device *dev)
 			ret = amd_sdw_host_wake_enable(amd_manager, true);
 			if (ret)
 				return ret;
+		} else if ((amd_manager->acp_rev == ACP63_PCI_REV_ID) &&
+			   amd_manager->wake_en_mask) {
+			mutex_lock(amd_manager->acp_sdw_lock);
+			val = sdw_manager_reg_mask_array[amd_manager->instance];
+			amd_updatel(amd_manager->acp_mmio,
+				    ACP_EXTERNAL_INTR_CNTL(amd_manager->instance), val, val);
+			mutex_unlock(amd_manager->acp_sdw_lock);
 		}
 		/*
 		 * For ACP 7.0/7.1/7.2: disable OE only; keeper and schmen remain
-- 
2.53.0

