Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.152.168
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797329097;
	b=vPotcTAZX8LgMoDECYhlfXy9Qf1M7maM51aAOinEbQ8NXsu/3uq5eGe0For8dxaaGCgf
	 NUeCAkel+ewQuVUDM+BXisM4UnV7lzMFdRBT6truMCI5LvE4FK1J9X5RWBYuF1f+mtdFI
	 6316Of8jqHsVAhZcYNBamrzU6xBqwVcit1z3CNC2Z0CxNOhjiEdACDidl3kTqbJtlQa1V
	 j/H5JkN4tOsU+YiJN4ZuDIn4vaOrfNoyXYd4EbQYXkDuVhg556mtcyJnzrEYvmRq0Gzip
	 mY9d+yiSI7S/l9dPjCQwRpomt44NKCNErn5X71L/F/2ipr5VBFbkCBfHpP0Z9Xlr5fg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797329097;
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
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Reason;
	bh=0/tQPV4eMBVMG2rD9qnXxrQQUZ/DtrEXw2mE6TxZi6s=;
	b=GiOhVpRtVg3taL08BcYW1286kZIEM6CA943H+FgXSAiMF3ceDGP0RVldGIvtjYb3hR98
	 wQfXuti2hFplB6lYr5oMwaov9K/Pdcfnlw3k2UteDMMyrmAc9j5yO0hrMz15dRWYJXTMH
	 D9inoMvdUpzgz1Jp4yprrbWQZIFRmQ/Vprbij201tOvWUKnma+qXAiNwJ9fKirpA/tbdZ
	 T8rq6Nbh4DYW8TzOH/jNYmErt/jmDq+qWn6tlFqORJZtnVWpADJB4xkj8W9M7OwiRyufU
	 7ySSUzIPx8BYGexkFQNqyKuHM2qeYWYrARyVnxc7wiXjZhzOlKOLk/z4HqEQsT9nI7Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=opensource.cirrus.com;
	spf=pass smtp.mailfrom=opensource.cirrus.com;
	dkim=pass header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=DI0O4cG8;
	dkim=pass header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=UGO+NUna;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.152.168
Received: from mx0b-001ae601.pphosted.com (mx0b-001ae601.pphosted.com [67.231.152.168])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67488606A322;
	Tue, 15 Dec 2026 10:04:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67488606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=DI0O4cG8;
	dkim=pass (1024-bit key, unprotected) header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=UGO+NUna
Received: from pps.filterd (m0077474.ppops.net [127.0.0.1])
	by mx0b-001ae601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF74FUg2657055;
	Tue, 15 Dec 2026 04:04:35 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cirrus.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=PODMain02222019; bh=0/tQPV4eMBVMG2rD9q
	nXxrQQUZ/DtrEXw2mE6TxZi6s=; b=DI0O4cG8C9uZKnWJtB5+MhHt4KhPWmIblA
	AON/dwaug2Ds2Yjw1am9jv4mb6AlpLn8mSixSswVi3AlBFnwgtaSaxwhrWAJRhSY
	BrExPk+0/pQKInlBmZphAHKhjFWIFa867IGSbZI0npdBB9eXSrXvhN36tBa3Mw44
	/rEj5l3tVLa+/dUrGO/59mmDTig1w0WLH4JpT4/lFNBYZz33OynwEPOHbiFMMpNn
	DhdQg5aavZJPTdKfhMm8xNRXZDvuP6rixB5lPAPpncVeYl7nzqdhEv3MSuw8SlbW
	cjjOIY2GLW/6FPiVD6JIFCyWMdnR5hlPtkPnNuB1bqu0T9Or+ycw==
Received: from ph0pr06cu001.outbound.protection.outlook.com (mail-westus3azon11021136.outbound.protection.outlook.com [40.107.208.136])
	by mx0b-001ae601.pphosted.com (PPS) with ESMTPS id 4jhn5j33t5-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 04:04:35 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=JOjL5PKlOXFJOmpH089CC/90Ek8/iQ8DGBTlKlND644p/bOmRAllhFe4gkaPgopiKSU46CJo6aJDFfaaE4OpxT9Fx09PRgXE9bNMqI02DU2sL151XtmaUyBTBZcl3B/trfWERoTdwGL+O3jleoJysFZHWMNueMZQZtxYjB1Xr8sdkH1owzgLL8VTQX5s9hTfyagvWd7l6afCQ1PkOi652Q8zbxRK6YGmdCNwmTpnz3Qls1ymAFZUIeIFub808QwDifKPw7TdvIUaALJisRQ2ixPwQeKt/UwIH9hb5URxSjBi88PbTp3mo2cK5cJrBeJdqAC/3YFgWnHh0PmJvAQhRw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0/tQPV4eMBVMG2rD9qnXxrQQUZ/DtrEXw2mE6TxZi6s=;
 b=MbzknhjX6CzY6ZuzQXERL25wXTaQ5E0xYifhyZh+itKPahLZc4cNrVwE3KElkGyfphFGIipLbz5g3h/BANMLp0lHrtY2chzro2g1nDQYfIbKsnC+GHfMLchBvNa+K8vHx4sOTGqIGUofJcypr3zrh1v44Py7rCKcl1CHC/2UHT5tEIefO5NC6D8bQ60pNWTzBnqegDHl61WM5RdKPGbaCVAZokT4XZ9qAs1pSbb6DhM5WNJ3yKLge/L5AbwFF9DyI/Wa0vxLmNNocBQVtzgoRLgel4uzd4FrwUbmyFIkyfh5PZw2WHCq+Z6wsnpSCOjgTGE3QNr/2mOVOdI06ogWqg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=softfail (sender ip
 is 84.19.233.75) smtp.rcpttodomain=gmail.com
 smtp.mailfrom=opensource.cirrus.com; dmarc=fail (p=reject sp=reject pct=100)
 action=oreject header.from=opensource.cirrus.com; dkim=none (message not
 signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=cirrus4.onmicrosoft.com; s=selector2-cirrus4-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=0/tQPV4eMBVMG2rD9qnXxrQQUZ/DtrEXw2mE6TxZi6s=;
 b=UGO+NUnaEou6WEU9z38/ehsPmPlgibyPIh9XDKmmCTBSxtBOMFd27GQ23bS18jaaPmIdMh5VOqfn2fJQyVVQcq2z0rValy4J4+3V/DK/THHbJnMioHLDCKPmP+AFV+kClW4rBwEUqv4N4E1mesvJv2B4rmUyghQIXxSU01B9uKw=
Received: from DS7PR05CA0060.namprd05.prod.outlook.com (2603:10b6:8:2f::13) by
 SN7PR19MB6567.namprd19.prod.outlook.com (2603:10b6:806:26d::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Tue, 15 Dec
 2026 10:04:31 +0000
Received: from DS1PEPF0005344C.namprd04.prod.outlook.com
 (2603:10b6:8:2f:cafe::83) by DS7PR05CA0060.outlook.office365.com
 (2603:10b6:8:2f::13) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.2 via Frontend Transport; Tue, 15
 Dec 2026 10:04:30 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=softfail (sender
 IP is 84.19.233.75) smtp.mailfrom=opensource.cirrus.com; dkim=none (message
 not signed) header.d=none;dmarc=fail action=oreject
 header.from=opensource.cirrus.com;
Received-SPF: SoftFail (protection.outlook.com: domain of transitioning
 opensource.cirrus.com discourages use of 84.19.233.75 as permitted sender)
Received: from edirelay1.ad.cirrus.com (84.19.233.75) by
 DS1PEPF0005344C.mail.protection.outlook.com (10.167.23.228) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.6
 via Frontend Transport; Tue, 15 Dec 2026 10:04:28 +0000
Received: from ediswmail9.ad.cirrus.com (ediswmail9.ad.cirrus.com [198.61.86.93])
	by edirelay1.ad.cirrus.com (Postfix) with ESMTPS id 761F0406554;
	Tue, 15 Dec 2026 10:04:27 +0000 (UTC)
Received: from opensource.cirrus.com (ediswmail9.ad.cirrus.com [198.61.86.93])
	by ediswmail9.ad.cirrus.com (Postfix) with ESMTPSA id 571AD82026C;
	Tue, 15 Dec 2026 10:04:27 +0000 (UTC)
Date: Tue, 15 Dec 2026 10:04:26 +0000
From: Charles Keepax <ckeepax@opensource.cirrus.com>
To: Niranjan H Y <niranjan.hy@ti.com>
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org,
        broonie@kernel.org, lgirdwood@gmail.com, perex@perex.cz,
        tiwai@suse.com, cezary.rojewski@intel.com,
        peter.ujfalusi@linux.intel.com, yung-chuan.liao@linux.intel.com,
        kai.vehmanen@linux.intel.com, pierre-louis.bossart@linux.dev,
        baojun.xu@ti.com, shenghao-ding@ti.com, sandeepk@ti.com,
        v-hampiholi@ti.com
Subject: Re: [PATCH v1] ASoC: sdca: enforce platform_max in q78_write
Message-ID: <ayEQqo/ahpEEOAqL@opensource.cirrus.com>
References: <20261215091530.4750-1-niranjan.hy@ti.com>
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
In-Reply-To: <20261215091530.4750-1-niranjan.hy@ti.com>
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS1PEPF0005344C:EE_|SN7PR19MB6567:EE_
X-MS-Office365-Filtering-Correlation-Id: 6906b41c-f7b3-4fae-2b85-08df5a92cea9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|61400799027|36860700016|23010399003|376014|7416014|11063799006|56012099006|16102099003|22082099003|18002099003|261026121527099003|261026140227099003|261022105027099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	yrnzS2eRkeccnW3d4d+I97+Qcxj+/v5DFKSwe5B2y69j372THbz4OLPZd8tOzN+EITII68xppdtvxb5vYtnSvGb2sgjBTzS6ZbeGk8RI8NjkluK/g9xRLRqr9u9+RXPi97QVCQF4HiWCxb8ZW9yJzmj7+LlQuEq7/4gz3/XpOrCTZ7Y+PTBiR5yRdkgK4JUav3k6ft0dSCXnC+ixoLCJ8i504nVM/Ec74/iZocXJoLBaUR8ncA04/2VKgrS3fO9U7x7Bv4GHKdIQI8I9ho6QC4svTwPhpYFsND6Rf+yRHY/bD7ZHCyQSzavhPMss7CmUZSfpQNlh6QpemhtHsecBSCjdvQEsVQgByozOrHRVMFME2GmyZxwCFCTfV/qVnG5ynmkMA9tLJd4UMfnTx33cNjCnKxHN+MQcEh9gdT67c2YXgyU7hPS/hN+PvnnyftI0/Utb8VNRYyZiZH8h8y554FglXE8w6EwuwVWA287tc44uRUnY6x2lNSmQd9/87Jr7RrUceALJTqTheERDyieFCoCwzLx+RfQJWL35CCj3rFRqgLKUQO2Xxx13gONiG5It0cGR8Bk31giuiJSQtSugDej+yQVBcUaV6PMC5HUOV90ecJfq1c4/6DX/NuQRMYOTQllE6xI/kx3yQoOO81T8UnBVFNHUP0RgCmPzgJdcXs9xXyEB1mPbyf+du0o0bAicnWf7yrE1GmiY6Afx9wb6Cg==
X-Forefront-Antispam-Report:
	CIP:84.19.233.75;CTRY:GB;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:edirelay1.ad.cirrus.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(82310400026)(61400799027)(36860700016)(23010399003)(376014)(7416014)(11063799006)(56012099006)(16102099003)(22082099003)(18002099003)(261026121527099003)(261026140227099003)(261022105027099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	q7izuYz8fa21eDFiU5rnZzDQ4FZajPTN8C4QjQfqrDeB1fZPIABuodcJkDZ7JLdwiQDM/eB8T5fgIl73gK/m6NoV8wXzBoQNsqOngDwOYHwz34eWIUGLDn0TE5XmcJeEjH/xGGlgVzafw+CD6CNqJfQrBHQV7sk+4/i9pWp8Yp4gK7y1nyF6UrOy+dF2G2Kn2Ge7ZDQez4poRWExLSr8EswrvUT/nhkJXAVMsjnw67qq2CAWeSeQWOC2oVQVFT/HPqsATz5x1U+G0+3+6KtliYxxyyVoMuwDIdt8ZkPkvNB4QeO/dfwuf9hmUNJZtVnan0QH8cNR6gO9cIHwh2rE+5bwksyke5qweG6tlc/zONRQKvq+XuDjll9FTG+8Uq5FY3NLgMXzZ3iPzKH0gHpHfYzBJhi/8YvxlXJsNlKhlACr4bWuvKMCh+Xt9U+462+9
X-Exchange-RoutingPolicyChecked:
	PwTJEvXZpqHA+7Ui2YbnydhtaOdEhCeFwk+bqoGnLPkBrbuU4vKxPcqAgcvpV/CXXVA3VGZJ4P3BrHGtnMwGSRuUt7zBQw/JfGmq1UO//2mU8O8XwFSDDQ+hLnWJK1+yHXFugXP4DUpyNrva8vrgcGS3wzGiUXClltHwCGdNPMVz2r5tFuwnqN+nmeD6cq+ncHSUG1MrrJSTUeoh3PRH/fIY7sGZF0ZTQnXIqUIG+5J8DWB2H08eWe1t8TlzwDBeF4mjP9AB84ET6rryvkmFcLq+DmkiNyFisq13WlUDUVeWfhcMb+AuL2KseGUj8ryjxRPmr6UaExFCZi1zN+kcVg==
X-OriginatorOrg: opensource.cirrus.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 10:04:28.6395
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 6906b41c-f7b3-4fae-2b85-08df5a92cea9
X-MS-Exchange-CrossTenant-Id: bec09025-e5bc-40d1-a355-8e955c307de8
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=bec09025-e5bc-40d1-a355-8e955c307de8;Ip=[84.19.233.75];Helo=[edirelay1.ad.cirrus.com]
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TreatMessagesAsInternal-DS1PEPF0005344C.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR19MB6567
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzOSBTYWx0ZWRfXwARlopxbER/c
 5wvlXksz/B8OxNH1FJeRsMn6OWtdBCuXtPNN9xgBnnjLiXWOCOLmxYLbbj0nAoP+d7kbKSJrSGy
 Mi8DO70YSuA35iAji1G5UtGjpiuuh3Y=
X-Authority-Analysis: v=2.4 cv=eYmo7LEH c=1 sm=1 tr=0 ts=6b2110b3 cx=c_pps
 a=peeJaRLe+dxo5n1sA3bZUg==:117 a=h1hSm8JtM9GN1ddwPAif2w==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=RWc_ulEos4gA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=iX4cTi3TZMoOKdANLEfx:22 a=KfkQE9S9VqCBgivYGm0O:22
 a=sozttTNsAAAA:8 a=w1d2syhTAAAA:8 a=CKhA2-7WWe0xe08kmPsA:9 a=CjuIK1q_8ugA:10
X-Proofpoint-GUID: gG7kXT4lIfcjUwAKYLPQHtH6kuT4A7Cs
X-Proofpoint-ORIG-GUID: gG7kXT4lIfcjUwAKYLPQHtH6kuT4A7Cs
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzOSBTYWx0ZWRfX3l+cIcc2oYzw
 gSF+pijtKztDinvIC7ju8D/M68gyaPlAbe4HMufPN3SztHZ4YkGGd5I3cW1d2+cAEG6tY7MFfc+
 /2ED6+5dVb6Y8RO7IzMrYVn4CGVV93ZcSv7UYz3O7QmQFs7EYe1GXx8tns9WeiHScdR2VI+o0Pt
 4ocaHAJNzkkOehkiJErfBfKmZ4o17oQdoQWW93DB89K0LzdxlYIubrJYZ8dkDGIUIUKsO9Kr74H
 S65ELca6gNl83uaMZP3/NAA+ml8VNFJVY2/xW+GofUU88PG7+SVU//ZdrO0Bs9MZyDp0Q9UDSys
 5Epg41D8kQQ3CroYPm2s2otY5vg5tnRFhnkr5bR8BXh4LQSlKrYNl4H17m0oGL3Agnm4ouls7Bl
 EPLIWvesEl3hx1QR27QCaAZux2BXVrmVeRi8CR7/L2qAPomTOp3yIDKzJ8X4o5yH6oyyiOFqPIt
 f2wDnLbqnhPIfGKRMlA==
X-Proofpoint-Spam-Reason: safe

On Tue, Dec 15, 2026 at 02:45:30PM +0530, Niranjan H Y wrote:
> q78_write() validates mixer writes against the full hardware range
> (mc->max - mc->min) but never checks mc->platform_max, so a
> machine-driver cap set via snd_soc_limit_volume() can be bypassed
> if raw ioctl is used skipping the .info callbacks. So add this
> check to return error.
> Add the same guard that soc_mixer_valid_ctl() already applies in
> snd_soc_put_volsw() - platform_max == 0 means not set, skip
> the check so there is no behaviour change for controls that do not
> use snd_soc_limit_volume()
> 
> Signed-off-by: Niranjan H Y <niranjan.hy@ti.com>
> ---

Reviewed-by: Charles Keepax <ckeepax@opensource.cirrus.com>

Thanks,
Charles
