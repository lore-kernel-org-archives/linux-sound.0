Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798116325;
	b=g3BhADXeym3ZxV2sNjBzb9NwGqFPO7jbxaM/X01ILJJVlpqAPVDN7EftJB0RDmSjO8do
	 2w64Bh+DqHFNR1CvY3EpUBp51Ga/6NKRLCPigYyRpTUWxxr/7Al0n8Zft3ukjKUfFptWu
	 Lb44VicUohjiDQGZe1nnJeYFtMshqBFa4lvvYPvX8gYRH4ht9/zJn8dCWrvYo84xlgWFs
	 7JCrKBRK62ObcVw3NrjvgPjfnaHLhuEcb5PX1flfjzCxE9uoyfWmysk7YMpxGAIDxy/Qk
	 mazgB0Z3Pnb8QMiJ46eonAcwaBrDVfoy4SsPFMetQp66bDn9R9RWfTgpgVuI1pkdi3A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798116325;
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
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ByS70xrc1wGDy4mArSx/OL0/zlIWq0uy1eLm5969xzc=;
	b=mQ1TPr/axh5gjlXjGFn1+9GZNMilZhqHBmuMVYosh7cHg3EBjO5vpHw7tVCXEJ6m9iS9
	 GLrF423oYB0GjQb7imIN7CVTj9MOm5/QOLfC/nR/BjFI3tWHwrp+sm5eegcSVcsmNmRZu
	 fcmH6HjcUTfPCpQLW73Vyqd5UMeJE0opNClrdLS2iMOrLZUxl6Po9XaIyTrzYvgt632st
	 whBekU5YiKOtT1kT8ojeaZdp/KFHOBwKdtjg1GKcAJTsCBWWq2GwI7XvzNbMYLuvdWkWa
	 28QbUdXLtlOn6WNt3kuK7tx1/uVAqzOPUSzt4DmFD7AfqykXNb3+MsB6Li502pS/RHg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=hi3fPH7x;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=lMb2Pnos;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com [148.163.154.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47FC2606A31F;
	Thu, 24 Dec 2026 12:45:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47FC2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=hi3fPH7x;
	dkim=pass (1024-bit key, unprotected) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=lMb2Pnos
Received: from pps.filterd (m0374955.ppops.net [127.0.0.1])
	by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO95dY1768537;
	Thu, 24 Dec 2026 06:45:00 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=proofpoint-05-2026; bh=ByS70xrc1wGDy
	4mArSx/OL0/zlIWq0uy1eLm5969xzc=; b=hi3fPH7xpT76Tp8crfk1Xl1zXgcq8
	LkwzKK6ppUHvKHz6NC24ZXWfzeB95GiEoLrSI6fav88+BfPgXtcvN+yX8gXwalo/
	BiQ7eg4DOooDUqNP0j3T4+ySJ47vJmdxf92RnlaHUhGm9OXbFIpBLRNarCjcQBfu
	Xe5NfJkImH1DXw3bCN335HU3BBG4fhaNJBFCeWZkx/mFy1YOmFJLmF+z8NVJH3MB
	Pc8ePzhUj057LM8XrpD/4KkS3Hb96tYWTn5ias+rQ0c4DSSex9ws0jO4PlK2+XOD
	MfowkhZSz3geDlwf+jN83AHq8YQMgrSFLNXgHKpiiXgx/alvlDgfzf8gg==
Received: from ph8pr06cu001.outbound.protection.outlook.com (mail-westus3azon11012058.outbound.protection.outlook.com [40.107.209.58])
	by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4jrat175n9-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 24 Dec 2026 06:45:00 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=VNxmM67fW4G58MZk1OAMmvK8NyYXmR48ym19ORyMF8eIYav4t0y7YlDh7CC7C1EkMjZfkjaBMLuxtgX89uurIQgzF1jUQTvj9jRZgU9s7dssrU0T06+fiipzsyRbYxRxtwCJdTkVZZGhdSoJO20Hnl+cT+Sa8EJmHid+uslIYOVHCRhmcJY49Btt+qLVGvZQfGNOPg1J5kZ4/tAFsDrQFgOnwdYAv+lWnF6FJaaFSFHB8uTSmJYH/s2zNHeofOtWW5gxffQMWc9tRhAeAYBR5k+MAi81OkWcrg0aOwOyuuxv0SqIdwL4rgjxzHxaVuQCqoUVUMqweGaKo4kTWLZgNQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ByS70xrc1wGDy4mArSx/OL0/zlIWq0uy1eLm5969xzc=;
 b=jX0X7R4V0xBCqU+paEP+oMo9QySLKR7IFPwqeGYCCYExBT/xSDKKaJKZ7/3BWm3UMLXIzEtf9L1k/3cfHDXcaGNF7fRxCMXTmhKTjtuQ1QsSYuZoGCpi2WSspjRL4srkyurzlwg+Isbjvm+QAy33ZLVynw4JAKtxZuDks/MOTwlDuCi/NSONVyPynDrQwPfIsvBewqvr0CseF7YO1Tk5Em+ebhkMi1ZPbDifrZiinSNvuoy6pGRlvFo6qJxadSK+FjcCbWFKa+9L5vhVIXjy/XgzuA4qeG6ZBaBHKnvQrRPt9px18ixFgjeCfqXQnKPhuIXukwlpfcNwyhCsAHIYWg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.195) smtp.rcpttodomain=linux.dev smtp.mailfrom=ti.com; dmarc=pass
 (p=quarantine sp=none pct=100) action=none header.from=ti.com; dkim=none
 (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ByS70xrc1wGDy4mArSx/OL0/zlIWq0uy1eLm5969xzc=;
 b=lMb2PnosHFIzamuhcfQyG9bUhCP6KD7+vjuLEsiDJkv+CAPWlHTEAPXpx8UTjNda4DIMRR3Q/nZhMm9wxVsVNKflz0+BWPVlWVCIkuKDGZ4ioeIBxM4askrV8+OaliuK+XFf+cobdB3Pgi+Xyr+Z3+AMc+GSsnX1tJi6eNq9q/o=
Received: from DM6PR08CA0071.namprd08.prod.outlook.com (2603:10b6:5:80::39) by
 LV1PR10MB563254.namprd10.prod.outlook.com (2603:10b6:408:506::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.12; Thu, 24 Dec
 2026 12:44:58 +0000
Received: from DS8PEPF000000E3.namprd05.prod.outlook.com
 (2603:10b6:5:80:cafe::4f) by DM6PR08CA0071.outlook.office365.com
 (2603:10b6:5:80::39) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.12 via Frontend Transport; Thu,
 24 Dec 2026 12:44:57 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.195) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.195; helo=lewvzet201.ext.ti.com; pr=C
Received: from lewvzet201.ext.ti.com (198.47.23.195) by
 DS8PEPF000000E3.mail.protection.outlook.com (10.167.23.200) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.755.12 via Frontend Transport; Thu, 24 Dec 2026 12:44:57 +0000
Received: from DLEE214.ent.ti.com (157.170.170.117) by lewvzet201.ext.ti.com
 (10.4.14.104) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Thu, 24 Dec
 2026 06:44:49 -0600
Received: from DLEE213.ent.ti.com (157.170.170.116) by DLEE214.ent.ti.com
 (157.170.170.117) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Thu, 24 Dec
 2026 06:44:49 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DLEE213.ent.ti.com
 (157.170.170.116) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Thu, 24 Dec 2026 06:44:49 -0600
Received: from LTPW0EX92E.dhcp.ti.com (ltpw0ex92e.dhcp.ti.com [10.82.26.37])
	by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BOCii202977342;
	Thu, 24 Dec 2026 06:44:45 -0600
From: Niranjan H Y <niranjan.hy@ti.com>
To: <linux-sound@vger.kernel.org>
CC: <linux-kernel@vger.kernel.org>, <broonie@kernel.org>,
        <ckeepax@opensource.cirrus.com>, <lgirdwood@gmail.com>,
        <perex@perex.cz>, <tiwai@suse.com>, <cezary.rojewski@intel.com>,
        <peter.ujfalusi@linux.intel.com>, <yung-chuan.liao@linux.intel.com>,
        <kai.vehmanen@linux.intel.com>, <pierre-louis.bossart@linux.dev>,
        <baojun.xu@ti.com>, <shenghao-ding@ti.com>, <sandeepk@ti.com>,
        <v-hampiholi@ti.com>, Niranjan H Y <niranjan.hy@ti.com>
Subject: [PATCH v4 1/4] ASoC: tac5xx2-sdw: defer hw init flag after init completes
Date: Thu, 24 Dec 2026 18:14:30 +0530
Message-ID: <20261224124434.881-1-niranjan.hy@ti.com>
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
X-MS-TrafficTypeDiagnostic: DS8PEPF000000E3:EE_|LV1PR10MB563254:EE_
X-MS-Office365-Filtering-Correlation-Id: f10d1b14-cf39-45b4-be76-08df61bbb764
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|1800799024|82310400026|23010399003|261223233116899003|36860700016|18002099003|261028144727099003|261026121527099003|10067099003|261021121427099003|261009221227099003|261022075727099003|261022105027099003|261021123027099003|261009223027099003|261102123227099003|261026140227099003|56012099006;
X-Microsoft-Antispam-Message-Info:
	HE0Y4msUFPvs7WWNWyN9P99rehaxYZW4yYXXNQnZcxVhCnYkvTB3Uad5IN2Uw3H19islC583+ClOOsIZxJtYSVB/QLdX9lREn4Yr8K1N1crj0ZEp10cAYTuSgMKpwD/Qa5QLHpRprGLPtyj7iRWSfMBMynvihg6uk9ygOAZliQBq5YH5qs4XSS+DumGt+/TDsCbCiweEimQsb5aLsHsjZH2b8MD/hStk0ygHENCV2+MN0OW1TinOPoNmRjXGZ9o4hqG7XR7SSELdAAmP0ToVy4bbcR0CUegG1LCgWMDiN0xshbJuoX2pmiY0J4+XyEnMJQPZFD1Xiby56YJ3RghJ3wfDio8JMmWfetHWjvR89AhQrbM6vu/Vsmc9CKWlOcK/Sr6MTqUGNjXpxNbqzoqmNuoR0dkrb21tkCDwhe971uiKBQca7LAy0uKWXNFynQzB2hwZ3YRBplIqE8g/XPdn2wCEFp6tx3shNBxSe3+4KPN95sKL5q3S76KKZVFK7ZURPXfZVT7iWHh2QvCWlvSjSNd13goPRbEjIqOYKdDv4dXyE4Sc9M9vVruCFANTCNiurMnMV8TdRnk2DAPUJk5Kp8nBd4eg4qJ2JnKYIYE7ent+5dWhv/Zb2cZUVBOv6f9//HeswiOFuiBnf7bvMXobvsgLfXhMXTVW0wo7Af3m/A2eTmIHWFTk1nQASPEQf5WgHZYi0wOV628jO2XnO3+E4w==
X-Forefront-Antispam-Report:
	CIP:198.47.23.195;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet201.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(7416014)(376014)(1800799024)(82310400026)(23010399003)(261223233116899003)(36860700016)(18002099003)(261028144727099003)(261026121527099003)(10067099003)(261021121427099003)(261009221227099003)(261022075727099003)(261022105027099003)(261021123027099003)(261009223027099003)(261102123227099003)(261026140227099003)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	cCCgNARXzIDGCF0xzR7JTFtOzoTbSPBZvD8oiMT9q4xj0frDWrDhUAj4jGic1XE70mo4lPsm8m+NRkWg+sWOdZmcxK/I3DPKi7h6UQzGNC4jPSBbvKyKvr4PAbtK/w7h1aTOpX3zB8uevdhALPBydKr9ctxUVuRJD3axio8eX1sBXm18+xuWQTKVmVVVlT8Pd7Q6ZHhPzsjLKraeaB9XGs//hUwLpsayPtweqzlBPhrufrq3IoAhIXX23AqSPWO6GDCo1wPEKHOqwRGKGduehBQmJ1W9cb83npxR9ku0eGMp8wT2mWPBT4uI+Ki3O2jMoZA1+Ml8MTf6evlKYqRvMo6UMJSbrxj6d107wbSNez11PCHmubHoyAu6byb56eNvoRQLK90z6be9T2O1gYWJNXvCdhOFzD7RO2EEgxpe5C3QAKHOe9b3gL75uJ2DKrkt
X-Exchange-RoutingPolicyChecked:
	GpyS1uCZQBgrpVn1QJYjvTkIAaKvkhCi17d0QisDGRYm2e7SRp6+VSKSUskAeqHudF7v6IQMfk75TCEISq/IFgyFfxcBTH51A2+WYsSnWWkdlJTM87s+b/26ZFFLUowmm0+J/FS0qyKzHGMxiSh45jIOKqx7PxnEuS6Jd4qY4jyKXFoljILkOLl0+6G/wwtPWRbkVmLwHYO+x0jtBkajI6ciNhLNCxUVE3Pkzdv4qQZQD0m9UEkpeCjMmWp0hhZ/+OgBEswLzJ+ZykMEVe+1+17ybwWoCskhLsv96U+9CUCuq9SGCX+9cAfdHol+WbomdzACcp48czlQKCsOnjv0Kw==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 24 Dec 2026 12:44:57.2465
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: f10d1b14-cf39-45b4-be76-08df61bbb764
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.195];Helo=[lewvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DS8PEPF000000E3.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV1PR10MB563254
X-Proofpoint-ORIG-GUID: 1ZfhC2RRzl5JNpzMSZpQPBpOAhmP2Yvo
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDA1MCBTYWx0ZWRfX0/XNOOkGbkUt
 fGCGB+/wFCiUFkLZZYPEIeaz71wsI9u7phdT5W4Ro99QPsKGNYMh0dRHo4il6BQshuoIoky026L
 xLwYxZ47lbY/fwTEuLIAZTcWnyqCTI2tLRbVuDBcV0Aufl1LXN+REpAKVd3xIVVe9p4XZm6gYzB
 gAZxi122LMKFqGI/C2i8JA9B8CbWzkTQbc6NS226HM5l+xK6hQeUTeiwpB3nOotv6KEq6iIYz1l
 ZsfnzSkHygtsPu0wUKCufJDEbrtj0qRj113hyJq40XGOS2xQpLYuJhCggaIu3nKliLleMbCLC+Z
 81uHQLIgeIlPuGq85/pafYyeSGzXs/q+A9vScM2aVKEwlFEhN//di4xO6WEtKRkpvELUB/Qo6Gk
 utY+Hz5HkK9h2q1rd1FmEa6VCGc9fH1fjnwnJCYaswUztItvnPeYgbljtnvBvlZo6eDMSZuNUmp
 P+Q7g102uukecFGqJag==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDA1MCBTYWx0ZWRfXw47NLT5CC4tm
 kqy4D07GZ+4H1g1Cfs28WcTpKea4aFkX6SfSZl0tWPiEpI1XWqtfv9vl3cgpD26V9KU125/u8Cp
 Lcgoe+BK0Z/dHfwUj+17pgWIwJQlyQQ=
X-Authority-Analysis: v=2.4 cv=BpUIUoX5 c=1 sm=1 tr=0 ts=6b2d13cc cx=c_pps
 a=dnat/ZFdcaejr8kp+uhwWQ==:117 a=f+v6EHfkeJbVwR46tk4DMg==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10
 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=fPAWb5peG099m5CrUpKH:22 a=sozttTNsAAAA:8 a=6tTLBY6Vpa_j1nVdajIA:9
X-Proofpoint-GUID: 1ZfhC2RRzl5JNpzMSZpQPBpOAhmP2Yvo
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 lowpriorityscore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 spamscore=0 clxscore=1015 malwarescore=0 phishscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612240050

tac_dev->hw_init was set inside tac_io_init() while cache_only was
still active. tac_sdw_hw_params() only checks hw_init and does not
hold slave->sdw_dev_lock, so a concurrent hw_params call during
re-attach could pass the hw_init guard while the regmap is still in
cache_only mode, causing regmap_update_bits() to return -EBUSY and
power state polling to fail with -ETIMEDOUT.

Move tac_dev->hw_init = true to after regcache_cache_only(false) and
regcache_sync() in tac_update_status() so hw_params can only proceed
once the regmap is fully ready. Move first_hw_init_done=true to after
hw_init=true.

Signed-off-by: Niranjan H Y <niranjan.hy@ti.com>
---
Changes since v3:
- newly added patch
---
 sound/soc/codecs/tac5xx2-sdw.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/sound/soc/codecs/tac5xx2-sdw.c b/sound/soc/codecs/tac5xx2-sdw.c
index 26a7a0673..77011387e 100644
--- a/sound/soc/codecs/tac5xx2-sdw.c
+++ b/sound/soc/codecs/tac5xx2-sdw.c
@@ -1863,8 +1863,6 @@ static int tac_io_init(struct device *dev, struct sdw_slave *slave, bool first)
 		dev_dbg(dev, "hid init done\n");
 	}
 
-	tac_dev->hw_init = true;
-
 	return 0;
 
 io_init_err:
@@ -1894,7 +1892,6 @@ static int tac_update_status(struct sdw_slave *slave,
 
 	if (!tac_dev->first_hw_init_done) {
 		pm_runtime_set_active(tac_dev->dev);
-		tac_dev->first_hw_init_done = true;
 		first = true;
 	}
 
@@ -1912,6 +1909,9 @@ static int tac_update_status(struct sdw_slave *slave,
 	if (ret)
 		dev_warn(dev, "Failed to sync regcache after init: %d\n", ret);
 
+	tac_dev->hw_init = true;
+	if (first)
+		tac_dev->first_hw_init_done = true;
 err_out:
 	pm_runtime_mark_last_busy(tac_dev->dev);
 	pm_runtime_put_autosuspend(tac_dev->dev);
-- 
2.34.1

