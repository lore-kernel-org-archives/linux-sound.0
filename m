Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797505398;
	b=3/RtplCqfzxfskXOBR5TVmM654/7kgpHjXZ5S1fJfM2yV6rbZZp4k8FMzmlEXYALzEc5
	 WtmsSY2BangBN6/FGQq3V3+3eP7SgEeFnE5oIMRnjiHIUWa5tzKibA7qJOQrZe8cGD+UB
	 jMM4urjn+YWetQ9EoKZfXEFlZKnMDYAD3Om8Yr0mGU9qmMWAAqmfvYS3WkXO/rbtZG664
	 LreOyBvJNx3uEepseif3acwX+obxNKAW0fF5J0uw5whv0XB7eqAcVuARO8oZIO+UmX7o3
	 u28VRE2gihoGdl6UPfeh0rxVMNj+FjotuEWWq/EKmZngOBSTPmNa1owFbbig43ro5Xw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797505398;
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
	bh=QRrcDKL/7hzt2+seWdVGDb05FpXkN0Qh9KQ4NbVCxyI=;
	b=AeCRyYcBFadX0J211pbJn3/rS+Z/sHN0hjLN3b/ku4qBk/ajKwsKlNOlWYyGe64TSPYT
	 QwBPd4ElSmnMzkTJAq7cxetrgSEGWE1zxaUe5cewk2DCegtn6sWihSvcRukXyWanzWMSX
	 msXziqNyth/igOfgTGcv96Fb3KsErQT7Clvqn2FZ7DruPnbl+iRQekfceJegdpcFyFQtb
	 oKYM88ZjpiK8fmy7jClA7CH/wDywEJe7eYJdfME6lRZQmBkv79Jobg/6V8x+5kR05usSJ
	 JnsJ5eYE2wyLae0NjjTGrlWzNTnlmn2UxnUOErjvMl8duxk+0SSWmvHArby7QgURMBA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b="aB/08L3U";
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.13
Received: from SN4PR0501CU005.outbound.protection.outlook.com (mail-southcentralusazon11011013.outbound.protection.outlook.com [40.93.194.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA517606A31D;
	Thu, 17 Dec 2026 11:03:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA517606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=aB/08L3U
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=O86TbU96Q/9ik/c1aJJgroCi56Do43cT0gAyBbyCCiLyWP49nmfDABYguVu99F76gg/HW+RaLnif9yFth+vytAJN8JIkXMCySNDsbIpmfovEpJa7cSBH3yyU1sSNknXG71TIfrvjD5a0lNJpxgqmB3Aud0IkBAljKyUt/S9UElopfBlCUPJvxE1Lfdhc3BmDyLD0m12hG2Mu+oFkNcYmFLwGWiB2KReWeHlgiUoUg0KOT6Fv4k88G+/A8AObY0tkfn2wkF6cUif7jEg2guQoLR57OqxqQwnOoWQc/vC6Xr5AjIFVOJa+5PAkCEKY1njcUhNvzao0wN+poHCCUZSrGg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=QRrcDKL/7hzt2+seWdVGDb05FpXkN0Qh9KQ4NbVCxyI=;
 b=XN2MFvHuw/vjQK07zwkyByWRSZG5X7z0GQl+7W6Nkk+cJGA2jfGuKyjYViW1/g9ENxaT7l23rbUJwsgPBUqqUA9E2R6mK9dGGedEOtmwabRDgwPZUUEWHaTOJDocPfc6OhYqSh2jn3MlhDUYKPYpO6cqXPPlgi7Lv5+lmagXFbaXZBYL/FFDeU+gPhjWo31h6isEpKKpQxWVm0FdhU4JLnOeWPvnhiOqNZ8YaMHt6WaEComqbVNWLcgnqRG1rDcH7wX9pH3JVL5KsXncO9JoiLuMDknXiNsRbT6bq2xlGc2a+xpob1Wt4XTkY/eVakEQRyDRjU4R6QCDh3GjnZcdiA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=QRrcDKL/7hzt2+seWdVGDb05FpXkN0Qh9KQ4NbVCxyI=;
 b=aB/08L3USrmseYFTEWLa8jpbr/hiyoUQnTMLW6AGbMqWR9p1+evhT2VOIo/y/53Pfc1Xl0IIQyaOFl7j4AUEjv4T+0WOHN3lctyPmxbO65Uv3hYziw3dxxCBr/1OaMZZKKF+05NNPehfFdZ8LwhJgIPMFk0uYyy/zT3AAhJEpI0=
Received: from CH2PR18CA0013.namprd18.prod.outlook.com (2603:10b6:610:4f::23)
 by IA0PR12MB7626.namprd12.prod.outlook.com (2603:10b6:208:438::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Thu, 17 Dec
 2026 11:03:10 +0000
Received: from CH1PEPF0005BD5C.namprd02.prod.outlook.com
 (2603:10b6:610:4f:cafe::49) by CH2PR18CA0013.outlook.office365.com
 (2603:10b6:610:4f::23) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 17 Dec 2026 11:03:10 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 CH1PEPF0005BD5C.mail.protection.outlook.com (10.167.244.245) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Thu, 17 Dec 2026 11:03:09 +0000
Received: from SATLEXMB11.amd.com (10.181.35.170) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 17 Dec
 2026 05:03:03 -0600
Received: from Satlexmb09.amd.com (10.181.42.218) by SATLEXMB11.amd.com
 (10.181.35.170) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.17; Thu, 17 Dec
 2026 03:03:03 -0800
Received: from amd-System-Product-Name.amd.com (10.180.168.240) by
 Satlexmb09.amd.com (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57
 via Frontend Transport; Thu, 17 Dec 2026 05:02:59 -0600
From: Vijendar Mukunda <Vijendar.Mukunda@amd.com>
To: <vkoul@kernel.org>
CC: <yung-chuan.liao@linux.intel.com>, <pierre-louis.bossart@linux.dev>,
	<Sunil-kumar.Dommati@amd.com>, <venkataprasad.potturu@amd.com>,
	<Syed.SabaKareem@amd.com>, <Mario.Limonciello@amd.com>, <Poojitha.N@amd.com>,
	<deep.harsora@dell.com>, <lee@kernel.org>, <Richard.Gong@amd.com>,
	<linux-sound@vger.kernel.org>, <linux-kernel@vger.kernel.org>, "Vijendar
 Mukunda" <Vijendar.Mukunda@amd.com>
Subject: [PATCH v10 06/23] soundwire: amd: fix IRQ thread dropping STATUS_0TO7 on simultaneous wake
Date: Thu, 17 Dec 2026 16:25:48 +0530
Message-ID: <20261217110108.3531886-7-Vijendar.Mukunda@amd.com>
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
X-MS-TrafficTypeDiagnostic: CH1PEPF0005BD5C:EE_|IA0PR12MB7626:EE_
X-MS-Office365-Filtering-Correlation-Id: 122abdfd-7566-4ad6-480d-08df5c2d563c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|23010399003|36860700016|1800799024|376014|11063799006|56012099006|22082099003|18002099003|261021123027099003|261009223027099003|261022105027099003|261102123227099003|261026140227099003|261028144727099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	MWptBkXhYOoUEk7JpwlwlUDgW3bN1YRwWBuyW/qb6o5QTTH56V20ov8LUDb80fEBxQB9d/FYzmMCaQzjDSbl9WuUbXZiBXd8y2bd+qYsLXj5Zpa+Q5QgFNDgQclQr+kcIeLGNzq8gNJbas7jBmYHOEIBGwqMr2yvkZAhmMS09Be3rcu9gNYGPkPAbtKqE7lcaPreU46VQ5M3i0sq2DXJH5GCzv5Y9fZ5/7WFeYeJE3KszyeC59MmGYzwux0P4rkHgmqlGkWsqbT2MRsc/QuxtllI8ReC4lvxc3xOLQtv0UoGfHGu8ennBP6ITzJ0+PXNzGOPuzO2QEvbnLZ8+pbcHL/zbUUdGMDVuAzMtJORudAkKcEtdFJ3YDVCuvj/kVi1/OoQjRuJPS4iuEUuDFYtUrhS+eFCo9M5ldaLajfbQWfMOgVwZ5rc1aP7CiPOuIFPEU71U8Z8nguiqHtjf4rL8dc8jNhlGdar7isgPTRXuaRQm7oBTNJwvS4PLMGF9guWRg28oWH0UMqB+bGEnDfZUgwfNKP0CY08XLXBPFKzg5i6TExKFvotpvJPUHxvmXWh7ULHNWSIblJx7WYd5fzQi36WFFbzyjnaBdX0OdXRoAzPQqi1GcxRzFtP8BRFU5FvYckdghHgGEt3pid0lxMHp6BBdPbwn7YpzVNqEulTOxolRgLc+viY/lmb7Z82Hfkkclm9ApLngLwcmXpjFX3NTg==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb10.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(23010399003)(36860700016)(1800799024)(376014)(11063799006)(56012099006)(22082099003)(18002099003)(261021123027099003)(261009223027099003)(261022105027099003)(261102123227099003)(261026140227099003)(261028144727099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	6ko6Bb65WBT1mEC6xnbFPrugtQnLNz1whwnFxJZ4SuZVXgi1MHQaVAqGSgyOLpF0kbZawyD5E5wXj4GkVd1XNf05psyKWpF+eXMBRQPq9aZpoExH4b3P+kVQGtK5/sKHII2A7Akpea07OmBi6O6cRruUIjEQcLNeRi1YFHXSyrYHWUhTxLB3/ngTco+7N+2lSSFsmmFLFr0EKGvEXzl08RAHxQfZaBhdAXJwww0NwKtwDfNDT/KV5R6Suf8tRjhuiYc2yIiFIeRO0fSNVQgA5J+4VmD9Llht8mSjjPXSMD+xQAqzWPjSTcAXsmnMLenICX44CvbUWwJBTT0VzxPtJ+EeWXy+bB6gbN9W+lgWHuKaN1auMShEAOGcVjr3LUkqcz/Pbh4ZNJhxKQ60hduHxt99UCqyejNhNygGf81H1lZ0Xo96z3ZCBtH8M4ewcB1z
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 11:03:09.9650
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 122abdfd-7566-4ad6-480d-08df5c2d563c
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CH1PEPF0005BD5C.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PR12MB7626

When a wake interrupt and a device-state change arrived simultaneously,
amd_sdw_irq_thread() returned early after the wake path, silently
discarding the STATUS_0TO7 bits.

Remove the early return and fall through to the normal slave-status
processing path. Clear the wake bit from the local status_change_8to11
copy before proceeding so the remaining status checks are not confused
by the wake bit.

Fixes: 66c878838f37 ("soundwire: amd: handle SoundWire wake enable interrupt")
Tested-by: Deep Harsora <deep.harsora@dell.com>
Signed-off-by: Vijendar Mukunda <Vijendar.Mukunda@amd.com>
---
 drivers/soundwire/amd_manager.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/soundwire/amd_manager.c b/drivers/soundwire/amd_manager.c
index 10544a69ff80..94ad728ad555 100644
--- a/drivers/soundwire/amd_manager.c
+++ b/drivers/soundwire/amd_manager.c
@@ -1111,8 +1111,11 @@ static void amd_sdw_irq_thread(struct work_struct *work)
 
 	dev_dbg(amd_manager->dev, "[SDW%d] SDW INT: 0to7=0x%x, 8to11=0x%x\n",
 		amd_manager->instance, status_change_0to7, status_change_8to11);
-	if (status_change_8to11 & AMD_SDW_WAKE_STAT_MASK)
-		return amd_sdw_process_wake_event(amd_manager);
+
+	if (status_change_8to11 & AMD_SDW_WAKE_STAT_MASK) {
+		amd_sdw_process_wake_event(amd_manager);
+		status_change_8to11 &= ~AMD_SDW_WAKE_STAT_MASK;
+	}
 
 	if (status_change_8to11 & AMD_SDW_PREQ_INTR_STAT) {
 		amd_sdw_read_and_process_ping_status(amd_manager);
-- 
2.53.0

