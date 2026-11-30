Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.149.25
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796060299;
	b=5e+iwbxloXM14TW3q3Om4RZ8wk04W9hcLPcOHY37ZiZDtB9C+6iVhwVVP3FfMPTKFskd
	 BZFS9dUqzjxYnjw5y8M5yodHk4MywkDJnKG4rf5HyXF5CPSWUsS2SwcnP5y/Z6T5fb98y
	 tUI/04NJogPtGXb7r2L5q8hBM/Q8czpZDrS0J5LH197lglWj9Cf27Saepa6jVk/Z4iUPh
	 bSBpXutH7tV2s8tadm9wtlSZ2QaSRZSAgqoCqCCoSyfeq/HyIQ0Dgkdti3AeABQQxKrwg
	 NJoy1qw/U//vtiLXdwTos3C5RuaX2wuobc4UWScip8Q7ppKoVN364RlAbVKyH+yl6rA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796060299;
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
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Reason;
	bh=70DPVpKfssBVXQwHV+32lcrQJj/336hkCfSYbZ/DpVc=;
	b=JVpNJfnh8CgX8pqHWG4Xvc68A2/WkO5OK9Wt6BwqTXBj0IcWKZd16qvzRv52qTDufPuA
	 zs6wiV248d1+Lb/4hV+KpP8OlG4mSYOR0QmJPhHm80WW/uUhv0Tqe2LemWLlusekuHmIe
	 3P9M6C/eBHtnh6Imic/JeF4WG1MV97Jn6tuHT/FnmPqyNLyTLfQGOsasHcSHvdGbXjkHs
	 3EP+LIItPlM9tRUmMjDUA5jvwpvLyGqRyJptP1bKxEbbnLt345tSmDughBn0hISkrSMfR
	 uh9akU+0ws6w4ZIqvbhXSkLIkC3LUiNv1EgzPZHy1aLfzkra9LkIq0kDr11FVJQzhTA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=opensource.cirrus.com;
	spf=pass smtp.mailfrom=opensource.cirrus.com;
	dkim=pass header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=Shj6sXv0;
	dkim=pass header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=F6TCtFji;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.149.25
Received: from mx0b-001ae601.pphosted.com (mx0a-001ae601.pphosted.com [67.231.149.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CFA3606A320
	for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 17:38:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CFA3606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=Shj6sXv0;
	dkim=pass (1024-bit key) header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=F6TCtFji
Received: from pps.filterd (m0077473.ppops.net [127.0.0.1])
	by mx0a-001ae601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUGj8u01260323;
	Mon, 30 Nov 2026 11:37:35 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cirrus.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=PODMain02222019; bh=70DPVpKfssBVXQwHV+
	32lcrQJj/336hkCfSYbZ/DpVc=; b=Shj6sXv0Oylp7U2XF3PIDczNG/l61an9ae
	wo0GD6jGp11FFYa9/l+wVRK6A8Xk/Io7qnPQy8truIHHJIqAWAispO43fD5qeeqy
	r04YzGmiiqnWVozJbYaThroH1QI+lIOuOL2VfkLMRAPJt80SUvFlDWP3pa5OfnTX
	B8ystDiMKgxk46QSO4nwU0/as7/RS28GYQo63dVyWjFpwsk1v96X+tqCFId+o11T
	HmnEZ9uZzr66R/of8IiPMnV5gVsUJYg8dQ0Gj24KQm80QuW9FdwpNpBP/doWMuQU
	RybaOiZ9txGkY+LO/r8VaWdkA5AaOq29GIAuoQbfQUilI3QWcqBA==
Received: from dm1pr04cu001.outbound.protection.outlook.com (mail-centralusazon11020096.outbound.protection.outlook.com [52.101.61.96])
	by mx0a-001ae601.pphosted.com (PPS) with ESMTPS id 4j7w8ctkab-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 30 Nov 2026 11:37:34 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NkjNBB2i7iFiXe1UD30w56TWj3Omga3RCn9QtouDMdU1Z1ecVuLHOvAJMeat5xSohyTYvZnHtNoXoqWDdzIi8Ni6PgMDr4HCh5rfaMsrKZD/SsOOIyd+X59sf12RMekkjcxY59ToHlTxaQtxOWSKluaymKt1336Su5OsIp0KNUTeriGrBSbzfgIGBTvIETPPiT5YEcNWRhLJXf7fgn/qU37IlBKgwqPIpQqp1n2Sqzwf8zzZ3N9SCxv+qhjMIABK/124c0W2q/1pQtlm9W1ZZbZfMboOr7VRKK+HQyPyiwRq0FuRWHrCp0okavFmW89KJP+CaewYyrGOnxoZO1s7bQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=70DPVpKfssBVXQwHV+32lcrQJj/336hkCfSYbZ/DpVc=;
 b=dil6NWAE6WuJb7kFDTPPS9i5B8JJRQ02hGbbRKy+K89pf6XcIvrX9XMpzKM1ieOGtYufLpou/q/ixiP0HClY8ny5BR6Wutr/wohRYm7bRJNVbcckI1yJ3GHJXiAS4E8ISC0O652sT8ukEriReLKdmYEw4WnUhmKHOYAoqpVrI0V1pFv8X4/J5ut5vljMxIjiGkv2SNGcv+l13D6uQpIUIDfVB8X5gjb/PKKDFlUkqiol/OiLn387iJmNRGkpJY7iY55uK0GnSs0VZxGGK1XsxNi8P7OL44zIlkm18Sq0xLdQEfsi7bHhGPHFCXsFKSMYk9Ds3Mu4YidOaNuDtta3uQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=softfail (sender ip
 is 84.19.233.75) smtp.rcpttodomain=cirrus.com
 smtp.mailfrom=opensource.cirrus.com; dmarc=fail (p=reject sp=reject pct=100)
 action=oreject header.from=opensource.cirrus.com; dkim=none (message not
 signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=cirrus4.onmicrosoft.com; s=selector2-cirrus4-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=70DPVpKfssBVXQwHV+32lcrQJj/336hkCfSYbZ/DpVc=;
 b=F6TCtFjikuQm5c7nbywIsQuKRud6lOY9HXVfoAj1rQEIqh2fQUbRB4Z6St1gcemmeptdjPoiPGahRC1l3OxJ5DCjs9xp24Lxj/lF8TJI8f9dKl7kxFzS9jN5GvcRC+fVZAJwpW4onmdVmJ+eXhasgfTUdBxd3IVpmcuEQOyAN74=
Received: from MN0PR05CA0028.namprd05.prod.outlook.com (2603:10b6:208:52c::12)
 by SAEPR19MB462834.namprd19.prod.outlook.com (2603:10b6:802:203::24) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 17:37:31 +0000
Received: from BN3PEPF00022BDA.namprd03.prod.outlook.com
 (2603:10b6:208:52c:cafe::9f) by MN0PR05CA0028.outlook.office365.com
 (2603:10b6:208:52c::12) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Mon,
 30 Nov 2026 17:37:31 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=softfail (sender
 IP is 84.19.233.75) smtp.mailfrom=opensource.cirrus.com; dkim=none (message
 not signed) header.d=none;dmarc=fail action=oreject
 header.from=opensource.cirrus.com;
Received-SPF: SoftFail (protection.outlook.com: domain of transitioning
 opensource.cirrus.com discourages use of 84.19.233.75 as permitted sender)
Received: from edirelay1.ad.cirrus.com (84.19.233.75) by
 BN3PEPF00022BDA.mail.protection.outlook.com (10.167.248.105) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.5
 via Frontend Transport; Mon, 30 Nov 2026 17:37:31 +0000
Received: from ediswmail9.ad.cirrus.com (ediswmail9.ad.cirrus.com [198.61.86.93])
	by edirelay1.ad.cirrus.com (Postfix) with ESMTPS id B1D01406540;
	Mon, 30 Nov 2026 17:37:29 +0000 (UTC)
Received: from opensource.cirrus.com (ediswmail9.ad.cirrus.com [198.61.86.93])
	by ediswmail9.ad.cirrus.com (Postfix) with ESMTPSA id 9B169822554;
	Mon, 30 Nov 2026 17:37:29 +0000 (UTC)
Date: Mon, 30 Nov 2026 17:37:28 +0000
From: Charles Keepax <ckeepax@opensource.cirrus.com>
To: Mark Brown <broonie@kernel.org>
Cc: Rafael Diniz <rafael@riseup.net>, Liam Girdwood <lgirdwood@gmail.com>,
        Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
        patches@opensource.cirrus.com, linux-sound@vger.kernel.org
Subject: Re: [PATCH v3 1/2] ASoC: wm8731: activate the interface after the
 converters, before the outputs
Message-ID: <aw20WPpJ7P8Ew0AY@opensource.cirrus.com>
References: <20261128092306.1566199-1-rafael@riseup.net>
 <20261128092306.1566199-2-rafael@riseup.net>
 <179605768224.253439.5326941105161680687.b4-review@b4>
 <aw2u+KhmKu9nAALH@opensource.cirrus.com>
 <a0cfee28-a634-4f02-8c4b-ee66fdc04471@sirena.org.uk>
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
In-Reply-To: <a0cfee28-a634-4f02-8c4b-ee66fdc04471@sirena.org.uk>
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN3PEPF00022BDA:EE_|SAEPR19MB462834:EE_
X-MS-Office365-Filtering-Correlation-Id: 21be595b-a0c7-46c4-937a-08df4f089c7f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|61400799027|36860700016|23010399003|82310400026|376014|10067099003|56012099006|261026121527099003|261026140227099003|261028144727099003|261022115727099003|261022105027099003|22082099003|18002099003|16102099003|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info:
	IMeI2tdvT9RP5OwGwkSdzHoB+PheloVdLjehKvKtnQ1tn++Qzk4Kp3jglPgiqT2dHKxOl4S63QgnZ0xKzvma+hWW5Rk45fJaxXa+Mhri5F/ryrsV73gRCYmHeru09bzLyXkUs21kHAgqCBrRNjIeDOl36SKksWH1b+FTVUYiFQ198+ViRHIbzWoqkjGw5ogXzJ1f8y8a3pS81wOg17pFdDsr7p59eAWQCG/ZyK0VHHW+AjUUX4U74THmIbmQFV6sTvOXUsk4pEODmiMKT5SVD6pAOgzkMqXEO1NVUKFBrvJz0FzFOofieohHSOx4JTHi5/46MTCBtjy3ZcevDRhudElhTHQy4CPcveBFPn5ESgys+ZwA0fdqh8oYiVPcI3MmYF2B3e5LsCnmkB/63ILZ0G3xr1AZgtXprQip9Lst6yyBtBfU5MWgMfxLEOvJmUYI6wJah5rRRZaveaW3OwUgDtf96b6xCrVHgTZqP3XXpkNauelnSUEWhFG2VWSR7mrkxKO6YhtgMWYbJr0SyxB1L1c77LUuL379USjXQsBwfYviXVXjzSZ0Jx6CNgrqZZGqE2MYaKEv2f5/Iz0xJnxjDz5A1RXkfmriEju5tYWYs7ksOMBDIwBrRD7/bF20fDbVsdOXKXWRW/g7PrI3GAroDwSsHZwm87jUrwcR5swysIhAPBrorzxLvgx7Yi/MNoUNCfAnBoe9HaDBckpH5jOuEg==
X-Forefront-Antispam-Report:
	CIP:84.19.233.75;CTRY:GB;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:edirelay1.ad.cirrus.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(61400799027)(36860700016)(23010399003)(82310400026)(376014)(10067099003)(56012099006)(261026121527099003)(261026140227099003)(261028144727099003)(261022115727099003)(261022105027099003)(22082099003)(18002099003)(16102099003)(11063799006)(4143699003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	mvwiI54aQYXRPEfOEt8fBEWal8mwoqGXD+6E8QNQb9dlEH83wdVol21uJOgO4S33cVed9TQ/ZU+LaNI7XMqkBjsXQzIYaH1Z7Yu4trGAdy/1c50j0dE4EK4GZf5r/UJkU5rFYAJ3tA3rLR3z9TSKxsy/SVf9FD7pFG86Z1rzPJr8ueqFjOSjHR0HloLL2yFqNrknzQS9sIiRls6MyCX2GBn5h9J5Cg6Z19k7XiThSqprY1P+EPXNWHEcJvDcFhGwgp0jPTONBtE0lO2WD08j0CyxpFERGDDMBeaCC7hawvOIrCzEn5JFuUjb0xWpMRh8X6lD3ddPFQzr6GPhx8jVLqtjg0tl3NnkdBBZvLyQC9qwGssoTxWUQMJfgSpEj5UZWITiK2idGBTx6nJhG8kUTGu78Ht6WqzHcIAHs/dPj0+XTAgjonfY0rsfGqNHoNxV
X-Exchange-RoutingPolicyChecked:
	iBcN8juqFPean6XsA0mjEzzzeo5iua9Sbhdmw3IcJCqUI+MKzK2WeaNw48RZhdrULYZe9LdX1+qe1VJXcWhtyjW9CT14ijd7e8U+hRgUoqurRkJddkvM/o13uqezRoTxku7sxnjqMLSE9/wivC/nhtiqiYn/aNF3TAFjN4+mVv8A7yfAdVhORTPe+aSGkn84iNzgGGE5fi5KZT9TIYE60P0oavvka5P7BDDbDCFtTPmNq9nOaGSZxu3xqD/PYWSVyo9xjzrhWC1TdylpI6Eyt75RbLmSQ6wCwiZNSy1BMJzek36Rjyka/Jt4J5zMsw6Gnc6TN9CVGkHj/UXJ3kxsFg==
X-OriginatorOrg: opensource.cirrus.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 17:37:31.1701
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 21be595b-a0c7-46c4-937a-08df4f089c7f
X-MS-Exchange-CrossTenant-Id: bec09025-e5bc-40d1-a355-8e955c307de8
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=bec09025-e5bc-40d1-a355-8e955c307de8;Ip=[84.19.233.75];Helo=[edirelay1.ad.cirrus.com]
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TreatMessagesAsInternal-BN3PEPF00022BDA.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SAEPR19MB462834
X-Proofpoint-ORIG-GUID: Qhl_1EUlU264kZg-QkKhEo6_MI6nZvNb
X-Authority-Analysis: v=2.4 cv=HtvjiETS c=1 sm=1 tr=0 ts=6b0db45e cx=c_pps
 a=TvliyZNEFSK35vtP2Nadqg==:117 a=h1hSm8JtM9GN1ddwPAif2w==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=kj9zAlcOel0A:10 a=zJRp6_cAMcgA:10 a=s63m1ICgrNkA:10 a=RWc_ulEos4gA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=iX4cTi3TZMoOKdANLEfx:22 a=Dj2-6B8FqX4mGL0U3gbX:22
 a=XUOtLgPBlxUMYH0HD4MA:9 a=CjuIK1q_8ugA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA2OSBTYWx0ZWRfX8i3Bgo8szhdb
 CTc4YcJ84vRKAzK1TbEQVaHVtF0PwvgXM/xIyYgjfel8ffePuPsvfgillgQOyeSTn2V9Wi4w7OP
 FLgSfTMkN1BFfc+gItvDMin5fYnHaao=
X-Proofpoint-GUID: Qhl_1EUlU264kZg-QkKhEo6_MI6nZvNb
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA2OSBTYWx0ZWRfX/LpMITZ7mhWh
 EWXVUEbPtIcU4QTkTznA705QXZOl1k5eFBLvFa+5lyPRXko8+fP8L/w1PJA5BfsXiMuhESuQ59D
 GULq0D3DEorB5VKrtlx5seHSpjYowpRb7J19zmfy81ZJyY54C4tbA35O7Un06kQUwO7bMpRW6QN
 Qxv97YI6WCCInRC8ZMZU5fiLj8Eo11EuTvjftrMXHM1U1m99t5DH8SdYteRVa+wGAnFMPkGMINe
 oFyZxMM0WqUm30iIdtfX0ugVWOqg5Avb8c5o6FFSvT/lD0o4W+MRXkHSdRY2axy+6X4ik9VaNab
 U2vb4hufr33ZOSSPlxAQfnVL1huy59nq8xKW1F/5fx1Ci4tC20pPMSu2FxOkCQuXwVnVFx3TceG
 sBllaeepsf8MbCSQpf7BN67znw6K1g/W/8NJNJeyBZVp8fkLoDAu6PKN2Vx9qV0TDKqxS3kgK0l
 TGqxyF2XJjWGR85EuSA==
X-Proofpoint-Spam-Reason: safe

On Mon, Nov 30, 2026 at 05:26:47PM +0000, Mark Brown wrote:
> On Mon, Nov 30, 2026 at 05:14:32PM +0000, Charles Keepax wrote:
> > On Mon, Nov 30, 2026 at 04:54:42PM +0000, Mark Brown wrote:
> 
> > > This means we'll always power both the ADC and DAC, even if only one is
> > > in use.  I'm not sure any of the users of this device are likely to be
> > > super power sensitive, but it's possible.
> 
> > Can we do better than that though? From user-space they are
> > separate capture and playback files, so whatever one is opened
> > second will find the hardware in an already powered state.
> > Assuming the problem is as described the only other alternative
> > would be to glitch the already open stream whilst the other
> > powers up, which seems worse than increased power draw.
> 
> It does rather depend if people routinely do simultaneous playback and
> capture in the first place, and for capture you'll might find the glitch
> happens before the CPU starts paying attention to the incoming data.

That is fair, I do somewhat imagine the primary user-case could
be playback heavy here. I guess we can do a setup that glitches
the active stream turning active on and off and see if anyone
complains.

Thanks,
Charles
