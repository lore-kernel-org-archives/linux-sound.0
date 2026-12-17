Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797505387;
	b=q/gQJaK+O2Zsuc44WgjlbP/A2o4WwLkuZTp6hj5LSd+d4B5t+bierAuFbwHipNdGcz1Y
	 FAAt+0313Ak/xXTh+hB82RaKSsr3twjgFHUpBSWiCfIgV1NAJs15hqiEh9jjalZ7LeXAb
	 1J9bgSC+OwlaU8zqIuiUmVDELxSuQOr0WRRvpM0hHAyluz6LWa1JAD4l/REooJKgaXyqH
	 SIEr0qdUOP6M3Ei8P+v3mWK4RtdsN3Zenl+qO389cQ8dGdn3qZ5V5A16zxNPaIcU9IwNh
	 Y3Y/ze6t/zwzrXcBmSrjTQzPE/xj31FaFsipBraEJTR5bExAoPAIbqWUtm4a929kNyQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797505387;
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
	bh=jrIq7R2s/D5tLZhX4DnJ9dqCohV4JtG0m/j6OrDEOZ0=;
	b=hVy0Scre6CfgIVTPKsK/scj6uUAZ4XBYcZkheL/Ic7SBfmjdnlWb87TxH9bn7LlxGJzq
	 YUJLLjMMJd58L/JoVmd3ae7BIYh/5XYCRJJgLFuM6BZp9dPnU+Do1rLj/QC2O+ME0/Y0K
	 nuqPMjiHk/zU4XXdzdr4XKWKsWZPuLYgSLpAm0QE2vG+90B99xNyCcSA+YN1M8tWogRHf
	 scED6hvGSvQL26zWIW+nsWsLbyqu9d8BcxZnoopfdES3XajMThGQv5mp0L8C5PS69Tvql
	 Lmc0TGRALBaYxuo8tWSq0Viklrtydwy8HgfF3OLasqYZ/pIeIjKprQ6Zxcedoz3K6cA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=IXPPg9j4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.54
Received: from BL2PR02CU003.outbound.protection.outlook.com (mail-eastusazon11011054.outbound.protection.outlook.com [52.101.52.54])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B5B1606A33A;
	Thu, 17 Dec 2026 11:03:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B5B1606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=IXPPg9j4
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=rFZyeJeMQ6kLVO7saSBFGVGu1lHxAyqqJpmYVLf12usHb7kXjwYYmfK3azNofeimZdjkiZcnRuWd/w4iiz3lXdj0nGh4jI1m5WKOB4Y817juKANKicsnJdQooI7Qwcz74RknRn3TjhbkRsx1nuX8dqzXgf+Vld3vs0p7KpJ+5+HQrXVrKlQxXACIqDMGjQH0HAcgYZl2DsGY6E6VXrSv0Kbzisr99MP0eduLnHTkGhb+t5CxcrzpIn1Pv2DoAdZztvz9OpFWPDdFfcwQlZaFs+h8FIoATh+jlzkI6lVEKWFnGGCcB6LaYeQpGKy5a9KEJD+0scxcXgRWegWmwhpO/w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=jrIq7R2s/D5tLZhX4DnJ9dqCohV4JtG0m/j6OrDEOZ0=;
 b=JtIMnrFaTJon9wmJNx37W4rd8b/K3wjo4uf5uEthE5jVVxKvZoefXlCy6k4cJlk7eBgwZHmTCprBOLYosaSydD5GaEN5X08bJ/UeUPEMKKiOmfB46rAppmj9Nm+sXN6J8kziwvmNvEjt8ZM5Ld5i18DWn6Xiei5V3AdawksTcYEtdF/Swkprf/c85YhObV3feTg+/AwU6KMxiRFrZ6Zzj2+I04ahnRzCNUpcZuGaInyB4ziX+Cz8ayYb3zH6TTUScneJOoEZ5V/u0srwt6rAcaHcM2e1YAgBkk0v2JtzSWaBfAfGlUWJLEWtZA9NcvDWE8hnwg/tCYPV3rWe2EkjbQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=jrIq7R2s/D5tLZhX4DnJ9dqCohV4JtG0m/j6OrDEOZ0=;
 b=IXPPg9j4i24tC6GbfuDp9m2KxeDmMpMTk8wXZpsPZS3KEg0t6FqHDvsSuZ1N7hDaVEWV4Jbe/7jl43i+drEiq5vW9X08BrMTgWwaTNVxHYRkY3WATD5HE+m4Up60qFQ9S45hU/5kbKvv+NlFdBuXWi7khLpdQQgHS4XrZG79SRs=
Received: from CH0PR03CA0335.namprd03.prod.outlook.com (2603:10b6:610:11a::31)
 by IA0PR12MB8208.namprd12.prod.outlook.com (2603:10b6:208:409::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Thu, 17 Dec
 2026 11:03:01 +0000
Received: from CH1PEPF0005BD5F.namprd02.prod.outlook.com
 (2603:10b6:610:11a:cafe::6a) by CH0PR03CA0335.outlook.office365.com
 (2603:10b6:610:11a::31) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 17 Dec 2026 11:03:00 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 CH1PEPF0005BD5F.mail.protection.outlook.com (10.167.244.248) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Thu, 17 Dec 2026 11:03:00 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 17 Dec
 2026 05:02:59 -0600
Received: from amd-System-Product-Name.amd.com (10.180.168.240) by
 Satlexmb09.amd.com (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57
 via Frontend Transport; Thu, 17 Dec 2026 05:02:55 -0600
From: Vijendar Mukunda <Vijendar.Mukunda@amd.com>
To: <vkoul@kernel.org>
CC: <yung-chuan.liao@linux.intel.com>, <pierre-louis.bossart@linux.dev>,
	<Sunil-kumar.Dommati@amd.com>, <venkataprasad.potturu@amd.com>,
	<Syed.SabaKareem@amd.com>, <Mario.Limonciello@amd.com>, <Poojitha.N@amd.com>,
	<deep.harsora@dell.com>, <lee@kernel.org>, <Richard.Gong@amd.com>,
	<linux-sound@vger.kernel.org>, <linux-kernel@vger.kernel.org>, "Vijendar
 Mukunda" <Vijendar.Mukunda@amd.com>
Subject: [PATCH v10 05/23] soundwire: amd: fix missing wake interrupt and group wake-arming calls in runtime suspend
Date: Thu, 17 Dec 2026 16:25:47 +0530
Message-ID: <20261217110108.3531886-6-Vijendar.Mukunda@amd.com>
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
X-MS-TrafficTypeDiagnostic: CH1PEPF0005BD5F:EE_|IA0PR12MB8208:EE_
X-MS-Office365-Filtering-Correlation-Id: fcf41a7d-367c-4717-9e92-08df5c2d5074
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|36860700016|1800799024|23010399003|376014|5023799004|11063799006|56012099006|18002099003|22082099003|261021121427099003|261022075727099003|261022105027099003|261021123027099003|261009223027099003|261026140227099003|261028144727099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	ZpZNm+8gKP8GBgCcFd8v307teEpoCWIO9FG0DvH3zAQuPe7WOFvFoAjoEypWd+xPFSjS5Th73fNfCAVbBnCz8ZjTefKUgv5qIjfZI4xl9ylocjr6YV4vKzt28csY1VxpNgpNzEZ01YltIkizBqqk4CcnOoUUIibhDOZFw+pHJB0RbcGrCGd1mnBd7IWLZVaL/zP/ts0sCisEMiE3GX872lVLUgClkEYbV8ymNT11/Jy8ve60rYRJ3m0O7MY51hTTkZuZOpKDQHKNzsn8Ya7LJUz39ZfRAqNu6ejhg0nV5AOHZ6bQqhx4+KkWnZnoNkT6vPGWo4Oo+vCXhZg5tDtGux1ruYupi0TUJU0UnJU+QlhEgyN+N84ZF0LbQVQn4fcm4q3IVFWfNu1I3VczwH3m+apqjlKlQ99p4Vjq/CuTw4s5oNzdMGWhOw8UR3syGDtnne2rk9hUTZNPYZ8fwxEBU4roJlEmtZ7PuJBRT36nSPqPGSV4AsJBeT7uvCkZMavBlOSO3ia0McR4oYU3u03VTbqDCeD6EOaCe44zYGM0uszIf0cdiUkAiPVnXVzTG5iP91kV/blhqdvTIlSy6+w+8+1Z8kJBnhB5qDIIPGFH4cjtgB5zTh27aTsgUZQZqMrk7Wk1HYqUPBmdrlfBXYFzmfl0t7GvuYa3eARTQLDTNVyDa1I75wbOH39ZQlJAq+R3UCibzvnMuFc5i2SAkQK21w==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb10.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(36860700016)(1800799024)(23010399003)(376014)(5023799004)(11063799006)(56012099006)(18002099003)(22082099003)(261021121427099003)(261022075727099003)(261022105027099003)(261021123027099003)(261009223027099003)(261026140227099003)(261028144727099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	xTL2lckwEHAwAewFL3+KE6EHlxO9N46EcWGbEmQak8VE3HpnBMW6rPwFetkZtBlvHrbRQ9k7/sljhtADYC12fY+D0KtCUKV33ouNlcF3St10Qchih/sF6BR83kYdsxXip2xhNkA8XhkPgHRlnyzmGl4+oVhCTgmjrVghblMvHLI4FiDeT6UjRrvaetUWEAm/aKPQ0Geky4QePQzQ2tXxY3YqKtujU1fkVR1SYac8c8rCUjlLiTowoZL7pl4UqKKXEeu3/Y8PF8QSUPDBjIzxWuZQ63+QUP8fREnulyBgBrYdDQ87MOKoh+IaiSKDHT83k0DZ6u/9YlAbS4r4vzHXCjDgSbHHvHbeyxm8VynVQbMj5nZjfJ+6LQQIcT0PHg/DU399VokUmDosgHqKLXzTDjswTUjGOCu41ZpTtNo7/5uNNA1aa/OAWBvkA8D62NCE
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 11:03:00.2682
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: fcf41a7d-367c-4717-9e92-08df5c2d5074
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CH1PEPF0005BD5F.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PR12MB8208

In amd_suspend_runtime() POWER_OFF_MODE, amd_sdw_wake_enable() was called
before amd_deinit_sdw_manager(), causing the wake IRQ mask to be silently
overwritten.

amd_deinit_sdw_manager() calls amd_disable_sdw_interrupts() which writes
0x00 to ACP_SW_STATE_CHANGE_STATUS_MASK_8TO11, wiping
AMD_SDW_WAKE_INTR_MASK (BIT(16)) set by amd_sdw_wake_enable(). Move
amd_sdw_wake_enable() to after amd_deinit_sdw_manager() so the wake mask
is armed after the interrupt-disable sequence and cannot be clobbered.

Move amd_sdw_host_wake_enable() after amd_deinit_sdw_manager() as well,
grouping both wake-arming calls together after the interrupt-disable
sequence.

If amd_deinit_sdw_manager() fails (timeout waiting for ACP_SW_EN_STATUS),
the hardware is in an indeterminate state and wake IRQ delivery cannot be
expected to function; the early return before the wake-arming calls is
correct in this case.

Fixes: dcc48a73eae7 ("soundwire: amd: change the soundwire wake enable/disable sequence")
Tested-by: Deep Harsora <deep.harsora@dell.com>
Signed-off-by: Vijendar Mukunda <Vijendar.Mukunda@amd.com>
---
 drivers/soundwire/amd_manager.c | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/drivers/soundwire/amd_manager.c b/drivers/soundwire/amd_manager.c
index 2e07eb446a44..10544a69ff80 100644
--- a/drivers/soundwire/amd_manager.c
+++ b/drivers/soundwire/amd_manager.c
@@ -1455,18 +1455,18 @@ static int __maybe_unused amd_suspend_runtime(struct device *dev)
 		if (ret)
 			return ret;
 	} else if (amd_manager->power_mode_mask & AMD_SDW_POWER_OFF_MODE) {
-		amd_sdw_wake_enable(amd_manager, true);
-		if (amd_manager->acp_rev >= ACP70_PCI_REV_ID) {
-			ret = amd_sdw_host_wake_enable(amd_manager, true);
-			if (ret)
-				return ret;
-		}
 		ret = amd_sdw_clock_stop(amd_manager);
 		if (ret)
 			return ret;
 		ret = amd_deinit_sdw_manager(amd_manager);
 		if (ret)
 			return ret;
+		amd_sdw_wake_enable(amd_manager, true);
+		if (amd_manager->acp_rev >= ACP70_PCI_REV_ID) {
+			ret = amd_sdw_host_wake_enable(amd_manager, true);
+			if (ret)
+				return ret;
+		}
 		/*
 		 * For ACP 7.0/7.1/7.2: disable OE only; keeper and schmen remain
 		 * enabled unconditionally so that wake-capable devices can detect
-- 
2.53.0

