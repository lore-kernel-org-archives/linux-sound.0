Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797505436;
	b=Fggp0Pjb38x+ZloPvwh7/WB+EmM6cp2qGpoTU8/D0big841wEfa8Q98/SinaXJJFek2f
	 kOvSDMILYWiNH0rL+IyywJ8sYUai1JxUHk8d0xSqNfLSJHnXAY+dFCIRiHI8spPdgvL02
	 rurM9A19j5xcjJ9Fgy+OKDhr7klW324z7aCH0yUpctaSpks/uWdSpiGvIFkB2pGJANNdM
	 n76l51XkS3Ox4RBHy9seaBeAn0ay21cbaLwW3Zz/YywNn15jLhaR95HqDVwyhokjmo4FT
	 3v7o1wvAjuytclTLJj0H6Dci9AgewQcnUOssSHF6SaE+gyQb8Tnoceyn7HVIXkwx/8A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797505436;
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
	bh=mYWUKCLgGmgsPfzl5gg2CD8rhtk5DP0Hu5CKF8BW22g=;
	b=K9m+oxPYl97Sz2LHN6uEqCOk/UCWRRFg9tZkrvK2fms7ht4uA+nGpwKUcyY6fqXLK59F
	 6/g+PCxjP+6G+eCmhGBpeOEMcyiO+ZbgZ65txRSAVGnMO4ZQ6mLG5evV5TPJAXmkAK9Y4
	 w0PCovDsozzY9XCa2tDYPx5hI5wstFJ3V8s3Z2b8kPYDj6BclA910SffQWHRn7C4Qsvis
	 I3fsabV4k8qYO8EswZCEYs1XXwMwfgSDaLfZ2B2aHyRxQUV5dc0O7J0adxPAnXy4Kf3UA
	 39nUisnMAj/HpzGyAGjPLbu6Ta9LKQl7FZoZCZGI4eB6zPUiKiUTWrxLRwuBBQOicCg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=dC8Q5fwi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.53
Received: from CH4PR04CU002.outbound.protection.outlook.com (mail-northcentralusazon11013053.outbound.protection.outlook.com [40.107.201.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97BAA606A33A;
	Thu, 17 Dec 2026 11:03:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97BAA606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=dC8Q5fwi
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fVnwOJuJRV1DPTct3Pnl+46ATHvY1geBQXtvSSthY+i+C6bsl9isk2BPb72SI9eJpzVs5oe9SK/01i3NfyB31ZKR6hu6PGmBh9ycwkcigFoSsgvA8xN6SByvSLzj4j0F3xpjBlaAm6A4FBPrTncQvUEmayRu5rt88Pxv/IssMg8z/Q4My7Cd04Ml3tRODX6Zm1Zn0wHV7I6qTscE4trZSZFo5KWirecvWi24dEKeeNmvdd5QPveSQ3kRNfJWY94tqddPGfl/Ploqkyzj6St6BkoAajPQoRdeK71qicwsS2PGn8O0QGgCMTaPbqBulclb9isnNkNfpMSQ9p6QSwl/aw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=mYWUKCLgGmgsPfzl5gg2CD8rhtk5DP0Hu5CKF8BW22g=;
 b=FJ/iipeJaIKtjCv79qBk8Ps6cHmsk3eSWwhVtJaGZSVftvifLxalk6iLJTZgh3tJzGbCcn/J5sEe6VbzDKnLbHXTRFVFPcCjkpRaNt5nV1OzHB+v1fIyQYd2RqfGR0yJUTBI30XaxasSIJ5wnALK8WDCRcIhJzSdWnRVEsr/wvZw0oVHAoBJcfMXdvUZ1II76hcQZng9letaBSlGKr7zgoccoBt8ArGuLThIjOrG1iYufprXtpQ0WvmnGSXI1T8kogvNHLCP6KpmP8kWrTaFj7gTrnkP0W0PErqKU8UHWVSRjlk+DF4oDsHWiG5Ps2O4uuX6tUbfHQkGJVDD291giQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=mYWUKCLgGmgsPfzl5gg2CD8rhtk5DP0Hu5CKF8BW22g=;
 b=dC8Q5fwiO251UETrQKuXahyc515lITKOAm04tGkApBfezdiEwDxauFbxKTwGdaBUAjGb8BrzSRkPXOX2ZibV738FQn7tAKkrfBoIUx1nBjCne43pAdrI61/8yEAoECnjKTBDi/epTc4cqr2Z/nbi/c1Qvvpl5AyR0xKAy1IfXAU=
Received: from CH2PR14CA0040.namprd14.prod.outlook.com (2603:10b6:610:56::20)
 by CH3PR12MB8726.namprd12.prod.outlook.com (2603:10b6:610:17b::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Thu, 17 Dec
 2026 11:03:48 +0000
Received: from CH1PEPF0005BD5F.namprd02.prod.outlook.com
 (2603:10b6:610:56:cafe::3f) by CH2PR14CA0040.outlook.office365.com
 (2603:10b6:610:56::20) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 17 Dec 2026 11:03:48 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 CH1PEPF0005BD5F.mail.protection.outlook.com (10.167.244.248) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Thu, 17 Dec 2026 11:03:48 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 17 Dec
 2026 05:03:42 -0600
Received: from amd-System-Product-Name.amd.com (10.180.168.240) by
 Satlexmb09.amd.com (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57
 via Frontend Transport; Thu, 17 Dec 2026 05:03:39 -0600
From: Vijendar Mukunda <Vijendar.Mukunda@amd.com>
To: <vkoul@kernel.org>
CC: <yung-chuan.liao@linux.intel.com>, <pierre-louis.bossart@linux.dev>,
	<Sunil-kumar.Dommati@amd.com>, <venkataprasad.potturu@amd.com>,
	<Syed.SabaKareem@amd.com>, <Mario.Limonciello@amd.com>, <Poojitha.N@amd.com>,
	<deep.harsora@dell.com>, <lee@kernel.org>, <Richard.Gong@amd.com>,
	<linux-sound@vger.kernel.org>, <linux-kernel@vger.kernel.org>, "Vijendar
 Mukunda" <Vijendar.Mukunda@amd.com>
Subject: [PATCH v10 16/23] soundwire: amd: fix *sdw_ctx leak when sdw_amd_startup() fails
Date: Thu, 17 Dec 2026 16:25:58 +0530
Message-ID: <20261217110108.3531886-17-Vijendar.Mukunda@amd.com>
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
X-MS-TrafficTypeDiagnostic: CH1PEPF0005BD5F:EE_|CH3PR12MB8726:EE_
X-MS-Office365-Filtering-Correlation-Id: a8978ce6-fad1-4bdf-0fdd-08df5c2d6d47
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|82310400026|376014|1800799024|23010399003|18002099003|22082099003|10067099003|261102130727099003|261026121527099003|261028144727099003|261026140227099003|261022105027099003|261021123027099003|261021121427099003|261102123227099003|11063799006|56012099006|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	3t1LsoByibw/vBFklBH7WVtujjBrl55oaiOh0fq1Pxj2Jetg0hRwcyfVbWNEvBiuaLjw2SzMDFm5Rx5SyXaJzKuIyMOMqxAJUaIlnrZuxi7oJ7FLOYgO8VP+ZaPq/cFbyipmULpzsoHuyWxcbZFbm8txRud+V6SaQZwFtUDsMG94ys8s39Q0UClD3tpOX6c7UhM8ZacwEAK3I7W5nA096TpOOSYa/wYuaqwtrVk3cso7aZ6AxyNC+RIOE1aOqLaZhd10/yydC8lTTknJWsanu45YYE6M+FoYUf56la+pu5fa8eIbvXP4D/iIsRbcyKKvbRkvlWxBaEJUqGgg0/zWyxC/D0W0Lemvy3zqMKDjdRK2e8mCgQF63dUCsutgiRpAqQ7h0L62YSGzTPb1aQU256k0I7ZEG6QOuYliF/99BzlkEiL2iD3Ahy/ooaW+IORH33JGgKjFfMgzssG4euTFhrhe8kn87WvML4NLBs9uJORDSywhOR7eDOqDenE3nf5yzh2G9clkcT3ojjIkQkY5YF6RTauwO/QzEz5n6WU5TOIonU9J2rNPdvsSkHUPYak9G8tWom8kGBOUrSFSQhxJRFuDSEf5BIY3V9bI5WcabiEG954fWnGobTMOcOe8Fwonr/ghgBpVWxMyEd8WSe1oYiCe98rRiQ0Zl51nc3Rrfqo7IuF2582VUXzvR+AXDxaUtgI2rN+nQ/teWneVbjXzOg==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb10.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(82310400026)(376014)(1800799024)(23010399003)(18002099003)(22082099003)(10067099003)(261102130727099003)(261026121527099003)(261028144727099003)(261026140227099003)(261022105027099003)(261021123027099003)(261021121427099003)(261102123227099003)(11063799006)(56012099006)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	QHn8/Ga9tLx8li3MVMiWbsI4gJC8bLjRJz26rSUVZHR80607pc4bj/yij7BAX+S3xC8pYaGiRWQdNbwB/jKPCypuWjNSK+5jWHi96KO7u7v9yc+lzQeiNN7hgGba9FM6knMv59WYNRBefudjhOShCV5MoYLDqdYKKzTEKKmn1OIYhopQnzTevG7jGk16OezNkpG28aAncnQ2UbVBKKdthOMjLQo6bhHOEaZYAxlwXyOJElHdqo0Hjei2kPo3UtbjtuA0WLg2ez6ZMCQFmwnU9LIUQLyMGvDQ4o1fqPZywuX7zxTuOn6FrfUEZLvGI25xJzVeLJ0VeocJFUbkokbIW5t9o3lifLRiQm9UUYS9nDHzp3B9uA9m8/OaW61LEjFv/lnZT5etRhrmqYlAwTo0AFGaSabP392px8FqIudVsG2YyOJE7ITuO6N/X7ZGLDc2
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 11:03:48.6277
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: a8978ce6-fad1-4bdf-0fdd-08df5c2d6d47
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CH1PEPF0005BD5F.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB8726

sdw_amd_probe() published *sdw_ctx immediately after
sdw_amd_probe_controller() returned, before sdw_amd_startup() ran.
If sdw_amd_startup() failed, the error was returned directly, leaving
*sdw_ctx pointing to an allocated context whose platform devices were
already registered. The caller has no way to distinguish this from a
genuine probe success, so the context and devices leak.

Fix this by publishing *sdw_ctx = ctx right after
sdw_amd_probe_controller() succeeds, then calling sdw_amd_startup(). On
failure reset *sdw_ctx = NULL and call sdw_amd_exit(ctx) before returning
the error. The caller always observes *sdw_ctx as either NULL (startup did
not complete) or a pointer to a fully-started, valid context.

Fixes: ed5e8741b8db ("soundwire: amd: refactor amd soundwire manager device node creation")
Tested-by: Deep Harsora <deep.harsora@dell.com>
Signed-off-by: Vijendar Mukunda <Vijendar.Mukunda@amd.com>
---
 drivers/soundwire/amd_init.c | 16 +++++++++++++---
 1 file changed, 13 insertions(+), 3 deletions(-)

diff --git a/drivers/soundwire/amd_init.c b/drivers/soundwire/amd_init.c
index 8019a4faeae5..50e487e409a9 100644
--- a/drivers/soundwire/amd_init.c
+++ b/drivers/soundwire/amd_init.c
@@ -182,11 +182,21 @@ static int sdw_amd_startup(struct sdw_amd_ctx *ctx)
 
 int sdw_amd_probe(struct sdw_amd_res *res, struct sdw_amd_ctx **sdw_ctx)
 {
-	*sdw_ctx = sdw_amd_probe_controller(res);
-	if (!*sdw_ctx)
+	struct sdw_amd_ctx *ctx;
+	int ret;
+
+	ctx = sdw_amd_probe_controller(res);
+	if (!ctx)
 		return -ENODEV;
 
-	return sdw_amd_startup(*sdw_ctx);
+	*sdw_ctx = ctx;
+	ret = sdw_amd_startup(ctx);
+	if (ret) {
+		*sdw_ctx = NULL;
+		sdw_amd_exit(ctx);
+		return ret;
+	}
+	return 0;
 }
 EXPORT_SYMBOL_NS(sdw_amd_probe, "SOUNDWIRE_AMD_INIT");
 
-- 
2.53.0

