Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.152.168
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796208296;
	b=Al6czN7jVEi5uYCYoRWHu6ppxZGveZVfDtyduZekvPvUfk6N+3UtW5no3dnnGJv+Luek
	 R6aoLugoFWEbnVAGWeLaJWprn5JyyyfLRnqrBTt6uN+VQT26BSFkJ1vVVOJ+futDJHsNn
	 mJRqW/+RIZYCd2mE2C9h03rvbX9ega6dleMatEdrhTwQuc2KMBD2jt+WveMqYFRgyXArM
	 P5Ko25Yo0xyaylQCdOvzB0+5mDOUaHTLDdQq/v3zzPq/4QEro3cjbGSfZaz3M3MXAty07
	 venMK2g/Xg8hssOhAKdQSTBzRSjsekiovDhaImr4N3nFiABSDV3bFPQOeT9H889mPaQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796208296;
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
	bh=+/WMBFZKIkl21m1XaCeISKoO3cSnuRMdnoABs1AbLj8=;
	b=jMBf0/ASqHZrVOIyUwYynL9QFjEMx9kvGolIqHEynhgZBazn4qz8nIqjRQabzQKp70wm
	 glP/ewbaHjdNpBkaCndHI11zV9JWBGmIXK1pmxeHYhqohaGezSGcD+xw2jW54N0+1KkGB
	 vPCc1i6ECUIi5jFadrxDrkXka6YLENdET147zITqGlGDC3m/3ZrFKhen2qnGRGBlI3s5R
	 n7glSRMiXmtV2F3X5r+EXr+hKEIqrwhpYzpJuGqnzV7QSV0SjmDwTB1lACvgDuj60Vw6E
	 NhZjPeKooF1l/lj0ZUxS150C0vWi5C2q6X1b3s1XNybfK3GyfeG0Sc5NeQZ1zmt8rpw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=opensource.cirrus.com;
	spf=pass smtp.mailfrom=opensource.cirrus.com;
	dkim=pass header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=asyhgpYD;
	dkim=pass header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=zxWoZpVY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.152.168
Received: from mx0b-001ae601.pphosted.com (mx0b-001ae601.pphosted.com [67.231.152.168])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 956AD606A330
	for <linux-sound@vger.kernel.org>; Wed,  2 Dec 2026 10:44:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 956AD606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=asyhgpYD;
	dkim=pass (1024-bit key) header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=zxWoZpVY
Received: from pps.filterd (m0077474.ppops.net [127.0.0.1])
	by mx0b-001ae601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B29C5jW151092;
	Wed, 2 Dec 2026 04:44:28 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cirrus.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=PODMain02222019; bh=+/WMBFZKIkl21m1XaC
	eISKoO3cSnuRMdnoABs1AbLj8=; b=asyhgpYD3ob4nwCLqRu0NGyQiRViyyqa4H
	hcydN7lJ3Sl2BkcrqYoEuJljsvof9oo37BJMZATFpCEoMvAzFXetuJ7SwpPPFPFD
	4fpMmvYh7HigERMyIggZNlWdIFgl/oYXuUOUsfivOife8kiNAocyM2evYI8vQ4SK
	fbdoNbumWz+AAs499b3tChLBCClAKhxiNc6l+/vnt76ycn9IbKsycjB46YiKPUn9
	gfxWhW4+4vkFqnb2G5aziw4v7L7YagZeRM8LitTQewxtHkb1FzQpX43un3A20ciw
	hPkdQMzVfLRUCsgTyaDTDi+apm+RV5T9/S49ciIjzf3evXgW9RdQ==
Received: from byapr05cu005.outbound.protection.outlook.com (mail-westusazon11020104.outbound.protection.outlook.com [52.101.85.104])
	by mx0b-001ae601.pphosted.com (PPS) with ESMTPS id 4ja81fgpa6-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 02 Dec 2026 04:44:28 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=tDhvCO6x98/u/usJIyIG0goqcZgAZyzm/qmoDnw8jog69CpgXMkUEybsCpzC31mMYTkDMOPM2Y3zEIBs7IgkQq2P20+D1M+L5uMd+/qLqAg9I8IQJFC4idQrOY0f5fkupAcfwqIY0iGGPocvFAkkHbKZ6/PJadivEfbDeUW7N4oYwNmw4tUh/itoxCclPV5tdRou6b2jtIF8TIVC0M83nTbez2Y1J5HTR+xlLsZHkYIBB5RMgadY1ciiaQaOKqNCcodQJuhdfzizw4WuyF3LL4aQsb9zXpcCspGDOZ1tnwnMjrCMulJ3G1A2f8Tj8viaz0XhlPPt6uI/ArFnh5FkXA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+/WMBFZKIkl21m1XaCeISKoO3cSnuRMdnoABs1AbLj8=;
 b=RmeT5hMPTfWJDHeTPAwJMkxpdnZqEiwalR6Ha6uiNbSTDyr3VBhKPXqIhPpJbvvyFWTUSzYlciloI0ZpIts6DIgFGZPxD7IAKh5wanU3Bi8w/SGOyBxfy7EAZ/DJyylcT3GbQKpRjrW9i2VzmUkCczUh6wVZQ8HdjNVbFZqFvO7IyvEUCAYNdEhhHTj1O4IpHHTeQ5nQhR9Ntx9vm8xb+XZi/FOfX4um7VF212svvSZ2dZro3xH9VBGDUezxf+pQLVwQY24Kq8zVAImP/FtJGKSQ4NAF9IZKlUKWaqUls3yHsHaN+k3flMrk8inXYu+OvjCLLNJULKi8yUeLq73wFQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=softfail (sender ip
 is 84.19.233.75) smtp.rcpttodomain=cirrus.com
 smtp.mailfrom=opensource.cirrus.com; dmarc=fail (p=reject sp=reject pct=100)
 action=oreject header.from=opensource.cirrus.com; dkim=none (message not
 signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=cirrus4.onmicrosoft.com; s=selector2-cirrus4-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=+/WMBFZKIkl21m1XaCeISKoO3cSnuRMdnoABs1AbLj8=;
 b=zxWoZpVYp8a3Co4vrVGsnCfbMdPDgjmQ+yUqDJMGWhUAm3AQGSGJzoau2U3XZUB6r43LfViNlf07njDoVYU/FSa3cHykrJ7psrKLPKdimAwQpiwBf8wbX7Cx8PjpMTsaZqkqu7yBRVSRnOjWi16Uq88nv31f0wnHzccNzBQHtOY=
Received: from PH3PEPF000040A3.namprd05.prod.outlook.com (2603:10b6:518:1::57)
 by DS7PR19MB6397.namprd19.prod.outlook.com (2603:10b6:8:96::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.9; Wed, 2 Dec 2026
 10:44:16 +0000
Received: from PH2PEPF00048912.namprd05.prod.outlook.com
 (2a01:111:f403:c95d::3) by PH3PEPF000040A3.outlook.office365.com
 (2603:1036:903:49::3) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.5 via Frontend Transport; Wed, 2
 Dec 2026 10:44:16 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=softfail (sender
 IP is 84.19.233.75) smtp.mailfrom=opensource.cirrus.com; dkim=none (message
 not signed) header.d=none;dmarc=fail action=oreject
 header.from=opensource.cirrus.com;
Received-SPF: SoftFail (protection.outlook.com: domain of transitioning
 opensource.cirrus.com discourages use of 84.19.233.75 as permitted sender)
Received: from edirelay1.ad.cirrus.com (84.19.233.75) by
 PH2PEPF00048912.mail.protection.outlook.com (10.167.243.68) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.5
 via Frontend Transport; Wed, 2 Dec 2026 10:44:15 +0000
Received: from ediswmail9.ad.cirrus.com (ediswmail9.ad.cirrus.com [198.61.86.93])
	by edirelay1.ad.cirrus.com (Postfix) with ESMTPS id 8D717406540;
	Wed,  2 Dec 2026 10:44:13 +0000 (UTC)
Received: from opensource.cirrus.com (ediswmail9.ad.cirrus.com [198.61.86.93])
	by ediswmail9.ad.cirrus.com (Postfix) with ESMTPSA id 7DB6882024C;
	Wed,  2 Dec 2026 10:44:13 +0000 (UTC)
Date: Wed, 2 Dec 2026 10:44:12 +0000
From: Charles Keepax <ckeepax@opensource.cirrus.com>
To: arina.kharlamova@mbzuai.ac.ae
Cc: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
        Mark Brown <broonie@opensource.wolfsonmicro.com>,
        patches@opensource.cirrus.com, linux-sound@vger.kernel.org
Subject: Re: [PATCH] ASoC: wm8993: Fix unbalanced regulator disables on remove
Message-ID: <aw/2fO2TU2vLQcbR@opensource.cirrus.com>
References: <20261201-s2p-d101-v1-1-84a6b2587e74@mbzuai.ac.ae>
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
In-Reply-To: <20261201-s2p-d101-v1-1-84a6b2587e74@mbzuai.ac.ae>
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH2PEPF00048912:EE_|DS7PR19MB6397:EE_
X-MS-Office365-Filtering-Correlation-Id: 123941ec-692a-4594-2c80-08df506135da
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|61400799027|376014|23010399003|36860700016|22082099003|16102099003|18002099003|6133799003|10067099003|261026140227099003|261028144727099003|261022075727099003|261102123227099003|261021121427099003|261022105027099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	L8QL8BYDE7kcT52OKxNxWFQBIbpWgUT0Ayn21ZnFxouC/oSch17Pdg5A/YD/9lz0dUMVnIQNscNVAs17GFYq37Ggw/0ivHMzyzhQtczdq4K1tMeBaS9CAiHdGA0P88/13o5o2GHFaI55vEljYuktyuAKEYyt0+MTN1BeIjDUR72bjaL97V7OG/d9y5E4TmtPOZ+1dJYzGI0cT3Gw5AAZaW4smgQpZNYD6SuXXKD9EzJqlpDPDYxrdYPkvLRJCrO40MdML1tEzATWUR9lgwdvkXxoGCy3nIM/puKzoxQNBsWDxt4kl1Q0SLTnF5u+bupUzJatR7zUyJGMpz1aPRTL/FrXR+Jcxdw9jSJKyA2BopVibvxu3AlOKSj+UtAnEgOOGnp0Fdo5MkDgQ0VxTZY5I53WDkRvzQeFhbrbRYVerAYvm3LzZGY9g6fRr16eoblkwliVi2XDy/pSQIwJsMJUpUoXCL6+FfHxYrEeIVllPTsWRgQjyBbnQ9BpXzVi7Z1qmS04imOP4OH9vlWdru4Ed5j46ZNTPL8pbLjPHyljKKLul4YY01WG4zgCsBdFbw4BgVLn34Rjks+7F9K32FHzF+HkatSjoumt2KQzpDOTOn1C5c5nAElR6HhNn2dJLZSIR0qqXknEI5AXTcv/XkZzQ6dB5tHCS6V6RG6ZcSJKq27/GxvwmXXJ4/MFjwIpIa+N+QHDTaLxHe6PxLZX3i6yRA==
X-Forefront-Antispam-Report:
	CIP:84.19.233.75;CTRY:GB;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:edirelay1.ad.cirrus.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(61400799027)(376014)(23010399003)(36860700016)(22082099003)(16102099003)(18002099003)(6133799003)(10067099003)(261026140227099003)(261028144727099003)(261022075727099003)(261102123227099003)(261021121427099003)(261022105027099003)(11063799006)(56012099006);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	qXQQnG8B0Sja7e4n2XUIpOQoyh7eSewH9+Os/55de7SjpRMxrg3EIV3d1vMqU6JR8K9ubazPqPTSqorPkM3b+IWVMLIcdC/tfL/UkFR0d/CKGnX9itX5nRvQF78gVmbOs7Guidv2wAti9Qgf2HTaNglgmHemKtAmxE9FaBM3N/aDfBVxFmZw/VVVpIgiwpy1RmWrodBy5mRqshLJzJlBYm6j/bS+NL4q7COYUmxrh1HPBpjhvk4ARShoV0SLEE1ESiPUtDB8kw+897TaUrakO4UCZOaoYOfyDsqcA8dzm8V0bSyNDa3N4oRTsXYjCIoliEOfWKE1kcWCsAe6+X0vjSqp1U3EuGqIn5EcL9w4VXgzIeeyajqvJaEbBQO9hpOY2+W6MalHWws45Q1/laeyqAOdaMlIyTHJG8Yl0ZKGN2lF4Sj31alAqvVvM/fbL5VW
X-Exchange-RoutingPolicyChecked:
	atJWDZq9ABHjhnGKsewX7h2Rz5SgG1d62l4a8TdQ5FG+Ygfl7NITViE1YKLBfUxFoyYm5k4CLxbllf1Lq2d9x/TOYoTruvHT2/sL+R9xWoFwjQuJcJsGJjNhcNc2+8uN/sRkwvkN7vmrGw08bdEQCDQqnOCLGeIDWxnRz6DBkPuCvlfKUWXwqHDxMoNPibQEaKh4rnPgu8aR2S7dxvKLbvIHKlfh7IMWkPfAKDndYDWxbYX3yktxOaU92akXBZlheAE2YPjuCa09lzaRUYwnO4t7AXX3G6PovUaHlFqshpBMw2bzhNJsD4gNxYyN7sxkviOmZV+D0o3OQPqTQP4wOg==
X-OriginatorOrg: opensource.cirrus.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 10:44:15.2394
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 123941ec-692a-4594-2c80-08df506135da
X-MS-Exchange-CrossTenant-Id: bec09025-e5bc-40d1-a355-8e955c307de8
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=bec09025-e5bc-40d1-a355-8e955c307de8;Ip=[84.19.233.75];Helo=[edirelay1.ad.cirrus.com]
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TreatMessagesAsInternal-PH2PEPF00048912.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR19MB6397
X-Proofpoint-GUID: JTxObPrzCKyDONfNIb2Q1cr2KaByE_hL
X-Proofpoint-ORIG-GUID: JTxObPrzCKyDONfNIb2Q1cr2KaByE_hL
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA0MiBTYWx0ZWRfX5iawJHuDcr3I
 Bii8Xo4iK3IuB0zrxHZ9Ppl/p3VT06uoCi3TTj9FQ/xGUru9gEQ8HalBYVFM0kNtB5ALINCH8rO
 wikAqkacHEH8dgYWRD5qe7d8dsOUZSY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA0MiBTYWx0ZWRfX3f8ctEl4TOR5
 1UNPY9s3Wbb7Tzwg3yEFqd1JiBxUot1e4Lf+bur+57dqoSGBMlvHIRsgvQ/eQBacB0rkAnx7NPq
 WrQEPZBFtSUaFdMnXb3SRW1gWF7r57CIOSXOUqjPPcgOse798HtT0tW6zoY7HKESj93aQc+ZvfP
 x8lRTfPkEC0eTfaDzlQzW/qLDFwMKALCpOA8xXAX8xw13W/MVSkWmxv7k12GadGyEdecAAHCiim
 hhGdgQzOD9zeHiT9igNCiwLfrg1tqcD2MhtBWGNNApW6MISTUwFBBf7KPKuN4nVZoa8I/04qRZ9
 iLYzx3oVdvbq5QkrVSXEg8Z5t64cjcA+my05BnZzwteQocFJ3wIKVQGBcOiUd46CXWGo+IPpvZd
 ny+7uwUOS3Iu1DRVGYKNFoOxV8DClmJvsMFDxUvPVXMdKnqbgJFVWEavS2JjYQ4QqFJvulQzFAk
 XXePjExT16CO+VlZXkQ==
X-Authority-Analysis: v=2.4 cv=S7xMU4sP c=1 sm=1 tr=0 ts=6b0ff68c cx=c_pps
 a=YeUnXQYOh0peJx5dC52sgg==:117 a=h1hSm8JtM9GN1ddwPAif2w==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10 a=RWc_ulEos4gA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=iX4cTi3TZMoOKdANLEfx:22 a=KfkQE9S9VqCBgivYGm0O:22
 a=w1d2syhTAAAA:8 a=EEu_sSXbPkZNoOiNGmUA:9 a=CjuIK1q_8ugA:10
X-Proofpoint-Spam-Reason: safe

On Tue, Dec 01, 2026 at 02:57:10AM +0400, Arina Kharlamova via B4 Relay wrote:
> From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
> 
> The supplies are enabled during probe only to identify and reset the
> device, and disabled again before the component is registered. After
> that they are owned by wm8993_set_bias_level(), which enables them on
> the OFF to STANDBY transition and disables them again in OFF.
> 
> wm8993_i2c_remove() still calls regulator_bulk_disable() on top of
> this. With no card bound the supplies are already off, so the regulator
> core warns about unbalanced disables on every unbind. With a card bound
> and the codec in STANDBY it cuts the supplies while the component is
> still registered, and the later OFF transition, run when devres
> unregisters the component, then warns. The error path after a failed
> component registration disables them a second time in the same way.
> 
> Drop the disable from remove() and from that error path.
> 
> Fixes: bfea3abb804f ("ASoC: Move WM8993 resource acquisition and device reset to bus probe")
> Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
> ---

Reviewed-by: Charles Keepax <ckeepax@opensource.cirrus.com>

Thanks,
Charles
