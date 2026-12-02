Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.152.168
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796208482;
	b=OiC565uqLDlHTUvJ4vdV0g4bH84BrROV2K1zkr1HYHgsccfr6Thnx4Z4V2tg09FKQePg
	 rxie40++Pz8wMm5xwVZY2Y/hyrQq4DoValCsSebnqR2iuoZmiLYN+dbLJnXV6/j14zAEN
	 yVR3eyX6nNNx/BMRK4tpY0aikVPkCW5Uevf4XOisNA6XrvH7qRJy4u8RnHF2ET5V/EbID
	 KvLgob14bAyCWTtcCXAA+ju0uOYoZbL/5OY0ubbYKggkeF5QtovBDP3NlcToXcKd9WQ7W
	 ctdauFSIim9uAspS6Hd4mbqKZ7L3QMTt7X/9gZpIwIHEk92lUlOrRKUUGZAFdk9Jhgw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796208482;
	h=DMARC-Filter:Received:DKIM-Signature:Received:DKIM-Signature:
	 Received:Received:X-MS-Exchange-Authentication-Results:Received-SPF:
	 Received:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-EOPAttributedMessage:X-MS-PublicTrafficType:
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
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Reason;
	bh=49HeW76h5XFxFp8baB1MnPq1lHMeOim/Zq1puthgkjU=;
	b=g9JpK49riU7tbizYycNy8iVOX9VGacsjNwpxYQj2Z228psnHi9a1/Bpzx7c6EDZdhsPv
	 qywcV2vvjv6glFUCAw1NreG1MKMut1Wu2ymm0VKcnK8UTHuKj6wqnmGr8q9DmCZkHuusA
	 n8VYX6MHCDg6SSwM34pNJHBNJpOyIsN5gAp8lXMQsc2tn+lQQTM7ynssfAYqAwp0x4D/+
	 IqyVhHkf/5WITmp3Z9taq7GwKF9/kRwGVMyuVIr5sx/YgrNO3zERPLOI1ZPBmZayzIIXr
	 OglhqC6DxkjDhrxVvyYdVe/YtxSwzCprYYq+9jcPPCmBioN0Tmz3otwtEVwlenWApGg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=opensource.cirrus.com;
	spf=pass smtp.mailfrom=opensource.cirrus.com;
	dkim=pass header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b="HozLC/E8";
	dkim=pass header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=CmBYPCSt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.152.168
Received: from mx0b-001ae601.pphosted.com (mx0b-001ae601.pphosted.com [67.231.152.168])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86312606A339
	for <linux-sound@vger.kernel.org>; Wed,  2 Dec 2026 10:48:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86312606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=HozLC/E8;
	dkim=pass (1024-bit key) header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=CmBYPCSt
Received: from pps.filterd (m0077474.ppops.net [127.0.0.1])
	by mx0b-001ae601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B29C5ld151092;
	Wed, 2 Dec 2026 04:47:45 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cirrus.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=PODMain02222019; bh=49HeW76h5XFxFp8baB
	1MnPq1lHMeOim/Zq1puthgkjU=; b=HozLC/E8i6WFMJKXOzhueCL3MtNF7/9C0u
	qudfR7wNuUm5r+qxGvXCuTyN6ORJetnMKvoSzMbl96Ah4nVEvLEnyYf9bbwfA/gH
	yLCma/f2Z2/BsgvJ5Lf5BhB3mxsRUyL73wSSTVNxpExKmA8vuCzyDvP90DNVzqpw
	jNSQrHxbCjjU5UCD8PJ/AGnM+/KH3Ucp1sk7h4TJMx+c8B+LhVSVPA+comVmDT49
	iPvBifCTk1dfSIK9V8iuAfVLoJqlPbL2l5UCWe7xbdf9fU6P51Zcb1uT3hh0NaIr
	n5omVXkrd1OiLzT612hrqpHikonSpZJLlVxNqI78cIr+zcJB7MUQ==
Received: from ph8pr06cu001.outbound.protection.outlook.com (mail-westus3azon11022104.outbound.protection.outlook.com [40.107.209.104])
	by mx0b-001ae601.pphosted.com (PPS) with ESMTPS id 4ja81fgpg6-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 02 Dec 2026 04:47:44 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mnsz36bxzAimzsyRRd6SWRRBaP5evdLJJ+553hXdKH161pp+xXf0a+hsP2qA1Pm+gPEASN1FNGwy7kKXfjsrIDhp9QE2NhFj4HJc9y05nJsY3ggB0mPpqEpLxhi/ZlprK1LN5r8jdwG/QSn002S6k2/noukxJ+tPqLYSvGa5JrMyGRnrYQUpnC5SBG783Sy5sMQtMhGe89RaRFEV7rXu9PX06i3niVvX72eblK/vkD1r6w4nj/dKxF7a8+vQh30xLAzT1fpM1ingP5gBzLq77kjj14JQ95nIp98cal5x0BjlVsVzdIRJSIWi4PgF+8DURl/ghQljOJ2BpHu87R4yWA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=49HeW76h5XFxFp8baB1MnPq1lHMeOim/Zq1puthgkjU=;
 b=CQ1tLjLir1ptAIfBL7eRfkAagVjrAXP9DMboiVz/x/LzUFnUZQ3i+ygpDvU5mArIv4cshwmBXVOhnM6iwlTd+TrSNnhJ4dnwbE+dQLTHtJ/6/ILlaAUmJXin6ImmTcXP9UsQqit4kt0utiNsx5cbLD7nwsmpC0nj5GhDm25a8b/Z/HhO1JI8JI7LiKxJnrA9mMTiXgnolWsvu3HOMc17xIXDoyRESrlLykJFE8vfR3juEDXKB0KGeITBdBb6bchbWLI0YGEcypISJr0TrDceMKBKzi029VTapj3a/58w7W+lP0fUGe3NrfaO71iGMe9ma96vn8pyc227QVypFla7RQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=softfail (sender ip
 is 84.19.233.75) smtp.rcpttodomain=cirrus.com
 smtp.mailfrom=opensource.cirrus.com; dmarc=fail (p=reject sp=reject pct=100)
 action=oreject header.from=opensource.cirrus.com; dkim=none (message not
 signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=cirrus4.onmicrosoft.com; s=selector2-cirrus4-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=49HeW76h5XFxFp8baB1MnPq1lHMeOim/Zq1puthgkjU=;
 b=CmBYPCStGXV3Bz0SsfbXHqUiAIHNL9xoW8W9DDrRlf+dqO6zibCYuX81iRBvMNA8doI2UjyK853HmgPcei1GrjJ0EayVBTLPeqFTwKuulOc5oGoBFclwdydUA+qMMqsCpO32TGQlyOJSecwqN1liSs/G7+AwbvYOfg87BSk4t+Q=
Received: from DSSP222CA0014.NAMP222.PROD.OUTLOOK.COM (2603:10b6:8:3d4::19) by
 DS0PR19MB7347.namprd19.prod.outlook.com (2603:10b6:8:150::9) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.10; Wed, 2 Dec 2026 10:47:38 +0000
Received: from DS2PEPF0000710C.namprd05.prod.outlook.com
 (2603:10b6:8:3d4:cafe::ac) by DSSP222CA0014.outlook.office365.com
 (2603:10b6:8:3d4::19) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.11 via Frontend Transport; Wed, 2
 Dec 2026 10:47:38 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=softfail (sender
 IP is 84.19.233.75) smtp.mailfrom=opensource.cirrus.com; dkim=none (message
 not signed) header.d=none;dmarc=fail action=oreject
 header.from=opensource.cirrus.com;
Received-SPF: SoftFail (protection.outlook.com: domain of transitioning
 opensource.cirrus.com discourages use of 84.19.233.75 as permitted sender)
Received: from edirelay1.ad.cirrus.com (84.19.233.75) by
 DS2PEPF0000710C.mail.protection.outlook.com (10.167.23.75) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.5
 via Frontend Transport; Wed, 2 Dec 2026 10:47:36 +0000
Received: from ediswmail9.ad.cirrus.com (ediswmail9.ad.cirrus.com [198.61.86.93])
	by edirelay1.ad.cirrus.com (Postfix) with ESMTPS id 46173406540;
	Wed,  2 Dec 2026 10:47:35 +0000 (UTC)
Received: from opensource.cirrus.com (ediswmail9.ad.cirrus.com [198.61.86.93])
	by ediswmail9.ad.cirrus.com (Postfix) with ESMTPSA id 3412982024C;
	Wed,  2 Dec 2026 10:47:35 +0000 (UTC)
Date: Wed, 2 Dec 2026 10:47:34 +0000
From: Charles Keepax <ckeepax@opensource.cirrus.com>
To: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Cc: broonie@kernel.org, mstrozek@opensource.cirrus.com,
        yung-chuan.liao@linux.intel.com, pierre-louis.bossart@linux.dev,
        lgirdwood@gmail.com, perex@perex.cz, tiwai@suse.com,
        linux-sound@vger.kernel.org, patches@opensource.cirrus.com
Subject: Re: [PATCH v2] ASoC: SDCA: don't narrow DAI channels by port mask on
 DPCM BE links
Message-ID: <aw/3RgZm0YEIELOr@opensource.cirrus.com>
References: <20261201100633.26684-1-srinivas.kandagatla@oss.qualcomm.com>
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261201100633.26684-1-srinivas.kandagatla@oss.qualcomm.com>
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS2PEPF0000710C:EE_|DS0PR19MB7347:EE_
X-MS-Office365-Filtering-Correlation-Id: 9a1aecb8-ab64-4431-ccbd-08df5061ade1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|61400799027|23010399003|376014|82310400026|10067099003|11063799006|56012099006|261021121427099003|261009223027099003|261102123227099003|261028144727099003|261022105027099003|261026140227099003|6133799003|18002099003|16102099003|22082099003|3023799007;
X-Microsoft-Antispam-Message-Info:
	4W+usMDwkN+AJsDJOiErh2lcc4SAs++eigsAy4VislOwo2ZaXEkPjviBQijGwFMv5VjFZvOa0qosTC8tBs9f1STnvj2+xVkGCdzqT3ixMQVTPZFJDc7O+NY0M/HF86/thnXmnBNWZFb3ZIkm7LFgM8UXPjoYsGyqp+5OUOmUU8duKb1AYSMPYemOyNNRyfFyeU0tJAXDb6QoAv3xTONfTRhlHFrDlPGypSw84fv4+su5Vbn+GPyGCfnWJ3QRUnuadnPG+Jl86ciBX8ZnT6uSXcz2tzyO2hn+GitPUGiu16d9JzPxIxWYcnlQGR+XeF8rQ5VyjoxzkZulWAQaQoKMB2BoWxRBOiOnY69XaHOAiPYj1AbLxeC/wnBrn4kqDw4TW4bgVen6WNUFVlbbfrjSzDWoW9KUCoBIIfEe6LoAA3ooniOt4aI2j5f9shZpRrxQUlkzKGkuZID1JadsPz2OBPc7Khh44phMeVsZd43fkK+Tozgv/JC37dOHaVJ15e4sao4g4c9A5hig5uz74+qtkA6wjkNcZXjOd0EAbe/P6jVccq9SfcRd2iX3ME75WtjwnYH/DpRX8SfGYdqAWan6wNrtvGdkd8rfbzylDWQ/EhlaendXXS/6BEd60a8fb8z/xTX8e4C1ac2Ou6ejeIAhhLlQrFw1jPM8IQSpsw4dfw71AIDewNhi30rqZpuU1nSZ/QWoHcdbkWY+jzhSvlgw8g==
X-Forefront-Antispam-Report:
	CIP:84.19.233.75;CTRY:GB;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:edirelay1.ad.cirrus.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(36860700016)(61400799027)(23010399003)(376014)(82310400026)(10067099003)(11063799006)(56012099006)(261021121427099003)(261009223027099003)(261102123227099003)(261028144727099003)(261022105027099003)(261026140227099003)(6133799003)(18002099003)(16102099003)(22082099003)(3023799007);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	T7I7LTq6Kphgg8NaHdbtLaUqNXz9g7Toj7Z0bkdYTtgirA2GUfGA/87pDpQnd8RS3wnPbKNivngZNarX+geGIjIhW4RBluEUdQea75NGaBu3l1z8KH8/xey+p5zXOl+qhSREJrVcRODmoBY52wt55AK7lqpL6lzK/PsK4Lj85hcPHEXlOGHdRF1hutX0oOBXClydvPEhViDrWg/M9s++fN963mAEI7/msJaJqJd7WxS8D95YFrGl6nWR+dGjcHEsz0ADHA0vrZoaJsaqqErZihg474FV6zxPKBRPFdZI6yLiHVqS8KXVH/oH2lDPra9+Y+eqwWZlrwguIOEw7SyNHVmQGNTZa5iC4lBgDCsXBaV00ca+7TVV93dBJD4UUUC5CZdeYt5I4EWrj36i0GA7v1cxys0oVFS/IWHmyB9PKsAyKIa7y4NWnora6KoUF1vT
X-Exchange-RoutingPolicyChecked:
	RS2c6OjqpqWfbCH7b8LOtRkOkZ/DYSuL1KS/IIOJTqjzxYd7VrbbRTEdH22akzotUdVvJXtLgIQRfVlfi9r8DO4WEg07qvTkv/MDq/hSm41n0Whmd3ghmB3BGkpI25nC99WLg1lWKLC7s5xMOkiJYwyuposlIDz9ba72QKnJn97CoQ442QxdDH/gITXi+MhjIoiOfqLajZlh9r7Lixe/+h+tj/OM5+YnWpHbCQY9NIAV6dq4G2RWNvYbzZS+ad5Fd1HuOUcMgJ/45Rnw7mzd88aaitl2EMS90CIrCuwE3PwVR9ZBHgDkPpzuIrujkKCfy6BUyx4pk6mjMhhF11DPXw==
X-OriginatorOrg: opensource.cirrus.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 10:47:36.6424
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 9a1aecb8-ab64-4431-ccbd-08df5061ade1
X-MS-Exchange-CrossTenant-Id: bec09025-e5bc-40d1-a355-8e955c307de8
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=bec09025-e5bc-40d1-a355-8e955c307de8;Ip=[84.19.233.75];Helo=[edirelay1.ad.cirrus.com]
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TreatMessagesAsInternal-DS2PEPF0000710C.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR19MB7347
X-Proofpoint-GUID: L3vk68Wrdb-HM9CSpawGMFcD1QWpA8rD
X-Proofpoint-ORIG-GUID: L3vk68Wrdb-HM9CSpawGMFcD1QWpA8rD
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA0MiBTYWx0ZWRfX2IE3W0mhvxQa
 PwAG4PpuX4//5oPnumePgY1713QRc4WkpOs9p0fEKVQ9Devrh5++97Hi/j7BhmH6AlaFiY/Vm2x
 B4u2FRkOOCrMBVdd1LO3DHr55Lf4yks=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA0MiBTYWx0ZWRfX6zkw1dmzrbdv
 cXpTbGAWHq+7reBUwh+fSrc+9QAn01ZZDrrEUU9zG4rYlQizKmuGRRb86FfJGJgl5YHLvLgntNO
 /A+ZuAWOfNBBdZSJCljYunm5bzGmC2SEx+fitnq9wQL86C/AFTKXifWsnu+t6blmHBeyq3mD6ND
 K9ca+QMaexrjqxTjmN6UkeNfW90fQS5FDrOzHmTkelh+QJkRO8q3X3Zkw+tTPMlLqhQYXCAyjiy
 0jffKxsK/PFisSSuCqyQjcu3y/Uhe2g2s/2p4PZIZcHvww/p8L9LLX/MTenfdsyR6odxos53V69
 20jdmVh2NGC6yhlDMakzbENMIjABTIWAeqONewH8rWoiTbF0Oerv3vfsaQJ90iITIjmg4pFShV5
 P+NibOgojV2RMrymWPSmfzaV+lDZNNz32X8Vc/JO/TPZTbGKaiQKwofocVd8qWIs7OjVA7b44Si
 LJrT8guVdV/Q1SBqQjQ==
X-Authority-Analysis: v=2.4 cv=S7xMU4sP c=1 sm=1 tr=0 ts=6b0ff751 cx=c_pps
 a=eqi0AZtf97LPay9p5CuMaQ==:117 a=h1hSm8JtM9GN1ddwPAif2w==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=RWc_ulEos4gA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=iX4cTi3TZMoOKdANLEfx:22 a=KfkQE9S9VqCBgivYGm0O:22
 a=EUspDBNiAAAA:8 a=w1d2syhTAAAA:8 a=bCwIP8MyH6BXDe1b0PMA:9 a=CjuIK1q_8ugA:10
X-Proofpoint-Spam-Reason: safe

On Tue, Dec 01, 2026 at 10:06:33AM +0000, Srinivas Kandagatla wrote:
> Commit 8bb24d87078f ("ASoC: SDCA: Add port constraints into
> sdca_asoc_set_constraints()") started intersecting the DAI channel
> mask with the SoundWire DP port min_ch/max_ch for both Input and
> Output Terminals, installed via snd_pcm_hw_constraint_list() from
> startup().
> 
> In DPCM dpcm_be_dai_startup() aliases be_substream->runtime to
> fe_substream->runtime, so the per-substream rule lands on the FE
> and narrows its hw_refine().
> 
> For Output Terminals the port sits below the DSP capture graph,
> which can present an FE PCM with a channel count different from
> the wire. WCD9378's headset mic is single-channel on DP2 but is
> exposed as a stereo FE capture by Qualcomm LPASS; port_ch_mask is
> 0x1 and any arecord with channels_min > 1 fails with "Slave PCM
> not usable".
> 
> Only intersect with port_ch_mask for Input Terminals and leave
> Output Terminals on the cluster mask, restoring the behaviour
> there to what it was before 8bb24d87078f.
> 
> Fixes: 8bb24d87078f ("ASoC: SDCA: Add port constraints into sdca_asoc_set_constraints()")
> Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
> ---

Reviewed-by: Charles Keepax <ckeepax@opensource.cirrus.com>

Thanks,
Charles
