Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797326189;
	b=I/6ZItRUgPQFRvPMjfg8VX+02M9YZmh575/HRK1fikdhQ2pIisOa8FMAmirggyLtDUTW
	 Z/MkZKZdPm31oYWHepehopXwop3gObOBbbR8BqDuEo0dvJ+wHfZdF1Ck7dwd5fFz126r6
	 9kjzoTtMajy3ppidTOxaHrVwS1BnjId8pwxdF2XhIomE+c1D/eELR0bIwtpaYh31T3Utl
	 bIsieJTo878hC/mD+VwLkAyMJmkGe9W2zQeVur2aTiN+0iq5inZeYh8WPgBwRWYHC6PE5
	 PTrYmLE0UBIaN54m6bts2yHed9Z0am8SXIj6x9prxt4yXAvBIZzpPx0viEBW4qikNqQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797326189;
	h=DMARC-Filter:Received:DKIM-Signature:Received:DKIM-Signature:
	 Received:Received:X-MS-Exchange-Authentication-Results:Received-SPF:
	 Received:Received:Received:Received:Received:From:To:CC:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-OriginatorOrg:X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=izr2UpGtNYuVkkZ6f8kIWmuCCJOlLlfu6n8sMEKTJkk=;
	b=I1nZYoVvST5Rrpke+k6g1a9NQUiODwLVg0gv4l1bTEYgdETi9zJiBLy+GFkY4A2TKXEt
	 jSnsmJx6NyazzoUbg4lG9LLTMMeZwd+0skNbuwkUzA2T4K0OmFAaPv/NHlT0Rt3QfM6sd
	 NgUuhZl54VZVT8EjdVVXSViHCWdK9tu/oZtlt1lz2u1U1msgT3Z0J63ys/akMtGZgQdX+
	 TdmCxPPuoVpHsQbktIv8RlHz7WRPh2asepwWxXDl8trfeoZPdBef9ldgqMF0DWD8pkiL4
	 HAtWrUCLQCAiGXlNXyyyfvlTbayVCiLFm/hnm+cAwpCgwkSyoiv3rFgm8tFmT5cduBw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=PVvHqvo5;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=mUrUpO8c;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com [148.163.154.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EC78606A33C;
	Tue, 15 Dec 2026 09:16:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8EC78606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=PVvHqvo5;
	dkim=pass (1024-bit key, unprotected) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=mUrUpO8c
Received: from pps.filterd (m0374955.ppops.net [127.0.0.1])
	by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF7iooI927793;
	Tue, 15 Dec 2026 03:16:02 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=proofpoint-05-2026; bh=izr2UpGtNYuVk
	kZ6f8kIWmuCCJOlLlfu6n8sMEKTJkk=; b=PVvHqvo5Ebu/fDC82WXPalpurgB6W
	zCLiIz4luAvbbvuSxtU32U+5RJSxSsmNimy21SemPv8sIlZfDq7J0pmoXqMp83NU
	XCy1hU2sm0OiqPnwMdAKQ4z/ED8Svc9dAdQ8lActkNslKVnItb92IGJI2i4zHWi3
	9dUmx6JQAyzUxw4Kac3uLzncm0pm/h3XiUqR+Sr2pMOlXRmxmZxUonF8iVtyA0G+
	3O2wEbb6qSlYegvVI/SiVyfqZWFU0uZ07Ms9foyO4PhA6zMf5B+FxADwBS5a8snB
	c8gJo3tR2F+bLgWp2aiVpAK4lswSns/eIoPGl4yO7eaVMu5Iv2ACsCj8g==
Received: from ph7pr06cu001.outbound.protection.outlook.com (mail-westus3azon11010048.outbound.protection.outlook.com [52.101.201.48])
	by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4jk1ebrdxg-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 03:16:02 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=eUqyvOIW/7xlCGRwebiZgf5a7+BVlUw9Qa2hSoxCS/tsRoTYfkuBqUPTSYsAW0LftNEzwp1MemLgDzQr+tdPG2gPsiMMWd2TTNaE0wu8Li2Q2jSYa4EkohPepZDfv8nRWuNvuz+Gy8J739tjYUoQ94ehZJCEH9J15zNaPdN+HCu2ViJimmmh8zxUouwIwdOZVkBCwOQ2NzdUnuiXcy7inXjLvjm8oRibli5CogrlHKrCQ2jszR82hZzYCCmrHWR772MaB4ZzauqdWYeQzBWVN0GI6sC8htRNgInFH/6qP9BMulByxP5N9Rhg4w4vc/8nKFDfhmfFD/0s+eTNdwkp7Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=izr2UpGtNYuVkkZ6f8kIWmuCCJOlLlfu6n8sMEKTJkk=;
 b=Ba+Jc79o8BZ4FX0lwKpWc8m69FnMFsv7BFmkwzfyjivTdhFGLjX5cl8TZPzXb931Fepfi3/FBNomcQ1HIq1jaa/fNuSanpEaQmjwRo7VmBf3bDM6Q4Wd6awfwch3VgPJ4hUjRo3dRWaqDPb5F/LFxW2bEwwCVkdhKJMujDIxq3g8xWDWCMMjlVD8lRYK/4luqKgbpAGZ9bB7PLWDc/hgv2Tg2mdo+aa/qS1HBny10GzAYekrGbj1cmTtc6iN9gJrTSoC9BOZFIDTfrEem4/ARHyFjpUJlAFug3Ub+mN+pCXafnwQZt6fmSTcDp8R2G0aDRxJ1JMSAO/gyarl+RQBJA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.194) smtp.rcpttodomain=linux.dev smtp.mailfrom=ti.com; dmarc=pass
 (p=quarantine sp=none pct=100) action=none header.from=ti.com; dkim=none
 (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=izr2UpGtNYuVkkZ6f8kIWmuCCJOlLlfu6n8sMEKTJkk=;
 b=mUrUpO8c4M+UqEA42EzaNKzLDLs4sYKAS/G9I8u1hFc4nNk+q8PSvqiLtmIdjFeGlZ+DyRAy6/2S2Pmb9YXVN8uEm+cN1bvsoTRmyOJhlkg5s92cPnW08KiCalCa6PFJ5t4alaFbtDx3KObodBCnKQOSkNzcFj2BphR2Nj2E/v8=
Received: from CH0PR08CA0022.namprd08.prod.outlook.com (2603:10b6:610:33::27)
 by PH0PR10MB4662.namprd10.prod.outlook.com (2603:10b6:510:38::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Tue, 15 Dec
 2026 09:15:59 +0000
Received: from CH2PEPF000166C2.namprd04.prod.outlook.com
 (2603:10b6:610:33:cafe::61) by CH0PR08CA0022.outlook.office365.com
 (2603:10b6:610:33::27) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Tue,
 15 Dec 2026 09:15:59 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.194) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.194; helo=lewvzet200.ext.ti.com; pr=C
Received: from lewvzet200.ext.ti.com (198.47.23.194) by
 CH2PEPF000166C2.mail.protection.outlook.com (10.167.244.228) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 15 Dec 2026 09:15:58 +0000
Received: from DLEE207.ent.ti.com (157.170.170.95) by lewvzet200.ext.ti.com
 (10.4.14.103) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 15 Dec
 2026 03:15:42 -0600
Received: from DLEE208.ent.ti.com (157.170.170.97) by DLEE207.ent.ti.com
 (157.170.170.95) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 15 Dec
 2026 03:15:42 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DLEE208.ent.ti.com
 (157.170.170.97) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Tue, 15 Dec 2026 03:15:42 -0600
Received: from LTPW0EX92E.dhcp.ti.com (ltpw0ex92e.dhcp.ti.com [10.82.26.37])
	by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BF9FaOA1194077;
	Tue, 15 Dec 2026 03:15:37 -0600
From: Niranjan H Y <niranjan.hy@ti.com>
To: <linux-sound@vger.kernel.org>
CC: <linux-kernel@vger.kernel.org>, <broonie@kernel.org>,
        <ckeepax@opensource.cirrus.com>, <lgirdwood@gmail.com>,
        <perex@perex.cz>, <tiwai@suse.com>, <cezary.rojewski@intel.com>,
        <peter.ujfalusi@linux.intel.com>, <yung-chuan.liao@linux.intel.com>,
        <kai.vehmanen@linux.intel.com>, <pierre-louis.bossart@linux.dev>,
        <baojun.xu@ti.com>, <shenghao-ding@ti.com>, <sandeepk@ti.com>,
        <v-hampiholi@ti.com>, Niranjan H Y <niranjan.hy@ti.com>
Subject: [PATCH v1] ASoC: sdca: enforce platform_max in q78_write
Date: Tue, 15 Dec 2026 14:45:30 +0530
Message-ID: <20261215091530.4750-1-niranjan.hy@ti.com>
X-Mailer: git-send-email 2.33.0.windows.2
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
X-MS-TrafficTypeDiagnostic: CH2PEPF000166C2:EE_|PH0PR10MB4662:EE_
X-MS-Office365-Filtering-Correlation-Id: 5dde4ccb-fdf9-44fd-475c-08df5a8c0846
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|82310400026|1800799024|23010399003|36860700016|56012099006|18002099003|261028144727099003|261102123227099003|261009223027099003|261022105027099003|261021121427099003|261026140227099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	nLcZThF0tpLJjjR1jTaMsGWZyj2VXpihyOxLO0QsCc5lgejVHrk8NSxWuPOCTo64ZItM9BfaE2nq2ZHqwVFHrIdgVBuf1Y6ZXubONpXFMAEP6Sogj2y0ZbPjTVJBfsFGFkTYtkXQACfMYr+J6xeqaXT20GQsXI8FfmDJsKLRpfSI6wF8LWs2esBSNeHcDMr36r8Ia5Bqol/3Ft2znYm74Yc4RJoSIrbLKKopCkOb1XxV9FXAjqJ6aI14GtXyeCrw4j8eQuU/vv33A2mwiFbCGd7mG34T2g4NUT/gWzXjISVhaGEgReJSamLRezHTsDot8yZfm/S0ACSfMFwrTiUjamP1fo0YBwwPuBrls/vk9qwk6oqH/vyJD5t4kEOptaheuUjCRbcOn64ek3Eq0mH4g28zoSTzU9r36PaupWrx9zdlGyXiSGUOHzV/mO9do6OUAJi8IoFjqsKTbiV4N51mL9Rz75SCEnTH4Gkn8BGjuSaHuV2j6Hf88+8NHAattFZM+JV1Jw7RyHfSR9yVVRrQqsaQmRyMR3MQEQMxBNCMkgU4MjhLQ7Pjr7GdieNPbHE3nNxgoV/pnqV4UG3AqG3ZfjKkpRKprB39PrjMk379h84MgDLf15j5vXeVPEPTyEcDJLHDF0nxBv0ayoMRwYNyqvv/6s/REj3JdyMZvifWpTTS3lO+6PlxL9+vQLQja3KP3eKSrqPdDUFmz+RkmiYnLQ==
X-Forefront-Antispam-Report:
	CIP:198.47.23.194;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet200.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(7416014)(376014)(82310400026)(1800799024)(23010399003)(36860700016)(56012099006)(18002099003)(261028144727099003)(261102123227099003)(261009223027099003)(261022105027099003)(261021121427099003)(261026140227099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	hDlfYclukSUZ+uWuzyhVji8EPttWydlnBrXlp5ZcPB4PfjeKCx8hJKHa7yNJp+v1Uf8ax0l/Pjgb2jytm1TkKD6h1VK4TvVRK/lO4nwQoxeSBTjZKHMduyNZRuiKTH9pD85Hv1y9VKiMm2iSAy8l4B7ASg6ZIkIINlPvirkmZ6AAjvqSrqdZ0hNQ734pZIqr8F/r/AslgYr2FLcZXwEuRZzeOkqW1TI4oEDRw4FavUuw+unLS6DbuVhKeJ5AEJ6dzKBMMy0ev9B2XB0o6aYP4NosP7IAxwxgNOmqdhx7BJc7dvwBBAHeo06ykD/mwRYKOgcj8ZJi+RTh+6RobOnc7X4uAyxLBgM+SqiZiXHByX8RLkr7vyyFbSTKK3U1u86Idlw8/ExBhApkREt4d4kgdVVfgLtXmjss1yFeASZ7AEs0LPrHWjt6PFAC1P2VtCCz
X-Exchange-RoutingPolicyChecked:
	lbInMOdze4mheU84VjtZgk8l12n+gNkjpumOpaCXGi6ZFBVY4gLlhTFA3q40dor5Lp8R/KGal/Uf5LErof2ME7aQ8snT/D+knwJxSyQjwcYNbnXz30zCwG7n57zDUSKX92Vaxo98Tuh1D5dFT9vsTR9q1PXfsBAe9WVeA5QFbAPYujEcs73PTIig3VkM9FGU0Xmof/Sh2+15H+UugR/CNeYNYrrKkVJWQEFAj6tTc5g9i++qXt7RryUgkoMXPU8qG6zR96AQOEugC2qDT28Xf0djA/l3msYqkKj1eaRrtZvQIPN4AHKpYcWRPqR2HxZDCOr8IVCIu/plVKfUDk9wpw==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 09:15:58.9596
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 5dde4ccb-fdf9-44fd-475c-08df5a8c0846
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.194];Helo=[lewvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CH2PEPF000166C2.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR10MB4662
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzNiBTYWx0ZWRfX07hHB9FM/bed
 cr7B785Rbn3rJspC7i1qPtFiMCV9VrMZVwoHe4zHuNB7MTfkhvsXdAPnEs/D2Ba2koGSdc3T3PE
 a3cvqcGMGUaYRHTHCjw3wTSFB3mCBYI=
X-Authority-Analysis: v=2.4 cv=DfqCOftW c=1 sm=1 tr=0 ts=6b210552 cx=c_pps
 a=FHNT3LFbDro5wzOX4rYsGQ==:117 a=WotqVVQAdb04rnGuttW3Kw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10
 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=fPAWb5peG099m5CrUpKH:22 a=sozttTNsAAAA:8 a=EqNg8X-nbYLZURpvRloA:9
X-Proofpoint-ORIG-GUID: JhGddQNUQO9TYOS7BidCBuD1oGoJBrsp
X-Proofpoint-GUID: JhGddQNUQO9TYOS7BidCBuD1oGoJBrsp
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzNiBTYWx0ZWRfX8M0bim/9dbvI
 kGTjX5NmR5L5pUEDFbcXqquWh+o70Q1y5LnIn1VhrRGIJIEtmj0Oo78sCIR59JaJeC3YnwFFBsJ
 A4IWHjkjtzcAUo/iw2d2vaWXX5FmlC4ZN1qBOHIXMavl8LfTrRUS+UGjOLPEuLu2jDh12LsUkXq
 P4aEeHP86FDXTEXJsHpDgdPSKH/djsM4z28XMNsfDoBlyjy2HMwaokpEy4a/qoj27UCHJQgTRE/
 whzytlSPo6G5LKi0kErKJD765Fv97EcubdzW6K2I8UMCwyu0C05uaGfxyfJShwH/lMGkdTAEB+Z
 k05NOZnSIyDxKqtA45MbSfB/q28m821QL1NFFMnH1GzPG1EPkCwPyWgZF1WiFbAwTfxBeO6QL/H
 EnUeOB010MSLUoWiPOUX7AccgJktoOkcDqNPna9bTAj/k7Xw1vJYVbXeXZnANRW/uAIzyBrnh1F
 Ve0UPJCXoUC63L8KfsQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 bulkscore=0 adultscore=0 impostorscore=0 suspectscore=0
 clxscore=1015 phishscore=0 spamscore=0 priorityscore=1501 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150036

q78_write() validates mixer writes against the full hardware range
(mc->max - mc->min) but never checks mc->platform_max, so a
machine-driver cap set via snd_soc_limit_volume() can be bypassed
if raw ioctl is used skipping the .info callbacks. So add this
check to return error.
Add the same guard that soc_mixer_valid_ctl() already applies in
snd_soc_put_volsw() - platform_max == 0 means not set, skip
the check so there is no behaviour change for controls that do not
use snd_soc_limit_volume()

Signed-off-by: Niranjan H Y <niranjan.hy@ti.com>
---
 sound/soc/sdca/sdca_asoc.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/sound/soc/sdca/sdca_asoc.c b/sound/soc/sdca/sdca_asoc.c
index 1e69156ed..8e2c8bf15 100644
--- a/sound/soc/sdca/sdca_asoc.c
+++ b/sound/soc/sdca/sdca_asoc.c
@@ -865,6 +865,9 @@ static int q78_write(struct snd_soc_component *component,
 	if (val < 0 || val > mc->max - mc->min)
 		return -EINVAL;
 
+	if (mc->platform_max && val > mc->platform_max)
+		return -EINVAL;
+
 	reg_val = (val + mc->min) * mc->shift;
 
 	return snd_soc_component_update_bits(component, reg, mask, reg_val);
-- 
2.34.1

