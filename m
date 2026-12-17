Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.152.168
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797499350;
	b=QEZIlqFvnFPTvGQZTVOZ3x5tndSJ6usrXawRS/5lBWa/cbVOyyOGo5IYGP3WNF9paq5F
	 6gZS+WN+GuNPAvarDDI86wVTPxSYCP0vIsbfSW31Z1Pnu5lY2vzEaSgmjFEC8xji+437n
	 t0FoFnMmamLGZED0rJm9m6VapmURHfARj9jocMS7NnYKBYCM7t1EoVz6PVqs28AxIbOSe
	 EdNYiViuII10CWOWaFad6RkeJVe8lQzE15bB4zGwMJAOObzK2MvFMudxjDB9B1ntN9Fw2
	 mDhfYLfqwVPh660AtMody3+7bVHDoACBpm9nCNNhaHqIoOlbZGzK73lpSxsHLIBBHcA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797499350;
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
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Reason;
	bh=WRoepzG58PT2wLMO0JrdniWqp9AOiOrfkhBH8R2VtFY=;
	b=Z9Ivw8tSnHkOvhKuGAQunwb/KeVte0gsabEeg6IOXUA85tspalKc9Kyqtg3yQLlIjIec
	 aiBDS120VwbzgnCq77RS3ZCbPEA5hUlnBuXMMxJgxqBtTl7jiB+aFWZ+DsuSfpWNSJ1Fv
	 u/KtaW/9gasGjUNPdxD2SHTntDiyKLH8rhMgninGAIZL9IOl/XxRhtaTnU/cOJvyr4l5E
	 RuZ1YiiR+gdwah7Fa6A+P0M3bhU3cSq41D6FQHQ1lnxzVM/YdtOJtezPhCMYKhU9x/zov
	 WYvXM73GNDBzNC3l7XT9cvxBT7ou9KI6seEex9rfdiiH1G+DBS3LJVCyuOM5AtfWBrQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=opensource.cirrus.com;
	spf=pass smtp.mailfrom=opensource.cirrus.com;
	dkim=pass header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=LXyEvMyU;
	dkim=pass header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=WfExwxBT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.152.168
Received: from mx0b-001ae601.pphosted.com (mx0b-001ae601.pphosted.com [67.231.152.168])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 437DB606A31D;
	Thu, 17 Dec 2026 09:22:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 437DB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=LXyEvMyU;
	dkim=pass (1024-bit key, unprotected) header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=WfExwxBT
Received: from pps.filterd (m0077474.ppops.net [127.0.0.1])
	by mx0b-001ae601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH92oSf3639420;
	Thu, 17 Dec 2026 03:21:36 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cirrus.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=PODMain02222019; bh=WRoepzG58PT2wLMO0J
	rdniWqp9AOiOrfkhBH8R2VtFY=; b=LXyEvMyU7aksfbs6550wg3sSOwJLUrC/rO
	dBSost+3HBdl4bDmiqELjxDJZd5pdkj94cggAazajgRIfeUVfkX84nweAhg8Bv86
	LWUZc4IKgDX8MCzdxG789oy6NX7CkSw4B/r6Brxmy8M9b9LzCJLauhaOjC57puvN
	Y3rUjp8Vnxj8A3BbOGzqYEs2iKkbHLcypTpfJjG+U3c5zMbC8pTrsrY2FOum+aZZ
	e9MFgfULCWSzxRmz8rdQBEaCQe6nuXWkVnPSjXJ5bzwQdsRk0/kgv6fal2VBF09O
	OSwiPsjdw7NlG9poHuSp2d2XGrdaBC2NrIKwUqymy85Fe0B9ODgw==
Received: from sa9pr02cu001.outbound.protection.outlook.com (mail-southcentralusazon11023127.outbound.protection.outlook.com [40.93.196.127])
	by mx0b-001ae601.pphosted.com (PPS) with ESMTPS id 4jk68km9c1-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 17 Dec 2026 03:21:36 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Jiz+7SqIt10Zszkb5UjyvmbzVRt6okSN6WxAZMxl/Xmf0ZRYlN99q6b/D+D9b1bPgQPXFPPDsnKR8H5g3SshTCJIzEnrfM//jRNHHGEj42EeccJYdhZHt+/X4MlXaSC5PKqdsMrn2Sy4jUHEYbcXiKJd2aKWI8+s55XCKpSuP5nL0/BfGXzkpWoUKFuciRMTGSEhwEP3Y00x+4AvZbKG7c9ovLObIVSFRVgzcea+VUxsK428vmyAdqBsJjy2taaS0DbjJV6tDRKy7c9jLngke6xZ1ojwujsKj0PvihXHS1QbHpaIyq7/VklGWiysNnLnVsYkLmu0BGLNFMRGJO6rKw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=WRoepzG58PT2wLMO0JrdniWqp9AOiOrfkhBH8R2VtFY=;
 b=l/2BZFZP3cfmv9ciwG/XrmDdzfG4Ibz1oDhqc99xVXWTmUdneMlZo/PgXyPAz0jvhAg3swLinM8apwdhYuVrrHSjTYTRZGeIwIjijI8yP514dZm0xTJsy0ZFZ8Z3R6vkcbGnXxEZP1oa9RPXsbfjbRwCO3ADcWi2zxzpBFpsQRK9nIra56kVgz7R5MXU1bKYrLUsbfOtWBHqsZ/YPLYH6AHRs9EVpBdRKiHqiSMlezGxuTFweABqbBILpXZ8sk5JjI+Vqw32pmGkzWWH1K8GXyIm38aj/UGrZgWa5+0BGIpXnga5GGM7y0t2x67yZlA4n/RrnXVKTYACe5nePEEbfQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=softfail (sender ip
 is 84.19.233.75) smtp.rcpttodomain=gmail.com
 smtp.mailfrom=opensource.cirrus.com; dmarc=fail (p=reject sp=reject pct=100)
 action=oreject header.from=opensource.cirrus.com; dkim=none (message not
 signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=cirrus4.onmicrosoft.com; s=selector2-cirrus4-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=WRoepzG58PT2wLMO0JrdniWqp9AOiOrfkhBH8R2VtFY=;
 b=WfExwxBTUgGjXwkFEEXOsgTXM2kR0FpiHlTK/Bz9+2D5O2hEMy5cZpTF98QnKasGeBBg2W3ydryLHjuAgDwsbzxwiHCw/uvbgFK2TJ9Fz2xMCLfzGFop5hLkliq61Rz53PrJF5PaZcp5Jn99AkBt7jG++9R3CQ9m2snL6URvWwI=
Received: from DM6PR07CA0104.namprd07.prod.outlook.com (2603:10b6:5:330::30)
 by SA6PR19MB8782.namprd19.prod.outlook.com (2603:10b6:806:438::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Thu, 17 Dec
 2026 09:21:28 +0000
Received: from DS2PEPF00007109.namprd05.prod.outlook.com
 (2603:10b6:5:330:cafe::58) by DM6PR07CA0104.outlook.office365.com
 (2603:10b6:5:330::30) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 17 Dec 2026 09:21:28 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=softfail (sender
 IP is 84.19.233.75) smtp.mailfrom=opensource.cirrus.com; dkim=none (message
 not signed) header.d=none;dmarc=fail action=oreject
 header.from=opensource.cirrus.com;
Received-SPF: SoftFail (protection.outlook.com: domain of transitioning
 opensource.cirrus.com discourages use of 84.19.233.75 as permitted sender)
Received: from edirelay1.ad.cirrus.com (84.19.233.75) by
 DS2PEPF00007109.mail.protection.outlook.com (10.167.23.72) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.6
 via Frontend Transport; Thu, 17 Dec 2026 09:21:27 +0000
Received: from ediswmail9.ad.cirrus.com (ediswmail9.ad.cirrus.com [198.61.86.93])
	by edirelay1.ad.cirrus.com (Postfix) with ESMTPS id 5C5D8406543;
	Thu, 17 Dec 2026 09:21:26 +0000 (UTC)
Received: from opensource.cirrus.com (ediswmail9.ad.cirrus.com [198.61.86.93])
	by ediswmail9.ad.cirrus.com (Postfix) with ESMTPSA id 4709182026C;
	Thu, 17 Dec 2026 09:21:26 +0000 (UTC)
Date: Thu, 17 Dec 2026 09:21:25 +0000
From: Charles Keepax <ckeepax@opensource.cirrus.com>
To: Niranjan H Y <niranjan.hy@ti.com>
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org,
        broonie@kernel.org, lgirdwood@gmail.com, perex@perex.cz,
        tiwai@suse.com, cezary.rojewski@intel.com,
        peter.ujfalusi@linux.intel.com, yung-chuan.liao@linux.intel.com,
        kai.vehmanen@linux.intel.com, pierre-louis.bossart@linux.dev,
        baojun.xu@ti.com, shenghao-ding@ti.com, sandeepk@ti.com,
        v-hampiholi@ti.com
Subject: Re: [PATCH v3] ASoC: sdca: enforce platform_max in
 sdca_asoc_q78_put_volsw
Message-ID: <ayOpldO7m9PfpE3O@opensource.cirrus.com>
References: <20261217064758.6933-1-niranjan.hy@ti.com>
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
In-Reply-To: <20261217064758.6933-1-niranjan.hy@ti.com>
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS2PEPF00007109:EE_|SA6PR19MB8782:EE_
X-MS-Office365-Filtering-Correlation-Id: 97c811d3-bf85-4e9d-c009-08df5c1f2109
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|82310400026|36860700016|61400799027|7416014|376014|18002099003|22082099003|16102099003|56012099006|261028144727099003|261026121527099003|261026140227099003|11063799006|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	XVTuQxYgXBaDaFEKbIwhES6/fKRsb0do26XYsY8GNDnbpk9DoKyNqjOg5JoiAy8nroxO8opcxgJJSvZZYIGzOCmRsXMkKmz7NUWq9Y8Bpbq6lV2WP2tIXuGah/8xqtiGlPZPEqPlZR+VB/QRhvKEeIV0fC22cNIosQqSqCLEAW1VO54uCIZArrDCSpwzdbFUrmW3YmJ+1fSAshPthdv7dMdvDYvLJ/Y+uXPGN5lc6c/30sfsqaLLKSa/1qPYkAmrnqw/93wC34a3RY2XZCwoNOoq8lhkQ3ErVl1vmFxnyes8YM1Ad0mT+sW8bJcWRXQ/AtN4Aihc/H/W39nOWQ1W7cNqoaVDjS1yfKQ/2GeDZcD+V7b4hR/IEHiiFPnWs6sWW4FKcMe8XUMETBE/7Vy0O0ppDqPJW64AthPoG0Zw31RpDmH5cOFDxSfOnZx3T1bbMtd4KNdfYsHhSbgpXowUNieXNSzwpKjKJtpHTfBGlDIacv0bsj2AuO8m367Ti43Qhix+K6JoZmUmjRJ1RX7yE/yu/7o1QjMylXRKVQgW7ex4ptGnxiF8+bk69GePEmPmB6ojKcT80hImggwGhn7ms2FcWDnNSxc1kpTbZ0uFt234M5qL5wdvZlOs+ZK4FULqDdLMH4rrl08Bs6Ljh4tKMiPfdRTpnXxG/BDSIosP6bvA+WDq0bspojiZGMJVLqU1Q4xt8uPgUJM0qP5KNRZMeg==
X-Forefront-Antispam-Report:
	CIP:84.19.233.75;CTRY:GB;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:edirelay1.ad.cirrus.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(82310400026)(36860700016)(61400799027)(7416014)(376014)(18002099003)(22082099003)(16102099003)(56012099006)(261028144727099003)(261026121527099003)(261026140227099003)(11063799006)(261022105027099003)(10067099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	/CFtISMrs/zsINpPAfITK8Wb08SG4GfBvYwhqHMWFBG4PTC07dfeMSfcBdK/bek9KMVQKY3Xim1Ssa9ojXvqvP1sm7y9ZM5yIKK3RgSz3AKwjukYrNmcjtmdZr7+NGWUOlsUJSNZu7yWifMrmzVaOYxBxJRmc2z5aHJZH6+/sZr+JK1ElFrvox0MZ+CBlyFIiyLntS88o4Zp7RAZ+gvAGhl+S8eIZWlukTz3P09aQhpls3ws82sftB8PGD9UPTwWDthPU+xyVWQawIrE4G2iLeJdbuYE83vZiwOGuoTsaso+NP5WHhci32W4iWEUb0bXDhoyUatK66T+2VkA5ZiPd4t/XEy/+hbdcOJV5lu5Q4SA+EtvwyHsmd3+u3B7NchRHbevhmjDqPRlDDeXMpmpIUKYE5yxwQMVZQx5OV5HCtonaXflHPAruYc4a9itHwuc
X-Exchange-RoutingPolicyChecked:
	F0R7IozgPxLMuAaDaZbSlkoO1Gu8mGtxjz+RSPd3eGJNsWQO6vgh47szl4F99/+5CNd3lPQEG6H07fBNbpqYPhLDAiMFNxyeN4DonsgyKVKTVWqdHGpqOPMxHbDSz4k7+wGO/ZMSuoS1a5yFmGT3h/oGx7MHjJAdDVhqQ/q9YMUNxFTEzKID3GV9lbJlPDaW9yc+E+VZqDc5LlOmTpu2yUcFDoIsYILfi+IOpO5xlcGpCu4ai7eiqHF1qyZ9zwMOwrbF7Qhz72/8IUqnEFcUwvZHK1+SvmdTS/BFJX1/9b6FgKQS4mtOVREApcL0WBKltNyMH5GMe85amObvofiPnw==
X-OriginatorOrg: opensource.cirrus.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 09:21:27.5158
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 97c811d3-bf85-4e9d-c009-08df5c1f2109
X-MS-Exchange-CrossTenant-Id: bec09025-e5bc-40d1-a355-8e955c307de8
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=bec09025-e5bc-40d1-a355-8e955c307de8;Ip=[84.19.233.75];Helo=[edirelay1.ad.cirrus.com]
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TreatMessagesAsInternal-DS2PEPF00007109.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA6PR19MB8782
X-Proofpoint-GUID: fzP4ZeD04SEQE4hxQ9j8JYfjt0RhQ3ir
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAzNiBTYWx0ZWRfX6sHLi5GYPCMr
 CD9YEeOJsXrL9KjGMdyL9ym93i2zHKWwRZccd6ZvhSXozgLoOQRkQfCMqWgIynZQ8/5p0s3X/Vb
 f1WKvCc/WKdhUt5A4bJZ3rnD6lmxIhEc9uuiFmQQb4LQBGBdv/hNP2DwXAo99JG4aJWH57G8WR8
 s97npq5cb4bMQ+EqjTt/xT/aYP+hWn/Nc9DQDMWLuf3ULEPafvVMZN7jETFjVn1s+6ibC2vOu0P
 5lhXoEupqutt8MMkE5hGko1p33CTYvUNe9UKPDZh5I5sUmifa4hFcvIY/A67R1WpFul6NuGezcK
 nf1DmBPkQUYSP8QWIbyc1OCsZHP84aoSlpmv2m/vfHgUj0rihiqj3pntTe7q3hUNckL/M9nPLfh
 5LMA0T/DbJDaIzeZfKz+crRDBkdF5XAGIPYZi/wHlAZSKN8hrArw4d/RC5lvwZ+3OY0zI+28qJh
 kAKI3XZZ4TBE8jWpCEA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAzNiBTYWx0ZWRfX9E3JJsPNEzOy
 eRusK8iIlqCXY7RHj46mvuFDBxAUZuRxgVD8pgRBHX5NBQUKn+4EiHgehn5Mbc+R8A6/FdwodLP
 fgi3swIW0qM09WHGJe4C7Oik4cAdEFo=
X-Authority-Analysis: v=2.4 cv=RcEFmFtv c=1 sm=1 tr=0 ts=6b23a9a0 cx=c_pps
 a=wzgbdcG65ZVbW594nUvNmQ==:117 a=h1hSm8JtM9GN1ddwPAif2w==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10 a=RWc_ulEos4gA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=iX4cTi3TZMoOKdANLEfx:22 a=KfkQE9S9VqCBgivYGm0O:22
 a=sozttTNsAAAA:8 a=w1d2syhTAAAA:8 a=oD0gylQjLt5VSfRx8PAA:9 a=CjuIK1q_8ugA:10
X-Proofpoint-ORIG-GUID: fzP4ZeD04SEQE4hxQ9j8JYfjt0RhQ3ir
X-Proofpoint-Spam-Reason: safe

On Thu, Dec 17, 2026 at 12:17:58PM +0530, Niranjan H Y wrote:
> sdca_asoc_q78_put_volsw() validates mixer writes against the
> full hardware range (mc->max - mc->min) but never checks
> mc->platform_max, so a machine-driver cap set via
> snd_soc_limit_volume() can be bypassed if raw ioctl is used
> skipping the .info callbacks. So add this check to return error.
> 
> Add the same guard that soc_mixer_valid_ctl() already applies in
> snd_soc_put_volsw() - platform_max == 0 means not set, skip
> the check so there is no behaviour change for controls that do not
> use snd_soc_limit_volume().
> 
> The check is placed in sdca_asoc_q78_put_volsw() rather than
> q78_write() so that validation is done on the long integer values
> from ucontrol before they are narrowed to int. This also ensures
> both channels of a stereo control are validated before either
> register is written, avoiding a partial update if the second
> channel is out of range.
> 
> Fixes: 501efdcb3b3a ("ASoC: SDCA: Pull the Q7.8 volume helpers out of soc-ops")
> Signed-off-by: Niranjan H Y <niranjan.hy@ti.com>
> ---

Reviewed-by: Charles Keepax <ckeepax@opensource.cirrus.com>

Thanks,
Charles
