Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.2
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797505448;
	b=O+MyNIlx3rwh3pfn2SCPD+fxPXcRhIJII1xqiJvAim4WpbwYkLX8AzJ5LXuIJMHZayUP
	 PfgsvF6I9ic0LbDtz2yBqlfzVTHQxiq0lTioawMe1QAQHn5ozTVZHzbh/LziV17nEL7Hz
	 8JejdBwZbOgVZpCf6/l2nqy0MyLrjzLornL9vVeJ1bHw2Yk9faE8WMVGrySlN2huspneu
	 kv9tPki8BWmKNNGtPio58E9XzQhuQjmHxCpH0wzPGroJBBjNyd212pFTsREc3hJeAYty0
	 wj3KSmnYZP9a5gKj7AUq9yrFY7pf8kJdcU3QeG0FS7mOJmd05F5wO4edzbSel5mco1w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797505448;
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
	bh=Z1MzW4NctL490TKC3jjAHoH/gzp8ZZQ5mVT4Og5JjZw=;
	b=FtrQT9c4jv/3kzDw4qKyYTFjw0L5CmgZYwEfhu0dIosqYVebXqulywxepMFx8akesuIg
	 n6XQjncQmwH4PzIsOYAUpEqWG86l7FlAKfx6o022Q1oFh6a7yCQyf/WDYHv3u2WtZ641w
	 U2HtrFe/vmKlscrtGxXOY/QshJ1WPT+7KjCRm0IzewoCf0akvgKAoveR1yk2a449jD5pU
	 Get6S/ab1QCeJDBtTBiONWSpzaCbfckiDUce8HRP5xJeCOBIQT5khF6KMRXwYoUebfATh
	 Fg6cgL03BtrYn7ru1FBpbcclyWp4Nda2Mxgvqxdea9r/zgVDQk4frhTYdhn0sPvhMrQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=ewxtEVGv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.2
Received: from CH4PR04CU002.outbound.protection.outlook.com (mail-northcentralusazon11013002.outbound.protection.outlook.com [40.107.201.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FED1606A32D;
	Thu, 17 Dec 2026 11:04:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0FED1606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=ewxtEVGv
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=d8C3YdOnaXbT90vCTRUkC07I0QerDv0aCoDsO2XWlT38JwPuaD45domiVKd/IcTP4bR4A9GbaLJJMMN5JpA4iiP4/n8XQbpWeG1rlmybzB7+3UX1FiN+Ltv5aqyp8Gof+/7lGAEbl3oWOMvKm22v5reyYvp/T4eu+/kf6C6qVvxzRibcv8td/VkZMeZiOSL6gW24C+dXnb/17bt6YeqXOJ6kfu5IPfL/4vnzTocGrd9qn72BgduPWCqtNMFkkA9QLXzfW6HWZ9JIWymEGQT2fpelXKv81D1Lt979ZHF5zmW2Ni8emk62hzz97EmD2+sy1eXamOVszRhTbh5hzSmIMQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Z1MzW4NctL490TKC3jjAHoH/gzp8ZZQ5mVT4Og5JjZw=;
 b=CHmpJiJgT9PWCyPncEk062W0ABPrcvOjjzh+0fJp9IIdkOQTMstnHlP/Gipsv3kcW1V5AyDb0uJrhgiNhfT/DggM1j4lDbgLrKbePqeb9iNjBanefOCI2sN0XY0QJhvTQ0suXwrcG6LUZ5uV+/Xrywrizr4zCyMHM95lFW/uQ5pQrEKjVUVZq3Z9exgynHnQ478UPf6ccREZdt/FzC4Y/+qBThZuoq1Yjj0rO/aFun8xFHH63jQ02V5JV/+jDSP5pvmAsNJ1kANhCBA4OyEKu8ZRSG1p5tiASUCdo0Mq1BzzNTBRCPMv687qgkAZDbpQ4UQ6XMTa4aAIzviXzt1MIg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Z1MzW4NctL490TKC3jjAHoH/gzp8ZZQ5mVT4Og5JjZw=;
 b=ewxtEVGvqqpdMmgbT/L37j3hUXzWK9FznVqNPjzlgPPYxS5WXSTrFbhOsYARw3uY1IyhAvClugd2y6Y5kJVVwEh631SmwIfYZcZFLviyjLtpDOqKTQh7J4NbVMjG3cy4H1mzgJ3euVhGmkHbKgGXNiEwOpICr/t26qML0N+byBs=
Received: from CH2PR18CA0022.namprd18.prod.outlook.com (2603:10b6:610:4f::32)
 by LV8PR12MB9714.namprd12.prod.outlook.com (2603:10b6:408:2a0::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Thu, 17 Dec
 2026 11:04:05 +0000
Received: from CH1PEPF0005BD5C.namprd02.prod.outlook.com
 (2603:10b6:610:4f:cafe::12) by CH2PR18CA0022.outlook.office365.com
 (2603:10b6:610:4f::32) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 17 Dec 2026 11:04:05 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 CH1PEPF0005BD5C.mail.protection.outlook.com (10.167.244.245) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Thu, 17 Dec 2026 11:04:04 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 17 Dec
 2026 05:04:02 -0600
Received: from amd-System-Product-Name.amd.com (10.180.168.240) by
 Satlexmb09.amd.com (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57
 via Frontend Transport; Thu, 17 Dec 2026 05:03:59 -0600
From: Vijendar Mukunda <Vijendar.Mukunda@amd.com>
To: <vkoul@kernel.org>
CC: <yung-chuan.liao@linux.intel.com>, <pierre-louis.bossart@linux.dev>,
	<Sunil-kumar.Dommati@amd.com>, <venkataprasad.potturu@amd.com>,
	<Syed.SabaKareem@amd.com>, <Mario.Limonciello@amd.com>, <Poojitha.N@amd.com>,
	<deep.harsora@dell.com>, <lee@kernel.org>, <Richard.Gong@amd.com>,
	<linux-sound@vger.kernel.org>, <linux-kernel@vger.kernel.org>, "Vijendar
 Mukunda" <Vijendar.Mukunda@amd.com>
Subject: [PATCH v10 21/23] soundwire: amd: check for NULL manager drvdata in sdw_amd_startup()
Date: Thu, 17 Dec 2026 16:26:03 +0530
Message-ID: <20261217110108.3531886-22-Vijendar.Mukunda@amd.com>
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
X-MS-TrafficTypeDiagnostic: CH1PEPF0005BD5C:EE_|LV8PR12MB9714:EE_
X-MS-Office365-Filtering-Correlation-Id: 068fe0e6-9078-4eaf-db8c-08df5c2d770d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|36860700016|376014|82310400026|23010399003|18002099003|22082099003|261026140227099003|10067099003|261028144727099003|56012099006|261102123227099003|261021123027099003|261022075727099003|261021121427099003|261021135927099003|261022105027099003|11063799006|13003099007|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	FiAFzVLF9SLppgC18xywJGxAO3vPQbIZ+PhMIZoBJwX8YF8uy8lN3I/F0VzD7Gt/kk2CKYBsytw8O+q2rsgGiSOS4GphqYXUo0dmwvEw5Wma5IoSKSoFyXTEdKvNwUKufJWSw1n8uV2hHe7K0JgiB9KEgNPWOlv1GZ+WVXlrMaaQG94FeX91uFj0ICypQnsiIwm6rUDQQJ2oK5W8Runx69O0HmY6/s+yTWPUXnflmCe9nriD7uFv3+GGkHRuioa7eTaGTVKOAA9o/0tN072REFIl9V0opCpFZYmLUhtjt94dU6hdXf8uciAbyPmDRcXLnH/seWkPuOvN3II7I+lrp3p0e/wv/mOVJ5XRDHKkOG7taRPM87mJ5X3lVSy9gwIrN1bzaeTuh+WURTcXOWGPSf2sb7mH7ipN7ikWL9AbequlMMv7Hn36A9AzmThbpNFdgfvK9FAdlTezh/mBiPmSfb116xBMHevFlT4ydv/KFWRYOo+M7EM5wsb9PVHpztEMQylsDQ7VfnXSPgoCIovvvvjTpUbFFYC+fNg8zTa8/c4D2y3Zu58iWZmmN/telg8K6VdW5lROCEYWx7BzQ14Qzu2pcMa5P4wYT7kVVeXMMi/MLBdOkNYePODzKaCC59QUSTN7k+m18LcD4wfPuKlZHg==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb10.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(1800799024)(36860700016)(376014)(82310400026)(23010399003)(18002099003)(22082099003)(261026140227099003)(10067099003)(261028144727099003)(56012099006)(261102123227099003)(261021123027099003)(261022075727099003)(261021121427099003)(261021135927099003)(261022105027099003)(11063799006)(13003099007)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	YM0ZCEDxHmL+0kDbB3DhT2wQ/Zn/zt4nNiAVjrPIwmSHhw9Sm2H0Db5shAjuYoHQU024VbhUcY4X6vwbtnXH/q4Sff7GZaTPr/Mg3NNESZ/+39w4crHUbdaqbfST0EWqJTTw5rjifLkbjV8zneri3bwmjbiBJI1ev5oNM7hX6hZfAFiPnPJj8DMnh6F16w7vPJgTfZ6I7mr7oHxSBo6v5vneZkv2RzBhqJxa2z6QF2xG9oAa5ol2JnVcYFJ9ItfE/eILQziV+NxRJArYbSHPC+AudyXvP9HjFHuZ61bTvzoTCnSLA6edvzjy9Z9UUY11CuLTLQ5G5Nvifwn5mA/hq8L7dU/l93oemip68KNzqIGn6bP6XVD4paeqMwNJRo9ApnRotkHwEnBoNn8vkIfy+zPEF1l8ibRQNEmHPNrlKZRSnfR5sYaNuoKu839wrLma
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 11:04:04.9996
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 068fe0e6-9078-4eaf-db8c-08df5c2d770d
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CH1PEPF0005BD5C.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV8PR12MB9714

sdw_amd_startup() calls dev_get_drvdata() to retrieve the per-manager
context and passes the result unconditionally to amd_sdw_manager_start().
If the platform device for a manager instance was registered successfully
but its probe failed (e.g. due to ENOMEM or a deferred probe),
dev_get_drvdata() returns NULL and amd_sdw_manager_start() immediately
dereferences it, causing a kernel panic.

Add a NULL check after dev_get_drvdata() and return -ENODEV so that a
failed manager probe surfaces as an error from sdw_amd_probe() rather
than a kernel crash.

Fixes: ed5e8741b8db ("soundwire: amd: refactor amd soundwire manager device node creation")
Reported-by: Lee Jones <lee@kernel.org>
Closes: https://sashiko.dev/#/bug/linux-6834a8a0-632f-4c73-9174-0fe7e06b5303
Tested-by: Deep Harsora <deep.harsora@dell.com>
Signed-off-by: Vijendar Mukunda <Vijendar.Mukunda@amd.com>
---
 drivers/soundwire/amd_init.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/soundwire/amd_init.c b/drivers/soundwire/amd_init.c
index 50e487e409a9..4f1c2eaee70f 100644
--- a/drivers/soundwire/amd_init.c
+++ b/drivers/soundwire/amd_init.c
@@ -172,6 +172,10 @@ static int sdw_amd_startup(struct sdw_amd_ctx *ctx)
 		if (!(ctx->link_mask & BIT(i)))
 			continue;
 		amd_manager = dev_get_drvdata(&ctx->pdev[i]->dev);
+		if (!amd_manager) {
+			dev_err(&ctx->pdev[i]->dev, "SoundWire manager not probed\n");
+			return -ENODEV;
+		}
 		ret = amd_sdw_manager_start(amd_manager);
 		if (ret)
 			return ret;
-- 
2.53.0

