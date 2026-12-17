Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797510483;
	b=L8hq9Kh5MzCPEF/x/6f0k455iIOQOyTt+Zw53/oCZh0TBXcWvUNNGD/vF6WMKKpqWDMX
	 hSNVMi8HWZCiBZ6Y0LnKZQ1dVwvbZM5aULCWpy39SiEcNDePvVYjJlvRMK4JH3NBcvozd
	 XGNnfPkb4M/JiVGnc0vfoaEZb07QI3KZRs7UFVq8X7Zn6RF2iteNe9ISIq29VNsDBpBvA
	 rDouuCFc3dXgzFvaYCI/1kN+KNIWViOOilxXBOr4VB2bg20YXqZPlTJJAETkH7f0m8sOq
	 OIM28cDQUrciWqxgRnH2gN+r0aFlWYrr4fPVCYRrkWFJHLhWYgOx2qI7aT4hOunH9Dg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797510483;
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
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=FTr87M5gkyrnKgOrb7qss3Z2dfDwkn1pzAIhoSdAIFs=;
	b=cM/8YseG5sD6LDrD82xJ9+gREHSkjIvXq7MzzfjG2D4igGke9Ec4gYQfASXHqSo7baT+
	 l96DsKksiwSjxDY8UvlhwFjxlDqpHq8+hWxj1Zxc3E9cUd1C5hmRyOxXImcn2AmIhQTU7
	 fMsC+dAErI+hg9JwZrOnmoO1xj70Z2Py5XTk4wpl6ZlijnGHgT7rWgEIuobgSMlWrUqm7
	 GUsGMqU0U1rhBwvT06iwsxkU79Dh/D0uH1H9TgmWeki/tV3eNfLohcBwIPosD1PyeHAt/
	 vLG38BWYj++0Pp2bWK7ExW/WsvvIR/X7DX57nsGI2C3nssxwvqqhP88WEvhUw1f3G0A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=kTxinz1+;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b="O/s+rYss";
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com [148.163.154.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD5A4606A31D
	for <linux-sound@vger.kernel.org>; Thu, 17 Dec 2026 12:28:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD5A4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=kTxinz1+;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=O/s+rYss
Received: from pps.filterd (m0374955.ppops.net [127.0.0.1])
	by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBQEY42811595;
	Thu, 17 Dec 2026 06:27:20 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=proofpoint-05-2026; bh=FTr87M5gkyrnK
	gOrb7qss3Z2dfDwkn1pzAIhoSdAIFs=; b=kTxinz1+Grl26np6AWi07cRYfNh4B
	YokIZuVhqmd1B2r+ONJkv7TJHuNZ+T/acYq20Pl22NBGM/HlYRK6CEBXw8iReHIb
	jW2iX7Jl4qM3SUGPfgrVVCQNzXsTwxInLGdrREy5MyFxb0mtwAbm5fYeRRonr1DI
	PVJ6CDSvC/yc+HnDzp+6gbKyDJLskdiLvel5Q11+nFLKo0TmVy0uydFOxT1JQEJL
	yKiouf+oxDWU+I1VBBeIf/WdrpaRLK9KgIYHSunKhc4ei9I9iDktlS8amt+Cxf0L
	tKZuCCk/DL2pnKHBWWDXR9qbLg3W4mgHebj1J7htYyMSRxJHuX9OZ4wPg==
Received: from bl2pr02cu003.outbound.protection.outlook.com (mail-eastusazon11011045.outbound.protection.outlook.com [52.101.52.45])
	by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4jm6htjh79-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 17 Dec 2026 06:27:19 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=MkuI4nvcfmQK2uqPr+cyfZq99MHIEDH7VLYrGl+f7ywIS1FjxAjf6UzFhzhuTozB/h9xtiU0htIRlKjZMbDhUfcCBY1pO5UQgq4doVDp4x9EWlGeaZ7gYBqpPqxm2p8+hoR9M9ak+0poCiY4AOAzlHrPVT6cozziyQCSVPc6ni5jgkzlL6IORLGyD9i0g2NjwZeIXSZFyOLNRmGxQ8p1XGyBHzv1MviE/J/LtOdRx2LAw8aE27U++KUB4klt4nIqBLKIes9pv43dte93R5rWd+gaabc2HYmiQh5dlRTsIKar2ACUybgcFCM8y9Fy2y9wGCWfDTmIKaRI+XXkP2TiQg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=FTr87M5gkyrnKgOrb7qss3Z2dfDwkn1pzAIhoSdAIFs=;
 b=aFpbtOMWt9I+/0cHaU0J0rb+AAFQEGjiPXdxAl1UtTFIipt8E58AlT0bLlPug902sGwEHdqU3L8Fs2tfAPUVDqe4HlaATz32gN6kFncM01fGC7euY50nZN29dFDIQAFK15JCGb8O6KfQmV/1JZ8FRgxzhz9bL+OrI4VeDCS3btjLo8tqEWKNjs5CO0Xl4I2ZJkPFgyi11EzcBhwNz68pmQWlf3hcQlFJJS7ZLBg/2qtVf7jBK44iSHE/8b5piZvGyOt59A8X162/6UW3h4iH+m2SgBhQPD7dIbAuIDEpAljAwz2vUkZeNXJvrq3ASE5WSFNCiPNkC8pBrdI0CsWD7A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.195) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=ti.com;
 dmarc=pass (p=quarantine sp=none pct=100) action=none header.from=ti.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=FTr87M5gkyrnKgOrb7qss3Z2dfDwkn1pzAIhoSdAIFs=;
 b=O/s+rYssoBJTc+wHf3Ko7nJ2miH9AvdW6GNpCz7u810L1yPVK7r3b4xs9yEjsT1y7kOxb729czKK/ibTd/9XevJ1wZtLyzFeUE19SV1ATrSq5zs7fYH4ff2LclXlA+tDlNBbkbh1oOuLUiURrcinmrDSbMXqqdeu5y1QBGqAv8w=
Received: from SJ2PR07CA0003.namprd07.prod.outlook.com (2603:10b6:a03:505::26)
 by PH7PR10MB7768.namprd10.prod.outlook.com (2603:10b6:510:30d::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 17 Dec
 2026 12:27:17 +0000
Received: from CO1PEPF00018869.namprd03.prod.outlook.com
 (2603:10b6:a03:505:cafe::13) by SJ2PR07CA0003.outlook.office365.com
 (2603:10b6:a03:505::26) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 17 Dec 2026 12:27:17 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.195) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.195; helo=lewvzet201.ext.ti.com; pr=C
Received: from lewvzet201.ext.ti.com (198.47.23.195) by
 CO1PEPF00018869.mail.protection.outlook.com (10.167.249.154) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Thu, 17 Dec 2026 12:27:16 +0000
Received: from DLEE209.ent.ti.com (157.170.170.98) by lewvzet201.ext.ti.com
 (10.4.14.104) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Thu, 17 Dec
 2026 06:26:51 -0600
Received: from DLEE214.ent.ti.com (157.170.170.117) by DLEE209.ent.ti.com
 (157.170.170.98) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Thu, 17 Dec
 2026 06:26:51 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DLEE214.ent.ti.com
 (157.170.170.117) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Thu, 17 Dec 2026 06:26:51 -0600
Received: from LT5CG31242FY.dhcp.ti.com (lt5cg31242fy.dhcp.ti.com [10.85.14.193])
	by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BHCQmJJ1470916;
	Thu, 17 Dec 2026 06:26:48 -0600
From: Shenghao Ding <shenghao-ding@ti.com>
To: <broonie@kernel.org>
CC: <tiwai@suse.de>, <13916275206@139.com>, <perex@perex.cz>,
        <lgirdwood@gmail.com>, <linux-sound@vger.kernel.org>,
        <baojun.xu@ti.com>, <k-lu@ti.com>,
        Shenghao Ding <shenghao-ding@ti.com>
Subject: [PATCH v1 1/2] ASoC: dt-bindings: ti,tas2781: Add TAS8501 compatible
Date: Thu, 17 Dec 2026 20:26:43 +0800
Message-ID: <20261217122644.2009-1-shenghao-ding@ti.com>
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
X-MS-TrafficTypeDiagnostic: CO1PEPF00018869:EE_|PH7PR10MB7768:EE_
X-MS-Office365-Filtering-Correlation-Id: 476555ee-11bd-46d7-3458-08df5c39168b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|376014|1800799024|82310400026|36860700016|261026121527099003|10067099003|18002099003|56012099006|261009223027099003|261028144727099003|3023799007|261102123227099003|261026140227099003|261022105027099003|261021123027099003|261021121427099003;
X-Microsoft-Antispam-Message-Info:
	FVHgRkB0f0KBTsBWtOJyHZjjFqRw1F8C0zQ4qBvO3yO3Hx16EpOWlcNTyBD9+LY6OS6UuBU2rj/xlDotbPl4YVn6lCunsPKBpXedHQM2GSXnSU3FAvdOecrUokw8WmT3zRgZ8cQUdFWGOKa74NDNi2JYPzfRTc2XGHUWq0HxYE9AooySIqia81/qmcIf2bP4ePhqRIPxOG32aeF12ea4v8jAJ72rBdysi6Izs0LNFhmzIwISnyQB6BRB8UsEpmkX7+DpIMn9pKq1HBxUpzTXqIU8bwot9z58olz//k2H5gbp7Ia/EVACDa8pJ1VTwSBTziZFvygYE2XcaDmIbanr/ClUlEygXOAYoL1NvtIJ71T/TwfEYWBMiUVOs5mNc2ZKFQfshAY21/Iez+45c46kY9i1KC5tNhhHWNor9OO1krLViXNCsTxiAH6c+vQxByLrpnEo8QVFNo0Swnp454Jg82E+6VwNIfgGgi9MUiLhRZWXMgvikq2gbufTMcW53EDiYn1SGByruq65d1z7H06sTGBOdahc7IPuhAA21rB+ym20ym2GsHn2BVtL0n4ipmlfZOPWcXmtxN/Opyz7+ZbaMWMeSduHkH7mTSzGVle9CEo1Ia8atM8kvmeLJeDFPM8F25dXC1jay/BTwc5gv3uD0hgAuzv0zhAeJaG5lI5qOYUyD+eAVRnPudBtrFYrPdJ8lqh1z8mdkfuEwOR/+KkY1Q==
X-Forefront-Antispam-Report:
	CIP:198.47.23.195;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet201.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(376014)(1800799024)(82310400026)(36860700016)(261026121527099003)(10067099003)(18002099003)(56012099006)(261009223027099003)(261028144727099003)(3023799007)(261102123227099003)(261026140227099003)(261022105027099003)(261021123027099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	+ewC+S91Mbf4GTyeIUeaYLfRSfzh/Yyk3/oYJ0kiKdLRz7Jxdqj9o+ukYPXrax1dWwZsoJrQaILa3A2/ZTR0lTBJ8TmnzjCG0waWhwPgDojnpXtgvWl90dch2S38TU/3B81udqoBShCRJ7GmnU65Qch5R7pdNgrAWEGqoLmWzIaIenVYaHEJgLEJnSXlettxBoUYvoH/H+Q/+VWYsxAp5CeVt0W+4ZtwzN/REMzZADuF/fglJIEzh6KOgWyn4+R68h5piwhzt1UZv5Sxdnn9QIqWNeUW9NV5OUo402ae9xA2ybR8IxHkYr2co0aia4Omh2CANGKg4zoIiLtjlxQIBY3+anSg3vXydfEQ6YD4HklCji71T0dCT7ixyx93HKXPaOdVpaAGWEShP/SUlCpW2+sa9sEU7GmhsINHUf7bUv2hfB8usweKN14BJ44MnZ5/
X-Exchange-RoutingPolicyChecked:
	IUyOMmoNcKuPGyQwhUJz/FX/wuMpTrbRmc+GoeCsi6wHxnaTbj3poW6Hn0b6ia6l18DeTgvzap79urfP7oe3jb5SCNXZ3Szn22efIClGyFBqoJfQM4+b3JyVQBjCOVi6TZn6GZucOHPUE2uuhHMymW5smU6Dl2hicooTGrJtGw8NeNjhGcDqy48AFaj2VU8zkW7cPJ5TmRGEiHpaVuPIkEDjHqxb9xpv37LY2DBgDHKmzSCsNlmGpj+fQcHLMpOrQSfh+5rEv59DsmYqMUUTB+MHiydVV0aOqxHMy1UF5ix0sI0ZVZx2ZnWfSW8Ib8GLPX/ucOvpkt79qDEngJEJ6A==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 12:27:16.9582
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 476555ee-11bd-46d7-3458-08df5c39168b
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.195];Helo=[lewvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CO1PEPF00018869.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR10MB7768
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0OSBTYWx0ZWRfXyOQlOoyTn8OY
 OrA+F2yoi2+zISvxFvhkRcgoMbLlhmf0CdU4c4vZ5bLq5I0TV8m0Tp7p3N+iSqeGkyYCkD8VKoC
 51RHdcwO973oG1JuSnUMcKFS7awbIrg=
X-Proofpoint-ORIG-GUID: w15BCK7HMTvhMzB_sgouKyL1y5J8pVUR
X-Proofpoint-GUID: w15BCK7HMTvhMzB_sgouKyL1y5J8pVUR
X-Authority-Analysis: v=2.4 cv=H9pOUOYi c=1 sm=1 tr=0 ts=6b23d527 cx=c_pps
 a=f/vGOH3Q9iIJglbWlzIglQ==:117 a=f+v6EHfkeJbVwR46tk4DMg==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10
 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=fPAWb5peG099m5CrUpKH:22 a=sozttTNsAAAA:8 a=dlQZmZbJEGTmK6n1eF8A:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0OSBTYWx0ZWRfX82jO7eN6p8vS
 4Mdoad4Vc4EihUqYa+Y5+EpmuWxj9oNN1EznUZda4njT47zODCp4okOYLcAgH7kE4PRI2AUgi07
 UIzZhKDzuFvffsARessKIWWZNC6/TdPXSGgEO+TdvPqAN21hc4Ccx6nVXBXJ2g9Xw21Aec/admY
 fYY0h3HVwYrbdFgmID0QmzSgKAzSfzllNY7PDoEGSpI83W+CQSDua8QlHKB22hRdVi1hQQlbo9J
 osV3mdGYerW7duVQm1FmtiRvaSVDgBOgI2gPWYCfEAGVgxwXohEj0ljtpwL+PliMsHV7dmlVQsL
 dhUvovNuaeXYAU112zAelcfB/XBVJXfKLheZNetK0/MBVWS0AVWDohw4iVDiO8a42kRi2VLDlGV
 wB/bVOkl4fMvJZkY5XTADBoK1OT4NN5d7hqactrm2smcmjh5d2yUbRgFF2jIZSCKa2UaWNo9KEu
 EJo7BPI+H9qEF41Hx1Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 impostorscore=0 malwarescore=0 adultscore=0 bulkscore=0
 lowpriorityscore=0 clxscore=1015 priorityscore=1501 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170049

Add ti,tas8501 to the compatible list and update the conditional
schema to use contains/enum so the reg constraint also covers
TAS8501.

Signed-off-by: Shenghao Ding <shenghao-ding@ti.com>
---
 Documentation/devicetree/bindings/sound/ti,tas2781.yaml | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/sound/ti,tas2781.yaml b/Documentation/devicetree/bindings/sound/ti,tas2781.yaml
index 50c7792b24f8..00282d7c493b 100644
--- a/Documentation/devicetree/bindings/sound/ti,tas2781.yaml
+++ b/Documentation/devicetree/bindings/sound/ti,tas2781.yaml
@@ -113,6 +113,9 @@ properties:
 
       ti,tas5832: 81-W Stereo, Digital Input, High Efficiency Closed-Loop
       Class-D Amplifier with Class-H Algorithm
+
+      ti,tas8501: 25W Digital Input Class-D Amplifier with Real Time Integrated
+      Speaker Protection and Audio Processing
     oneOf:
       - items:
           - enum:
@@ -136,6 +139,7 @@ properties:
               - ti,tas5828
               - ti,tas5830
               - ti,tas5832
+              - ti,tas8501
           - const: ti,tas2781
       - enum:
           - ti,tas2781
@@ -219,7 +223,10 @@ allOf:
   - if:
       properties:
         compatible:
-          const: ti,tas2781
+          contains:
+            enum:
+              - ti,tas2781
+              - ti,tas8501
     then:
       properties:
         reg:
-- 
2.55.0

