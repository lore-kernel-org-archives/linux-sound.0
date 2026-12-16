Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797418761;
	b=tisTVxAoob6UMfdWnv3BuZy+eepwwLKpnR3dHbw2KaWcDx0jb+WhHvE51GkMSZVkfDX4
	 e8tGdWkoa7zOKuVYMQtimNgzmnHtXqJ9dkOQrc/b/O9RvPc4ODemsaKbNeOTB7a7sMcOu
	 DXf7BGaJN17wFFAlIKAfXzb18Mzaui85DEnG9vJmndVYqDDQv4ZqDUm2DnRqcuaw4CpyQ
	 BUZv/eNpqn1GPqNnffS4XsxfWVnpo7qw/zbUXF9UPeqmNb55Rl332j0l80CrKtie+80sh
	 aYXkqLvG+aPYUq/wOBVBVjc6vE9QztjMdZOoW+fLz6qnolEi6i5Gyd0flT6TAhQS3UA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797418761;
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
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=j6h83Z+g+osdYiE0dhH5vTqyEL4dkGcXbqTaRMDa1qw=;
	b=WdsRYdv8NM5uULm46pQflsvcT9smvdygB1mD+m8+FAmZEm2VXsPFRCzEGVgnJoKNSsra
	 cXJgLjIpExHO9TW9YY7KWVHXRmijGmwQGET89+xGzz66XHU0YyAq1QnRJgLm8jjsVp76/
	 0EsGjpt9Y1KqYl6SQIIGJ9+i5oF36i5MR6MeSNlIduTbMt1ZMTko2/pVaAsH/yNoueHQw
	 Hct2j3eBY8ayN+sjp7T8ln3p7vpR4wjQ6Wv8BCa7ISUtPZcnHBJ+W/SDl2Z8ddQBDOQpq
	 A/Vs/heJK1GPPCWCJw9ggSicTX/tBxC5snrKYEGhDQ09X+f5kKRqoRFu0MJP0S/X7bA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=ZwS7KF2I;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=MqlburCx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com [148.163.154.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E35E5606A320;
	Wed, 16 Dec 2026 10:59:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E35E5606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=ZwS7KF2I;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=MqlburCx
Received: from pps.filterd (m0374956.ppops.net [127.0.0.1])
	by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG9JQdZ3143245;
	Wed, 16 Dec 2026 04:57:57 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=proofpoint-05-2026; bh=j6h83Z+g+osdY
	iE0dhH5vTqyEL4dkGcXbqTaRMDa1qw=; b=ZwS7KF2IJdcYUlmoWEwL7y+ZEjgZM
	d3n/B6L0T2pz3qlw5Znm0lES1GiWiKDGXu61SfkckUKEITMVShey/PbmrbrvhJha
	YkEyul+9AgFZWq6yPtM4uoz6+nOk9Xf0b0kKVm6ZHC1phOhl38YN7o0g42h7sdBx
	+GJ5hdBfqKLgm50Y4+ezBW+bwjBJXgs7iKd6khYRLfyhGWMYbguJs6y4IXYrGL/m
	mcMpyjtytK33lfPRRlwMY2FH5KqvM+RzY3s3KHrAin9e4+Us0Iakwx+bL0zl7Ggs
	fCPHhxfVTdfX+aJYjBNDYf7yvmeX2prkvk6LPcUiNYiA9oiGAVcnlf94g==
Received: from byapr05cu005.outbound.protection.outlook.com (mail-westusazon11010053.outbound.protection.outlook.com [52.101.85.53])
	by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4jkqwpggu6-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 04:57:57 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=LoKXGyLBA14uDvSb3+PHYTvXPflBoGtfiZtX5RO9OAW2Pp09gZrYGUyH13pq7j+fcHpzd4La6JPH5JLE+ybxpbK43kw+f06jNlW9m1cNIHFz1aDCD538ho5hlB/6VjYABrNMUDGwVrZD/lcPJAQ6w6rpAMWrGD7M6wskBpHZ/V0BirswGhzceD2UFf0iCJk2auHXhiWqy0CZXIvvEaCxy56x3CcFhejoeXOZQYGKcEq4GQf+ydMc83vG4spMbtQA1cuaQqZl6LtS43zGc9ik0Npy/xAqz0y5bxocHI4Hhs7K9xWusAmF8hp/fYHT7xGraF+pkxb8ZtoMmUk8EO/Riw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=j6h83Z+g+osdYiE0dhH5vTqyEL4dkGcXbqTaRMDa1qw=;
 b=IGISwdfs3VSeFd35GZNiryWvGGuXuwfI1ZYq6rnj87TMfXfTk4Ton8ea62faLgW7/z7keWd03firNXqocCs1lCyDfNd3WN0AodHKe43VMZTtyNb2Kl8ihWsoKAPPfFYXDY5F2Y8AonVmSgtJC+IkyzNqz3xqVYBjl6XHlv4RtkqYP5kh97YDto7uTB8IbjhcRrC1mIv44H6EeS0J7nfHWKYYJH9mJ23Sbuty1NkmYy2dHF8ZKt9CwoJo2wN4HZg6mF44KUR63KjHvke/cK2EMFgto7Rwvca8WLMiAIzkU1CKTOSHNnRZrZeH7f91GDdsbTjr/2r1NKw77hq/4cp3RQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.194) smtp.rcpttodomain=ti.co smtp.mailfrom=ti.com; dmarc=pass
 (p=quarantine sp=none pct=100) action=none header.from=ti.com; dkim=none
 (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=j6h83Z+g+osdYiE0dhH5vTqyEL4dkGcXbqTaRMDa1qw=;
 b=MqlburCx7Vij8IYgfdvhQBicmGfBmAL6nxfMD57P+KMm4AiheI+4JeN8MCBfXAvaKMZktlqD7N5ftfRzofT88arDmC0drF153jrSB3hHWbhHAWDxtePGjmxFrBmP9pi6dD4VrRYeLYIq8sPtxOd60Uyq3ZC8azHO+InpyXBT228=
Received: from CH0PR03CA0307.namprd03.prod.outlook.com (2603:10b6:610:118::8)
 by PH0PR10MB5819.namprd10.prod.outlook.com (2603:10b6:510:141::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.18; Wed, 16 Dec
 2026 10:57:52 +0000
Received: from DM3PEPF000265B9.namprd04.prod.outlook.com
 (2603:10b6:610:118:cafe::52) by CH0PR03CA0307.outlook.office365.com
 (2603:10b6:610:118::8) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Wed,
 16 Dec 2026 10:57:51 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.194) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.194; helo=lewvzet200.ext.ti.com; pr=C
Received: from lewvzet200.ext.ti.com (198.47.23.194) by
 DM3PEPF000265B9.mail.protection.outlook.com (10.167.23.246) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Wed, 16 Dec 2026 10:57:51 +0000
Received: from DLEE215.ent.ti.com (157.170.170.118) by lewvzet200.ext.ti.com
 (10.4.14.103) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 16 Dec
 2026 04:57:32 -0600
Received: from DLEE208.ent.ti.com (157.170.170.97) by DLEE215.ent.ti.com
 (157.170.170.118) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 16 Dec
 2026 04:57:31 -0600
Received: from lelvem-mr05.itg.ti.com (10.180.75.9) by DLEE208.ent.ti.com
 (157.170.170.97) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Wed, 16 Dec 2026 04:57:31 -0600
Received: from LTPW0EX92E.dhcp.ti.com (ltpw0ex92e.dhcp.ti.com [10.82.26.37])
	by lelvem-mr05.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BGAvS7f143783;
	Wed, 16 Dec 2026 04:57:29 -0600
From: Niranjan H Y <niranjan.hy@ti.com>
To: <jwboyer@kernel.org>, <linux-firmware@kernel.org>
CC: <13916275206@139.com>, <linux-sound@vger.kernel.org>,
        <linux-kernel@vger.kernel.org>, <sandeepk@ti.com>, <niranjan.hy@ti.co>,
        Niranjan H Y <niranjan.hy@ti.com>
Subject: [PATCH v1] ASoC: tac5572: Add Firmware files for tac5572
Date: Wed, 16 Dec 2026 16:27:10 +0530
Message-ID: <20261216105711.5618-1-niranjan.hy@ti.com>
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
X-MS-TrafficTypeDiagnostic: DM3PEPF000265B9:EE_|PH0PR10MB5819:EE_
X-MS-Office365-Filtering-Correlation-Id: 2ad454cc-cf05-40ec-64a8-08df5b636e2c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|36860700016|1800799024|23010399003|376014|56012099006|3023799007|13003099007|18002099003|261022075727099003|261026121527099003|261021121427099003|261028144727099003|261021135927099003|261022113327099003|261026140227099003|261022105027099003|261009221727099003|261009223027099003|261009223327099003|261021123027099003|261102130427099003|261102123227099003|261009220027099003|261009221227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	P1x3ybOoLnhrc0opRl/BSqLSeR/Jun9SaHtDlgpSIupCokvMYYa5xOxkhBXemXL750s4IY4VARjQj7Z6PrnKg/YLY7dAqX0ZeGuPeCQxRD4yXuCMhKRROo7PLTYL2i9+/5BK06MgnUHQ7/X8YbElGdksK9REEytiLxn8Z1xq3q1hsUfYOw2GTkK6sgb6hL7+KVRH8L5XEcvMrJ4Tbf+iyBBVLtcKW7FmcjaEfebJ7Hy3Ds59Df2e+WiIWZHfD3L/zq+gZrP/m9IeH7HZ4ccpIDIXtrKCiHOuJY6Sy7+Ocyv8wGRSMyI2Xq0EFwwbUoboqqSzt2kp+FTfRtZBvG6EBau4ldDzyegAiclSWi19DdzrJdcVfNL0cHs/ofaLbKGu1wZ9XL9jE8lVL6L/Ok3xY0AF76bS99Wn2iqMIKFYhpRMm/WLWeno9tPSdhLArLUl6yD31F8QdWvuXh8Ln84VERIuOQWOW/Lt7TH2/O5rfhBRp8uV+/jfIVpvButNEr1Sc5GKqU5NM0dd80ikr9RCeDYKFeyX5eFwmWM3rzQEs7VRph+adPQEtBu3tnFnnJjGpDn1guCBLbnR4EMxXikL9P1volykEmbSmuXH9qu/KH4JLMc6RnU9x4pkms5s62JeMSTdeksbNUiYWJE4eSLAtUqxd0OtzLNRMw5rXykQlaDrPloQqTxodEl9AzZ6LCRn5Bn2GqPOLEPJElfLDsK1mQ==
X-Forefront-Antispam-Report:
	CIP:198.47.23.194;CTRY:US;LANG:cs;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet200.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(36860700016)(1800799024)(23010399003)(376014)(56012099006)(3023799007)(13003099007)(18002099003)(261022075727099003)(261026121527099003)(261021121427099003)(261028144727099003)(261021135927099003)(261022113327099003)(261026140227099003)(261022105027099003)(261009221727099003)(261009223027099003)(261009223327099003)(261021123027099003)(261102130427099003)(261102123227099003)(261009220027099003)(261009221227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	vlMcxjDqv/6xCzS/BI2H/LUSmIdKNNd8qdDjFgp6GQdwEhEH5kcM2965irScXIrbSyQJ64vZI+6Ts3WHas2aq/ljdf1JWTm/45urd3R+bnir2vZs1D/HYirs4mTogCUNadWZGP/VaBDNAT1fqiXhzK85L91WowTuslZfdRhXiieBZrRSPhvvnGFzF9Edm29ILQ71vGeLHL15VDmdKqgPvUnTlUdKH7tfIoFvASEXZV1R13frhphdFbWpzNO8WQ6FbFvSSr8tMlf2jw09TkEAI8bkA38ueXgldnL4JCxwrzjFfzMeO9r0mxBPNuCTSaVil4oUvTTss+Cma5kLDVPReHFlc82XVbbsyMjpfb5Meyp25Xxf2WNjdb1N++EhphT3AeNWGA4ltIHALlppwL8FGAYb2WrvDX93rnxDIeSrF3mBBa20OC52r6PJUeF6lITO
X-Exchange-RoutingPolicyChecked:
	dQtTPsoHkaR4T3fWR+PgICqTayrtJnvBIYZnW2OiPZVmQF4g3plY2+tZYxMwYxJyqOXtgPIts5jeOM6zD3bj6ag+9t6/dOL8EEk3vz5JI41YjPCKu6unac4ix+WP7Cfd9QAGT6/dniVn4bVPeuBj1CkmVMTZXd6cSiDwLR9QLASCWOcfzEoyAlYdhvUeNPGXof0wrhVd5xJFS5F0JL97ZuKN0/eGAx7FpNPacNz3ksPErQfFqTvB0pv3nH0jGwzVt/Bsxs+/M99RKQ2mLBIg2ox3dQLACDsM1g/eek5PP2TvBJ6VicpmrKIH3GJ7vidTmd21UoqDJviXsXTLbIsGiA==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 10:57:51.7107
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 2ad454cc-cf05-40ec-64a8-08df5b636e2c
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.194];Helo=[lewvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DM3PEPF000265B9.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR10MB5819
X-Proofpoint-GUID: 45VnJxGlTNGJEA3LLkCIql3hdHMJZbzv
X-Authority-Analysis: v=2.4 cv=aKtlOr9m c=1 sm=1 tr=0 ts=6b226eb5 cx=c_pps
 a=m6tRWrYHdetyOVyhMCHtWA==:117 a=WotqVVQAdb04rnGuttW3Kw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10
 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=jwouBfj2j3NM8CExmVVE:22 a=NEAV23lmAAAA:8 a=sozttTNsAAAA:8
 a=NWMBRFgiKQLZjl2hiHUA:9
X-Proofpoint-ORIG-GUID: 45VnJxGlTNGJEA3LLkCIql3hdHMJZbzv
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0MyBTYWx0ZWRfXzUIqDrEdd456
 3HqJN9sTjfrxpoS5P5LOhwoLM7jyRHT576ujPvSAnrePVxuu+iopLoC9/eFp+/QvFfbXT0VdLXW
 d+bginpcy7QeRPcXmS5vTquoIFpMk65Py0DJ5et75i4YVdW/E954XRvsB8uqrGbHN2HAWs8Ov0+
 J+Zmqg84RQady7KAOGISUUcEUOwBxliEAAw59vO2ewB8eu0lmotAaCmJOn6TCUMP2UIrOKwDKzY
 Ah1guqDzsr59VNCCUtOqmZUw/pcJY7AhjRlK9Qq5HoIUqWSGF9epuIdPWzR5o8/ya/TENpyllP+
 mqxcVAGXofdUQrChgearJbpIDfal9ux/6c3xBTF6JdU3hYwrR8V8pGwx/s1qt07z/HXQoy7XHv4
 uEBS+/sFEHeh+CfV/4mhgWwt8DNTdL3wSC0OesGPdShSNg/gx+roOun9VchHKQq5Apaafaon83O
 iEiZGnpcBsOkI+nEzyg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0MyBTYWx0ZWRfX1SoQGgKijiox
 HpQu7bZXeqLjXR54fqILcxKbd9C0mswHMAidql8b/nmyJoGsJicVx/e6RdY1Rr/v4mZijc3tK3s
 ZlcFTrPM065AKcu6OsFA8Dc6zGTRnBg=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 priorityscore=1501 lowpriorityscore=0
 malwarescore=0 clxscore=1011 phishscore=0 spamscore=0 suspectscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160043

Add the firmware files for tac5572 device for Dell projects

Signed-off-by: Niranjan H Y <niranjan.hy@ti.com>
---
 WHENCE                              |  20 ++++++++++++++++++++
 ti/audio/tac5572/5572-0EB5-2-FF.bin | Bin 0 -> 10336 bytes
 ti/audio/tac5572/5572-0EB6-2-FF.bin | Bin 0 -> 10336 bytes
 ti/audio/tac5572/5572-0EB7-2-FF.bin | Bin 0 -> 10336 bytes
 ti/audio/tac5572/5572-0EB8-2-FF.bin | Bin 0 -> 10336 bytes
 ti/audio/tac5572/5572-0EB9-2-FF.bin | Bin 0 -> 10336 bytes
 ti/audio/tac5572/5572-0EC0-2-FF.bin | Bin 0 -> 15034 bytes
 ti/audio/tac5572/5572-0EC1-2-FF.bin | Bin 0 -> 10336 bytes
 ti/audio/tac5572/5572-0EC2-2-FF.bin | Bin 0 -> 10336 bytes
 ti/audio/tac5572/5572-0EC3-2-FF.bin | Bin 0 -> 10336 bytes
 ti/audio/tac5572/5572-0EC4-2-FF.bin | Bin 0 -> 10336 bytes
 ti/audio/tac5572/5572-0EC8-2-FF.bin | Bin 0 -> 10336 bytes
 12 files changed, 20 insertions(+)
 create mode 100644 ti/audio/tac5572/5572-0EB5-2-FF.bin
 create mode 100644 ti/audio/tac5572/5572-0EB6-2-FF.bin
 create mode 100644 ti/audio/tac5572/5572-0EB7-2-FF.bin
 create mode 100644 ti/audio/tac5572/5572-0EB8-2-FF.bin
 create mode 100644 ti/audio/tac5572/5572-0EB9-2-FF.bin
 create mode 100644 ti/audio/tac5572/5572-0EC0-2-FF.bin
 create mode 100644 ti/audio/tac5572/5572-0EC1-2-FF.bin
 create mode 100644 ti/audio/tac5572/5572-0EC2-2-FF.bin
 create mode 100644 ti/audio/tac5572/5572-0EC3-2-FF.bin
 create mode 100644 ti/audio/tac5572/5572-0EC4-2-FF.bin
 create mode 100644 ti/audio/tac5572/5572-0EC8-2-FF.bin

diff --git a/WHENCE b/WHENCE
index ee0aa8b..b7c6917 100644
--- a/WHENCE
+++ b/WHENCE
@@ -11077,6 +11077,26 @@ Originates from https://github.com/linux-msm/audioreach-topology.git
 
 --------------------------------------------------------------------------
 
+Driver: ti-tac5xx2 - tac5572 firmware
+
+File: ti/audio/tac5572/5572-0EB5-2-FF.bin
+File: ti/audio/tac5572/5572-0EB6-2-FF.bin
+File: ti/audio/tac5572/5572-0EB7-2-FF.bin
+File: ti/audio/tac5572/5572-0EB8-2-FF.bin
+File: ti/audio/tac5572/5572-0EB9-2-FF.bin
+File: ti/audio/tac5572/5572-0EC0-2-FF.bin
+File: ti/audio/tac5572/5572-0EC1-2-FF.bin
+File: ti/audio/tac5572/5572-0EC2-2-FF.bin
+File: ti/audio/tac5572/5572-0EC3-2-FF.bin
+File: ti/audio/tac5572/5572-0EC4-2-FF.bin
+File: ti/audio/tac5572/5572-0EC8-2-FF.bin
+
+Licence: Redistributable. LICENCE.ti-tspa for details. Marked:
+SPDX-License-Identifier: LicenseRef-LICENCE.ti-tspa
+	 Copyright (C) 2026 Texas Instruments
+
+--------------------------------------------------------------------------
+
 Driver: ti-tas257x - tas257x firmware
 
 File: ti/audio/tas257x/tas2573-2amp-reg.bin
diff --git a/ti/audio/tac5572/5572-0EB5-2-FF.bin b/ti/audio/tac5572/5572-0EB5-2-FF.bin
new file mode 100644
index 0000000000000000000000000000000000000000..e51318491d4980b82d1a2e9a20a9e8af4960118d
GIT binary patch
literal 10336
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
al3n@_#Inu9G6OX2Vc|L_$-4Dx(f<KcNH1gn

literal 0
HcmV?d00001

diff --git a/ti/audio/tac5572/5572-0EB6-2-FF.bin b/ti/audio/tac5572/5572-0EB6-2-FF.bin
new file mode 100644
index 0000000000000000000000000000000000000000..a463487d1b1c6779d3ab13aa4f51850553b6d4ab
GIT binary patch
literal 10336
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
aknGZbAeIgfOBHC^!@_k=l6C9XqW=T*TrX$<

literal 0
HcmV?d00001

diff --git a/ti/audio/tac5572/5572-0EB7-2-FF.bin b/ti/audio/tac5572/5572-0EB7-2-FF.bin
new file mode 100644
index 0000000000000000000000000000000000000000..a98891b1b565078dca33c3ce18ec38bea26978ac
GIT binary patch
literal 10336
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
IPW_tmzp@T>r~m)}

literal 0
HcmV?d00001

diff --git a/ti/audio/tac5572/5572-0EB8-2-FF.bin b/ti/audio/tac5572/5572-0EB8-2-FF.bin
new file mode 100644
index 0000000000000000000000000000000000000000..3a08f24b4b1de5eee2f45af63dcdabe3367ade7b
GIT binary patch
literal 10336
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
JI`wPL{{nkGb*%sZ

literal 0
HcmV?d00001

diff --git a/ti/audio/tac5572/5572-0EB9-2-FF.bin b/ti/audio/tac5572/5572-0EB9-2-FF.bin
new file mode 100644
index 0000000000000000000000000000000000000000..81e789be6ed2b36c283bcd61a227cebdd7840850
GIT binary patch
literal 10336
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

literal 0
HcmV?d00001

diff --git a/ti/audio/tac5572/5572-0EC0-2-FF.bin b/ti/audio/tac5572/5572-0EC0-2-FF.bin
new file mode 100644
index 0000000000000000000000000000000000000000..de8d0ccb38e4abe420e61e57d5b74931943a12ab
GIT binary patch
literal 15034
zcmc&*4R}=5nLhVtCU=sXWI_@Q%FhhYG{}!3BBD~gGYKI;)d93kv6X-+hQeY*>{?rO
zpf|&)A&Fou+wHd0Z6E*IwYKi6K-~dsH-r{qY%Rt1X|`pb+7-Jz)@^A`X7+v0y*Igu
zf!gY}_jyjvz2EuHci!*k{M_$O_FgW8CWKH>Cg85_;~O`wzHa^I^*6PwzAjdK$t9Q8
ztlo6X%EYoIb*tBGY;9RnQ?t6Jx@P{|xffTjzIy#ln{T=8mUUZZH(rnayrx&5zk#(%
zfw)+)=oscSi5`LVB_MW@sQNewND@6*<h;rwLe7wgT8|j;5f^*JppUrBBj)*tD?Fm%
zBd!E7Nk}0d5z0A`@_ob)d7K44Vxz}t`iM7p#6lnOMi84hP?3+g+9MXbM5?<H#EOcl
z3NnX%%&nmBCb7gvR1`Ro#Bn~N?Ga0T#C8xP<Sg?McYtV-Sneb4^16@r5g+u3=efi?
zP#cqlc26#s!|jOcuR$Z~3XF<M5KH=RjAeq0g^|!OWu#q*^?bKoVjb0vCVBm}>~;Z0
z^Xz6sMq+iLh`$z=iGD26zb%$YE*ARGm^u;*eK^@|pM~106k0C(O_9sdqe_?1dT^h_
zJ)=^Z_m7Yw5(9~bdrrT8CHqft8z}#2_Rqa3L=w!Fvw}uIr(ZbjtEz-%p=J>x0-=%X
zDI<y}@^GnG2%ZdT(x;;K=n2rlFUOqbqc=J9+2o(@(zzULlyu{JSO)7+7NL9>WGVN3
zE+5BBOFoBQ>C(BH?gl;i?}09qos|84w~dxDmJy2(fvMN#>G5m0&L&OKmaFQDeA5&u
zf%+*Wa{dc0j{zR8+T<B@c-pd~ctWN)T2$4QzfFmh);j&Jc@we%%k~EYNA?FRs=9&!
zJO_!T3JkOhv7~`z+5Y<Ak^S`(z!TKP(QiT4x6NN1-LL=R=y&v;#{%ZgV?lH04}PTY
z{6XKWWZ}Z;$--JCGLdE!diYp=d@%2g_lcsSvabBCASHK+rCY<*=0dBafx{#fvF$DL
znqqtZtga&9I{HRcS6)A{%mCfPVti0&icnqNV+wd5HN`O%^<(I}2K5u@`&;x~gSGeP
zl!@^RF#fkNesOs?cuE(k?<ePN-y7MreXl7pK|P#06|NSOW<9VYi#~VHdZ6Q>z|?D=
zfK4A|f7*0GS48^tLOc^o3rd<;x*|#$_;hhh0S;~1<ALsZJC8n!zK?;0eY5QA@;wGV
z6@2=##}|?BF?WolF7}A(uE3z%&wI`)k#RdHhjy5WnqzYwq$kyA&m?doA`OU=d)dzU
z#dgNrM<>^4*KaN@A$_)w{?nQo&3fMpKPP>TkABiezsRL?KDCQ_%^Y>HZ?((AIB8Vs
zF{j=Aj0+Q{pJ5ai8@O<Pw^PhVfc#1JoeKgg%yQ^~zV4&Kwi@@rLT#1GHr&Yzd?Bn2
z;sel^1d8DCh5fw?G-^NGMwu781R2XCWm3jpcyVYs4(Ht{3_Pj5y^UDrxeaoTmksGo
z{=eiRexDAskNFH}0Kj8ZVG_^#oM-%Xc!AaYJh9+lDLc2IPCHm4XnPKiZhtA7%1F1k
zKBfx!;!pS)JRUaIo(pj6#PWR9Y>++?2~A|J>0$r`ujJ}}>)czzG}-pvKGP1DVpw8f
zOdATY47g+D;$?meYPC?+1t=Am8N`ycwy>s*1$d+k&Y4y<p><+cvsGQFmfkFKu}<<_
z=JH6L!Nb07aj~^+sYs>*BG2d-hT3NdV<578`$t4xs!$llKtY8uF!LvNUg$NoSBTV0
z0;`-b>_bAckBFdM96F_1`86UZwn;3`{kP?PMhNf)L{97Fv&dOrlyqRZ+=s=`5}KM3
zijBD=`KA5|(Fv98!$LDeZv^^e+g6CAsI(q2gq3fI(-A3?a;I89=Di`pmLZY_)J4==
z&!%3Kw5B0G&?MiP|BO=~lvA|J6+SF!V4;rcaS*fCar>3fp|(|GE5@7&`Aw-pWrLJg
zZ@qxAW`H(~BX0eOZLrCqR5`Gp7kUjgRB0n4FBqfA?UkYLrj9^<RUoN0=t+BK===7v
z&|x)^C;hn4hsDqn8ugbrR)&tr8qd;KBlUlc;{uN|3ePDAdvYpmLmpY;)~VEs&?9S|
zvR`uagRL$x2E<D0NFLe+3*GP>0T$V}GG?+yjI0<Tv);<l-kx1kKM^$@gS26+u&7CF
zHbmu8+7<S=6!EqV?enBv2CU7{XFmHG14~z_4Nf2MUd(&7H!QJS>BC|K5*n~3FutP?
z^{R|b2Bx>sq%KvWB6R@RlB!UTh%oR(QU{d#joj<7*>%G**2dm%A3(fjV{@dABjrmP
z?Q)e5OBz_jfQ(f&by#VK%%~x@M5L{VYi;aOd7q74IfhJ0^Y!21^uNyEf3e&Dn$i7<
z#qwb>g1}N4lYBmz9gfU-ewiP3W!^YiCi+X7uYczlm~M9aZ}R#ROU#EQO)S*k@r~s3
zWU5u7+zx~e*?ZuRDq*UJM49wWl_;`ty4$`SzGB-;B5WVj74dxRZuqSXeo5OItZ7xE
ztnDM1zx3xTB5Vw7L@^V3(wx?|#+lP`9~L7op_!ps7uc_0E*{qv@UJiiJ~$UNu49Ua
zi)&_Q1nX;)P}FWA)E1#)%zp}3Bt<YX>%(F&sH7T@NPte^imk%#n}PV56)p6y0c&Fq
zsW0YovVR6LV3%4SmNc-iFXTRL_dyq|GpSzW1G2GiP&VY<WFMS?-80-eWWTksCwR}X
z>|UL1)xNez<b5{w7H}qsQ(_zpUPd}>7&7jC(31DSQs={B7(;XV_rttTOI|6nGUlWI
z@GSH<$EF9b8=IatPts|ZMLsO)v9K6rW6LnkGG^i1$AoP~sxK-!TZ97ND$*V}sltYa
z)R8s<7Q8?Wt#w8Sc3B(S=l7%Ivv?tW1{>e#*jN{yj1+uE-?;JM^G`fLIc|(8h_Scq
z1Li*P3GUD0`S?Wp5Y9;1ctrXDSQh)Rq={wJ{@F2T?pF^W#uDb2#h2n$_6l85E%Wn`
zF;Be%IyT~bg=f9VEVh?~4kK<gNpBT7yZ0htcUKqNeYXg^=UTzNM?4%~pf=!qoQ<y|
zhSXtknNd6trCqojqmt(&BOiO?i(-MjRM*fRw`Z8o*ca-m+A8i*H;4%`<{NOvzDb;K
zFE^jH8+DcT2$y26#C4srJNq%W`@#yIRolYc293q;Ehdj*+fDtQd&rYe>>JGI?A|p3
zax`LD0#*-88dz*wylU5)d!;U`bj^mZ+jHiAJrZ7M_u(yqve(8JVI1A=#&}17ccuBP
zcqsk}@<HGGdFD`?ga-Yegxwy|BWA#kVNV7<wO)K6b*osIT8`t&pjw(bAg;iAB;#eN
zi=`R0Q2;C%*mISmPbUsz_Q8;_GZ&#=qrmn#J99PfRp>GlGj?VJ`+(k62)eWd{Uq&C
z8~VOy8#i_Ww81iW+>fIEYPme;Wz|e5ty-ZbH4#dRhwI)#Twy(_L(CBe@HT{6M6S${
z-w;ZRFD%m0r$uBJg@$;nP!j!{M6P_P9QXM}g&gmL?s(PIbG*A=WEYKteH1S)<$c!r
zBF<~-D9kElT<yweLA_fvYfZoEKmFy3DPh(h8@KYQe`}kzXDr&r8>;^6zOPRC9&=i^
z-_U>guCM<10_{gTuJVf4*L!B|(QbcX?}s?{HSX9v^BPLCcHb3?9%q{;kN2Z#qUFRy
zuXudkGi#4F7Ur>N)Pq>A^<ha9%e&BRH0D1?4`NC9uo!By=IQ6@mO*>OSLg$;C@X*Y
z{_M~G_a)YM{?Dch@BPlLd*3N-v|M7rc8{QU-^GB%8;A8fl{*%n5dU%rV&#?Fy7<XI
zG`{u7z-zNV<<T;@`Q0nCuKZo=&s7nr{4KGp0L{Z<Xt0YouT_-4e7{il1)I0O4yeO2
zDTgxOdihA0_q;MFl==HbpSqJW&(;52n22R1WO-Q9z~bRNmrQhd&oL1TPRT=9482*)
z;Ms4x_Z|}lz{MEw+niXg2c33Vh>`}DbJ_81Hp`$d3*~(XHRV|-8G}B5cRr@f54$qu
zx)XBj1=2kti8!yXDN58T4=?=X@BZPbpPfm4Z`Usi-1zNd?ary^uv1_cLZ_2Y-M#2n
zhgUG;lR?4tj^z+bBRWvO3Y0XkV7`tio4g-!dAZ)V7t<C<wtQv9i=wWklvpej*1X1|
zQ^qQ^aXhXu)nP{lZsq0p(|h{MXdL4PbmbVdZ~FgX3<sI>_gt8Xg?q7w#VC1q`g*qY
z#y{8C9uI5s5zEJL?_o)g!s79<_FsR_82)~|KU-g7xe@Ke!uT`BjkF6$XYI>2|8=%8
z$U}Q^tktMF)^wDg4vnQHks3|AO>7qaeS-a(+(yQcQQEAXYd-^vcNw_37zHU3l{Cuc
z^px|31YDpwL*jmnHpw&ehgjA)ot&5kmZ8Q!c_Udl7!%VHklTf{B+A*^T(*%Fv8;7F
zNxPK2BP<+)#k**qTTw>r=YYs%K_<{W#^E}^P#MuiEH{Bj!NigtfhEuc(g=P$yH|k6
z&9k+&o}-P!jM<M^n$hTCG0LS~N<pGLlDDAH8LkX{H|`-z--CJ*>Wo|WqbB`Tw?6IG
zXPjCNp9dDk8S60WLevq|A=K5x@^L(PSkev_@-6_GwdK|gZhaSO;?&(TyXieThZD;>
z2=%ZS<C`__9DcU5`MWv4jy|hm=s^@U!#@CVGiqX?uhPJhK@GL}8bZUONlT)noqIm(
zJZj~iYn?&6|6(8Ss3_?iw*_~oWSth9#`vaS9dX`|Eax3C7cUs`?B)IO-ZqkcmglS{
zzYlQi^<d%HbZ}U~*rQ~P{&wK|KJYQ*<z)^@J!r}A0m!3<)t-LAJT3D7$C;Bi2CTWp
zz_e#oOKiZij(q<oiILB^e}ou5Ash^MpiWB+xXFpHOI>o7^In;YJNeLDt^D4?_v~S;
zZqEOJ&<%bK@$67(ts-80l^;Q4yFraTzNyv@-V@6P9~ML1q~SY95?=#D$Qeh5`0K58
zMwl}2$CD9vWbj*qAtExLu68G#_IhhG^3K&`@~;JdUcb!gz&@?2g|#53$nT;XeOS`K
zA~9OxcDB3sThs=v4bL+Fg1)!o`F`(NjIx=?)qYmu&DH&oHEr0o965|CA>+x-tCp$5
zdDTMZy=j-f^I<WxO&WQ{^VUBiFNXZ8^{~WKB}%2-<WPR~V&qIqkuSZ$7?>4CZ9zxm
z6C8iNJ!fh?{ikxK#InhUB@HYi^QhK0m^TZW?bjpsQXnTcecOxtR5$ab)*&}v8h7)h
z4a6+VTI;~jJuvbf@pGy@huj$QX2FPQB1cjnI;@wGAIT?{TYOjyeUpaVZyxemIpk%F
z)F$++((gd7%j7p3)zVv$11m(nstEK(wOenpm*_j~9z861-M-*!Q4@Ls{YtPxO#^>1
zXldknOgj?|*xk{feQ-T<KqhE~#7QizJ}hZq0k3ZNNIvF?ipYn)s@u27?u}}lm~?h#
zCh|Q?P_I$IS8N}zcJe!YvTreHVb3nEyfA1bLo^3ViG3o3yr3?B6T%G~kmQDD1Q5I1
zV&fz~^5PN)zL#)5&_Ag|SQDqlCgGmn?J(D>BSu6!0~<!!23o73c1aqaVao_|rund?
zsb=uQ!*1B`xR!=ZtL>QnfPDgOJ+SjZ*cl);`>>>e1^or=Yr(!@F{n?2oMOzIBy@s(
z71&qt+gIuix@Sx3E^Q7z&z6PAA!;&zmnncPXZUOx9<n8|+~&h#1mUAqu(#_QX&1*|
zMWE%6vTwe9VhQcFMeWww>{|T+VD9Zqh;hu-L0{z66yzuI1IG;3fo|=7)q+hLwB!DE
z@RzpdU_)Txp~Lf08d&IyV5CImTjki5j;~S&^s7g#U6rvrVejLxGwi4x$C$lXYtHW&
z)OtzBn7d)qJhXLTZMl^>bl6%)epUh90Btj3TISY4m-)%teOQb<*k!360^e=Sz1s)G
zt%!lm_KV^+nd?1)oa_nYcA-D|2Ql_-#6T>_X(N|QJheAUJT8sAB3Jhe+fs-1Yvr7-
z0)A&+m!+2I*T9A*?ea+<mNc<k2!B5mdqU26=E=Kp4#>uO)F!N*e6}ESy}mqkE9UHS
zeHZ3znc4_Dpxy44`CZJlV$u05_Kbl#<eitGp8lNO<K}p~XTyIo$1A^)$~frWAm{Yo
z`>+^>j2F}H=`G~ABjRSIzDwfT89PcnfbS&NA^M;Afa^ivDgv%F=|i{>^WoB@2$z0E
z*vBPSiGf%dZ^X#_Gwp(<VmMxi1#ydfyE7M7>JMUGg~gX*zs9$=e2ky<;umXI#2x!I
zaD2`kJ0JZEM~y9IjUJnG!8gw5h=s{GRL=Sm!us-j+{qzl<3Ty@sPhB%I`_<kPR{;Q
z=AC8G*ICQ5@$vFp;r5mHS!*fs(=rF{=;Q8P*cT9M(k^%Uu%v+nYtq-TPcViRH4&J=
z`3FzD+%cf*?YY2&PW~Pvqx}Zo7qET|wV8GUzGGN=8OGHxPxa15eB*4QnjKin;S0I0
ztVfNb{ICvLeh*Tuzy#Xm(>^RlKCpCSlg~}xz`0Ex<lg0aL>%o|tY7$c;?bmx27M3K
zk#_0|e`fft#j%6Z4m+r@*&EQCaz6<j+Ay{bJyqZ>MBD+Jvkno<XM9-FzykdP(2?J7
zG|1G^C!jj|DZ~14-9~3ezaq~^s)g~oVT&PMFipL45Y9kscX6(xztFD_x)o49vG64Z
zl@l)ou*-4esdD1KgXROD0scbZs)1hI--|?je7l{{FHRj6r=U{_N->Ju2XNk*fbTyY
zI3rC!T+Xx2DCSK}*k$<MbOL<i^{`!}mr#DkVBjvSr=PLQAY**=3iz{(Snl>=Ndt?m
zbI%3O!RP|JCwiIP7ropLMi<I&JY^WSKK?cI{{S$Q;yYp)#+hmdu?LRVqrmbXu=zNC
zmjun(r{nQ&ppBSI(f%ZA?h!1d;A<S3m%wt54~t=99>wF&v0aYQ3mMp3A>%uEE|X*T
zVQiNUS=F8_^!u*t*N3@IOnrJ3<FZ5$S9ie|fzAeezsH<_-zRliVhZOE=sMQ<$7z?O
z4@(+Yz&{yrtE;`@KKQ-|HoXzCQ-J=ZkfTALAjZkV7zWnp5HRM8oE}4*jf4Csd}u;G
zzpqZBFF>1S_r<vHOaz^KQ2>SVW}$61<67bYmaRT4Mj_&*N}K?mnZPp_c)kEUdx2*Q
z@KmFJ1adf+9XuBTPtOQEQ^7X}IA$WwF0%U+e5VAqUVSorEzrjJn~V4@f~<1H$u!lO
z7xMe%HXoKWu-M&L3o=*-dP2^c(5PPm8S}C3&Vrmvp?3lNHU;Z8crey+eYSl9<MhQQ
z(-w#~6ZaGCgRv=gPb^}eh(+ySY?3?Y=3wp&U>>OS8}z(#XwJbdpY>reieMM;VEx!g
z-(yX=3u_8(%Wuz;re^ehDW^f)fiu@>*a&N(b}jkQ_9}4Gk6deZqy5ZK+rf-by92b1
z23z8s5wNf>L{TCrQy4F{4@(+YK%a~<31y<12~<O_qBbB0lG82#u9J{wfWBZzW<wwX
zxeeqakBnc08*8V?wO)rkUQ@gEm2%yy60ZY~0{iHx17eVVCzduJ7NZz;Nd)#GCWYD)
zfxfk0=h_GR>{F|h-(dYWAg>Yqv&4e7Lh@2BdD#bk<T_c7n2_rvVxrKCiQ%<!#9mMi
zoLOQ?`LLvc1y}`qun)e3Er#}jeHiNv>PcL%kHI<N(a0}yR)w?)_5kl*%4t9@E?2vU
zZLn`6aJqX$?H+fJ7?kk?EZcopj4-e)g`RR8O`bE{zAAs81Ha|DG05K`{u;4*9^?eU
z&v~lA{yKcccu+Ba7)OUX24X?T&@ngjAOmwl33lQ|$h8%0in)@|<-gaYeOS`OBJ?2a
zT8#6Mj`ud6<zRDQ5FL5_=GTP1P4u@;3@B$N22|AAnMnaXnJ3Pm+>EuKV-{n+=GpNz
zdB70hyOi9klOdu0vk0Fw`$clGSZD8%`(vKlF88B*eOQc=P1;E_Ba)VNb7v%X26$n)
z4s*nrdtL2o(ih!m%GM$VV|<r`esVoiI=|`sPQ|s~d5i_vj=z_{JVL6%^*eOt83Qu3
z3i^uia-R=N8dzLk6xl13Vtc8AJ;iw!hMW?Sb>au|d!#QL_4%ET;`djse_)d!?ln6R
zE9!g|=U@I_1M4jP;kPsO>o>P+_BIPPu7!<jC6@brSd4MNg5PkU9k#Ef?Qh1ONZNeb
zf(5ic(*K|-sqUx=%tf93xk30Ph<7#t|Bg@fM)~_21#yEMYex|NP?~A)#gVQ3$)==|
z7mgTpl~^y<3(QTCN=D^-W4jManpkk|k}?~_c*va$SpnUAwwyRl3b7Tw-f9d~;kRd;
zmocTYD)%Pd!3%+9vg>>BA0Lxn?ZJ6Isk~`#i-s6WI13c28JrpsNA%GS9~Pq&@v_EZ
zY;7~d?xlENZZMiEYal}fj%`UR1A0QzQc0!Yq)_sMSN$x|*(8b=E#9+@^AB;(d4YKp
z%}-jNHRSJbJ}oMsR}tS2pc~=<zmwr!(<9DMC+vZ8KkD#dNdpVxmH8k$9xb*ru|Hrh
ztyJ;5JDy2s*Ul;g8s->e!Y(uTyBwYc<{&Oq&O5|OK+e5H44TTg2-v>306*s6h#27S
zVdQ%wVpyP)bFM3Ma%8@^P@vBoJ|iv^;({-Vq;5&POApV{=G30(AKmsjXje{}NzTW0
zsZ8_?=b@Z4jJb7nPXRk+;LHkLcoxsr{VRRc<-?M8u~5$uyw16HKIV_}{*X~PPrY}A
zBisw|o*KZOz;}fsh{qB&qlPiQ`>r6{&iSrDED!jw80GL$27Vm-{ef$>f_41}=J!-@
zo!~QY$i0v_us@V=E_*cWqph+}L!e1b1R<NaYX@j+wB6z1C6=8omg%U|z=A!ag}+<&
O__-#rpHt+XtNkCCF#&7<

literal 0
HcmV?d00001

diff --git a/ti/audio/tac5572/5572-0EC1-2-FF.bin b/ti/audio/tac5572/5572-0EC1-2-FF.bin
new file mode 100644
index 0000000000000000000000000000000000000000..14d05a5ed5948195fa1409b3721a01c7f7caa1fb
GIT binary patch
literal 10336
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
Z$*%ebV(IX(%mGb%Sh&t<vTpra_J0CYFJb@y

literal 0
HcmV?d00001

diff --git a/ti/audio/tac5572/5572-0EC2-2-FF.bin b/ti/audio/tac5572/5572-0EC2-2-FF.bin
new file mode 100644
index 0000000000000000000000000000000000000000..0e57317574e04ee73201c31712bbe3f5e53446bf
GIT binary patch
literal 10336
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
aNOsjf5KD)LWe#ZC!@_k=lXdIYvi}4BkuP-s

literal 0
HcmV?d00001

diff --git a/ti/audio/tac5572/5572-0EC3-2-FF.bin b/ti/audio/tac5572/5572-0EC3-2-FF.bin
new file mode 100644
index 0000000000000000000000000000000000000000..37672674cfa1d47d5f1db19d70f179a9910d08c0
GIT binary patch
literal 10336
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

literal 0
HcmV?d00001

diff --git a/ti/audio/tac5572/5572-0EC4-2-FF.bin b/ti/audio/tac5572/5572-0EC4-2-FF.bin
new file mode 100644
index 0000000000000000000000000000000000000000..8bf1e6a97940d4084879ae436d47c0622c41956c
GIT binary patch
literal 10336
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
IPW_tmzg|~$xc~qF

literal 0
HcmV?d00001

diff --git a/ti/audio/tac5572/5572-0EC8-2-FF.bin b/ti/audio/tac5572/5572-0EC8-2-FF.bin
new file mode 100644
index 0000000000000000000000000000000000000000..88ccfa74854a5d57731da353b6993abfc388b2c2
GIT binary patch
literal 10336
zcmc&(4RjpUb-pw6W;K#l((1<`gMW5y;|LH&7GMk*JS*9<Y{#(J7z7SjBEs0g#}<Dn
zNpM)J<Mjf<5_V7O(sNp;NdqQ1Eu?=GLs-j{3b_Fx4%BtRK_|F`CXf<BISxp>{l58;
zN3PNkl8`y)>Atz|zI(rS-@W&}S+&=R7$TyfO+|0XO`A8bU$u41mpj&9m2AG?f(skh
zZ`rygwQ~8A^&OkLHg+_gzrL}dal!n?hKts(+VuI`w%)#V!yV_et;KZrncHyME$rx2
zh=+vj0+{I|GhmQj95D5e<l=xCz@lVxz*Hg0WdYL+F;@o6NQk*QU>1d#Yrsqsk`-cN
zAs)`+5cBFlvLwW83nWWJ%yj`X8e-l6=2bLQ7GkasnB_i`E87faZEamGg)2hBUEuE}
zGZtcM8up9K$`I2Dm{lQW514UER)?4mfN7Ii6Jq{JFnx;8ybIKtA;vw0LIK?g&!@p7
zz*ArqM2IE(2gY)$kA?f&I&-35h_%)qcd?!{jv@E?wEQ*|)&jp-@rhV{DDr7xIW3GO
z@rT87x{rl>Xw904g?l*7AFl_s=ZaCtKPH6&cU0>WV-Wo``rK*Py&tlIq()P%_q_Yg
zWt>0VAE5rf=lsI^B54TQUR|8wk29I;>X3z?Y$9<ejbBF{Gw}u@tO|=DlLI9`4jS-N
z;Dgglej>zg_xO$E&+_?9^35*adQPOc1#KzXzku!Po$brfUe=ZK_;Y+dYvf+=)6bZF
zXuGNV41bKCu~rg`h&k(uBGq&`t7keYI|_Au@yDW)5zxoA_-W7jG8SZ5izzea$?V9V
zBvTxf7s~7UO1iapbu;H-PMJCD^7s3+jM>l^Zvc&e&L@_+7zgoc1hBxSx$>!qdHAVF
zZCzi)#Cv4rQ!SChPqj?Ndql|#--Z6ai~i_^r__&Lcv|g#(TwhXF%sSV{a4iP?+@3f
z%NET^mo;ngX>^UK*o!4iV@2<sA?4*YeI?t$O7D>s+hYyUMRsK?O{X>K{)kvUgO>n{
z^;yp^QQ7%seP8+eu=!qHU(uVI=pR8$qVl2!{v)6|=zhp`fPNctzkpl^>hbH8gZ)z2
z|1RuTOo>I_R+9O*^!YoVjPKd`WK?ny70bLGYmn*n4?d8`oUhhDxa(`gg5!N0OBPt*
zzi-2jk5DIlzpyWksE%tj;3;4M4rAq`=D_*8Uw8y^`+d25NNzvmbjYcdk1nO$eqUc&
z$v$c5GspaS!FyhdS3N*1XZlzeW7aCqFXW%)^O-N%>5axerO=W1Dn!%096#G1=e*C&
zXf)Q|R$WCt^AkkK|6yaJVW08r>*Svk;vWm~=lOi*U5~UF(UTs|J=d4n2)b7~jrJdp
zy!)56Gh?LJSFL&cA9u{&HyLm9y1M_o@0&B9V?Did-N?mzzWMK`8?QXDIB3D#;GHz!
z-TCa3SJQTbZ`;i$t<$*glBJJwEYQdP$voM3bXw2?x!|2N;7x{kG9K4KEb~KHvc&RR
ztnFmXzsWj?r7?uX(mRb{eZkst7>|b<_aJE6nm0a^f9-!>CjIh%Z#nDUr*D1o<MK|{
zODyNX4v1H0fF-a)`f>G6CMWVYhoIJd3fq_c?JwItdU*7w=X@#P<<R-y2lbbI(Dk}5
z@wvYsmh-_2uviBCBByrAlvnQ;{XnF1=Q~&araC|Ad}6`<ejG~{SOT1%ROct1Pb>>U
zSS;0P<nSK$-R~X~4B%l5NZGeC>=*w0<*yLSh3IpS7NKQ<g?l@C^>y!!t@w`{<(X?<
z23vAy{|8@o@k?UfIm&&sG0sMP3qh%m?>P&59<ujIbW`U=zD~F96n7fbjprUoBhFhI
z%TvwTUoCp$gFk!xwd0xR_PkN*$L}zypHu(L8q9XjvB$r<^vBPyj-YR&;rZBlhy|a7
z?)qv$v%rFUom4kvFY#qrH+w1={~{${U;UCSX{;s|8;z9DWPIx2zJLgioQ7DZ(S5D?
z(6+Dt(WTDA>h*2k`fvl=WW3f_>#~RTt0k|jU3)eAY)~=&xUqmY+PD;yHt63hY=DeE
zf!sI)o!=LaST2M90E<=m+hL(^C-co@yp#P!EQ>=}vcU4Id<e1e=l9_oVzFU?erZFq
zswVmctl!C=&|kEb1f{JxXg~C9;nhf^F@`wACgF2}^P2ntH&3fOjsNdF<9z?oL3wN;
z4B2&cGd;s`2<@Ip@FyALv=a}pG~<;s+?WQI6QjSb=ZbQwiRJ?GXONdh`&DDU*hE4s
zOZ-W$Uur%U7TRD79{T52v<c@q-mB5N&?tKc8o|>Hu&cd3-3N+KK9wVurFfyR>lY6T
z$40>7oVR@Xu1}A9l&+8>h*&<2f#TO9GY*PxDYL=nFZ8MH(^j8u10_!SbBvT&TF@aD
z-V>}T-Z_{<A2=@OA1o)07LGZHEBsh?!Z*~j%x7!_&B_)-^7b4V#Y@l%_P=_4+v63I
zTPD1Z`usrt*S+VB8qTL}E|6>B;$j+XpEOr*z*-lg)xu?%(~GZjM^~cT>Ut^I-*ENx
z+p?ocwp*j|m_9fnJ61@yHClSaIRuA~+Vic^*-z-U+=6!{1^J>o2k+=VObp9mn;6_Z
zbur+jAm5=JY_yO%bmus>6mW><928~oR!=#$x%Sn>hhGaO@Hl31g@N2G`(E~eIc-@|
zY)LH6cVbxqH31e&r$4}Gv2V1ne8`>9(d6q`4IL8Ks6!t}d*dzk7Hd=*CY8St@<k&;
zAHpA9x{bImXf7V~?;P&~1b%8A$C3pW%IdAg4#;e9@j@Q&_XqD%NIvA^Ei~=)>6;#H
zzMGUj+;OECdYzQI@B4H?zeYbKHBQ>?m+6Nk=72BXv;S0o8NXfT?Z2R3J{!Vf8J=G-
zx7yXixj&GYHM;pcwCZSa{W@#3J_c%Ijhc*l`_&sq9JPz455U(OMThRkVzp_B#Otq-
zv51yw#ZSG!8LQnc&hVM=cYUJF-y8DfMteW8;KTKVUw}n_sZfYSd)CUBUaIFX2w8nd
zBr|}YaP#&v)C*lrPXC!m`dF*0%hUJtcpn(qNBsO8dsEU=0M3Jj0{okmZhI&ak4B;E
zHT^Ec-L>jL$`T6`9mI`YO94we*4TyU9TP=aJ!Pbwfey_X+JrS-A<p2r(v$Bhch;!~
zGt1TGnWVZxzGlAxxgqHPh<Y=(s#Io^y3$##N}<nyt_r=)IO1HX_BaDu#ko#Joi<e(
ztJ){AO8Dx?Ru{_^AuL&7fm|st6ndY)-XC2K+rZJ^p<`~;86GMlKH78Es6AL?fqls*
zJ6zsD7R#8>pP56bS+kNQ=xfgN%$J6^6*rDUwwz<&by<3!%i}x!0&kx1iwVEv5W54$
z4)}AZHzj3GKjME-X^7n~^c3)af*fLbz_?$xjVxr2gvTLY-cx{HV2Q*lm5Y;D=O)*3
zpE3v4stLI^H#uKF0v$(Dr+@_?YU5b4#F8?Oz~&J0W!tVXV~Dcg^}+UDr%4qdu5ayq
z1ZzD@Da5Sitbm?6xea4h??#tzf~SFZyE}eRZiNqSb6%3$AyW*yI-0??LPrF4UZp)^
z35q{!ofYx0V4uaq({#|q1AOFhz7(3*yK`+n9@|0TAK2F2m>fesBX*dxBl|?sMY#>f
z+Ci7)Zj$dMZ}RtalS@N2l~~q<{Q@lRzKbdu_pg_?6+z91zB_z<UvlfQug~r0?H1PL
zljdre`!?31>p9~)$ScG3Tgsfu{gs0L>aJ0xh~=sf7OQBB(Ni#|_VVn>89#Gu`16E(
z)M-^3cr~zVAU0HQn?!Z^MP!%Z<Phh`b0>#<>&MaVt)T`u^4_^+PDTB}IW*@M#*=QF
zQ>9=O6E|%V3;suSB3_6kuj$xV#HuI9IeM$whuH1mJoIzGqj`SNdf*2g_TIy~4cPi3
z*02M%71pl1u|J5|@AqOK>o>6;9rF#$R~R?_wP?hGe~pb}u`J~D`1%xb2m;>v%7Z=9
zZP**Yl=1c9ybaD5oE;qZac<y#Vcsy-#yX?vN9Y6jNhJE<-N0G~T#Z;m6xhp&<(d$d
zEU-vR@+VG8otJrD-bOB0qE(>9T%Wv*e|P4SKgZcJ74_zPCz?Q=N{Um{fm#H)Q&h|;
zSCzE6Ys}n+yuRD1fsRuWmta3@90i#pc<)avbOsX_Im3yIok(I4YMPtVZ6PdHG5k^k
zyDd!?=3fd7)y^>D<EWbDL{uEM5|VE^3qG$x{kOn#F-lWY3}eJxjqxhbD$1Z$L#}N+
zmYbTUvG3{|g8TsH=bPequc2SA4PnU=3vCa>wl51^4Iy21uC8GfcQFmC1njcK5m(!=
z7iMp(OktiN7N+;wGL!iOzCzAFim@4pTcr=lec0zg`0ob9PAO!oiRHQw7OMnURv@nW
zRRnm7V8cQ^Vtp!+f=VLxs-QoCJ&Z!X0Pl3}1$eWa;iRC}O#`3xkM)i=>M?c><J!k_
z6nM@Cp83G@5b!(+Ja+(31F@_NVaWmu=EtFjx$NON3wQ=6;F*QF^MK=Q#NN5iu!b`e
z*oM>$?7v`)F*zUcTMk`Q5GS*B#I2k61IT;k{9v({|8435$S-hms-9Rr7s6td!Y{4r
zLae(KdpQ$lBId!?5p|Ap6n2J_Gw2J%AkN9;G^al~(-}-+zmo|klAP}6+&tvYC~`yR
zzG3Z`oya+J8*0U7?lWr2Hq;OL(IAglt`A|!0t@BzoEmZUw8~w2O1%pop*|W{_+xKj
zE!;=en!Ol5K0el;6Mev>Zw&ZS^pt6%E+o+6Xjq#z18q9mG(BfFKnKnbGlu!66Uz-D
zELPO5b;qF3g6zU^ovmgZdRsY{^W6AF2$Fiuz27PL<EQ$7TI1HeI(Y|pH26nl4$2t!
z9Xbvm{zM;)V{Oe9tbOp$0liN98L_MnVaWmu>c0hjZJ3`Y7RZ-zKJ{`w^<W=aJEsJ-
z6ERVy2Qe{TD<_-<Q-Cu#3l3o4;EVCI-~jZlC6@LO7OTwLBVxr~TFeQ`xqD-qm}A$v
zKEW9f^s$!*;O7+Ny!~x8+kn$QBbp8Wj2L75z&GOQ#J|<xQ(sO;?7FqCBZMUjEZEB;
zKL(+v@L!14Q=umU9qzpZ{#V#5#)FRhVH_RWHJXe-uR^{SL9gKqXp!D7#GU6W_!Rk*
zQnm171U{_59aiCvZs3jx|H7W^DxzO*3}La#w-_VQzZR!kM!Ke%+VN?o4r&~qZmM*V
z97nquwVyUCkgr8fQ%4ann7zFG@T^W3i~bFX9gB|Oz9Ji(eeU^K<d18|qB%+1_RYQV
z!f{}O^<B~6o<}U74`Imy3w<XWnlE>KH~@isa|(GY&H!>6ly|q@$I#-a8Q!^hsvip)
ze1|;3XM!IK@B{A{&|%d2d*$C_G{#PFk2&n-BusUNuvitqQdnXlUKL{IFygpU&*?Gf
z^Y1b4*eAWmFlIEw*J0qD72xGNZ0hvOO+FT4$`T9wLL7+QN~}|-9C^s`E>};h*{-J|
z!nGh?NByz80=$Uhjd}_p;E&Nal<}II`v&c92>Bpei8#$6uKTreXSG)0tk7`g;;Vpm
z2c%N+Ue3Y)gKqq{sRg)mm!q#Sei1Vf^bIGKEbo0wc-}Bi+`CaYHW?Em(Vd3VZ6gMo
z5rfUH4{i=&v8sTjO&J(RY&J7CZ^k`>yamBJ!21yERp4ovfkYIT%X>!(V~E>`lhXt_
zaY|+=QHFfdkXHumMi8%BCu4M3eEUecJ*^eR;?|P6sIi*_doG!D!o4?b3}ML<3+|<^
z&Q>`EdS^hFsiIFzA(mqz+mQ?SEu}6-Jve)`-nzp3PA*XfEHnJvfc%k3<@G^)pQN?-
zo$f?2)??!SRHo-}(?*_gk2Zy{Sk+sMV;weguiKKnEAU;{YPHX8gbp1zy3=+J{FKYf
zq_xsxqLoAzzh?HfOU2S<`?|3w$Pt{IDb|@pN!tEnOTR^?>R*vstgGDp4tDS4@|MH%
zc~FjXO}NLn@$!WbmMpL^$N3%OG$ksWT=JK=Ys|&(5jDKC(XYLAh#k}=_zQkHQ?OUO
zE6qb(=&V(U6Vt6%sU%kF#)avG;sWxhPZMH*-@+#Sa!Uw{RpZwZ?1vv08rCz9`-8a9
zhzomB4jZUp%fmISGqW%8p+7zk<EUY2K@HoG$t8}nc41GvyxFkiabTwo&B<XchzZFr
Y`3GXz>|>b*n)R`8ofBle`nBMH0Rj*!fB*mh

literal 0
HcmV?d00001

-- 
2.34.1

