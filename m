Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.152.168
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797007995;
	b=E+PH5GJSFP1aCgF/hX6907jJyMNTxYdIF5WoAVQzFkiAWIozg2iotz8pclLGtsBQQNJR
	 lW70BVDUggkwl4nFZrRWozoovAtg3PdMKXMUpSEsIWxVv04mHYUu72xZ6ObqzvBtEc0v0
	 g532cjbOVfRAS6jdz7JQHfqfEqOPtJNCFmAAGEtfWiIzG4OfQmswomZ4AcPGsWTTxYoVk
	 J5Pak5cWXJFXbJJgPiYtsgpyxKd1uTYNg5L/02SFIyr0fRdjQIyxUsdsVV5Kwx3McH/Qy
	 JzegxuqQiRDahQPo234cdjQb1hXT6jQPwM/gIgilGLopezCiBNAKH/CusTK/ZZ/i9AA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007995;
	h=DMARC-Filter:Received:DKIM-Signature:Received:DKIM-Signature:
	 Received:Received:X-MS-Exchange-Authentication-Results:Received-SPF:
	 Received:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:Content-Type:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-OriginatorOrg:X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Reason;
	bh=+2TcwzylvfuBFMxy7nyWWThehFVns9eKG/OS5DaEz+0=;
	b=Eg2FC4VOrkTmkKt7N09gntk8GOM5UvQKDZmR1NfcZCBzXMqacwFKFli8uh6kRwKYf52n
	 7OfQRkV0+lztFc1kfvhGGgUocZ8f46OYPBH50FnRV4wBURYJe3ByOXN25No4dDx4xN1wV
	 WyBFgCfVzbk2eorbe9n9nSdvc5K6lfct8ERQbmEC08qGB/2PHXdyMs094Qo2sE2pk0pCl
	 1YgOFHc1Ami3JHvDFaA8d5lkCN6fgtEX9uSJbnBCdKmGxTD8zwqKNdFf/KkyCObB972sq
	 olT07CBNMUCyhZrUTg20HKZaE2kC5dLhX8mJ5dP5O3sPA4P2Kf9t8Rs3sHbSt0JN6kQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=opensource.cirrus.com;
	spf=pass smtp.mailfrom=opensource.cirrus.com;
	dkim=pass header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=H8OUgWCT;
	dkim=pass header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b="Hetzz/so";
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.152.168
Received: from mx0b-001ae601.pphosted.com (mx0b-001ae601.pphosted.com [67.231.152.168])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EF1F606A31A;
	Fri, 11 Dec 2026 16:53:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5EF1F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=H8OUgWCT;
	dkim=pass (1024-bit key) header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=Hetzz/so
Received: from pps.filterd (m0077474.ppops.net [127.0.0.1])
	by mx0b-001ae601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBEXk402000048;
	Fri, 11 Dec 2026 10:53:08 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cirrus.com; h=cc
	:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=PODMain02222019; bh=+2TcwzylvfuBFMxy
	7nyWWThehFVns9eKG/OS5DaEz+0=; b=H8OUgWCTnZKUg+sZ17Y1ojFwOPKstnUT
	2CcENRQ3r+IVdxqHIAwMNrqKnQ/VQwfsAEBmGd2QVx33lmYEId3jmAI0TK4lEQdL
	IWboLBjnhMOn4elFua8akri7fa18GDzJSZ7zXnRG+cYKCD68te2l8Ak5mgg2NaKV
	scTN3RQmLUSThmpn5WogUL3cy3D5bVAkJXwVZXMIvIf59i/vZ+wRXgJQ+B2n5Gin
	3NW2845p5gnYsoQWmTrlHHWw9FZu3COv/1vv3P5eYbaOgUTTvGs1wYFOpO1tXlSr
	qFGnXDp9ZGd4tejmztt9kAWhQKfQhawUtiBu0r5j9u7r0nfkiNBCjQ==
Received: from dm1pr04cu001.outbound.protection.outlook.com (mail-centralusazon11020137.outbound.protection.outlook.com [52.101.61.137])
	by mx0b-001ae601.pphosted.com (PPS) with ESMTPS id 4jgh0erd4f-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 11 Dec 2026 10:53:08 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xzRo2umkAXvzuhRqa/wJCwU7H44LPwHhwLAh3peE0eOCGJZkjTiJGMd5S3L7ZTuIWx4+eLeX66UmxB1JRNTdiXUDNd8CDcwNXS3WQ7kNiHVA5i90dd89nWNWILh40TlOTQx/fW0pxO8FOjylIBSgBYtTG+U5lpgs86MzT5E75RIGU5LTPGKDTbYciVhexobc1ljxXu0+QA+hCVIVOWeA8nYvcj1Mx3lOtWZsE4sKpGxrIyRC6aZPqwMn2VnxJDk0ggoY0geR553TUpWNI79iI4FrwAfRUsakvW4r7egf438X09pwGOzMPy0k9vDXtHIByAfsee708V3vyQwrN97kvg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+2TcwzylvfuBFMxy7nyWWThehFVns9eKG/OS5DaEz+0=;
 b=csmUwHF/0f4ZrUvW2MXL4X7H/Aq8CZ2fDim+A58eBqIzjnWx+GtH2chU6sBQi0YVxeaDccRRb8XyL7680hO4I3cXxMPpEpHpC1wyW4znZEMtM/zvQaZ45mYMVSAiEfjOExhmDiWTfGB0yEI5M+Y/QglxZAbS6PDgUtooIz025Ha7FxxGd0I2vZgGWCvEGq+i24Yd/+Ypt5aXxYKtdFzmmJRnxzFKPXppCgTl/sciXDXlXvq3NcAjgvrsqOhaSyOuqrIJDh1CweGtDvGgi9QC1JpHpjXHsp4cXoMQVq/KvX6LNH/hQ9u+Wtm6TiehLJNMDNfTHcaBKHM+/o9LGM1jNA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=softfail (sender ip
 is 84.19.233.75) smtp.rcpttodomain=cirrus.com
 smtp.mailfrom=opensource.cirrus.com; dmarc=fail (p=reject sp=reject pct=100)
 action=oreject header.from=opensource.cirrus.com; dkim=none (message not
 signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=cirrus4.onmicrosoft.com; s=selector2-cirrus4-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=+2TcwzylvfuBFMxy7nyWWThehFVns9eKG/OS5DaEz+0=;
 b=Hetzz/soPwCGJnvwquSMKbpwflzPGglHnJvnPqTMCopk8wta9N/p/ryoKhtpPaK3dVEVYCaue9Fr9snpXeceKLTJFIzt5FFVInrkCCFzeFC6THjMytMK2Lgmo7rcPP1sFK/b+w23HemBf0op4v77TloTv6NIAxTZN7fIV33r9zc=
Received: from MN2PR08CA0004.namprd08.prod.outlook.com (2603:10b6:208:239::9)
 by MW4PR19MB6748.namprd19.prod.outlook.com (2603:10b6:303:208::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Fri, 11 Dec
 2026 16:53:02 +0000
Received: from BN3PEPF00022BD4.namprd03.prod.outlook.com
 (2603:10b6:208:239:cafe::70) by MN2PR08CA0004.outlook.office365.com
 (2603:10b6:208:239::9) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Fri,
 11 Dec 2026 16:53:01 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=softfail (sender
 IP is 84.19.233.75) smtp.mailfrom=opensource.cirrus.com; dkim=none (message
 not signed) header.d=none;dmarc=fail action=oreject
 header.from=opensource.cirrus.com;
Received-SPF: SoftFail (protection.outlook.com: domain of transitioning
 opensource.cirrus.com discourages use of 84.19.233.75 as permitted sender)
Received: from edirelay1.ad.cirrus.com (84.19.233.75) by
 BN3PEPF00022BD4.mail.protection.outlook.com (10.167.248.102) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6
 via Frontend Transport; Fri, 11 Dec 2026 16:53:00 +0000
Received: from ediswmail9.ad.cirrus.com (ediswmail9.ad.cirrus.com [198.61.86.93])
	by edirelay1.ad.cirrus.com (Postfix) with ESMTPS id 15656406554;
	Fri, 11 Dec 2026 16:53:00 +0000 (UTC)
Received: from ediswws06.ad.cirrus.com (ediswws06.ad.cirrus.com [198.90.208.12])
	by ediswmail9.ad.cirrus.com (Postfix) with ESMTPSA id EDA3E820273;
	Fri, 11 Dec 2026 16:52:59 +0000 (UTC)
From: Richard Fitzgerald <rf@opensource.cirrus.com>
To: vkoul@kernel.org, yung-chuan.liao@linux.intel.com,
        pierre-louis.bossart@linux.dev, srini@kernel.org
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, patches@opensource.cirrus.com
Subject: [PATCH] soundwire: Remove bus argument from sdw_extract_slave_id()
Date: Fri, 11 Dec 2026 16:52:59 +0000
Message-ID: <20261211165259.3071677-1-rf@opensource.cirrus.com>
X-Mailer: git-send-email 2.47.3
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
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN3PEPF00022BD4:EE_|MW4PR19MB6748:EE_
Content-Type: text/plain
X-MS-Office365-Filtering-Correlation-Id: f6c858bb-4f9c-4d69-1070-08df57a73774
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|82310400026|376014|36860700016|61400799027|56012099006|11063799006|3023799007|18002099003|16102099003|261102123227099003|261026121527099003|261009223027099003|261021123027099003|261021121427099003|10067099003|261102130727099003;
X-Microsoft-Antispam-Message-Info:
	+p7giWOVvxssgqUIBaB4KoyAyLjMMYKBC+rU/9BGpgEAcxghL1p2HelfXuWTKtSY4bepsaT48mZ/mwqO4UlmiQAKP8/9xYzabbZc5LQStiVbkImo5lFOrfi7Ak+WNSTkVUmHqeQwk18OCdN5Tb4FZYyqD6WAAPnd9Tz3xTL7S1qIqWXdIZNkgkugSNBDGlbxXlDTqnQ2fOilPcmfp8tA3N4vzHCT7CMrFvmdwXstxeo6DMTrvP4U11Ir+TbKhJgBRWMSsHjJjkCF3wFYOLW41nV8rfexkQb7mYdgbCfxlNndQ0HDhmB7TWnv6HWfE0fK4EvTQHVhEa2hlsa7mvnLQGB2UYo8n7JiB4+5fuMFc7AF391IW360SPuZP6uu8omQajmZGD6ll9z/yLT0QVQh9bKCveCLQHpQkMJMpur+4cynW8Qz7Oiz20cGbsmb92xjmtzvoG7SbFo/3Fx1WmNh4POOnsbj9o16agObluEJfjS6ugSA9n0/lbai9CSYFts47vmDeLDMNzrMg8X77f4SUjNq3XqnGHB1CM0PWtq2eRLt2XFohIJfM7IswNnXOTO0JUdZ4VMqfa4xGU6l91jF1TgjMlux6cZJVH1ChwCL2ufnW4RN/wlpvwSSLM4BJwYxNewj83nyrVgaYdHpOS58YCRQ59gt+rU9VGneTnjGzqnDq4JKBWmfQGwY8RP0zZaH
X-Forefront-Antispam-Report:
	CIP:84.19.233.75;CTRY:GB;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:edirelay1.ad.cirrus.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(82310400026)(376014)(36860700016)(61400799027)(56012099006)(11063799006)(3023799007)(18002099003)(16102099003)(261102123227099003)(261026121527099003)(261009223027099003)(261021123027099003)(261021121427099003)(10067099003)(261102130727099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	DC4iAXTry7/Yd5LDU3Jm5xVDmyKRTDZ4WcE2CV2fWC8HRxdYWrL4i9wpSNKdjXiAmx7eAFV1F1QhGLkoGevaJKQ6eXNPaZpXYXvh2jZWicqC0ld122uMAxe3GklfOhsNEDHuoWoVB+rPfkZt50bdknuDsbyVUvVeENJkIJaSM63BnbEerqZy4OZkYmj/WSdU5cZ5TgUVsMndnKF1mRrpOC9lUt2IpHkOuwIOOTu2duySfvima2hF/VaGcp3t+f45/axCyRATK7ZNnaZKGHuSgsFbkPpTp7TMf+viXLYBSOaBMocJcOMv91yb/WXBWqZxHSloGhDMbbRcxU9eypf3hdw+b82bPT7Z7G5bftV1JdJ71aBBE85vzp8GvH8tx2NZHWLCD0jLXfq2KRsIyv1hQLzby+dS9v3d25sc6MF/si7ATTuRZjneNDKKjMGU6Cy/
X-Exchange-RoutingPolicyChecked:
	o5R7TbadGXD0Qizc3Db8G1XGe9fMZo88/QW0OVf2HJuojGSGtWOqhHKaBcAcTkgBvKg8675RuHqBRr4Mc+n79favam+xZ/04o1Z8PZ0qr+JYbDfcZeN7ISwf5hUl99hPd1EmbIpUW1kQ99r7JnnSr8dMAQ00QcH44es6AaDWOX9mgmFVFXXx4jEDTTsmm5JXuDHQklAjtiA2ApRMz0a8u9KQdwROIiXmcMK+Avjpdy7C26s3n5qyFIPaj5MqkVRh856koGBaHeUrkL1tBg6Y3HxqgqL/Y2HDo97cmId8OrvmCofO06bA+jRBG2C5QQQ6hy9ukJLhpSn4uFZdDH1L2g==
X-OriginatorOrg: opensource.cirrus.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 16:53:00.9264
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: f6c858bb-4f9c-4d69-1070-08df57a73774
X-MS-Exchange-CrossTenant-Id: bec09025-e5bc-40d1-a355-8e955c307de8
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=bec09025-e5bc-40d1-a355-8e955c307de8;Ip=[84.19.233.75];Helo=[edirelay1.ad.cirrus.com]
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TreatMessagesAsInternal-BN3PEPF00022BD4.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR19MB6748
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA2NyBTYWx0ZWRfX+LEfMjIqBYdR
 ti22KZkL/WYDS4be1LGdw9NL3mXFV8+8cS0Zh5EfMb0nty/0kSp1QCen30Wa4UKW/OizWV9KwVe
 Mapkh2b+f21h8vkhD6HPUtQq1QwOUTk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA2NyBTYWx0ZWRfX7hz7JIuEKxlY
 36GPHt6U3SDbBsNA57Gxk6IWdElk+MSjT8tzjO6Kk3xkkeZmuKhb9KMPq1kUY3YMUX2pPPNY6jp
 jC/uCpsM3RRcSyHFsTs7BlpVTwb6xcXWv5vlgwMZflOaOyWKU+MhvCB+tENe3ymWNP4FCq4MWx9
 JVZKyK0RDmyXITElDUSyre3UV+B5qUZd1FKIRa0mzD65q6ltE2brFnWkh6JZ8ID4wrNgbnDXdlW
 BpIDeayCLkdbHWSnLYHfOqnG+mH8GaVFh/cLzCSVvcT4NCfS1Ee2BBGjdpRhv3pexcrpsI9EUcA
 Xr6ecmrNQF2287J4pCfmyT4KMqWr3cSunXX14S6inN8K6sCD+5xDNlQbp5Fq7wEs5osH9ylCiqM
 w0EB+G/TvN9XU2xL/uYnGAuI3bj+MPUVzftoRRho9OdZqlroWkbQz0c9pN5wBtmP6v6DV0mFsze
 Yd/GSkWUK+dQ2TBLENg==
X-Proofpoint-ORIG-GUID: drLAeJxuOFNb0mGnAqDXsJY9xE8KkVR4
X-Authority-Analysis: v=2.4 cv=TObQ2Fla c=1 sm=1 tr=0 ts=6b1c2a74 cx=c_pps
 a=IXfcYWxja++gTjxmAJNAjQ==:117 a=h1hSm8JtM9GN1ddwPAif2w==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10 a=RWc_ulEos4gA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=iX4cTi3TZMoOKdANLEfx:22 a=KfkQE9S9VqCBgivYGm0O:22
 a=w1d2syhTAAAA:8 a=STJcGRcF0ZHCtYQcuCcA:9
X-Proofpoint-GUID: drLAeJxuOFNb0mGnAqDXsJY9xE8KkVR4
X-Proofpoint-Spam-Reason: safe

The struct sdw_bus * argument to sdw_extract_slave_id() isn't needed for
the ID conversion that this helper function performs.

The bus argument was only used to get a struct device * for two dev_dbg()
statements. This forced callers to have a valid struct sdw_bus object just
to convert an ID from u64 to struct sdw_slave_id.

The debug print is now a utility function sdw_debug_log_slave_id() that
can be used anywhere and only requires a struct device *.

Signed-off-by: Richard Fitzgerald <rf@opensource.cirrus.com>
---
 drivers/soundwire/bus.c       | 16 +++++++++-------
 drivers/soundwire/bus.h       |  2 --
 drivers/soundwire/qcom.c      |  3 ++-
 drivers/soundwire/slave.c     |  3 ++-
 include/linux/soundwire/sdw.h |  8 +++++++-
 5 files changed, 20 insertions(+), 12 deletions(-)

diff --git a/drivers/soundwire/bus.c b/drivers/soundwire/bus.c
index 15c66effbf4f..a5a2420ebe8b 100644
--- a/drivers/soundwire/bus.c
+++ b/drivers/soundwire/bus.c
@@ -794,22 +794,23 @@ static int sdw_assign_device_num(struct sdw_slave *slave)
 	return 0;
 }
 
-void sdw_extract_slave_id(struct sdw_bus *bus,
-			  u64 addr, struct sdw_slave_id *id)
+void sdw_extract_slave_id(u64 addr, struct sdw_slave_id *id)
 {
-	dev_dbg(bus->dev, "SDW Slave Addr: %llx\n", addr);
-
 	id->sdw_version = SDW_VERSION(addr);
 	id->unique_id = SDW_UNIQUE_ID(addr);
 	id->mfg_id = SDW_MFG_ID(addr);
 	id->part_id = SDW_PART_ID(addr);
 	id->class_id = SDW_CLASS_ID(addr);
+}
+EXPORT_SYMBOL(sdw_extract_slave_id);
 
-	dev_dbg(bus->dev,
+void sdw_debug_log_slave_id(struct device *dev, const struct sdw_slave_id *id)
+{
+	dev_dbg(dev,
 		"SDW Slave class_id 0x%02x, mfg_id 0x%04x, part_id 0x%04x, unique_id 0x%x, version 0x%x\n",
 		id->class_id, id->mfg_id, id->part_id, id->unique_id, id->sdw_version);
 }
-EXPORT_SYMBOL(sdw_extract_slave_id);
+EXPORT_SYMBOL(sdw_debug_log_slave_id);
 
 bool is_clock_scaling_supported_by_slave(struct sdw_slave *slave)
 {
@@ -862,7 +863,8 @@ static int sdw_program_device_num(struct sdw_bus *bus, bool *programmed)
 			((u64)buf[2] << 24) | ((u64)buf[1] << 32) |
 			((u64)buf[0] << 40);
 
-		sdw_extract_slave_id(bus, addr, &id);
+		sdw_extract_slave_id(addr, &id);
+		sdw_debug_log_slave_id(bus->dev, &id);
 
 		found = false;
 		/* Now compare with entries */
diff --git a/drivers/soundwire/bus.h b/drivers/soundwire/bus.h
index 44e4f5193917..f1b4a493f1eb 100644
--- a/drivers/soundwire/bus.h
+++ b/drivers/soundwire/bus.h
@@ -19,8 +19,6 @@ static inline int sdw_acpi_find_slaves(struct sdw_bus *bus)
 #endif
 
 int sdw_of_find_slaves(struct sdw_bus *bus);
-void sdw_extract_slave_id(struct sdw_bus *bus,
-			  u64 addr, struct sdw_slave_id *id);
 int sdw_slave_add(struct sdw_bus *bus, struct sdw_slave_id *id,
 		  struct fwnode_handle *fwnode);
 int sdw_master_device_add(struct sdw_bus *bus, struct device *parent,
diff --git a/drivers/soundwire/qcom.c b/drivers/soundwire/qcom.c
index 65add9a74ffd..00e5d18fe50b 100644
--- a/drivers/soundwire/qcom.c
+++ b/drivers/soundwire/qcom.c
@@ -747,7 +747,8 @@ static int qcom_swrm_enumerate(struct sdw_bus *bus)
 			((u64)buf1[2] << 24) | ((u64)buf1[1] << 32) |
 			((u64)buf1[0] << 40);
 
-		sdw_extract_slave_id(bus, addr, &id);
+		sdw_extract_slave_id(addr, &id);
+		sdw_debug_log_slave_id(bus->dev, &id);
 		found = false;
 		ctrl->clock_stop_not_supported = false;
 		/* Now compare with entries */
diff --git a/drivers/soundwire/slave.c b/drivers/soundwire/slave.c
index a7d2938b031d..2d404b715fea 100644
--- a/drivers/soundwire/slave.c
+++ b/drivers/soundwire/slave.c
@@ -135,7 +135,8 @@ static bool find_slave(struct sdw_bus *bus,
 	if (link_id != bus->link_id)
 		return false;
 
-	sdw_extract_slave_id(bus, addr, id);
+	sdw_extract_slave_id(addr, id);
+	sdw_debug_log_slave_id(bus->dev, id);
 
 	return true;
 }
diff --git a/include/linux/soundwire/sdw.h b/include/linux/soundwire/sdw.h
index b8f5ad39e9b3..985bf7c507fa 100644
--- a/include/linux/soundwire/sdw.h
+++ b/include/linux/soundwire/sdw.h
@@ -1089,7 +1089,7 @@ int sdw_bus_clk_stop(struct sdw_bus *bus);
 int sdw_bus_exit_clk_stop(struct sdw_bus *bus);
 
 int sdw_compare_devid(struct sdw_slave *slave, struct sdw_slave_id id);
-void sdw_extract_slave_id(struct sdw_bus *bus, u64 addr, struct sdw_slave_id *id);
+void sdw_extract_slave_id(u64 addr, struct sdw_slave_id *id);
 bool is_clock_scaling_supported_by_slave(struct sdw_slave *slave);
 
 int sdw_bpt_send_async(struct sdw_bus *bus, struct sdw_slave *slave, struct sdw_bpt_msg *msg);
@@ -1124,6 +1124,8 @@ int sdw_nwrite_no_pm(struct sdw_slave *slave, u32 addr, size_t count, const u8 *
 int sdw_update(struct sdw_slave *slave, u32 addr, u8 mask, u8 val);
 int sdw_update_no_pm(struct sdw_slave *slave, u32 addr, u8 mask, u8 val);
 
+void sdw_debug_log_slave_id(struct device *dev, const struct sdw_slave_id *id);
+
 #else
 
 static inline int sdw_stream_add_slave(struct sdw_slave *slave,
@@ -1216,6 +1218,10 @@ static inline int sdw_update_no_pm(struct sdw_slave *slave, u32 addr, u8 mask, u
 	return -EINVAL;
 }
 
+static inline void sdw_debug_log_slave_id(struct device *dev, const struct sdw_slave_id *id)
+{
+}
+
 #endif /* CONFIG_SOUNDWIRE */
 
 /**
-- 
2.47.3

