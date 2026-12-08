Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796734456;
	b=4LlutllfnONVUp6ZDtLhHcNI5rgth11JKjlOwUqQka7ZaTUUhm0ZZIUV9UkUWg7Agrht
	 04yL6XTys6fcaUSrlpqWy3DAI2aIqjuktFbyhhKBZuYhaZ+H2C/TRA56HhbeE/1LlX/+k
	 6NLnZtLNXQwJhCutSUg8pZGBUrW4g5bsYMPIawpixxNP3TLCIwSW9TiXRq8OvtBlDj0EN
	 B+ofYTPlZM0Usg8tb1FgtcLDzaQ9R0EU70kvNVy2ZDzZyksz070hUFcyb6GQHkidN8j3n
	 9lbp3LsIJRRGy40psDiMZ0cSVFpCEvpQ3wM1ffVmd0U+X3SRNmP5kJCkvZR1LkoNVuw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796734456;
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
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=4WNyajIYGWNBu/pBs/xOZeUsjYUiO5YLxrKrtkMd5aE=;
	b=nb1G0yBSdal6foB1Sn1iBZvW5xel9p/6NBis3dXxAdRTRk7YzXjUPzoe7L8hs456t5sf
	 fhej3kdHsSxmfvAk/wtYOpp57dYahGqzpYoB66nGvl/C7ZY3/Y9JXm02XCfDARTVmAuyY
	 Bqx+zZ2JgmbomPen5jm5hyVZYfAbjqKrDOtNIKxt+uMGN+24ZZT2teN1MLVcm2C634koK
	 sN1BY41NUDfTjpC/SNw5JAKyP/YOisbnsWIs+ojYt+Fd3mg3q/JvbrhCPO0UDP0fcZjTl
	 MRXDos/IEGkAi9ZtZdAVsLvEKq8exzHBWa+eHssibDDJgF82vLuOd5da8tgul+8KYiQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=h2TpHeU0;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=U91Mlr+s;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com [148.163.154.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9CEE606A31D;
	Tue,  8 Dec 2026 12:54:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9CEE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=h2TpHeU0;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=U91Mlr+s
Received: from pps.filterd (m0374956.ppops.net [127.0.0.1])
	by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8CQmfP2364738;
	Tue, 8 Dec 2026 06:53:59 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=proofpoint-05-2026; bh=4WNyajIYGWNBu
	/pBs/xOZeUsjYUiO5YLxrKrtkMd5aE=; b=h2TpHeU0f/CeC53Ykjd5FzCMIv57o
	7gy9E59OvjUbJG7jzCnCX4wepTfNAxILI6LCNZc0JMkyyDuArpsfJlgWwIfNJAfc
	uygj4SqjezR6Aad8/TtBlbln6pCAEMYZ3pn0ZAPUvCpTa+/v/KJQuJDGjeS72vZx
	hzqsXp5dH9jFr3dVY6onivvoGSqDM8K+Mc8F2FBuX5iHql2cqfhyW+YVeNhcoSPh
	RzD4Ln+bcAh1xYwWPte5W5lK+dA24o4PRjbWPL+/19ZZFsOauWrcHoBBE8coT8Hy
	Th30KHt2PTuKHGWWrMrpfKhIc9or5t+ffPp48xLfgmAG4WOv0WoL9thrA==
Received: from ch5pr02cu005.outbound.protection.outlook.com (mail-northcentralusazon11012000.outbound.protection.outlook.com [40.107.200.0])
	by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4je8gpan2x-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 06:53:59 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=VCpmX2eL9laX9V+ZnZ6YMTJq4VGQ2fCd80+Ytn25w+PL5QigPDTeKBdJWjq+wqxo2OUQi79AL9mpeUnA1696z8l1Ho7BGwfe3ty/hHg3z7980WDwdZbrgMYy4CcQTqO1D76wjpDS2ElegntoOmPsm9SZqltEV1cs5411Qq3iDFsbyFLALEO3pzoEZoUajaYPYxPsa3t666hnbcp8b/OLXFzkfWt5Arw7Olqj/Op8qO0WdbelA6KzoFr4+X8EbzwL8gHAP99hYeEh5Va/jEp2QBkamgcbHPcKRA9iLiB9gKt9kevknoC20Rb8iRCoMkG1S904zxoek4qR8q/n1zOu+Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=4WNyajIYGWNBu/pBs/xOZeUsjYUiO5YLxrKrtkMd5aE=;
 b=pK9WUTZrbdcm9ZXIj1HKNAysKBZzAkQPZ1mwd5eddFzrgJEjRW5XYG8Z2U2bCIsGXiwvqgt/4oTdx17TlrCs42uO7ZLa2dpmZya+PNsv+Lkg+eNjSbo+jPvuYkCK/c4ZHUUaJq2ilAkMYB+1hMIRptZt8voiAyW+Oo+z0hCFx2y4wHWW6gZ/4HPD8RAHvJZaKZfSYmJuz1r+SqsCbRq8QlT6ung1CJ7zy9ct8JbBR5E2jguC6MglWPrm6AjeT7styPm23gA0Eq25ydxxg450o8mUPmBrYJ1zCEF4WbGgmqSc/RIVjJbV2VPCHFgv7een47k5kY44XfQ43rvA9/47Ig==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.194) smtp.rcpttodomain=linux.dev smtp.mailfrom=ti.com; dmarc=pass
 (p=quarantine sp=none pct=100) action=none header.from=ti.com; dkim=none
 (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=4WNyajIYGWNBu/pBs/xOZeUsjYUiO5YLxrKrtkMd5aE=;
 b=U91Mlr+slvTUS4nt+Rd0t+cDHzTzeHmg+R+Yg27+nDpaMNNOOH4l40obMbG+YT8G9upQ/nKIofa71aMFH6+15fqY7sALzryKSSWUAb227w1Va5sagWWqrGWRO595Xl1kBtI4/QxUlgbGli7PeBW1jPhjnQQ6qJf5FJiW7bZJMuM=
Received: from BY3PR03CA0020.namprd03.prod.outlook.com (2603:10b6:a03:39a::25)
 by CH0PR10MB4859.namprd10.prod.outlook.com (2603:10b6:610:da::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 12:53:56 +0000
Received: from SJ1PEPF00002323.namprd03.prod.outlook.com
 (2603:10b6:a03:39a:cafe::ae) by BY3PR03CA0020.outlook.office365.com
 (2603:10b6:a03:39a::25) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.12 via Frontend Transport; Tue, 8
 Dec 2026 12:53:55 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.194) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.194; helo=lewvzet200.ext.ti.com; pr=C
Received: from lewvzet200.ext.ti.com (198.47.23.194) by
 SJ1PEPF00002323.mail.protection.outlook.com (10.167.242.85) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Tue, 8 Dec 2026 12:53:55 +0000
Received: from DLEE210.ent.ti.com (157.170.170.112) by lewvzet200.ext.ti.com
 (10.4.14.103) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 8 Dec
 2026 06:53:38 -0600
Received: from DLEE202.ent.ti.com (157.170.170.77) by DLEE210.ent.ti.com
 (157.170.170.112) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 8 Dec
 2026 06:53:38 -0600
Received: from lelvem-mr05.itg.ti.com (10.180.75.9) by DLEE202.ent.ti.com
 (157.170.170.77) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Tue, 8 Dec 2026 06:53:38 -0600
Received: from LTPW0EX92E.dhcp.ti.com (ltpw0ex92e.dhcp.ti.com [10.82.26.37])
	by lelvem-mr05.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6B8CrWpq1151585;
	Tue, 8 Dec 2026 06:53:33 -0600
From: Niranjan H Y <niranjan.hy@ti.com>
To: <linux-sound@vger.kernel.org>
CC: <linux-kernel@vger.kernel.org>, <broonie@kernel.org>,
        <ckeepax@opensource.cirrus.com>, <lgirdwood@gmail.com>,
        <perex@perex.cz>, <tiwai@suse.com>, <cezary.rojewski@intel.com>,
        <peter.ujfalusi@linux.intel.com>, <yung-chuan.liao@linux.intel.com>,
        <kai.vehmanen@linux.intel.com>, <pierre-louis.bossart@linux.dev>,
        <baojun.xu@ti.com>, <shenghao-ding@ti.com>, <sandeepk@ti.com>,
        <v-hampiholi@ti.com>, Niranjan H Y <niranjan.hy@ti.com>
Subject: [PATCH v2 1/2] ASoC: tac5xx2-sdw: add missing 2-byte registers to tac_sdca_mbq_size()
Date: Tue, 8 Dec 2026 18:23:15 +0530
Message-ID: <20261208125316.1322-1-niranjan.hy@ti.com>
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
X-MS-TrafficTypeDiagnostic: SJ1PEPF00002323:EE_|CH0PR10MB4859:EE_
X-MS-Office365-Filtering-Correlation-Id: 3fc597dd-d139-4405-4cf4-08df552a5160
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|23010399003|7416014|376014|1800799024|36860700016|261009223027099003|261021121427099003|18002099003|261102123227099003|56012099006|261026140227099003|261022105027099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	dp6w4sfzPV3k7GQJd5qK4J0P81c6wPSS4vNo98nFXVv3W5ZYaB66fXuh93Bj1+EeQfMDKEjhAp5PZixRjPQu4R0511EScdy+wHMrae/d8I2ou5j+Y9k25Nofb7ctQFPi5dpt//3cFgADYh8ABo4v9CRGPGjDfJQdC5d5LL2g68z9ZHg9lFG11WJGf7JOyJXannnw1J23bT0Vscg49ba60DCdS5vUIrdWIfWVdajBfL0Strgpxadr1HZazfbmjdF1F++kDM96GJGrSKABpCsAM861D4pVg+SFQ+72q0bxKuyY5e7fBQS1jRSQ/Sq7dMHLbi2OiP4bM9izyzqSkDit/kn/C97lhis8KKOUbKlXInepWiDDAhjE+b1xH4rZTy0MKy8zvCk0KX9KQQbLI9eNDL7a5JBv8i9BIut12vsfP+APekyiuAiPaPewRjktmP3LVZgmzL7BjNGCxKijzyTJEJ0AYjQYRna9ENEu1j9Cf0u7LaokqrYUACkomHcylKB011rSN6lBk0FuooLXNgst0w5syz8CJjeTbYpPEO2eQdvqOm/+1aT0LPe6kBQ50FEjOX9ikx+cJwx8PLayI5nN5S9mVvJFgTWNtsBklZpFFKKu+fOer5BiT0ZCvM6+RPZhGyBz4S/tVwp6T9APw/xjuPV/jEpkcTm+2iuIrZ+ngpnoG+FYKWZr7Q5Woq0aQI+5tybrLtyWP/L9ol/Bytkpng==
X-Forefront-Antispam-Report:
	CIP:198.47.23.194;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet200.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(23010399003)(7416014)(376014)(1800799024)(36860700016)(261009223027099003)(261021121427099003)(18002099003)(261102123227099003)(56012099006)(261026140227099003)(261022105027099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	fu2cgpveEEH1S9ILK9TQDEOuFIo9ZMcFkBgAqKYfUAei9rB5/c+Ru2/qocgeuLqLp0zAVhSUHIwk2V7U0AUGeheaJHo5rkV7RZSd8fTeg8WiwwZpHJrgA7b5EscZ9dkTsHrQfd40h8viQiVsSpfW7FR82n7hWQYw2kk/k4hSAbFjedHuBt2bt/hMxj2ks2wRYRiDDetDzL2qQfx5/PhXN/AtVqTyumCvkuk04GNkZ9ErE53URa26UXpP/JvBdAkmqGlJPUaLwa+2P9QFaCSjrt0UoTn9gEVBumCGtqJw8A/223Tn8EJpXppoufe0q23F052I266XMEobWzBHhzhfPt1P7tuKnbNpC60XwvOk62rY8Pz7HIdqBJpskMTGJrjzdFb/ZXBMCJVoJTWdjbZ4y+c3Iv0u9UOsKclhkwqdfdHDwO07a9YYbCOJ8RGZP4ws
X-Exchange-RoutingPolicyChecked:
	SlpmwJAvXZZdMf0gsNfhN38IFLGiQ7EU39mcvRJd8A8SScjMFF09dQULQG2dY2Qo+JwoLVNmAViyjexuwRoOIA90cEyR4SuvjCP6zOC/oHjBj1Ym9bmw+ZjF4snSHMgDXEI0MqrIm5JUOdnngRv/Lx1M0WTNF2mwo26o3QjFnxUm+9jWt5oKqu1WhVy/Zii1g3ThzWsWHMwuxW30mygtfYIKTI9jbusFM2uWHHBN8ZJ0wefsytTSTNbrFBySqstI+rgC5vM9vUb06hUznDm5vcDbbgxSQLtZPxEKlcYPBhH2cHgk/uhl/MetsNmhQVR/ytBGH9kSnLR8zic/GyyH+A==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 12:53:55.0810
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 3fc597dd-d139-4405-4cf4-08df552a5160
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.194];Helo=[lewvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	SJ1PEPF00002323.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH0PR10MB4859
X-Proofpoint-ORIG-GUID: HZM4W3fqXk7yrmu8ZQFSs7XBIfm7WcWp
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA0NCBTYWx0ZWRfXwJzhjVpvrhyC
 LQPD6jv8fxpNMP1qI/UaQuWmkFVIUTGWYIUXZ/ZS1OtIwtt8COKk6rT7RNB6i+kWC6dNtI9HpsR
 kTX2Q4n/VwhfWHY27WhZa1ABSfgb0zbYBrT16FUkjGEKMJkFYofGWwX5vH/tZIkeF2ameMiifVI
 cuw5WMIfBF6OmzjS5rWYWHHPNr0O39vyf2i1WbwwLmu52Xb4yDjvHwJaRgPnXkkPdO0rYxcUXOu
 8eu1PGr5yflMNZhg+AfeZebGJZh5f8AZ6VSy8xVpIsCxy08ZRUTev34er5spdFLTo2OaRSa8WiF
 4e/c4S1y+yZpEexQcuZQDVHpBFtjEQePCjatSJgdZLpEwEG38k+WKI5f24h2pW7kdtvyj9vi8/m
 EqwtyYKqOhYtAMT03vTjMhzgxZZ9T8CuhWwXAVZsv6yBKaGpCuTe+EZX0B/8NkgQi8ilwPgfX/R
 zm+uwaHC6zNKZRv9mSA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA0NCBTYWx0ZWRfXz24lbgL3wlRp
 LFbVkGKDWDkqz0MLQuRGJqEm0JHb82XcX+/FYY4g0C9YKGuEvdA2NhYnhzl935xK9ecrPv4KMR3
 Lc9e3FRMdcQFUlV3aRsesfHDcRCrfyE=
X-Proofpoint-GUID: HZM4W3fqXk7yrmu8ZQFSs7XBIfm7WcWp
X-Authority-Analysis: v=2.4 cv=HMNWhYtv c=1 sm=1 tr=0 ts=6b17fde7 cx=c_pps
 a=XjJJ5mbNlFGUOIV2PhjyRA==:117 a=WotqVVQAdb04rnGuttW3Kw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10
 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=jwouBfj2j3NM8CExmVVE:22 a=sozttTNsAAAA:8 a=FqeJaaHMGkSKdfVd0iYA:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-08_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 phishscore=0 adultscore=0 bulkscore=0
 impostorscore=0 lowpriorityscore=0 malwarescore=0 suspectscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080044

SDCA Volume (sel=0x02), Gain (sel=0x0B), HorizontalBalance (sel=0x12),
and VerticalBalance (sel=0x13) registers are 2-byte Q7.8 format.
tac_sdca_mbq_size() was missing entries for several FU and PPU blocks,
causing regmap to treat them as 1-byte.

Add the missing entries:
- SA: PPU21 HorizontalBalance/VerticalBalance; FU23 per-channel gain
- SM: FU113 and FU11 per-channel gain
- UAJ: FU31/32/33/131/132 per-channel gain; FU133/FU35 channel volume;
  FU36 TAC_CHANNEL_LEFT volume

Fixes: 38c89fededd5 ("ASoC: tac5xx2-sdw: add soundwire based codec driver")
Signed-off-by: Niranjan H Y <niranjan.hy@ti.com>
---
Changes since v1:
- updated commit message to accurately descripe the change.
- added Fixes tag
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

