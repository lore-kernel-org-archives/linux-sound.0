Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796616200;
	b=w/suoh6/f8c39ui0KQzU4X74G8nW2OIsjiORN5MoAAFNKovcLf33vgd87X0IsnQ+9RoD
	 FKO96B+pVLv6ex7wpSC6jm88pCghswGn44zjFl3v1w+eCg9fuUstOceRw5oLTFRuJqe8j
	 ReQ2vmtZgFBoOnQIza1uu/Lp6y+8Dmwg0D8QDEJOv5LaXQQK5R5T3hdmmYutv3bhMNjPO
	 01sshJAbLV8DPJ18pDJdehBAObuLgwFQY7WqexhzAxMcRn2zgjxc2AZxNSWkLx3aeM6ef
	 Tg66rLbpae7wWCnCiZXwIjzaGp5dYqe1NPjg1FMtDF+yHsrd7HiRebxNAMbPpzSs0Xw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796616200;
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
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=3w8d3p8oWYUIbhrJ1N6p1oz7txUJi2JBSw3hDf5AfJo=;
	b=gx+zf5ulUV77IPQD1vdIK6UEqcwh9v0wecvWyV358W1cfTgbZY1U4v3q7m/69QHGXR9V
	 ztloqbx4O2UAY/g9Xddqx4rtJ1tW3Sd1pF8Tw6NkCNkxNReBtKIQzrd8k14p1zHrHXP45
	 05ZV/4ODioS1ybL78plLQN8GTjTAGK7HHslgf/oqKOKloYVoP/Th++w/WqH7Wl82bKFg+
	 AKURfvhnl4ySYWgiSQBS6R5m2pqo2A354VDJJ82UV80NwjjbH6XlngGXzk1GoCTN4nlr0
	 DDezy3Ovj31Bot2rFhwlcrWNkCQw1QU20VhRAJ7c7wocRwScngr2g7xYaPPj97uLGKw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b="fHvp7j/m";
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=X6PqcLyI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com [148.163.154.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE098606A31D;
	Mon,  7 Dec 2026 04:03:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE098606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=fHvp7j/m;
	dkim=pass (1024-bit key, unprotected) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=X6PqcLyI
Received: from pps.filterd (m0374955.ppops.net [127.0.0.1])
	by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B73PpEO3459136;
	Sun, 6 Dec 2026 22:02:44 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=proofpoint-05-2026; bh=3w8d3p8oWYUIb
	hrJ1N6p1oz7txUJi2JBSw3hDf5AfJo=; b=fHvp7j/mulQyzauPLuQOSneYskdtf
	ifpMGPh6YkD4YK4DT7dMw2ml3/K40GsVzgcQn4jKFwJYTI1OuFVURShPUBPNWHYS
	+hRfeLe12JLAFT0PK1/Fw4bAnVGehxva0l051vGtc/jo1CButmybKV5tBvrr+Dsc
	oTLfqMrWOoydGGcnrZxGDRJQK19umpWMmuCKCAyPFILQVk7X4qIBeFoa6i9KSB5+
	mK/b05AgCTJ/AgmLvdPMr+ZpHlVgNgXT9IBEZnT34uf7M9tthF/tx9Rc98okZs8D
	Vxat/ZkiWRcZtOSH4T8c63AzDZmeHmdMoOYwiQ3zWENIDNTaj4czSfd/w==
Received: from ch4pr04cu002.outbound.protection.outlook.com (mail-northcentralusazon11013058.outbound.protection.outlook.com [40.107.201.58])
	by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4jd2v9b7fx-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Sun, 06 Dec 2026 22:02:44 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=FLlov5IUMAQ0m6xRdrxMCS3GqX/awZ283wnbl7jeJjsN3L4Es5nqLGkDsrl8zaGeDpuSjh6f07/0RCyPO1fgqQ96cx+IMQNJOp0sG/kE3YZbW8U1HLtcWYGn5XCDd5YYOxssYmsjzWdXFXONOePhKj4JYjJsTTirQFcBrV9EvUU18Lz0bKP4dPQBNHL7/bIgeP09EroupVKS0xlVqBVBh7VhprauZ1VWV5+YKumkWyOOm/TF6LgJyBtJ+00iYaARe+JLLYWiAMGnafkl9ydTZ555hYV0X0Z5JVKUu3vad0iQuKj3kiXRiGheOHqV94GHSUiSFWvScjfeRDfUs7bUOQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=3w8d3p8oWYUIbhrJ1N6p1oz7txUJi2JBSw3hDf5AfJo=;
 b=Hnmkcfsyt9WPjvv4z31fdzDqRI0jc5uYk/LJzVGZ62VHLxDzRpx7seafJIcpcFF4dwaNXOURLMZFt/UbTvdlYatBRlEQr0u4Tl2kjmTdUoBLjWDfFRfh879B5LgHwxbvXNpDqnrkE9LauYyPsGo0YKBcRGfltX3Q4aZujhE8W+w92GrdQASxY3ot3HGYqtVPY5F6TbRqedjw1ksAW+R7ZbrWkcPTtmg0nbk0uohBvcbMOMwBStiEBods9QeQ9rP5JQ8RUZ43MxFdfntS2TI+M6RKoUqinM68zSrUQGZiJF3jGXvJpH7v8s0PPSddgHSVREp+u1I/vYg0C5yYiF6VNg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.194) smtp.rcpttodomain=linux.dev smtp.mailfrom=ti.com; dmarc=pass
 (p=quarantine sp=none pct=100) action=none header.from=ti.com; dkim=none
 (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=3w8d3p8oWYUIbhrJ1N6p1oz7txUJi2JBSw3hDf5AfJo=;
 b=X6PqcLyIsXZ4/YwWMJ6aIjnKav+y4bYnAjVnXXKLLw+lbILRVDHj3L1dV3kdFufA8jQWCc7nxto6knLYwQ2/oOfiq0ETR0Nh4QIlfG74b401rsqtkAl60XDwkFkJtdTqD3o6YgGU/e7MXWA3iXFsohVcXT1osvpIeVsTD/0i/nU=
Received: from PH7PR17CA0040.namprd17.prod.outlook.com (2603:10b6:510:323::26)
 by SJ0PR10MB4574.namprd10.prod.outlook.com (2603:10b6:a03:2dd::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 04:02:40 +0000
Received: from SJ5PEPF000001CD.namprd05.prod.outlook.com
 (2603:10b6:510:323:cafe::5e) by PH7PR17CA0040.outlook.office365.com
 (2603:10b6:510:323::26) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Mon, 7
 Dec 2026 04:02:40 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.194) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.194; helo=lewvzet200.ext.ti.com; pr=C
Received: from lewvzet200.ext.ti.com (198.47.23.194) by
 SJ5PEPF000001CD.mail.protection.outlook.com (10.167.242.42) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Mon, 7 Dec 2026 04:02:40 +0000
Received: from DLEE201.ent.ti.com (157.170.170.76) by lewvzet200.ext.ti.com
 (10.4.14.103) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Sun, 6 Dec
 2026 22:02:19 -0600
Received: from DLEE201.ent.ti.com (157.170.170.76) by DLEE201.ent.ti.com
 (157.170.170.76) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Sun, 6 Dec
 2026 22:02:19 -0600
Received: from lelvem-mr05.itg.ti.com (10.180.75.9) by DLEE201.ent.ti.com
 (157.170.170.76) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Sun, 6 Dec 2026 22:02:19 -0600
Received: from LTPW0EX92E.dhcp.ti.com (ltpw0ex92e.dhcp.ti.com [10.82.26.37])
	by lelvem-mr05.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6B742DZc2288573;
	Sun, 6 Dec 2026 22:02:14 -0600
From: Niranjan H Y <niranjan.hy@ti.com>
To: <linux-sound@vger.kernel.org>
CC: <linux-kernel@vger.kernel.org>, <broonie@kernel.org>,
        <ckeepax@opensource.cirrus.com>, <lgirdwood@gmail.com>,
        <perex@perex.cz>, <tiwai@suse.com>, <cezary.rojewski@intel.com>,
        <peter.ujfalusi@linux.intel.com>, <yung-chuan.liao@linux.intel.com>,
        <kai.vehmanen@linux.intel.com>, <pierre-louis.bossart@linux.dev>,
        <baojun.xu@ti.com>, <shenghao-ding@ti.com>, <sandeepk@ti.com>,
        <v-hampiholi@ti.com>, Niranjan H Y <niranjan.hy@ti.com>
Subject: [PATCH v1] ASoC: tac5xx2-sdw: add missing 2-byte registers to tac_sdca_mbq_size()
Date: Mon, 7 Dec 2026 13:01:58 +0900
Message-ID: <20261207040158.1514-1-niranjan.hy@ti.com>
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
X-MS-TrafficTypeDiagnostic: SJ5PEPF000001CD:EE_|SJ0PR10MB4574:EE_
X-MS-Office365-Filtering-Correlation-Id: adec2c37-671a-4198-e0fc-08df5416effb
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|82310400026|36860700016|23010399003|1800799024|261009223027099003|18002099003|56012099006|261102123227099003|261022105027099003|261021121427099003|261028144727099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	VgKo251HaHyUzkrMqAVtr2I3dXPOBos3HVe6KKyyier/ZA5xA2if4FijfEiWe+p/RR2pMgKhLZKEETwZCyq/kzkT/Vpzr/u9CDP6G69JVXD+tgaLZ9UMl4vlxlk+OCIzGiW0tS0lX5t2L2A4rtzek5RIIMlOZMvsNp/7HG2pig3q2dMiybisWaAutQ//LL5WnPU+uEOM1oyGQImXGU73E/2V1hdwxZdTQoG5HzjDLU4sogHYrYGHhE3SqYr27akknCC5gDJWBhOxLhKOJ2uKcvF3vvJ9zvX863gPFO5IAIiXsKp5H1vmPeOqIPaDwEPUPdljNbyEYLv1c0psvix2bD8DjYWwp+xgXElpYJIc4xQG62sB5yBPlwa6jyyL746tfMBaoSapjdJlMuAeI3DINdLUuTKYAsjSRVO99/nAffsZfQBBdB12ir/Ot++WFcPfTjtOtH0jS8J5JHG8tbvFo1CdetSI4AdHR250PGQgBSVfH2l61nzLWt1UzjZyCysYv29we8YQeaDpKIHW0P7gceoKVD9CoBqINPqH2tqiu6SZtwjlJWc2S5VpiO6mmueIH5uqXQIhjl4KRlozufwrWJDlKy6QQQAEU1YV9kcYdAhTDqeKcAyRk5QtWDamKRPFhNwTYfMYRP3aPw3b+1qwXx3gtJZuLH8wpoNrVgWzf7Zl04qVybVYFCIPWyH8m7eoIprEZmiqLBpW/Yc30roVfQ==
X-Forefront-Antispam-Report:
	CIP:198.47.23.194;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet200.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(7416014)(82310400026)(36860700016)(23010399003)(1800799024)(261009223027099003)(18002099003)(56012099006)(261102123227099003)(261022105027099003)(261021121427099003)(261028144727099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	qUUMHpFZq5vpNPgsRSG4w3h/MkXlnBaLmLmL/4Y9zFmeZyCQ4TcX3UbHVI0hQQfrGyP/SEBvn+E4G0G/YGnhrPYYbmxXgL800jOtbb+md6Jr5VJJwX4C38SyQmFWhf1WWQknuavObMv+LpgMpNN6ArAcoG5qg1My0XptqW2hRL3r9vEWVUq3OVrIzoCJEAFfyL/0hee/lmb805QKZQQc5DuFPYDi2iLvoj87O6EPmQRUTI/lcc3lSQ6P/MoE+dcHe5GWoaGR+TWxCpIJ2NhiYkmj+AvtiP9cmdg+WRrMF375AM2f3afoom+zAVVaQ9sxao743TM0UT2zPqENtCBBdqENLUyLx0BIw6SaMJac6CO4Fja7v+g3uF79opS/SKr8vpp4GQXriwzr31bggWyyL6zR6fIUgztYHwjzThGjmrXxy+3l7s9OEtFp2ounvBHi
X-Exchange-RoutingPolicyChecked:
	TWMuMqnHICbTxwgBznrPtQvcL90qcggvi7EIa+O163mYk06GgNGI9p0MuhP8btxqTlJytMzrbdrnZWOgf01008mQUfMjJIy7Z4zbBaL3Ct3mjRrigEgzUYnp9f9R66YUQfSKsycdKd8Til9gJNpqvwIf0yk+Iacxxt1g0yv7REiEITzyt/rcKZlCrS5Jdac91CWnT0apDWfQQEiwtOi+SUJuK7S9TZsd4pvgCo9sefTK3PydXzPIGgj+T8ZuE+Xa6ya0BHbNme1FglH3MQ6Q92jS8TlptCi8MBltf7WljVki5xyUVaykVuipr3drPPGmr4WRxczPaamhPaex5ZklFw==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 04:02:40.0953
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: adec2c37-671a-4198-e0fc-08df5416effb
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.194];Helo=[lewvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	SJ5PEPF000001CD.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR10MB4574
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAwOCBTYWx0ZWRfXz+J0ZnAJtA0c
 tPHb+APB+m3bEnSBPPGS2VSVp59hTO8oZP1Pc6kMzGVjFGQOxDgxzV+0moLas/zLI8MuBa2/ni4
 HrE5jDLfZsNr8W9XlObfJMvRQv4w4ZY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAwOCBTYWx0ZWRfXxLBCITR1ZfCT
 n3sKJNUqrsiAn3VoG5LvAcnsfEdhpWV5REiz7i04+yhk0I5zqfsNB/M5PxW5LZw5tu9UMLB7hx2
 svrmRHtdobP9Fx4wGLJLQw64vpC+NLInuSCdKq2VLRMJhx01pCPrL8msfdluWlsxQ/9a7RYYqEU
 j+KYAe4mAA7qJRxZvWxs4kD6lYTZnxvwVbnFlE8VeL7cmJU6uLb+mPTjONmmZlZyKzobdw/MtP0
 3D0hqZ9Jhk8W/B8s2T1q8OSJHXGV1uJoBUDIFu1Mgt41ZaBwTwHXxTl8dqi0d6ckvjJhxLJwT2w
 CkOq344JtiZl2/i1IJhHQJl+5BSNnBd+Ru8cYKZqH5y6Poguuz00DHgVgmQmausxa9/hiI01p21
 EL7FdF5NfRp8BcpeqBh7zQpGBwY/vEJZGNNs9e6KkC6ikcsoUBWcSjKoY/uOdUl9FPWzq1BQYw/
 M/kyZ36L55PIE6Y+3eA==
X-Authority-Analysis: v=2.4 cv=dsxOmFg4 c=1 sm=1 tr=0 ts=6b162fe4 cx=c_pps
 a=kezO0BecKy1es1U8+DqiPQ==:117 a=WotqVVQAdb04rnGuttW3Kw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10
 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=fPAWb5peG099m5CrUpKH:22 a=sozttTNsAAAA:8 a=FqeJaaHMGkSKdfVd0iYA:9
X-Proofpoint-ORIG-GUID: Q9YDJvipJW5GZezWoJB8Gtc48Hl4hoUP
X-Proofpoint-GUID: Q9YDJvipJW5GZezWoJB8Gtc48Hl4hoUP
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 impostorscore=0 bulkscore=0 clxscore=1015
 malwarescore=0 spamscore=0 lowpriorityscore=0 suspectscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070008

SDCA Volume (sel=0x02) and Gain (sel=0x0B) registers are 2-byte
Q7.8 format. tac_sdca_mbq_size() was missing entries for several
FU and PPU blocks, causing regmap to treat them as 1-byte.

Add the missing entries:
- SA: PPU21 HorizontalBalance/VerticalBalance; FU23 per-channel gain
- SM: FU113 and FU11 per-channel gain
- UAJ: FU31/32/33/131/132 per-channel gain; FU133/FU35/FU41/FU36
  channel volume

Signed-off-by: Niranjan H Y <niranjan.hy@ti.com>
---
 sound/soc/codecs/tac5xx2-sdw.c | 49 ++++++++++++++++++++++++++++++++++
 sound/soc/codecs/tac5xx2.h     |  9 +++++++
 2 files changed, 58 insertions(+)

diff --git a/sound/soc/codecs/tac5xx2-sdw.c b/sound/soc/codecs/tac5xx2-sdw.c
index 43584bebd..6a658449d 100644
--- a/sound/soc/codecs/tac5xx2-sdw.c
+++ b/sound/soc/codecs/tac5xx2-sdw.c
@@ -485,6 +485,11 @@ static bool tac_volatile_reg(struct device *dev, unsigned int reg)
 static int tac_sdca_mbq_size(struct device *dev, unsigned int reg)
 {
 	switch (reg) {
+	/* SA */
+	case SDW_SDCA_CTL(TAC_FUNCTION_ID_SA, TAC_SDCA_ENT_PPU21,
+			  TAC_SDCA_HORIZONTAL_BALANCE, 0):
+	case SDW_SDCA_CTL(TAC_FUNCTION_ID_SA, TAC_SDCA_ENT_PPU21,
+			  TAC_SDCA_VERTICAL_BALANCE, 0):
 	case SDW_SDCA_CTL(TAC_FUNCTION_ID_SA, TAC_SDCA_ENT_FU21,
 			  TAC_SDCA_CHANNEL_VOLUME, TAC_CHANNEL_LEFT):
 	case SDW_SDCA_CTL(TAC_FUNCTION_ID_SA, TAC_SDCA_ENT_FU21,
@@ -495,18 +500,62 @@ static int tac_sdca_mbq_size(struct device *dev, unsigned int reg)
 			  TAC_SDCA_CHANNEL_VOLUME, TAC_CHANNEL_RIGHT):
 	case SDW_SDCA_CTL(TAC_FUNCTION_ID_SA, TAC_SDCA_ENT_FU23,
 			  TAC_SDCA_CHANNEL_GAIN, 0):
+	case SDW_SDCA_CTL(TAC_FUNCTION_ID_SA, TAC_SDCA_ENT_FU23,
+			  TAC_SDCA_CHANNEL_GAIN, TAC_CHANNEL_LEFT):
+	case SDW_SDCA_CTL(TAC_FUNCTION_ID_SA, TAC_SDCA_ENT_FU23,
+			  TAC_SDCA_CHANNEL_GAIN, TAC_CHANNEL_RIGHT):
+	/* SM */
 	case SDW_SDCA_CTL(TAC_FUNCTION_ID_SM, TAC_SDCA_ENT_FU113,
 			  TAC_SDCA_CHANNEL_VOLUME, TAC_CHANNEL_LEFT):
 	case SDW_SDCA_CTL(TAC_FUNCTION_ID_SM, TAC_SDCA_ENT_FU113,
 			  TAC_SDCA_CHANNEL_VOLUME, TAC_CHANNEL_RIGHT):
+	case SDW_SDCA_CTL(TAC_FUNCTION_ID_SM, TAC_SDCA_ENT_FU113,
+			  TAC_SDCA_CHANNEL_GAIN, TAC_CHANNEL_LEFT):
+	case SDW_SDCA_CTL(TAC_FUNCTION_ID_SM, TAC_SDCA_ENT_FU113,
+			  TAC_SDCA_CHANNEL_GAIN, TAC_CHANNEL_RIGHT):
 	case SDW_SDCA_CTL(TAC_FUNCTION_ID_SM, TAC_SDCA_ENT_FU11,
 			  TAC_SDCA_CHANNEL_VOLUME, TAC_CHANNEL_LEFT):
 	case SDW_SDCA_CTL(TAC_FUNCTION_ID_SM, TAC_SDCA_ENT_FU11,
 			  TAC_SDCA_CHANNEL_VOLUME, TAC_CHANNEL_RIGHT):
+	case SDW_SDCA_CTL(TAC_FUNCTION_ID_SM, TAC_SDCA_ENT_FU11,
+			  TAC_SDCA_CHANNEL_GAIN, TAC_CHANNEL_LEFT):
+	case SDW_SDCA_CTL(TAC_FUNCTION_ID_SM, TAC_SDCA_ENT_FU11,
+			  TAC_SDCA_CHANNEL_GAIN, TAC_CHANNEL_RIGHT):
+	/* UAJ */
+	case SDW_SDCA_CTL(TAC_FUNCTION_ID_UAJ, TAC_SDCA_ENT_FU31,
+			  TAC_SDCA_CHANNEL_GAIN, TAC_CHANNEL_LEFT):
+	case SDW_SDCA_CTL(TAC_FUNCTION_ID_UAJ, TAC_SDCA_ENT_FU31,
+			  TAC_SDCA_CHANNEL_GAIN, TAC_CHANNEL_RIGHT):
+	case SDW_SDCA_CTL(TAC_FUNCTION_ID_UAJ, TAC_SDCA_ENT_FU32,
+			  TAC_SDCA_CHANNEL_GAIN, TAC_CHANNEL_LEFT):
+	case SDW_SDCA_CTL(TAC_FUNCTION_ID_UAJ, TAC_SDCA_ENT_FU32,
+			  TAC_SDCA_CHANNEL_GAIN, TAC_CHANNEL_RIGHT):
+	case SDW_SDCA_CTL(TAC_FUNCTION_ID_UAJ, TAC_SDCA_ENT_FU33,
+			  TAC_SDCA_CHANNEL_GAIN, TAC_CHANNEL_LEFT):
+	case SDW_SDCA_CTL(TAC_FUNCTION_ID_UAJ, TAC_SDCA_ENT_FU33,
+			  TAC_SDCA_CHANNEL_GAIN, TAC_CHANNEL_RIGHT):
+	case SDW_SDCA_CTL(TAC_FUNCTION_ID_UAJ, TAC_SDCA_ENT_FU131,
+			  TAC_SDCA_CHANNEL_GAIN, TAC_CHANNEL_LEFT):
+	case SDW_SDCA_CTL(TAC_FUNCTION_ID_UAJ, TAC_SDCA_ENT_FU131,
+			  TAC_SDCA_CHANNEL_GAIN, TAC_CHANNEL_RIGHT):
+	case SDW_SDCA_CTL(TAC_FUNCTION_ID_UAJ, TAC_SDCA_ENT_FU132,
+			  TAC_SDCA_CHANNEL_GAIN, TAC_CHANNEL_LEFT):
+	case SDW_SDCA_CTL(TAC_FUNCTION_ID_UAJ, TAC_SDCA_ENT_FU132,
+			  TAC_SDCA_CHANNEL_GAIN, TAC_CHANNEL_RIGHT):
+	case SDW_SDCA_CTL(TAC_FUNCTION_ID_UAJ, TAC_SDCA_ENT_FU133,
+			  TAC_SDCA_CHANNEL_VOLUME, TAC_CHANNEL_LEFT):
+	case SDW_SDCA_CTL(TAC_FUNCTION_ID_UAJ, TAC_SDCA_ENT_FU133,
+			  TAC_SDCA_CHANNEL_VOLUME, TAC_CHANNEL_RIGHT):
+	case SDW_SDCA_CTL(TAC_FUNCTION_ID_UAJ, TAC_SDCA_ENT_FU35,
+			  TAC_SDCA_CHANNEL_VOLUME, TAC_CHANNEL_LEFT):
+	case SDW_SDCA_CTL(TAC_FUNCTION_ID_UAJ, TAC_SDCA_ENT_FU35,
+			  TAC_SDCA_CHANNEL_VOLUME, TAC_CHANNEL_RIGHT):
 	case SDW_SDCA_CTL(TAC_FUNCTION_ID_UAJ, TAC_SDCA_ENT_FU41,
 			  TAC_SDCA_CHANNEL_VOLUME, TAC_CHANNEL_LEFT):
 	case SDW_SDCA_CTL(TAC_FUNCTION_ID_UAJ, TAC_SDCA_ENT_FU41,
 			  TAC_SDCA_CHANNEL_VOLUME, TAC_CHANNEL_RIGHT):
+	case SDW_SDCA_CTL(TAC_FUNCTION_ID_UAJ, TAC_SDCA_ENT_FU36,
+			  TAC_SDCA_CHANNEL_VOLUME, TAC_CHANNEL_LEFT):
 	case SDW_SDCA_CTL(TAC_FUNCTION_ID_UAJ, TAC_SDCA_ENT_FU36,
 			  TAC_SDCA_CHANNEL_VOLUME, TAC_JACK_MONO_CS):
 		return 2;
diff --git a/sound/soc/codecs/tac5xx2.h b/sound/soc/codecs/tac5xx2.h
index a84c5ca51..c9b2acfc5 100644
--- a/sound/soc/codecs/tac5xx2.h
+++ b/sound/soc/codecs/tac5xx2.h
@@ -181,6 +181,8 @@
 #define TAC_SDCA_REQUESTED_PS	0x01
 #define TAC_SDCA_ACTUAL_PS	0x10
 #define TAC_SDCA_CHANNEL_GAIN	0x0B
+#define TAC_SDCA_HORIZONTAL_BALANCE 0x12
+#define TAC_SDCA_VERTICAL_BALANCE 0x13
 
 /* 2. smart mic function */
 #define TAC_FUNCTION_ID_SM	0x2
@@ -216,6 +218,13 @@
 #define TAC_FUNCTION_ID_UAJ	0x3
 #define TAC_SDCA_ENT_PDE47	0x35
 #define TAC_SDCA_ENT_PDE34	0x32
+#define TAC_SDCA_ENT_FU31	0x1F
+#define TAC_SDCA_ENT_FU32	0x20
+#define TAC_SDCA_ENT_FU33	0x21
+#define TAC_SDCA_ENT_FU131	0x22
+#define TAC_SDCA_ENT_FU132	0x23
+#define TAC_SDCA_ENT_FU133	0x24
+#define TAC_SDCA_ENT_FU35	0x25
 #define TAC_SDCA_ENT_FU41	0x26 /* user */
 #define TAC_SDCA_ENT_IT41	0x07
 #define TAC_SDCA_ENT_XU42	0x2C
-- 
2.34.1

