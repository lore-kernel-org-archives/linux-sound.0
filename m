Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.149.25
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797007187;
	b=SEpUSsKt1UPOyStnGokmaNCT4+5jJvdanmNgQAV7NMiVWrK926dy+W0cH7zF9N+UVRPI
	 /Ezsw38VyfXvfSLGUMCjtap/eFvIVop+PsSUj69DdDbe1+kEsCRJga0SVy339dZ967wsE
	 CIhxgZuF8YExEvAqFzG1oYRvmU1KfpAOIIsrtyyOvMgZUaG7hcZFt4AL8qA6nZeI54Qp3
	 oyurJCPJaEVdo84wK7RbBKpD/NpSA38TmlHKgvxrw591gVQJ5pl2kqun5Fa4ylpdjXH+N
	 O3X+znLrZ4wF6naeZUeWH/884EJ/2vVZFtupDKfhdr5LR8x445i1KqPEWJDjv8mDLUw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007187;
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
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Reason;
	bh=V89NqLmqhS/Fy8AIxsmCBjjKtk/mPUaExlfViERJOvE=;
	b=iIlZ46bA3xjMrpCB7vjDVucqy3aucXG+/hQ7uCSvN6MRtedzQNVjCsg5drkg3qEU1Smk
	 hfR6bGfV53LHvcE8k4wuhOxaVSC8WEQAdvSB1x1mCfmEkXjZl0fXJGvNtZPpHBGEt71bU
	 KW2f3T/GStsaria+/Lhfjac3zzVx3wfGKn2+oFlg8c9sAJOa1ybRUp0rn12XI/N8TfKMT
	 0JUJXj/6kPY0xNFBD27QLggqh8qH4tXrkZaeVRW2Y2Pl/+BGSdNMq0Gfo9W3RtG8Q64Ye
	 JTB1zMCYP4S0jaLiZLKdgV6PQYsJo/7Br9ZqdUmPYDVNsvpxV9uu+LfxzrXaU+o91Ig==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=opensource.cirrus.com;
	spf=pass smtp.mailfrom=opensource.cirrus.com;
	dkim=pass header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=BRAFf5wP;
	dkim=pass header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=QbalDsBw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.149.25
Received: from mx0b-001ae601.pphosted.com (mx0a-001ae601.pphosted.com [67.231.149.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF48D606A327;
	Fri, 11 Dec 2026 16:39:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF48D606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=BRAFf5wP;
	dkim=pass (1024-bit key) header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=QbalDsBw
Received: from pps.filterd (m0077473.ppops.net [127.0.0.1])
	by mx0a-001ae601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBFCaWp1248406;
	Fri, 11 Dec 2026 10:39:24 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cirrus.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=PODMain02222019; bh=V89NqLmqhS/Fy8AIxs
	mCBjjKtk/mPUaExlfViERJOvE=; b=BRAFf5wPOadC/p9HO9Ue7NMIwVcbujdbiH
	JMD78ymjOVSePJ3UqWqzxly/L1+KaTDmX3DLqwnHBMjGk2n5SAv9nMME+6VClBGr
	SOaDLNEsIMKl8L/59aHczKORgoTKhee24NT58daFT6Su9VkkDIxyaksEw05F+F7T
	I9QvKUGamj6vV0eMKHNscU2qWkYrYHo4yYwm9rpgorolCynElAVmzy8PU60iPOy6
	2O49AvoUBAspeTuC5iPc0kj7GP8XHcR8WIcY+0uMCRQ++KRRaoIw5TSDVj6wlztx
	By+vNLgZJ7VPa6g6iGEIkMqwLuKRnn9eZhdRodFLrSZ0CW+WCDyw==
Received: from dm1pr04cu001.outbound.protection.outlook.com (mail-centralusazon11020088.outbound.protection.outlook.com [52.101.61.88])
	by mx0a-001ae601.pphosted.com (PPS) with ESMTPS id 4jg9a28ryt-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 11 Dec 2026 10:39:23 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=tcLDtGPM8x8QsGO0fsI2GnV9hCPN8RKSOzIr06E2kN0qiHfJ8jV7ZESWZBFk3f7n771WpflLySNBV95Xc9y5K/sayecZYQegfrrETw8N3axNfScj5LTc9M6BR1iL/0fvytYjgOnDg9hI47F3v+iPEi5K6VIJzQqhFHb4XaYfGcV/DJx5pO1qHvg/3N4R7tr4gHkePkhUTSMOd8rga0PN5C5HYtagiIgpDYAswrzf3LgCY1DdDtmfuYrXc8w7gSQrHD5/ajLnw7K10EMXiNK16RjB7vbktHSvWocFuXGE9jDqKu6SDdSBuiS5euCu1VYD9DejQmXrVBfD3dXVbbzhZg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=V89NqLmqhS/Fy8AIxsmCBjjKtk/mPUaExlfViERJOvE=;
 b=NItNLkAcH3rNL3eAvOfUAmeja7vQlyOjz5J41qhw7kCgemTIqkBKFpB9x+sv+M7FfXwMVmRvCACVHw+EQutNDh4T7txhLrQHozpybZg6tVAYHu2ptlm3DVaiaa1EeW6YoF+Jznuv3wuu0JxxR64Voegq8gwxTkbpaxGzk0YI1TNlN964pknGzvLTUbnu8/ggcFkYbVSNXwUOQifMaT/nTItnox9JNVoaufcJ8DU7Zffwz/yMn789a852YBoUzL7OiJR9GLtitzstdkvA6pzjLxhor4fw7m/T9U2B4bdOCJmsv0kLXsbNR8et7YjCY/FFNd7H6zl+8eUjCZf87SZmaQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=softfail (sender ip
 is 84.19.233.75) smtp.rcpttodomain=fqwqf.xyz
 smtp.mailfrom=opensource.cirrus.com; dmarc=fail (p=reject sp=reject pct=100)
 action=oreject header.from=opensource.cirrus.com; dkim=none (message not
 signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=cirrus4.onmicrosoft.com; s=selector2-cirrus4-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=V89NqLmqhS/Fy8AIxsmCBjjKtk/mPUaExlfViERJOvE=;
 b=QbalDsBw7+fox3ptCzHQ30zGAMWmSZPHY5d+TInrPBWlo2vZm/DN80TNFx4sR/HCtCK8aQUGiI4tW0gneqSaCn+E/2+V0Cmi0Kdhr8zZxxXkTYk1fA+UbC7tZRpV2462RlmC4lzQ4XKvDarn0lvixDycKyzA0NF7wB2B4Snq/UA=
Received: from PH7P220CA0021.NAMP220.PROD.OUTLOOK.COM (2603:10b6:510:326::32)
 by BL1PR19MB6035.namprd19.prod.outlook.com (2603:10b6:208:39e::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Fri, 11 Dec
 2026 16:39:20 +0000
Received: from PH1PEPF00062F2B.namprd03.prod.outlook.com
 (2603:10b6:510:326:cafe::33) by PH7P220CA0021.outlook.office365.com
 (2603:10b6:510:326::32) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Fri,
 11 Dec 2026 16:39:16 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=softfail (sender
 IP is 84.19.233.75) smtp.mailfrom=opensource.cirrus.com; dkim=none (message
 not signed) header.d=none;dmarc=fail action=oreject
 header.from=opensource.cirrus.com;
Received-SPF: SoftFail (protection.outlook.com: domain of transitioning
 opensource.cirrus.com discourages use of 84.19.233.75 as permitted sender)
Received: from edirelay1.ad.cirrus.com (84.19.233.75) by
 PH1PEPF00062F2B.mail.protection.outlook.com (10.167.243.132) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6
 via Frontend Transport; Fri, 11 Dec 2026 16:39:15 +0000
Received: from ediswmail9.ad.cirrus.com (ediswmail9.ad.cirrus.com [198.61.86.93])
	by edirelay1.ad.cirrus.com (Postfix) with ESMTPS id BA54E406554;
	Fri, 11 Dec 2026 16:39:14 +0000 (UTC)
Received: from opensource.cirrus.com (ediswmail9.ad.cirrus.com [198.61.86.93])
	by ediswmail9.ad.cirrus.com (Postfix) with ESMTPSA id A3DF2820273;
	Fri, 11 Dec 2026 16:39:14 +0000 (UTC)
Date: Fri, 11 Dec 2026 16:39:13 +0000
From: Charles Keepax <ckeepax@opensource.cirrus.com>
To: Jizhou Tong <fqwqf@fqwqf.xyz>
Cc: vkoul@kernel.org, yung-chuan.liao@linux.intel.com,
        pierre-louis.bossart@linux.dev, rf@opensource.cirrus.com,
        srini@kernel.org, linux-sound@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH] soundwire: protect the slave IRQ mapping during
 alert dispatch
Message-ID: <axwnMerG5qrAafTg@opensource.cirrus.com>
References: <010601a20218c3b5-523b454f-b8b0-4259-9b20-524c1d435465-000000@ap-northeast-1.amazonses.com>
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
In-Reply-To: <010601a20218c3b5-523b454f-b8b0-4259-9b20-524c1d435465-000000@ap-northeast-1.amazonses.com>
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH1PEPF00062F2B:EE_|BL1PR19MB6035:EE_
X-MS-Office365-Filtering-Correlation-Id: f4a7b3dd-efbe-4dad-d891-08df57a54bcc
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|36860700016|82310400026|376014|61400799027|11063799006|261009223027099003|13003099007|16102099003|18002099003|22082099003|261026140227099003|56012099006|10067099003|261028144727099003|261022105027099003|261026121527099003;
X-Microsoft-Antispam-Message-Info:
	nO4tY/cjydJyADH//AZgKj0zjWazpK8bWwTe9M6mK1IaL5pkXTzw5oJWM4MdhCQn3XEWPQbhjO0venZiJ9DN9UzXENbvlxgKWyJsojNsob+ARMkAUb9isazCOzFpznCQq6QnH/r2ZFQBkOJxavVWBjTaau1OoMKPj+DauerRPZh4NfMyBL+4fQRUbuqYv/pcf1i/FoxAAtuthOhnu9yx8c4IJKVEQWLe/uTBbuKaYxZ3G+aPR1azVP4KSQR3NtQLuqmtb/Yxxm5+18IMe6+DX4lyCzxA7rmghUJYZPfXSBXOTWxt6GmI3vJJY2+ZSkpRMmhHG3zjbTn0m3h8WwmUdZKBu7HJZMpWZTkViUefhVEwysaAH1oq83tDYbUtzNi6rbsJV8cDY5ik795BPNcn+6xaB34zHHo9onzYAbz//oIzMUd+QOKUtPTl2aLZ5ns2E0Fj0DTpOYmzLCG4wRCa9L5KyY0UbPX22mjZnm3AZzTAaZT3O46crKGfuUkWIKBXqN5V3xkuobbffs7nW4gXTuadpePpUOq1TBpPAX1N1Rnp5za87ga4dFUJZp8609i0b9NxR2RDjLLZzrYp2Uk4W8i9GxJq4WZNgvGrpovpqBkVX6OeMZH+c1wpK1pQR+O4sjgpvSoxbf2+snAbumuIBA==
X-Forefront-Antispam-Report:
	CIP:84.19.233.75;CTRY:GB;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:edirelay1.ad.cirrus.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(36860700016)(82310400026)(376014)(61400799027)(11063799006)(261009223027099003)(13003099007)(16102099003)(18002099003)(22082099003)(261026140227099003)(56012099006)(10067099003)(261028144727099003)(261022105027099003)(261026121527099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	/ElB4Tpnx6qhuBB8LYCDBAJshxfHoG8HPaQxO95dSrZYcYlquP4HsyTnWVDTTdIitOo5JxVxee2DX7+rIyZRzmTPIyX2qsbrDCJ2KQwLoJu5ITtjremeMDGmS84bOhUIIypT03s46W9b9tsUADTCnxewopDhKkcEYLjVLkBUgGViQLaXrTRAfG9KXeZjjPCIm6LkC282suqRx7MPS7HnWJRITovzarjy0AJ78M4Z9FW2aZg3f9/MW/OzGufkIEKOy4gZXZQdXZbjrSlre3QLZR24do1eHQZJlg7mCfzzn6n/LKlLBqyJI+cv+esX1UYBBddpTYK3awObrFkdWqJ0gCemQOEqw+EXoz9iKsTlMPJabgZSUZWnnkz1yPEdzx7oH+vAoj2uSDV3KjZAonut2oOaecx73K4ZYbHMGxE98EsyyEqGX2dVSc8L/EQvF7DY
X-Exchange-RoutingPolicyChecked:
	eQsCCrpv/UAgvsPbW7dzY29O9YXIKtpaGg0VbFFeuYoY5EE4zcK4fweKqK1QDbUomN6CAGajG10cEBPot7fcDqxnI0x6btSXO7PIUfeELPIuzSc6a60Jd826ua/Hoh86YdhoNbEK+gD2JT78sy+uR27hXOEWAJqadJTtNAF+r7NFaJgfz6mCi7olv+SwJYyqv+haXkDgYA/+6tRzVsatATyDrP+cq/DuMUt/saeMD4iTMgy2kCuQmy3OMYGSBm8GD2+v+rZupAc5W+ZxsqJvPE/MOpNp7Q6FaUrpxzdRf/Y6u52Gq+VkK6A7tzI+01QXLlByYKGVz3Sr2MleLe2CKQ==
X-OriginatorOrg: opensource.cirrus.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 16:39:15.9789
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: f4a7b3dd-efbe-4dad-d891-08df57a54bcc
X-MS-Exchange-CrossTenant-Id: bec09025-e5bc-40d1-a355-8e955c307de8
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=bec09025-e5bc-40d1-a355-8e955c307de8;Ip=[84.19.233.75];Helo=[edirelay1.ad.cirrus.com]
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TreatMessagesAsInternal-PH1PEPF00062F2B.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL1PR19MB6035
X-Authority-Analysis: v=2.4 cv=UbLE26SN c=1 sm=1 tr=0 ts=6b1c273c cx=c_pps
 a=ECKA1umnjb2sqYLVZ6fCWg==:117 a=h1hSm8JtM9GN1ddwPAif2w==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10 a=RWc_ulEos4gA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=iX4cTi3TZMoOKdANLEfx:22 a=Dj2-6B8FqX4mGL0U3gbX:22
 a=VwQbUJbxAAAA:8 a=w1d2syhTAAAA:8 a=zfNuECduAAAA:8 a=C0guP9G-WLC3vYGGAwYA:9
 a=CjuIK1q_8ugA:10 a=EUuLU4E-60pLtsqvbPQD:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA2NiBTYWx0ZWRfX7bhdWKmqhAfq
 GgMinCgoUTZWO4Lh7T/a+MghChhtevID/zFTQn2k7Ix9JJXmNEvJxbjC5M7GuT2C2LYdNgldWtQ
 NV8Z6CmqrpO7sYebYhNHUB7clg5giAY=
X-Proofpoint-GUID: cTU9GBp0Gdszxlwg_X6eLVOR60KcEJcz
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA2NiBTYWx0ZWRfX/8gPm9NbnTMV
 r4S7FQKHyod3BLrzL4OtIVwoK0FLNbEGIHPw6rKgoV+ORM3vZxS+Q0LdKdwNrmiwiY1Mx5twFAE
 Vs3nj/f0MQoh5hUxx7GAZkYQmZyzio20z9qGJe3oWNU3UrGvHcH9EOu+bXFXUGzuQzIh+S+4COF
 gGKjrHfJRhwTNzvoYlGdWCARoDE4AEP+AXAwcUveticFXgCpWIXlTIstwnDGcVS+Uf4FQQbqQ4v
 cLSOXS1gSgwuIhhyLuJgdUGJ4EnDGX7Fra3yV018TluVvDw4wLwmxi7lfCm+xciOn8lYlNUvbmY
 uQv7HiTZ6rvKZ4uM8A55qubrN4qbTgZpXSL7t2tA8vY5r9EzJTnqwHKBSHqP/AY2WCvjIDh3KXk
 M7QWCZe6YZZNp3E6AmDkK+TA0LRlcpSYk/XMt3sO7cCsJX96afPFvKyrrGVjxosJHrh8yQufSB1
 05g8bDpRCjGgkHwNfkA==
X-Proofpoint-ORIG-GUID: cTU9GBp0Gdszxlwg_X6eLVOR60KcEJcz
X-Proofpoint-Spam-Reason: safe

On Sun, Nov 22, 2026 at 07:11:47AM +0000, Jizhou Tong wrote:
> sdw_irq_create_mapping() publishes slave->irq before it registers the
> devres action. If devm_add_action_or_reset() fails, it disposes the
> mapping but leaves its number in slave->irq. sdw_bus_probe() then
> calls the peripheral driver's probe() with that stale number.
> 
> Clearing the number on release alone also leaves a window for the alert
> handler to pick up the old IRQ before its mapping is disposed. Keep the
> mapping private until cleanup is registered. On teardown, take a
> per-slave write lock to drain active dispatches and clear the number
> before disposing the mapping. Hold the read side across the nested IRQ
> handler, which runs in thread context and can sleep.
> 
> The lock is independent of sdw_dev_lock so nested handlers continue to
> run outside the peripheral callback lock. Peripherals that can operate
> without an IRQ can still probe if mapping setup fails. Return early on
> a zero mapping so there is no cleanup action to register for IRQ 0.
> 
> Fixes: a5fef9baa87f ("soundwire: bus: Move irq mapping cleanup into devres")
> Link: https://lore.kernel.org/r/d7761226-31b0-4d0f-bc56-9c4d5e42bfba@opensource.cirrus.com
> Signed-off-by: Jizhou Tong <fqwqf@fqwqf.xyz>
> ---

Reviewed-by: Charles Keepax <ckeepax@opensource.cirrus.com>
Tested-by: Charles Keepax <ckeepax@opensource.cirrus.com>

Thanks,
Charles
