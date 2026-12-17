Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797510478;
	b=i9fhHMCyWBR0tDjzYAuF9BBye2hkxvwMhKm7BbbJGT4VN4qB1QRkXhIUSsWMVrXUfC0V
	 yoyC9+FgpbjaPs7wZ2MbquV9pLM1ePIXHxSnJ2SYcj6G6GeTLPgIVe9t4vL8EVQx7dzrr
	 CbJctzk7FzdSsFvKnZowSjn7HKdgs3OF3QWmfOSLO3I56miX3lQU2U+qzddF2t9A93C9o
	 HaN/Xa6IPVDUJ2pmTGXqhTINAUGJwSLlsBXcZMzkOA+8gNozr/fORRL8UtfREIejf8IGN
	 g0HbhI5kr0ozv2xKGc3jA0/ihjapxAVtV3dJFofqkOSbN6x0c9l7P9owiwarJz1bitQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797510478;
	h=DMARC-Filter:Received:DKIM-Signature:Received:DKIM-Signature:
	 Received:Received:X-MS-Exchange-Authentication-Results:Received-SPF:
	 Received:Received:Received:Received:Received:From:To:CC:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-EOPAttributedMessage:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-OriginatorOrg:X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=dSmzYWKbsok1bG7gh7LcDm5xcvcMdnfkkmfPUPh5GQw=;
	b=0TlTevq4PW2BauhCI/xh4zDfObecnCt475CUxXGEJGbLICsOCfTFZ1Xx0NFBSvsube1u
	 CpUfIm8MnAhqBj6vjyPoVaeg4yGYTtxJwMf0TmQ5a6jIIMAbqaq3Hfls9NmY/HF+0YT+B
	 /ve6B7MUO86P2kk3pbsVKdkv9my5OWnebCeDFmzjqo/+eqBDaIp1aLk4/a6/8GTIjqxca
	 xyPrKn5OzcWAmhz9KCNr/StCykkcw5An29nxlVU0raTkpoqUfbDkNaiEbNdaf7Jcd9xUi
	 iO4EqJVsP3a9j5B3mYlXyKmOcctbUUdkcGKA2JuNgUnczCgzApPKIOPRa//kt/+XBLw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=YM0PvQ+z;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=WIOF3S0u;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com [148.163.150.75])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5694606A31D
	for <linux-sound@vger.kernel.org>; Thu, 17 Dec 2026 12:27:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5694606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=YM0PvQ+z;
	dkim=pass (1024-bit key, unprotected) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=WIOF3S0u
Received: from pps.filterd (m0380145.ppops.net [127.0.0.1])
	by m0380145.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6BHBQmS42409536;
	Thu, 17 Dec 2026 06:27:24 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=dSmzYWKbsok1bG7gh7LcDm5xcvcMdnfkkmfPUPh5G
	Qw=; b=YM0PvQ+zr82+KjJxFotjNdfxYcENXOw5ORt2YxVQv/tuZDRUs1+wEQMFp
	tWHowt/t2tj4WMsKSmu/fRdjHOxCZcnq/4x2aso3dD4Wor42fdlqGG12SYpqBfR1
	Jh5IUjiUHUOcnmTaVbWJfFmbCf6MMIgCU2Uj1z4DC1AxS3zZoa98E3NIzVDY1xkp
	RwLyXcW2c91I2UdqSw96fVKf+5G4SOLC3QW7RVwHl6TZBkGgbHw1uKLzrSisQB9u
	yQMvEnUyadSceDVsWwP5deWZ6nEFEOyGJKZoJQ//95+4gO8TGGu3FF6dT/sOOL/4
	b2b5Atzuo+n7yLq6GTUPORB8LS5lg==
Received: from ch4pr04cu002.outbound.protection.outlook.com (mail-northcentralusazon11013038.outbound.protection.outlook.com [40.107.201.38])
	by m0380145.ppops.net (PPS) with ESMTPS id 4jm4gtb15a-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 17 Dec 2026 06:27:24 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=p/NVZXi6/MOIlYlhuKxt2H40LWxwtgPZNMHWQJNJPB4tCgt72LPvX94nCvDiqHjh5KHu2RnZB+f9MJ6vJb7ec8O1/COigGSVOj3KBAJbBYXd1FAFaejsmbh6+sNSvBdDCQaUWXIlbDx81OunWiwj8Vj677GqHhFxBz7p6Vwdpb3WEeHOYHb8LNY74cky599sQxD3yGGjEtjjLhzezBsByPsqyVufvlsxgn35t2Bv/F61+kFCJgahvXZqMO5Zo/dMzMAbTRM4sjt94QidQvMm+cL4jVXxoFWnB4ZvBnWm+46mKomsSS8Uu4+2ButvWkc3wQ2/m/CRyU6pyVCX2l0p/Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=dSmzYWKbsok1bG7gh7LcDm5xcvcMdnfkkmfPUPh5GQw=;
 b=MWbfkcDQAEs5Xr3Yb+n2cI5N8jOC4ZKq/9uWloSYT+2mjOhJBgS7KoDo39d4jQb5aYkMk/qC7iKTqLrl6QCiHH4BgQBmR3ehFfEoCUFZ1HLbEAJyt59n1bbLALXaqWZQxNIyi5uwiXqDOs9vsg6BnMP5WeCyQaQVdy65wW1cxCNT+PuCHQfDSNEptFVeCqtc+9VKlFrB8RYStwMGZMc5jYSILyQj7cVT/BoSf3/UPtJkgX9MQuvlNaznDVKkW69mL3V+WMnzjeawru4Qi/GBqsV48oRKQ6ObigHtpTLTcJgeXRcXa4mBmkvi72/+pUeYGy5yPtaXM89vWepcA9I6IQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.195) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=ti.com;
 dmarc=pass (p=quarantine sp=none pct=100) action=none header.from=ti.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=dSmzYWKbsok1bG7gh7LcDm5xcvcMdnfkkmfPUPh5GQw=;
 b=WIOF3S0uLzw/LftO3o/cQpX8NVa/n209uJXZcFpPHsq0Z5Vj+PazTyR3shZAqsm1tEP8Yarao5mwJrHLfJpmlFiyPvWcgJTCLBeHcFUgQylnPVndtSvegUg4801zt1Qbig/hbzYlySFgDoXtry8EVute55ZtZrKgtf+d5kmMZXU=
Received: from SJ0PR05CA0207.namprd05.prod.outlook.com (2603:10b6:a03:330::32)
 by EAYPR10MB998117.namprd10.prod.outlook.com (2603:10b6:303:2cb::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Thu, 17 Dec
 2026 12:27:21 +0000
Received: from CO1PEPF00018866.namprd03.prod.outlook.com
 (2603:10b6:a03:330:cafe::5c) by SJ0PR05CA0207.outlook.office365.com
 (2603:10b6:a03:330::32) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.4 via Frontend Transport; Thu, 17
 Dec 2026 12:27:21 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.195) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.195; helo=lewvzet201.ext.ti.com; pr=C
Received: from lewvzet201.ext.ti.com (198.47.23.195) by
 CO1PEPF00018866.mail.protection.outlook.com (10.167.249.150) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Thu, 17 Dec 2026 12:27:20 +0000
Received: from DLEE209.ent.ti.com (157.170.170.98) by lewvzet201.ext.ti.com
 (10.4.14.104) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Thu, 17 Dec
 2026 06:26:54 -0600
Received: from DLEE206.ent.ti.com (157.170.170.90) by DLEE209.ent.ti.com
 (157.170.170.98) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Thu, 17 Dec
 2026 06:26:54 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DLEE206.ent.ti.com
 (157.170.170.90) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Thu, 17 Dec 2026 06:26:54 -0600
Received: from LT5CG31242FY.dhcp.ti.com (lt5cg31242fy.dhcp.ti.com [10.85.14.193])
	by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BHCQmJK1470916;
	Thu, 17 Dec 2026 06:26:51 -0600
From: Shenghao Ding <shenghao-ding@ti.com>
To: <broonie@kernel.org>
CC: <tiwai@suse.de>, <13916275206@139.com>, <perex@perex.cz>,
        <lgirdwood@gmail.com>, <linux-sound@vger.kernel.org>,
        <baojun.xu@ti.com>, <k-lu@ti.com>,
        Shenghao Ding <shenghao-ding@ti.com>
Subject: [PATCH v1 2/2] ASoC: tas2781: Add support for TAS8501
Date: Thu, 17 Dec 2026 20:26:44 +0800
Message-ID: <20261217122644.2009-2-shenghao-ding@ti.com>
X-Mailer: git-send-email 2.33.0.windows.2
In-Reply-To: <20261217122644.2009-1-shenghao-ding@ti.com>
References: <20261217122644.2009-1-shenghao-ding@ti.com>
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
X-MS-TrafficTypeDiagnostic: CO1PEPF00018866:EE_|EAYPR10MB998117:EE_
X-MS-Office365-Filtering-Correlation-Id: fab0c64d-a325-4486-017a-08df5c3918eb
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|36860700016|82310400026|1800799024|23010399003|56012099006|22082099003|18002099003|261022105027099003|261021121427099003|261102123227099003|261021123027099003|261026140227099003|261022075727099003|261009223027099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	YoneJDH59bVUAG0B/NQK9myfHD0SOVubH+Mpa2h1XK9jhstoMlYX34BT7cFBHLKlrDNz4wvNzoZrP6DzCe9YXbmUG/AEzrUx4jfO7RknKQZ/fNV8uokKevdPx/8PvJkE0tT8q7KqdafjhNwcvzIrgjxt+2oroEGlBdzxGgYh1lsJNdgtuREXxc+jvAMzeDQcQt8ocS6IkQgU7/IUn8jCmy5sUGicAwy4Y7E0SLKXCz6cyUbrZbognF68Ui3TMMOHh4vOZ+ml6cYLZ7i82Ym2eeuYXhheiM8/e6Nsn1fwiY9IgzxyxGE4SW39UVHL23V8qWwFtW7b4JMmNAPvPZ118y3sKnzZjmi7Fpo2DiIu49A57d/aF8E9Io1/EhSkK6NpQUoVRt7e12eP/jpM/91xFwJPHtFix68m/7z+jzIKizUC6NDOCJe9Xm/bWFv3R0QIsuhavExe6jmXArzWSNeY+sLVNjAuf4UP5TL+hwEhiNkMzF6Fjdo9dYDK+De5g8MRPskQVB224vIlWDXyD4Wj2H4MxoX2O6OabFXmpWI5HwDtofTee3RpCtr5lw22BIacngfhlNnS79akDka1qupAuu3aipGmiau8ES95PzzmBdfC4pI82NCquvz7TpMVToCxX8ZUOJQGMmQKO5l/DI2nFVoo12Fz05gGKYQ01GmATmVvBO1XzWW5wRYGVKDNWJYwWPhWfJ1qu2iq4DpQybLMXA==
X-Forefront-Antispam-Report:
	CIP:198.47.23.195;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet201.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(36860700016)(82310400026)(1800799024)(23010399003)(56012099006)(22082099003)(18002099003)(261022105027099003)(261021121427099003)(261102123227099003)(261021123027099003)(261026140227099003)(261022075727099003)(261009223027099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	xRzqzg5aen+zgbCbMHxvl0s3MuXAfs0TmWjGjIZYinZAC9fHVXsUUGCOGjmC5RYSoo1EkTDe55rMJiWsHz6squTKwIqKdWlYSKoYGaQ8tqvrAkNYERFHLhbpFdtD94kTwukPd0Fx2H6ck67izjenIqm6eT6eHXkj54/f7Ag715Rn6pKmDJoOXCQaQsFCC28iBfLblVdlDCyu5X0Kl1CdOGvvwaF5lRsNikAcN94hj48HSE+0ab1vM1qh7GEmlNjsBk5VHrX8zt3CC43YZO3eAh1A/P7jEDm3zIHbPCrWwOpMxnssusUI+gpjokapfuqsezaNTqUlIVtT5Urc8e2LHsG/0rYPuEe9sK9XLx52oLdrnnI965fw4Un/gX1++rPmyR+/GdaJ8D76dntDrAhiI0Js7Y2rI3cew0pV3DPR+pODQh0mYy20HB8msvI9Kdcq
X-Exchange-RoutingPolicyChecked:
	J8z+6mpo4IAZstLTOcxDE83jIO7L/IwVqW4qsb5iLar0BhQSzcLyNXOS9vI313a0vLKWVM+hSzSocEAF+m7kUgwJAkVV+flHcXJutNJ7EIQwSxp0Vlwa7wuYX/0LyzuU63kl1qNuH/0Iq1C55ahKM1nWAqg0QuSXdOUwtlljnELR/bN6FsVOip+pnpfLGGx4mIiuiX+uAIoewHSEKpl9fKQor+zfAjmPpPC6wgCE8sLHmPhGzZ4FXOysNI5DR4bir8J3sVAIF7VDgjBfmDd052eKJkv42kkOMnFOZecTdXE3AtEHoyoGXLZyuu0q79qFzrx9OskO45tewQPc/FPoew==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 12:27:20.9444
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: fab0c64d-a325-4486-017a-08df5c3918eb
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.195];Helo=[lewvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CO1PEPF00018866.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: EAYPR10MB998117
X-Proofpoint-ORIG-GUID: V0l3h0hFcrXKOc9BMz2EuH9LPKj1kiFI
X-Proofpoint-GUID: V0l3h0hFcrXKOc9BMz2EuH9LPKj1kiFI
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0OSBTYWx0ZWRfXy/fGAtv913SA
 U4C2X4QF8vFrVg55KUJNWcINafqpiKFWZidAGOKeXyotgDzDu8ENMR2HhkkdiuKewshT9LdHh/6
 v1O0cydwGO13bIp2Wnl9yVx9VAxpoeKx1gZneMXa+oEcOT9wxPmu3Dka/oJX35JKkbW0sLOeBWe
 buxkNUmodZIEklaWZIFBpzo9/0DwruSJA111/quE98ZStM2c3pGHX6deGUZxYY2QJ4FcvPeI7mX
 pLv6g5jsxpp8uX5htRUcKq1ikNiFxEBA+KM4Fmz2tIIhx58BoqmeCykGDKD3/x6lKKAJjcl8hc4
 GdVlgzj/zt6Tgi5rk62OOSGIOB2atHYjb+OqPOUhuuReKmswkvM7+8d9eDRKLDc7nbzN4kmfEGZ
 G6ARtEPlr7LZIiNka7ywAMY3+PDPmygAbdkKk2fqEGmz7hLxy054NNXg+cPxX8AMFuS1rP2EOPa
 XA+dd2DSYigQrL9rOfg==
X-Authority-Analysis: v=2.4 cv=ANlVMUku c=1 sm=1 tr=0 ts=6b23d52c cx=c_pps
 a=ZmKEHIpmlwdLtedhitE7eQ==:117 a=f+v6EHfkeJbVwR46tk4DMg==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10
 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=gO1vWkAQAl3rybz1DQOp:22 a=sozttTNsAAAA:8 a=YNhAwNp5RjGBjY8x4ucA:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0OSBTYWx0ZWRfX7wYkTWMRWZ+4
 pDNyMW1p5og9F5Iru/4EvYZkRYAbe+t4yH5+T5xY2IND9JO24rR47o+k/7o7mHmsWLAOkXPLwQp
 5Qwvv5/zTWHnuiyPplJ2l3f9XM4Dgkw=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 impostorscore=0 spamscore=0
 suspectscore=0 clxscore=1015 adultscore=0 malwarescore=0 phishscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170049

TAS8501 shares the same firmware loading, calibration and control
handling as TAS2781, so it is grouped with TAS2781 in the chip_id checks
across the firmware library and the I2C driver.

Signed-off-by: Shenghao Ding <shenghao-ding@ti.com>
---
v1:
 - Add TAS8501 device ID, I2C device ID and OF compatible.
 - Split the chipid and package format checks in tas2781_calib_start_put()
   into two separate error messages so the failure reason is clearer.
---
 include/sound/tas2781.h           |  1 +
 sound/soc/codecs/tas2781-fmwlib.c |  2 +-
 sound/soc/codecs/tas2781-i2c.c    | 27 +++++++++++++++++++--------
 3 files changed, 21 insertions(+), 9 deletions(-)

diff --git a/include/sound/tas2781.h b/include/sound/tas2781.h
index 8d2621f9d197..9aac0ea74d9a 100644
--- a/include/sound/tas2781.h
+++ b/include/sound/tas2781.h
@@ -140,6 +140,7 @@ enum audio_device {
 	TAS5828,
 	TAS5830,
 	TAS5832,
+	TAS8501,
 	TAS_OTHERS,
 };
 
diff --git a/sound/soc/codecs/tas2781-fmwlib.c b/sound/soc/codecs/tas2781-fmwlib.c
index 81a78581406e..6f09a36f42bb 100644
--- a/sound/soc/codecs/tas2781-fmwlib.c
+++ b/sound/soc/codecs/tas2781-fmwlib.c
@@ -2625,7 +2625,7 @@ static void tasdev_load_calibrated_data(struct tasdevice_priv *priv, int i)
 	}
 	k++;
 
-	if (priv->chip_id == TAS2781) {
+	if (priv->chip_id == TAS2781 || priv->chip_id == TAS8501) {
 		rc = tas2781_cali_preproc(priv, i);
 		if (rc < 0)
 			return;
diff --git a/sound/soc/codecs/tas2781-i2c.c b/sound/soc/codecs/tas2781-i2c.c
index 256a8068962c..6b657815c5b1 100644
--- a/sound/soc/codecs/tas2781-i2c.c
+++ b/sound/soc/codecs/tas2781-i2c.c
@@ -123,6 +123,7 @@ static const struct i2c_device_id tasdevice_id[] = {
 	{ .name = "tas5828", .driver_data = TAS5828 },
 	{ .name = "tas5830", .driver_data = TAS5830 },
 	{ .name = "tas5832", .driver_data = TAS5832 },
+	{ .name = "tas8501", .driver_data = TAS8501 },
 	{ }
 };
 
@@ -148,6 +149,7 @@ static const struct of_device_id tasdevice_of_match[] = {
 	{ .compatible = "ti,tas5828", .data = &tasdevice_id[TAS5828] },
 	{ .compatible = "ti,tas5830", .data = &tasdevice_id[TAS5830] },
 	{ .compatible = "ti,tas5832", .data = &tasdevice_id[TAS5832] },
+	{ .compatible = "ti,tas8501", .data = &tasdevice_id[TAS8501] },
 	{},
 };
 MODULE_DEVICE_TABLE(of, tasdevice_of_match);
@@ -489,10 +491,12 @@ static int tas2781_calib_start_put(struct snd_kcontrol *kcontrol,
 	int j = 0;
 
 	guard(mutex)(&priv->codec_lock);
-	if (priv->chip_id != TAS2781 || bytes_ext->max != dat[0] ||
-		dat[1] != 'r') {
-		dev_err(priv->dev, "%s: package fmt or chipid incorrect\n",
-			__func__);
+	if (priv->chip_id != TAS2781 && priv->chip_id != TAS8501) {
+		dev_err(priv->dev, "%s: incorrect chipid\n", __func__);
+		return 0;
+	}
+	if (bytes_ext->max != dat[0] || dat[1] != 'r') {
+		dev_err(priv->dev, "%s: incorrect package fmt\n", __func__);
 		return 0;
 	}
 	j += 2;
@@ -664,6 +668,7 @@ static int tasdev_calib_stop_put(struct snd_kcontrol *kcontrol,
 		tas2573_calib_stop_put(priv);
 		break;
 	case TAS2781:
+	case TAS8501:
 		tas2781_calib_stop_put(priv);
 		break;
 	default:
@@ -772,7 +777,7 @@ static int tasdev_tf_data_get(struct snd_kcontrol *kcontrol,
 	unsigned char *dst = ucontrol->value.bytes.data;
 	unsigned int reg = TAS2781_RUNTIME_RE_REG_TF;
 
-	if (tas_priv->chip_id == TAS2781) {
+	if (tas_priv->chip_id == TAS2781 || tas_priv->chip_id == TAS8501) {
 		struct tasdevice_fw *tas_fmw = tas_priv->fmw;
 		struct fct_param_address *p = &(tas_fmw->fct_par_addr);
 
@@ -799,7 +804,7 @@ static int tasdev_re_data_get(struct snd_kcontrol *kcontrol,
 	unsigned char *dst = ucontrol->value.bytes.data;
 	unsigned int reg = TAS2781_RUNTIME_RE_REG;
 
-	if (tas_priv->chip_id == TAS2781) {
+	if (tas_priv->chip_id == TAS2781 || tas_priv->chip_id == TAS8501) {
 		struct tasdevice_fw *tas_fmw = tas_priv->fmw;
 		struct fct_param_address *p = &(tas_fmw->fct_par_addr);
 
@@ -1270,6 +1275,7 @@ static int tasdevice_create_control(struct tasdevice_priv *tas_priv)
 	case TAS2573:
 	case TAS2574:
 	case TAS2781:
+	case TAS8501:
 	prof_ctrls = devm_kzalloc_objs(tas_priv->dev, prof_ctrls[0],
 				       nr_controls);
 	if (!prof_ctrls) {
@@ -1739,7 +1745,8 @@ static int tasdevice_create_cali_ctrls(struct tasdevice_priv *priv)
 		cali_ctrls = (struct snd_kcontrol_new *)tas2573_cali_controls;
 		nctrls = ARRAY_SIZE(tas2573_cali_controls);
 		break;
-	case TAS2781: {
+	case TAS2781:
+	case TAS8501: {
 		struct fct_param_address *t = &(fmw->fct_par_addr);
 
 		rc = snd_soc_add_component_controls(priv->codec,
@@ -1791,6 +1798,7 @@ static int tasdevice_create_cali_ctrls(struct tasdevice_priv *priv)
 		nctrls = 3;
 		break;
 	case TAS2781:
+	case TAS8501:
 		nctrls = 2;
 		break;
 	default:
@@ -1860,6 +1868,7 @@ static int tasdevice_create_cali_ctrls(struct tasdevice_priv *priv)
 		i++;
 		break;
 	case TAS2781:
+	case TAS8501:
 		rc = create_tas2781_cali_start_ktrl(priv, &cali_ctrls[i]);
 		if (rc != 0)
 			return rc;
@@ -2072,7 +2081,7 @@ static void tasdevice_fw_ready(const struct firmware *fmw,
 
 	/* There is no calibration required for TAS58XX. */
 	if (tas_priv->chip_id == TAS2563 || tas_priv->chip_id == TAS2573 ||
-		tas_priv->chip_id == TAS2781) {
+		tas_priv->chip_id == TAS2781 || tas_priv->chip_id == TAS8501) {
 		ret = tasdevice_create_cali_ctrls(tas_priv);
 		if (ret) {
 			dev_err(tas_priv->dev, "cali controls error\n");
@@ -2137,6 +2146,7 @@ static void tasdevice_fw_ready(const struct firmware *fmw,
 		case TAS5828:
 		case TAS5830:
 		case TAS5832:
+		case TAS8501:
 			/* If DSP FW fail, DSP kcontrol won't be created. */
 			tasdevice_dsp_remove(tas_priv);
 		}
@@ -2309,6 +2319,7 @@ static int tasdevice_codec_probe(struct snd_soc_component *codec)
 		tas_priv->dvc_tlv_table = tas2x20_dvc_table;
 		break;
 	case TAS2781:
+	case TAS8501:
 		p = (struct snd_kcontrol_new *)tas2781_snd_controls;
 		size = ARRAY_SIZE(tas2781_snd_controls);
 		break;
-- 
2.55.0

