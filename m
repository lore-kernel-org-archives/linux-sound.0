Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.28
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797505449;
	b=HGXmPeFB0cxoFozlHETH4dV3uWxmwFHZBm7vee64e15u2UlHaUo6JSi/UMth9HDojnbz
	 Zy3hvDdObIZAJqb5Xx8U3r+jHxllo0OlZFmsi9ZrBf5u7KbRR+Nt/h/+qGvrEVNR1V/+q
	 +dq2wRUm6hNkaBak1reO3jJt3U+Oav4jcauCdGzb9LdGeiljtZerrUpKZkbgtBSKfi0CE
	 5QVEF5Xk4Ok+RtqfsmNrDouE340NuoBE6Saw1TTI3Hjd+VmyHnglCeHuEo25k6NFLJQxl
	 gBMbd06lYjQ7o0FLJqL0Zpn4btIqTVAaS2AlUSOwNGrc5xqmQKkhvzMMye6Mgd19F5g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797505449;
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
	bh=Oa/wuJgdKVG0VzKl8G/hABci9wIy3NCrpJfMj9JoFDA=;
	b=4A4v/lHSCXopQn09aKT9+YwN8nSLoo7Pf37/QjRAoBnEHQZAaqw3zDsWD7bE2jPXCZIo
	 nEBT8g2/hZJG+clnMYwoRWkB3o/UHx+mhI1ZoaSS4d6N16xP6KGrNL2CYxm9JF16iZsm/
	 5fv9d6rWQGREcZ5WxPaIulRZkawK88v8Tf10wXDa7M4UuuOnri943IyvGzxBCRrjcwOUi
	 jtQ/8sDr+nS+5V+aXYokWaISb7oBT5DGvzMD9JvZQlLEjSeEtRG1sShGDJE+3UyCWPZq0
	 cKRcn2mkfvdwnPPLq6ncBenv18GGuQS/7mzIR7CSpdy0VW1t1BJU/gwnrCHJg5WJyLg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=CbZOyhFK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.28
Received: from CY3PR05CU001.outbound.protection.outlook.com (mail-westcentralusazon11013028.outbound.protection.outlook.com [40.93.201.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C69D606A686;
	Thu, 17 Dec 2026 11:04:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C69D606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=CbZOyhFK
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=PPTp+WXcZ4TcdlJiCjaKXby9bXxEmxp3m5BQpmKG0PvyzTnJST9t2413On1aH7umYfHDB2mmAojPF2/oBPYLATX8c86tXGtZ2hlOS0ed2ASMvJfCM0Tax3QtzrmmcaOxrUT0oPfDqsqKZ2WUDQTFMLVHnH9vU6UF6EW0v2SzcoAtYjJLTYTNeAXaIEeyVs0X0IF3p5LWB+20KqgSZYpp6Nmu+3GeSfwV1n6oZ325gcspEUKAwJHFN/5pXUYY6IVDrYE29SPjfyOMy4sS5MVrleH2zkCI/t730xhbuR6KSKeWwwJDCtONNPQIxQKdFdNlLxoaIUiTW7qLxRZmiXQJLQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Oa/wuJgdKVG0VzKl8G/hABci9wIy3NCrpJfMj9JoFDA=;
 b=OL/ZkGA2P27d3R/AW88ixtQ8IhQlZ4dyiOILFgSGLQq9ugp2Z/UleS9xyjsBNMPB6mcXTnufScCID2GoVSPCI1m9zdJEwkOf4PGL8F3AJ7SBmzE6WvEQbAenlr2/tq45HSlYb8k3Rs0vjYd7RUZKgxZCNdjD5Hx74OVCQU4zc8HR+M7o3H/m/yQr33sXenXQu8EGZsLMA3MnCeTPCZn/F9WQgm6XUFmtIbpD08F5kwtPXkDc8xJYs4vrrQzvp6CkyTG4jbHOlfaO4PTbrzNnILsi+IjwfMB61qaLJMXvRAXOhiIcRQyYzsXjPwgB8+mT645TP9puFOnXzO6613kjTw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Oa/wuJgdKVG0VzKl8G/hABci9wIy3NCrpJfMj9JoFDA=;
 b=CbZOyhFKuXKmJ7DV2T+IOn0tZtQXWffel2wjzeOOPANSB5AVuwdNm2nDLa42HCrfeWHRhDInTK7EvDQq4zvganzat8Agv7wekyGcItSsRM8KPL3uyq/W2Ine4G2ZDQFA9Nz/ERdVhpZ3X73JZ+tJJW2cljv3kGvqr7QK57WzNBk=
Received: from CH0PR03CA0104.namprd03.prod.outlook.com (2603:10b6:610:cd::19)
 by CH9PR12MB966865.namprd12.prod.outlook.com (2603:10b6:610:315::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Thu, 17 Dec
 2026 11:04:03 +0000
Received: from CH1PEPF0005BD60.namprd02.prod.outlook.com
 (2603:10b6:610:cd:cafe::67) by CH0PR03CA0104.outlook.office365.com
 (2603:10b6:610:cd::19) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 17 Dec 2026 11:04:03 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 CH1PEPF0005BD60.mail.protection.outlook.com (10.167.244.249) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Thu, 17 Dec 2026 11:04:03 +0000
Received: from SATLEXMB11.amd.com (10.181.35.170) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 17 Dec
 2026 05:03:59 -0600
Received: from Satlexmb09.amd.com (10.181.42.218) by SATLEXMB11.amd.com
 (10.181.35.170) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.17; Thu, 17 Dec
 2026 03:03:58 -0800
Received: from amd-System-Product-Name.amd.com (10.180.168.240) by
 Satlexmb09.amd.com (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57
 via Frontend Transport; Thu, 17 Dec 2026 05:03:55 -0600
From: Vijendar Mukunda <Vijendar.Mukunda@amd.com>
To: <vkoul@kernel.org>
CC: <yung-chuan.liao@linux.intel.com>, <pierre-louis.bossart@linux.dev>,
	<Sunil-kumar.Dommati@amd.com>, <venkataprasad.potturu@amd.com>,
	<Syed.SabaKareem@amd.com>, <Mario.Limonciello@amd.com>, <Poojitha.N@amd.com>,
	<deep.harsora@dell.com>, <lee@kernel.org>, <Richard.Gong@amd.com>,
	<linux-sound@vger.kernel.org>, <linux-kernel@vger.kernel.org>, "Vijendar
 Mukunda" <Vijendar.Mukunda@amd.com>
Subject: [PATCH v10 20/23] soundwire: amd: fix interrupt gate and work drain ordering in PM ops
Date: Thu, 17 Dec 2026 16:26:02 +0530
Message-ID: <20261217110108.3531886-21-Vijendar.Mukunda@amd.com>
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
X-MS-TrafficTypeDiagnostic: CH1PEPF0005BD60:EE_|CH9PR12MB966865:EE_
X-MS-Office365-Filtering-Correlation-Id: e9089a5c-ba63-4ccb-cf41-08df5c2d75da
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|36860700016|82310400026|376014|56012099006|11063799006|6133799003|22082099003|18002099003|261028144727099003|261022105027099003|261009223027099003|261021123027099003|261026121527099003|261021121427099003|261102123227099003|261022075727099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	E50Z3fOI5NtHj2YtM0n8YQde86KA1FaxnCIrly1MLZw95V57+kHEgTtl45/uedHR7b/3KuAFcD8677xNHG+6W5RdDaaHN5aiyW5YTacL8K700LUFw3z5Td9UQDRG9l7xSswgS3vyu8Rju01roxiGOqlHuv7VBCkivu4MH+sHjD8G1ARtQYKmxe+G26qFYuRoh9Mv9xarGc6yxeGAXNhrapfDkA4yfhVqtboYIGSV0x/dKgmZIrHd8wxf729kNFtEAP60fLvr4yMAVwz1ECkEEI+60Lntyac6lU3bRs40gPsShbrOF0VvJv1ZnkV+shDPsmANpysJx5dKLb28BpGfcpGNSO4lwIcUd650E9k3JHJ0+iNvtd1/m6qgmmOqeVqh/S35VrS+zu0btngr5tcWYIp/LvkV4ZV1zm+E+ICm+CrssObpewVtI8v+f4pDh7FptG+FT+w2P2BvA0rpDapj2CI+wr85rAwOysU27PTx/dnXdoUk/zHA08yWGKBstdVuyNlGedoLg5/PPR5PaqyK1NmZoc0FhlVBvGkj0UC8zJ3lUgI4z+rMiQ8hIhgUOuxRa1z2u4zvbs8BbkUqhjr2E0Q3n8KQ3bMyfwgnjmPaGcVwQgD1dfa/bk4UdlFTOEaUPUM7kLB3wp40BH+Aq4e63w==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb10.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(36860700016)(82310400026)(376014)(56012099006)(11063799006)(6133799003)(22082099003)(18002099003)(261028144727099003)(261022105027099003)(261009223027099003)(261021123027099003)(261026121527099003)(261021121427099003)(261102123227099003)(261022075727099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	v9Z1i/t+xaWEmlLY0tPGs4VBunO+WMMgvxv5XO43Bg5eq4JaYyPVIfpcTCHfPYMiijgRIjQphxn4odnX7ID5WzruNIxPFCZFJrfJqYSKY2qz7ubvbA9Ta+zCZRpxQt5j77+0ObPSen4fCUETeKWt3c/atrEwCOyxCKNZJjcrfw10vGVSQOdrswHUTO9EFggF2CDKnq0WNrBIPqVNglgwAsuTWt1R0jHQA2QFgneAAgWyor5DDBqFu9HctZ8BnNEiD2GYtlxtiNXqsAMjFkufFqskdDiAyYI1V5hrQNJfatpWg8Zb4CzTU42PLAoy9UW6aZJZRlQjBhxvpH7X3mSZKFHDRJ21MYpLskcpguRneUSNywI4dFYLGymYt3uGZV5ev4o9h30qT/4sbUl9H1EmVfSM6yzwixwCMBcLL/mY74yWuiq1mnB3sw9qBSXT7qsd
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 11:04:03.0060
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: e9089a5c-ba63-4ccb-cf41-08df5c2d75da
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CH1PEPF0005BD60.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH9PR12MB966865

Fix ordering and sequencing bugs across the CLK_STOP_MODE and
POWER_OFF_MODE suspend paths:

amd_suspend():
- CLK_STOP_MODE: cancel_work_sync(&amd_sdw_work) ran without first
  closing the ACP_EXTERNAL_INTR_CNTL delivery gate or draining
  amd_sdw_irq_thread. An ISR already in flight when the drain
  completed could re-queue work after cancel_work_sync() returned,
  racing amd_sdw_clock_stop(). amd_sdw_wake_enable(false) preceding
  the work drain was also redundant: amd_disable_sdw_interrupts()
  already masks all SDW interrupt delivery including wake. The
  amd_enable_sdw_interrupts() call after clock stop restores all
  state-change, error, and delivery masks; in CLK_STOP_MODE only the
  SDW clock is gated so no state-change interrupt can be asserted after
  clock stop. The wake bit is not part of the restored masks; wake
  interrupts are only asserted when the system transitions to D3.
  If amd_sdw_host_wake_enable_by_rev() returns -EINVAL the operation
  aborts; this indicates an unrecognized acp_rev, which is an
  unsupported configuration on this driver.
- POWER_OFF_MODE: same missing gate closure and irq_thread drain
  before the work drain; a redundant amd_disable_sdw_interrupts()
  call was placed after clock stop instead of before the drains;
  amd_sdw_wake_enable(false) at the top of this branch was
  redundant because amd_disable_sdw_interrupts() (now moved first)
  already zeroes ACP_SW_STATE_CHANGE_STATUS_MASK_8TO11, which
  covers the wake bit.

amd_suspend_runtime():
- CLK_STOP_MODE: neither amd_sdw_irq_thread nor amd_sdw_work was
  drained at all before amd_sdw_clock_stop(); the interrupt delivery
  gate was not closed before the drains and not reopened after clock
  stop; amd_sdw_wake_enable(true) was placed before the drains
  instead of after clock stop. If amd_sdw_host_wake_enable_by_rev()
  returns -EINVAL the operation aborts; this indicates an unrecognized
  acp_rev, which is an unsupported configuration on this driver.
- POWER_OFF_MODE: missing gate closure, irq_thread drain, and work
  drain before clock stop; amd_disable_sdw_interrupts() was placed
  after clock stop instead of before.

Fixes: 86a4371b7697 ("soundwire: amd: fix for handling slave alerts after link is down")
Reported-by: Lee Jones <lee@kernel.org>
Closes: https://sashiko.dev/#/bug/linux-3b774ace-00cf-41e6-82eb-85cd43f5e1d6
Tested-by: Deep Harsora <deep.harsora@dell.com>
Signed-off-by: Vijendar Mukunda <Vijendar.Mukunda@amd.com>
---
 drivers/soundwire/amd_manager.c | 18 +++++++++++++-----
 1 file changed, 13 insertions(+), 5 deletions(-)

diff --git a/drivers/soundwire/amd_manager.c b/drivers/soundwire/amd_manager.c
index 436cf9a32c87..c8dff7628d9f 100644
--- a/drivers/soundwire/amd_manager.c
+++ b/drivers/soundwire/amd_manager.c
@@ -1455,17 +1455,20 @@ static int __maybe_unused amd_suspend(struct device *dev)
 	}
 
 	if (amd_manager->power_mode_mask & AMD_SDW_CLK_STOP_MODE) {
+		amd_disable_sdw_interrupts(amd_manager);
+		cancel_work_sync(&amd_manager->amd_sdw_irq_thread);
 		cancel_work_sync(&amd_manager->amd_sdw_work);
-		amd_sdw_wake_enable(amd_manager, false);
 		ret = amd_sdw_host_wake_enable_by_rev(amd_manager, false);
 		if (ret)
 			return ret;
 		ret = amd_sdw_clock_stop(amd_manager);
 		if (ret)
 			return ret;
+		amd_enable_sdw_interrupts(amd_manager);
 	} else if (amd_manager->power_mode_mask & AMD_SDW_POWER_OFF_MODE) {
+		amd_disable_sdw_interrupts(amd_manager);
+		cancel_work_sync(&amd_manager->amd_sdw_irq_thread);
 		cancel_work_sync(&amd_manager->amd_sdw_work);
-		amd_sdw_wake_enable(amd_manager, false);
 		ret = amd_sdw_host_wake_enable_by_rev(amd_manager, false);
 		if (ret)
 			return ret;
@@ -1476,7 +1479,6 @@ static int __maybe_unused amd_suspend(struct device *dev)
 		ret = amd_sdw_clock_stop(amd_manager);
 		if (ret)
 			return ret;
-		amd_disable_sdw_interrupts(amd_manager);
 		ret = amd_disable_sdw_manager(amd_manager);
 		if (ret)
 			return ret;
@@ -1516,18 +1518,24 @@ static int __maybe_unused amd_suspend_runtime(struct device *dev)
 		return 0;
 	}
 	if (amd_manager->power_mode_mask & AMD_SDW_CLK_STOP_MODE) {
-		amd_sdw_wake_enable(amd_manager, true);
+		amd_disable_sdw_interrupts(amd_manager);
+		cancel_work_sync(&amd_manager->amd_sdw_irq_thread);
+		cancel_work_sync(&amd_manager->amd_sdw_work);
 		ret = amd_sdw_host_wake_enable_by_rev(amd_manager, true);
 		if (ret)
 			return ret;
 		ret = amd_sdw_clock_stop(amd_manager);
 		if (ret)
 			return ret;
+		amd_enable_sdw_interrupts(amd_manager);
+		amd_sdw_wake_enable(amd_manager, true);
 	} else if (amd_manager->power_mode_mask & AMD_SDW_POWER_OFF_MODE) {
+		amd_disable_sdw_interrupts(amd_manager);
+		cancel_work_sync(&amd_manager->amd_sdw_irq_thread);
+		cancel_work_sync(&amd_manager->amd_sdw_work);
 		ret = amd_sdw_clock_stop(amd_manager);
 		if (ret)
 			return ret;
-		amd_disable_sdw_interrupts(amd_manager);
 		ret = amd_disable_sdw_manager(amd_manager);
 		if (ret)
 			return ret;
-- 
2.53.0

