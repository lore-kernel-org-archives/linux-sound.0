Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.68
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797505444;
	b=3h/Nq4e2sacW4DB9mKM5Jf3KyTHg98yGsueFxqV+/5ySQd6qSpQv7odBdRNKB7XWV5aO
	 LxqCnheFOJYStDEXYtUAtAd4BtQAW1D2TFZLR+9iRUW5Zn8HMYDQeQjYrGa8ssuEgtnCj
	 L0cYUP+H+zviArPXX28z04BFP2b1Vh/QWBmlRvuNFiL19eZPDWm49TeYtrTFcKJ8ugzcy
	 bYG3gEWvrFR5wWp/81cDrgme18g92vyRc3Dve1ysJ+BMUTzeO/69sqeHC4fWcRzIeBGeA
	 y0fkG94WOuDyBOJmheB9SeeLguwLyKE99c53lzdkD6qgp0NQobez72Jfta1m3wwIiFg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797505444;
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
	bh=VqwmZs+aUZ/SJhcmV+VcG2zLg3molHb3bPfgUdDBijQ=;
	b=iUJ5n4p3VL/ddEGKE03LSVXkvaJZLvbVFib9wo9UB1n7/1gMuxQmtizMEMKLid1EBQlR
	 2DnliOHsMQCiPOxDpIo6G4OIvKn+khjN6INJx+Vn98gp4dznhmMFYW6w9EkdWZT4etmFw
	 jOZfid2ZYPmeo2ZMwyb/th4N60NZ7GycS2YYbYP1S/IOkARVYx2/CCsyPvykio1zP8hGN
	 5D4AB0gPefXp+P/awp6bmg96ahZp5NAzZpYNcZP5HckaG1Nbop8EzXdH/jokP2weiza/7
	 jSE3HgE91+goEOutmZY7dPiNyyFiyD8AmFsraJKicMBgp1AxAXAlAkEkc76HSS//FZA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b="a/H//Ohh";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.68
Received: from SJ2PR03CU001.outbound.protection.outlook.com (mail-westusazon11012068.outbound.protection.outlook.com [52.101.43.68])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A71F606A32F;
	Thu, 17 Dec 2026 11:04:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A71F606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=a/H//Ohh
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=AnZvVfX8MOo34MUiQ8Mu6bmohimXDslxW8KClF4VRfqy2vSN0ic+Pzp2Sk3GfT1BO1UG9NzCbSmm3CK9OQNi1mzb51A98Zjqp7Q7PpXn0orjA7zdmL4WO8+3AMMJSZCRK7Xe5qT6F1SA7eNpJOI0c+QvsmzbYXfOZx0gE0FreZ0LqRHfsXZr6gih+dMF3fdto6yN1R7CzFgN6voFfe0/QCxvxZtcaF2PZuFaOWUKs7EHkXFqkEPzLwXF94Lv5or4jJ9aX2e/hWOvqxvWZvHWYjZ2Wi+Fx/AiKeBp0fxbdOirpB3szYVE50zVkXh+z/NcI7NiVfpm4Snxt5CMD90jtw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=VqwmZs+aUZ/SJhcmV+VcG2zLg3molHb3bPfgUdDBijQ=;
 b=rh0Nb94YdoVEv6nPH8PAxGJg/QcRYK7GYVFP485LzvVfAbDpMpVNPNqt/tB1/F3sRYCDbRclB/z1+gmHluuf7ZjShwi/7EQJkMngkDK2lGP97p1J6eqN393SxymzwIRQMLTVUqc0hMIS28c4EQp1krKGsBD2Pr/SnSiCj0+mTd2h3NDMzqvmXVIJsHYRtxQiPBV/o4k4Kdtirkjxyla67DXVRjAU7bNlp5Xxyr6cdgAjmdhucQDgB92SBpeL5hdYoP+Q8pGsxwbI0q7SykjnsTWtub+7G8uu9otuxiu5CMd883SBVMwthlTxQGgJyXHfBrMYe10gaDwoUXiENUPvJQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=VqwmZs+aUZ/SJhcmV+VcG2zLg3molHb3bPfgUdDBijQ=;
 b=a/H//OhhrfNqcOufqAc4FSkanwoX8QD+8Eal7g5im54hUKqnuR37eVlwWpGn6YNAYgBGRwNhxTmY1JbpUk3p1Fq7m9+p/K4h1VFITff56YbBcxs83o8FQkdzd+6e8kdiObf9LBvCjCCZoOr9m1xsWxi3OY+822o7nKa8vtIG5Qc=
Received: from CH0PR03CA0091.namprd03.prod.outlook.com (2603:10b6:610:cd::6)
 by IA4PR12MB9836.namprd12.prod.outlook.com (2603:10b6:208:5d0::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.16; Thu, 17 Dec
 2026 11:03:59 +0000
Received: from CH1PEPF0005BD60.namprd02.prod.outlook.com
 (2603:10b6:610:cd:cafe::10) by CH0PR03CA0091.outlook.office365.com
 (2603:10b6:610:cd::6) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 17 Dec 2026 11:03:59 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 CH1PEPF0005BD60.mail.protection.outlook.com (10.167.244.249) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Thu, 17 Dec 2026 11:03:59 +0000
Received: from SATLEXMB12.amd.com (10.181.35.171) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 17 Dec
 2026 05:03:55 -0600
Received: from Satlexmb09.amd.com (10.181.42.218) by SATLEXMB12.amd.com
 (10.181.35.171) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.17; Thu, 17 Dec
 2026 03:03:54 -0800
Received: from amd-System-Product-Name.amd.com (10.180.168.240) by
 Satlexmb09.amd.com (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57
 via Frontend Transport; Thu, 17 Dec 2026 05:03:51 -0600
From: Vijendar Mukunda <Vijendar.Mukunda@amd.com>
To: <vkoul@kernel.org>
CC: <yung-chuan.liao@linux.intel.com>, <pierre-louis.bossart@linux.dev>,
	<Sunil-kumar.Dommati@amd.com>, <venkataprasad.potturu@amd.com>,
	<Syed.SabaKareem@amd.com>, <Mario.Limonciello@amd.com>, <Poojitha.N@amd.com>,
	<deep.harsora@dell.com>, <lee@kernel.org>, <Richard.Gong@amd.com>,
	<linux-sound@vger.kernel.org>, <linux-kernel@vger.kernel.org>, "Vijendar
 Mukunda" <Vijendar.Mukunda@amd.com>
Subject: [PATCH v10 19/23] soundwire: amd: replace >= ACP70 with explicit switch/case in PM paths
Date: Thu, 17 Dec 2026 16:26:01 +0530
Message-ID: <20261217110108.3531886-20-Vijendar.Mukunda@amd.com>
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
X-MS-TrafficTypeDiagnostic: CH1PEPF0005BD60:EE_|IA4PR12MB9836:EE_
X-MS-Office365-Filtering-Correlation-Id: 37051550-5c67-41f2-1747-08df5c2d73e5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|23010399003|82310400026|36860700016|22082099003|261028144727099003|18002099003|10067099003|261021121427099003|261022075727099003|261022105027099003|261026121527099003|261021123027099003|261026140227099003|261009223027099003|261102123227099003|5023799004|56012099006|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info:
	xzNgKanc5yqf0y9Lb/80p0ItYfXJNUphYetAMjpunIMapr+bQV2tApERVfEfdJFWGoBMsmCw5tp6BL/vTid/JlQlCTTgYy8wmvFdpQcnUCLwabF8xGa5Qj22Cl7WgThBdZBuKbrs3r0aqzxEtqhxToYLxIV9DSjuhDy9GaEcH6rCSWyv3qQ6O9Yoxsh8TeNZyW6CCGWlIpflZtYp9YtjM/93uagUDneOHqrR/lNQX0N3uZGirRA71p3ZvmR9MKBN/4bJXblK9g2HmyTmuV8uQSr+0coP+xYD/UnOU3kpjrYl0EH5MjOxnYq+GhZMz6wDWtWgkLtWbUOlznHNE0nhNV+cSc50r1AGZrvNnLa093aK4x3viigBmGiObLzuA/PDzIvQWkk7lUXXVv2b7YGBq+DIkiZcypvoDg7q3zosRp2Wk77Rf6jTeOOeenDUk2z7eXX6370eN9ulRLQnWl6hn4KD/tX40trV2sYAgJNkH4cGdjv3C+7h33i6lU3merm7rxM5vDCDk22xijIySFG4PvUKMNxQbNwbEObnzsLAEfN1wajRnMFd/cHkQR3MbHpYY3Tl9CZ20CHrf6vRjQKfvBGhQ7SXb4Bw3Yy1+rONT6Czb2KEV8Egva58AxBqhfQX1V1SCO27/q8Ren6xtvXc9zHG7GYeuy8cO6yG4NStaVtClHCptF/Q8XknYdl3W6VjOtzVTfM6dhC1Tskd7GHgiw==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb10.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(1800799024)(23010399003)(82310400026)(36860700016)(22082099003)(261028144727099003)(18002099003)(10067099003)(261021121427099003)(261022075727099003)(261022105027099003)(261026121527099003)(261021123027099003)(261026140227099003)(261009223027099003)(261102123227099003)(5023799004)(56012099006)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	0TIkcDfqinGUMsrF8UMi+TLDyTtACpHqi/cVcKvJp+1o5nVIezxSoWRdfTr7SSdjbr7AGva70crz5oB4wV5OWTK0LFwTXOGlUWQMTjZvqDNmh6uN43/76wrFAW9PU0gldYtPgrWijMOrCnuYAdJ6GDb2ntzj6za/tmtKTu94T0xy0cWiqpljJiwqB8KQ534lYx9jFrtHAI7ScPDpRXIszcNHD6eOt+d48LXPIZI7XM0wQFwm9H8ETgXoBQzAkh3spJnU6UNMcnnDvfXxqTcW9oI5w1lqqUoDvafPzvqMQ19k88RxT7XwOmuSQOKUqCpKgiIUkkgDfZYqo2USScoDpbtZVGY/V8aHEhi8Omkr7G9gnIK4Cp8SO8CFPwzWhepECIT2Feejxm6KEf934YWn4acdMCEKUpU3lrzEqytTUm3eeyYiKpmNkk+g3fWiL6QK
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 11:03:59.7280
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 37051550-5c67-41f2-1747-08df5c2d73e5
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CH1PEPF0005BD60.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA4PR12MB9836

Replace open-ended acp_rev >= ACP70_PCI_REV_ID comparisons in
amd_suspend(), amd_suspend_runtime(), and amd_resume_runtime() with
explicit per-revision handling enumerating ACP63, ACP70, ACP71, and
ACP72, so that every supported revision is handled explicitly.

The host wake enable step is guarded by acp_rev at six PM call sites.
Factor that repeated block into amd_sdw_host_wake_enable_by_rev() to
avoid duplicating the switch/case at every site. The remaining device
state transitions keep an inline switch/case as one of them carries
additional PME handling.

An unrecognised revision cannot reach these PM callbacks because
amd_sdw_manager_probe() already validates acp_rev with the same switch
and fails registration for anything unknown. The switch default therefore
emits dev_err() and returns -EINVAL to make the unexpected case visible
while keeping the error path consistent across all PM operations.

Tested-by: Deep Harsora <deep.harsora@dell.com>
Signed-off-by: Vijendar Mukunda <Vijendar.Mukunda@amd.com>
---
 drivers/soundwire/amd_manager.c | 100 +++++++++++++++++++++-----------
 1 file changed, 66 insertions(+), 34 deletions(-)

diff --git a/drivers/soundwire/amd_manager.c b/drivers/soundwire/amd_manager.c
index af9f277f59e1..436cf9a32c87 100644
--- a/drivers/soundwire/amd_manager.c
+++ b/drivers/soundwire/amd_manager.c
@@ -1425,6 +1425,23 @@ static int __maybe_unused amd_pm_prepare(struct device *dev)
 	return 0;
 }
 
+static int __maybe_unused amd_sdw_host_wake_enable_by_rev(struct amd_sdw_manager *amd_manager,
+							  bool enable)
+{
+	switch (amd_manager->acp_rev) {
+	case ACP63_PCI_REV_ID:
+		break;
+	case ACP70_PCI_REV_ID:
+	case ACP71_PCI_REV_ID:
+	case ACP72_PCI_REV_ID:
+		return amd_sdw_host_wake_enable(amd_manager, enable);
+	default:
+		dev_err(amd_manager->dev, "unexpected acp_rev 0x%x\n", amd_manager->acp_rev);
+		return -EINVAL;
+	}
+	return 0;
+}
+
 static int __maybe_unused amd_suspend(struct device *dev)
 {
 	struct amd_sdw_manager *amd_manager = dev_get_drvdata(dev);
@@ -1440,22 +1457,18 @@ static int __maybe_unused amd_suspend(struct device *dev)
 	if (amd_manager->power_mode_mask & AMD_SDW_CLK_STOP_MODE) {
 		cancel_work_sync(&amd_manager->amd_sdw_work);
 		amd_sdw_wake_enable(amd_manager, false);
-		if (amd_manager->acp_rev >= ACP70_PCI_REV_ID) {
-			ret = amd_sdw_host_wake_enable(amd_manager, false);
-			if (ret)
-				return ret;
-		}
+		ret = amd_sdw_host_wake_enable_by_rev(amd_manager, false);
+		if (ret)
+			return ret;
 		ret = amd_sdw_clock_stop(amd_manager);
 		if (ret)
 			return ret;
 	} else if (amd_manager->power_mode_mask & AMD_SDW_POWER_OFF_MODE) {
 		cancel_work_sync(&amd_manager->amd_sdw_work);
 		amd_sdw_wake_enable(amd_manager, false);
-		if (amd_manager->acp_rev >= ACP70_PCI_REV_ID) {
-			ret = amd_sdw_host_wake_enable(amd_manager, false);
-			if (ret)
-				return ret;
-		}
+		ret = amd_sdw_host_wake_enable_by_rev(amd_manager, false);
+		if (ret)
+			return ret;
 		/*
 		 * As per hardware programming sequence on AMD platforms,
 		 * clock stop should be invoked first before powering-off
@@ -1473,10 +1486,19 @@ static int __maybe_unused amd_suspend(struct device *dev)
 			amd_manager->pad_fully_torn_down = true;
 		}
 	}
-	if (amd_manager->acp_rev >= ACP70_PCI_REV_ID) {
+	switch (amd_manager->acp_rev) {
+	case ACP63_PCI_REV_ID:
+		break;
+	case ACP70_PCI_REV_ID:
+	case ACP71_PCI_REV_ID:
+	case ACP72_PCI_REV_ID:
 		ret = amd_sdw_set_device_state(amd_manager, AMD_SDW_DEVICE_STATE_D3);
 		if (ret)
 			return ret;
+		break;
+	default:
+		dev_err(amd_manager->dev, "unexpected acp_rev 0x%x\n", amd_manager->acp_rev);
+		return -EINVAL;
 	}
 	return 0;
 }
@@ -1495,11 +1517,9 @@ static int __maybe_unused amd_suspend_runtime(struct device *dev)
 	}
 	if (amd_manager->power_mode_mask & AMD_SDW_CLK_STOP_MODE) {
 		amd_sdw_wake_enable(amd_manager, true);
-		if (amd_manager->acp_rev >= ACP70_PCI_REV_ID) {
-			ret = amd_sdw_host_wake_enable(amd_manager, true);
-			if (ret)
-				return ret;
-		}
+		ret = amd_sdw_host_wake_enable_by_rev(amd_manager, true);
+		if (ret)
+			return ret;
 		ret = amd_sdw_clock_stop(amd_manager);
 		if (ret)
 			return ret;
@@ -1512,12 +1532,10 @@ static int __maybe_unused amd_suspend_runtime(struct device *dev)
 		if (ret)
 			return ret;
 		amd_sdw_wake_enable(amd_manager, true);
-		if (amd_manager->acp_rev >= ACP70_PCI_REV_ID) {
-			ret = amd_sdw_host_wake_enable(amd_manager, true);
-			if (ret)
-				return ret;
-		} else if ((amd_manager->acp_rev == ACP63_PCI_REV_ID) &&
-			   amd_manager->wake_en_mask) {
+		ret = amd_sdw_host_wake_enable_by_rev(amd_manager, true);
+		if (ret)
+			return ret;
+		if (amd_manager->acp_rev == ACP63_PCI_REV_ID && amd_manager->wake_en_mask) {
 			writel(0x00, amd_manager->mmio + ACP_SW_STATE_CHANGE_STATUS_8TO11);
 			writel(0x00, amd_manager->mmio + ACP_SW_STATE_CHANGE_STATUS_0TO7);
 			WRITE_ONCE(amd_manager->interrupt_enabled, true);
@@ -1535,7 +1553,12 @@ static int __maybe_unused amd_suspend_runtime(struct device *dev)
 		 */
 		amd_sdw_oe_ctrl(amd_manager, false);
 	}
-	if (amd_manager->acp_rev >= ACP70_PCI_REV_ID) {
+	switch (amd_manager->acp_rev) {
+	case ACP63_PCI_REV_ID:
+		break;
+	case ACP70_PCI_REV_ID:
+	case ACP71_PCI_REV_ID:
+	case ACP72_PCI_REV_ID:
 		ret = amd_sdw_set_device_state(amd_manager, AMD_SDW_DEVICE_STATE_D3);
 		if (ret)
 			return ret;
@@ -1547,6 +1570,10 @@ static int __maybe_unused amd_suspend_runtime(struct device *dev)
 				dev_dbg(amd_manager->dev, "ACP_PME_EN:0x%x\n", val);
 			}
 		}
+		break;
+	default:
+		dev_err(amd_manager->dev, "unexpected acp_rev 0x%x\n", amd_manager->acp_rev);
+		return -EINVAL;
 	}
 	return 0;
 }
@@ -1568,11 +1595,9 @@ static int __maybe_unused amd_resume_runtime(struct device *dev)
 		ret = amd_sdw_clock_stop_exit(amd_manager);
 		if (ret)
 			return ret;
-		if (amd_manager->acp_rev >= ACP70_PCI_REV_ID) {
-			ret = amd_sdw_host_wake_enable(amd_manager, false);
-			if (ret)
-				return ret;
-		}
+		ret = amd_sdw_host_wake_enable_by_rev(amd_manager, false);
+		if (ret)
+			return ret;
 	} else if (amd_manager->power_mode_mask & AMD_SDW_POWER_OFF_MODE) {
 		if (amd_manager->pad_fully_torn_down) {
 			amd_sdw_pad_ctrl(amd_manager, true);
@@ -1592,11 +1617,9 @@ static int __maybe_unused amd_resume_runtime(struct device *dev)
 		mutex_lock(&amd_manager->bus.msg_lock);
 		amd_manager->ping_slave_stat = U32_MAX;
 		mutex_unlock(&amd_manager->bus.msg_lock);
-		if (amd_manager->acp_rev >= ACP70_PCI_REV_ID) {
-			ret = amd_sdw_host_wake_enable(amd_manager, false);
-			if (ret)
-				return ret;
-		}
+		ret = amd_sdw_host_wake_enable_by_rev(amd_manager, false);
+		if (ret)
+			return ret;
 		val = readl(amd_manager->mmio + ACP_SW_CLK_RESUME_CTRL);
 		if (val) {
 			val |= AMD_SDW_CLK_RESUME_REQ;
@@ -1622,10 +1645,19 @@ static int __maybe_unused amd_resume_runtime(struct device *dev)
 			return ret;
 		amd_sdw_set_frameshape(amd_manager);
 	}
-	if (amd_manager->acp_rev >= ACP70_PCI_REV_ID) {
+	switch (amd_manager->acp_rev) {
+	case ACP63_PCI_REV_ID:
+		break;
+	case ACP70_PCI_REV_ID:
+	case ACP71_PCI_REV_ID:
+	case ACP72_PCI_REV_ID:
 		ret = amd_sdw_set_device_state(amd_manager, AMD_SDW_DEVICE_STATE_D0);
 		if (ret)
 			return ret;
+		break;
+	default:
+		dev_err(amd_manager->dev, "unexpected acp_rev 0x%x\n", amd_manager->acp_rev);
+		return -EINVAL;
 	}
 	return 0;
 }
-- 
2.53.0

