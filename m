Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.152.168
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796033038;
	b=dCzoRe9RedDBAAj6k1YFaaPghJgI3CmTE8EuSng0PrMDpXLRe2au0Fj0sNnbmA7MkbOe
	 irWlM3u32FvhVRuW+KDh8Gr8w+wNJ/0GNGC3x3cweW1zgQbmwoqmFY8wAoT44DLsBf8FR
	 insaMf2UDl44fU5ZmijYkG9TNUIU4g0RRUqAYqwI7h9yeizKnh79hvtPOEG/WpPIXZttM
	 PjvWV2QihrN2edX6M7RbpQ+qVt6WF2/KQvtO80sIz/iD7P1JMDSMjvi9PShGw/B6tSC8P
	 RoeKKGMMWsiYX1wWvaYDNYMVgi5zqpEdLl1wQXRnHt27efp1XdPjMXSid496FLVpqEw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796033038;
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
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Reason;
	bh=5UECKsM0gwfSLxObA2y1shOd5pUqd9A1vs2Xz+6GwHw=;
	b=VOJ8WqonOj8PmRs9NPSrhX2VYyiA25JQo38mXZq4iB2l6yRQ/TJCspBo53jRNHbP58wd
	 JwAx1sPrGXb+mlq8RK6OC+sANSeTEs9gtdH4gqIiF5Za4+RJ8qgsmeA7bTZB4Jmnr8S2p
	 Z/rZ+Y5tctUD9gxi5NOt5KrkwnE7jh8abw8t0nYvQhQf0uArUchomddcua/O6VwP25ejy
	 s+61WL/ZDRM3VCuFbZlxMJ47QsHsI+bGWwAE18UY9sd8Q9l2AiW4kIBkMo94cZpoVpPqS
	 5xPdBdpCXs5pFQWyU7YSNZE0PQZqaPbrIMzCVhRJXDwq6JK0DWFWD+QNRr7qXcxW37Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=opensource.cirrus.com;
	spf=pass smtp.mailfrom=opensource.cirrus.com;
	dkim=pass header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=WeyxY7D2;
	dkim=pass header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=tNpWxBnT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.152.168
Received: from mx0b-001ae601.pphosted.com (mx0b-001ae601.pphosted.com [67.231.152.168])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B306606A31C
	for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 10:03:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B306606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=WeyxY7D2;
	dkim=pass (1024-bit key) header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=tNpWxBnT
Received: from pps.filterd (m0077474.ppops.net [127.0.0.1])
	by mx0b-001ae601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9j7YZ3641833;
	Mon, 30 Nov 2026 04:03:22 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cirrus.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=PODMain02222019; bh=5UECKsM0gwfSLxObA2
	y1shOd5pUqd9A1vs2Xz+6GwHw=; b=WeyxY7D2kfv+3eUNPWeX1Bye4fy0Klbsxw
	aFkdbzBIGR0iN0+Gpr9E9qCKq+cC3PLtbwUII5qwyBMzYgF5D8EtD2cxQPJbq8DG
	yQ1rBDtODxICSC9THViAQ4AEx7LbrV/9LSdMsouRC9+6Alm/WCUduGQLanGhh36E
	r40JUHXYAPyCMJo5yOxv0Se1z9e+or1M2TTEOUtIDva+j21Qzh0IzPbcETocVMP4
	1/ZA8YiRbPdvWO9R2NtIdTPnptp6LSW09FEOKWHHQtfwajOT2Z3M765EEb3cPn41
	v2RpdtygJmxU/NAt8Z9srzkdjNZnunmlUbmZ+kspXnYLuxrtluwA==
Received: from dm1pr04cu001.outbound.protection.outlook.com (mail-centralusazon11020105.outbound.protection.outlook.com [52.101.61.105])
	by mx0b-001ae601.pphosted.com (PPS) with ESMTPS id 4j7v919xsr-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 30 Nov 2026 04:03:21 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fmsukydt+DEwyDD4PaVm0vq8eIdeXh+0gBh2TIEtEGrEI2zHyGdup5IGQMlLb9GQl/nisRMDWMMgzyzpDsyE6PSaVdX7e6TxbPLj98Y1w11KQuzT/HR3lnIamggIcEdysLMf/HKo4x4DDpLlxJgj3lfb24ZFdZw/WP5dzPX33ZmNDV+RhnsrnFZ+mPSPA2DYq7wApLlgk9sczcXV0209/792JeJv3bio+R2OY69vf2kN/fOmxgcVebyAqxgPL9xRNCdYFiboY54us2HC1LfiWyrcPIyeoCx3JMrH2Mq81lrleHEnVNh+Flcjxl/VtgvA7aw/eX56rjEfNCWBgvQdzw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=5UECKsM0gwfSLxObA2y1shOd5pUqd9A1vs2Xz+6GwHw=;
 b=F0kIt1TG9txZx4ma3Ak5z6RKjJOXn0AOvcajF14F4hstHOhZNg7Q6F2R7yOn7tB9gVEqOUprP6xlIwJrxi+lQgEwWY1WTxs12yjdpe7/Om7i1n6jYb8JnT6WryGgiwrXIEE+tFNJB7tAyOqLk1a/kylKN6mIJf8NQetce+UM6CeGbIjlDwAX6442fN2QgLhoBeSOWQncU35BzSEF19N/loL2MighTxBQShuQmf5bf92Zl3k77Xmxw09hAHcI9cNl/PaNTRQl754lLfLSCgaHpuVzvbZRRVpvAVKFtUHBCxjjY3vstEaY0oApZxuxXPaBzCy8Qq/60/wQcLXHmYoZwA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=softfail (sender ip
 is 84.19.233.75) smtp.rcpttodomain=cirrus.com
 smtp.mailfrom=opensource.cirrus.com; dmarc=fail (p=reject sp=reject pct=100)
 action=oreject header.from=opensource.cirrus.com; dkim=none (message not
 signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=cirrus4.onmicrosoft.com; s=selector2-cirrus4-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=5UECKsM0gwfSLxObA2y1shOd5pUqd9A1vs2Xz+6GwHw=;
 b=tNpWxBnTKIQHz88AdHNzN75pwL4b55h+3DQGbssp/VcfgEPqnwCDKrj5YQBtdb+yPo66gg4tQsrqFOi6KSVTTW6wDBTGVe8A0wFM/mql2wB8xwJ/mS4Qal39B9xHHVwKV+ewB8TWQ/MP2t1LxKC2WZ/FgO+nFr1jqsFSXFyEFxA=
Received: from SN7PR04CA0031.namprd04.prod.outlook.com (2603:10b6:806:120::6)
 by DM4PR19MB6512.namprd19.prod.outlook.com (2603:10b6:8:8b::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 10:01:12 +0000
Received: from SN1PEPF000397B5.namprd05.prod.outlook.com
 (2603:10b6:806:120:cafe::52) by SN7PR04CA0031.outlook.office365.com
 (2603:10b6:806:120::6) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.13 via Frontend Transport; Mon,
 30 Nov 2026 10:01:12 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=softfail (sender
 IP is 84.19.233.75) smtp.mailfrom=opensource.cirrus.com; dkim=none (message
 not signed) header.d=none;dmarc=fail action=oreject
 header.from=opensource.cirrus.com;
Received-SPF: SoftFail (protection.outlook.com: domain of transitioning
 opensource.cirrus.com discourages use of 84.19.233.75 as permitted sender)
Received: from edirelay1.ad.cirrus.com (84.19.233.75) by
 SN1PEPF000397B5.mail.protection.outlook.com (10.167.248.59) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.5
 via Frontend Transport; Mon, 30 Nov 2026 10:01:11 +0000
Received: from ediswmail9.ad.cirrus.com (ediswmail9.ad.cirrus.com [198.61.86.93])
	by edirelay1.ad.cirrus.com (Postfix) with ESMTPS id DC0D9406540;
	Mon, 30 Nov 2026 10:01:09 +0000 (UTC)
Received: from opensource.cirrus.com (ediswmail9.ad.cirrus.com [198.61.86.93])
	by ediswmail9.ad.cirrus.com (Postfix) with ESMTPSA id BB04782024C;
	Mon, 30 Nov 2026 10:01:09 +0000 (UTC)
Date: Mon, 30 Nov 2026 10:01:08 +0000
From: Charles Keepax <ckeepax@opensource.cirrus.com>
To: arina.kharlamova@mbzuai.ac.ae
Cc: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
        Mark Brown <broonie@opensource.wolfsonmicro.com>,
        Liam Girdwood <lrg@slimlogic.co.uk>, patches@opensource.cirrus.com,
        linux-sound@vger.kernel.org
Subject: Re: [PATCH] ASoC: wm8994: do not free the mic detect IRQ when its
 request failed
Message-ID: <aw1JZKeN2rHfYg8+@opensource.cirrus.com>
References: <20261129-s2p-v07-v1-1-ed39c1bd86de@mbzuai.ac.ae>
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
In-Reply-To: <20261129-s2p-v07-v1-1-ed39c1bd86de@mbzuai.ac.ae>
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SN1PEPF000397B5:EE_|DM4PR19MB6512:EE_
X-MS-Office365-Filtering-Correlation-Id: 692b2676-b7be-49aa-25df-08df4ec8dce8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|61400799027|23010399003|82310400026|376014|10067099003|56012099006|261026140227099003|261028144727099003|261022105027099003|261021121427099003|261102123227099003|16102099003|18002099003|22082099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info:
	7tkpLH0EXdDibWX2zNImcxlVnF2FmTM/OqbtRA3kKaDoektElw0r/vLQvj5pWCZIf6mXmVZjVkhLXe7Nc9cSa2MWdhAI6iEFp6P6W+XvqCP04hAi488pc+v1L40rBcOBIxkGsJxEd/0oG65YG4s4wnp9SkMqiWnmFCfi39242NfhZBDKAw09qK1I2t8usN1DElnakyAUg/BXewvo8uwohrqIEUepf4xwiaXbstCOsjkqa2UaoUG+eQfbBsdFb323FfW1zReH/F53dZ106INWL5Jvahda9e443+2RAmn+2t/sJzYC4OtMNGBzDfxh8I78BtwvaB5XtcZF6Ww7UpTItuiO16S/tbio1s3cvpcun7+yqikI4Z+cQvpB6HkQWwqrbA7Exwzp3RbpQD2WTMYcIvsnm6Ph2ni0nSyZ/dWIGS4ThZxsQQCVZ77CA10Odncv5EnzkFItkx5jhVDT49P2OsIT+m7MkNZ2L+GrCP9br4kfaM0wxE5s88JPVII9LnwZK3jaWPXk0wFMtqgcOnGe2Oex4x9FKEeFlpujqZCsmHO6ObfULFib05rNHcOxjSGVgu9qFtnUiI82k7iEfpABKll6fRClQoo+5vQxNDLBS+DXgaKhcIVM7nUYHG3PH3dKilyALztTn6pTSQSE+z1i5/x2sEHy1DKZwR99xJkGOl3jJ5+QcpzXEm9GOTRI7xVtJmabcJdFa4rsDpWKytGJeg==
X-Forefront-Antispam-Report:
	CIP:84.19.233.75;CTRY:GB;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:edirelay1.ad.cirrus.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(36860700016)(61400799027)(23010399003)(82310400026)(376014)(10067099003)(56012099006)(261026140227099003)(261028144727099003)(261022105027099003)(261021121427099003)(261102123227099003)(16102099003)(18002099003)(22082099003)(11063799006)(6133799003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	p0nTcWq13Glqa7+XI4iWLQWl6fMO6RZ7N/W6FMqVdiCjPj2W7IQ98qSIw3O+Su21k18oqr+NGgdBEmPAmlquh7ohKw6AYhaTclvLwxVoi2TDgtYE4qECtmEHE+NWD4CqJ9+ohSY0/r0VMk5xTX+OLTtniIyTqg4yJ0Wc2VoiQyf3T7ajBlt+aUS9gCJoaxLXFdbbJrO7WriFplr/v1xWiHsDlCzdyC9Y1ggkJUL8vD5kNlMcUMtLy8BjCfO6UzgeghMXAqraupVtbPqPJtWvRbHzS9JGOeyzitoZcPv4taudHQ9oZUWC05IOKBGK4smUNi+VVIO4imgoyGP66dtbkvvy//r1uxnoSIVI61GMBJwlvU9JXc35+4PMYLqaN8WIjlZ0xRxgRr5aZTZKMZ0Vf+dHQ6ammRYG3IjcW/AYWtCK/WrdL0pA+hbd4Shn7jvi
X-Exchange-RoutingPolicyChecked:
	XmxEk9Wi3uO4dbhK71EU8DhseLsWAoeRSvo26zoAeVkeSbiMRzBBtv+nRTmKSR8o4Ssqy5i3/uFkcJzemFjsmHLYg7dsyT9OhIf1IRI7UXWNgC9n1Hx211gG6JBXTh9Od2xPBXJRfe+OcNFHbB/TbzhFA13gjq1bwTLT75je/xEG2QJ+C84x/V1hLjqjSqnOuacYkfIU3m5pXo3cZXN3ggtyn5TYvQetVfOmPLnOxTshA8CJgkdcUQAo57WFojkYbcEDA3pvXGcT1xDFTPirPVY6yeuKyKNE/7V9uigPOlyabOdA0m+vRxCLoLyI6yQ/L99O9/vs2ohES1YZBlb/IQ==
X-OriginatorOrg: opensource.cirrus.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 10:01:11.3827
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 692b2676-b7be-49aa-25df-08df4ec8dce8
X-MS-Exchange-CrossTenant-Id: bec09025-e5bc-40d1-a355-8e955c307de8
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=bec09025-e5bc-40d1-a355-8e955c307de8;Ip=[84.19.233.75];Helo=[edirelay1.ad.cirrus.com]
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TreatMessagesAsInternal-SN1PEPF000397B5.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR19MB6512
X-Authority-Analysis: v=2.4 cv=SvsFe/O0 c=1 sm=1 tr=0 ts=6b0d49ea cx=c_pps
 a=SfbXOumlQYQ7ptoTXzRROw==:117 a=h1hSm8JtM9GN1ddwPAif2w==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=ConkOut3-7wbA2-Q:21 a=kj9zAlcOel0A:10 a=zJRp6_cAMcgA:10 a=RWc_ulEos4gA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=iX4cTi3TZMoOKdANLEfx:22 a=KfkQE9S9VqCBgivYGm0O:22
 a=w1d2syhTAAAA:8 a=dilMHEvLDHB8qGXso-YA:9 a=CjuIK1q_8ugA:10
X-Proofpoint-GUID: LrMKtVTCA0m0V5-oP5QM_oRu5Vt7CwRV
X-Proofpoint-ORIG-GUID: LrMKtVTCA0m0V5-oP5QM_oRu5Vt7CwRV
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzOSBTYWx0ZWRfX6kQIFy31N7+H
 fpZD+gDTK3TfEDa+qTVn1OD72ECIbD2zGk+wQOygIxsXkhFPviQdxizhrJRH+MzOh3SQf1iZp+Z
 VJdF0ReLVEEnuChBh1gwxfAH/bLj4zs=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzOSBTYWx0ZWRfX1XrZi7JxhEK2
 MpZ0ZyBZ5RIRLtWQ4z8Z61cOQooEVEce8HhlR7fjr5/+GdxTlJRRINhowUZfez4ks0lRGD/ZZTR
 mJWwaZ2Y78KCv3PiWGBvqdTlsKBPO0tAU7hYiR+/OC8v8vMMOrT7gy3uoEsbn1ewCrJYUvbLlCn
 csLkq1k+EaoyK4RQCiTDIrDXOkbcdCAfs6xFvYM6JpSTV0VMelLlgvmZowwiV4GSgvVJlsSEa+i
 hJhYIO4ReyhSiM7e8IV5yggwnlbzorduIqn2yhwGxEyv+diEchFx+rZQcmvyq7gqNnG7J1s1ukw
 VWQ+q2NIbcZffJLG3lGHzkTaTypYsklMt9JcXDrXvv4ZPeE56YNVg6PJLLfLddtb3ea6WPtUJdV
 HyNsxiVumZD+TgELQ5pk+sYfdAsfGGcz47FNmbfBHHg7QV28VV5QaJCIEGZGbzKSpsbr66bzSK6
 eBMSMOXtmJMcbzzd0zQ==
X-Proofpoint-Spam-Reason: safe

On Sun, Nov 29, 2026 at 11:28:02AM +0400, Arina Kharlamova via B4 Relay wrote:
> From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
> 
> When request_threaded_irq() for the platform mic detect interrupt
> fails, wm8994_component_probe() only warns and keeps going with
> micdet_irq still set. The probe error path and the component remove
> then call free_irq() on an interrupt this driver never got, and the
> IRQ core warns "Trying to free already-free IRQ".
> 
> Clear micdet_irq when the request fails.
> 
> Fixes: 9b7c525dfaa9 ("ASoC: Support WM8958 direct microphone detection IRQ")
> Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
> ---

Reviewed-by: Charles Keepax <ckeepax@opensource.cirrus.com>

Thanks,
Charles
