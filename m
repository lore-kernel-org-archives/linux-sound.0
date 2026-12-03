Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.152.168
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796297424;
	b=eTG95oiTkgTbHPx2/zOVFKt1VCXTJLFFwod1QNEUd3YvvK6JXzpTm5NhZWrP9PtY/C5/
	 BPyuxMD95GIgwdAybREdfe8haQhkFQDGuOOr3UGJmPsS0wXdGtBv3678f9hWKt+CWWCno
	 QZcIADcQUH4STGg4HNmp/vkZo7G5yqy2XWf56/5VIff1wttqmhzeBEe7gTZZzVo6T/Ot2
	 oSTTuejgs4Q/Kf7XcUoYuYtjpel0pY7Oq/NmsfT6J5Smq5iHAIqv3Ztv+2bo63WLU7n8C
	 1op2gE6PDCR88hzw1emqeaK4Wm4w0KqHSxXkwhfiuOJjYf3JM6gq4mUC/Z6oY81v4hQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796297424;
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
	bh=aGiABKxZdHBVlxlaYAHsopAoo+IIlazBDGt2y/qO1CY=;
	b=omlH/QI5CDHTsUIxsZsVkfR8POFn32bMQHIpyojliTCUF/+yKU0gbuDuTah3PAI2Yjp2
	 ZB58h1trollOT0eAV/2PAmXbglwVJSpAaMTza+3EvSWCltToVHalsPyiG1V457Nhl08fQ
	 TS091AVI2e89rq8UhydJtSSQi/5Gcrya745rQZOnjpaW32Tpj3baD+mLsu1GuCljB86ZV
	 fk0iVtufGqfICQkc+TBRw4LgxHGzwSgCSm9rkGu81KAGe76IfthUoldgY3MTIG9P5X9ES
	 65Xfrhor9YdVw6ukuXN0dJyhtZ+Td5r/vyomwcDjJhrezyM05Bb9WVnylXiqf8l1Sig==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=opensource.cirrus.com;
	spf=pass smtp.mailfrom=opensource.cirrus.com;
	dkim=pass header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=X0c3TOhN;
	dkim=pass header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=CmDDbFM4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.152.168
Received: from mx0b-001ae601.pphosted.com (mx0b-001ae601.pphosted.com [67.231.152.168])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99BF8606A684
	for <linux-sound@vger.kernel.org>; Thu,  3 Dec 2026 11:30:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99BF8606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=X0c3TOhN;
	dkim=pass (1024-bit key) header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=CmDDbFM4
Received: from pps.filterd (m0077474.ppops.net [127.0.0.1])
	by mx0b-001ae601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B39QEfb2666858;
	Thu, 3 Dec 2026 05:30:11 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cirrus.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=PODMain02222019; bh=aGiABKxZdHBVlxlaYA
	HsopAoo+IIlazBDGt2y/qO1CY=; b=X0c3TOhNkhQTPmafYOIjiNwzo/9OCx0xB2
	RmtslSt1cr/fsCdwDUsLEjlSpT2QETBU2PFXom7Cs7nWz9ADtJ6kc+jtkjhOtgBk
	zPOGQ/RHoI8BorezrYsq6iY4E/8b6ZS7NCebmSM2ddE7xE7A53HVzz9sAFn1UkrX
	JFMAYhFd7/l9Jc4E9kgqwCi6Lh26gU8qPPTo7xHBbGjJnFCAFmNuv8zMhq/k7x03
	Dj0zKn5PB87Y7PzQm8z0VKZFVmoFhegDurtYMF0GhRXuzMZ5mAjknJD47eB97TjC
	z7KTPGKLvhWvX/rqCAiyEgUDLRhM4tWd9P+mhsxbvRPZaM2/ps3A==
Received: from sa9pr02cu001.outbound.protection.outlook.com (mail-southcentralusazon11023105.outbound.protection.outlook.com [40.93.196.105])
	by mx0b-001ae601.pphosted.com (PPS) with ESMTPS id 4ja81fjhhs-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 05:30:10 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Ll+I4FbqGO/+LZViW6L+6VBqINEZ0f5wTK45L0yn5cRwdXucnBihoqIEh4Fehz2CLsDQ45RkuW3IZiHXJTVoEiFTjcs74vZYMfDz1UspCp66Kysy+V7fFrHumUorBwBg4SOclA8q+Utgsek8Dn7B209kxRWHc+Y5XGMDZp66NBypX6AVRh4PHU7o29MpVmgy4bLWy3fk7s3orm1imgv2IX/cneK2pGS4BtW6IoWY31OkQ0nW+ebx8BMvMjNdDK6K/oa4nmiwDgZnnhuvoqYAls8qqMtsHSiEjHlFeUwQ18fbkmjQ75Aio94OcCEpRY5GDONQTM8jCCdX+Ey82/XYAg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=aGiABKxZdHBVlxlaYAHsopAoo+IIlazBDGt2y/qO1CY=;
 b=HF7KYVPd0lV+eqRA56ikNTevHRuyd8rAWqIEqCVNINRSLQsRns/EJzG7sgFdZ8OqQfnT8Mp0vCiHYgRyodHtomH7HyqaPQ/8oTiH/t85abOZ61skVpAfygPboD5N7sNl3cEbJCTWhJ2+wI6j/rGMr4hxHC2rCRLNet9cuUojiv4TMi42wkmC9nzmg7kkLUcsM8/mNOLFRooGAYJ7RoH+Db2LlL6WLck8rBRal+FV7xlzL781ixGFn+t7ojGws4ef03ENkhOFnUUbhX9Z5jTKpMnwrj8jpXKBiQsDXZnlJVqrCB7xu/MCwZzoDaNcGjyX9wHqpA/ZyRx9MNV3Zp7TXA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=softfail (sender ip
 is 84.19.233.75) smtp.rcpttodomain=cirrus.com
 smtp.mailfrom=opensource.cirrus.com; dmarc=fail (p=reject sp=reject pct=100)
 action=oreject header.from=opensource.cirrus.com; dkim=none (message not
 signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=cirrus4.onmicrosoft.com; s=selector2-cirrus4-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=aGiABKxZdHBVlxlaYAHsopAoo+IIlazBDGt2y/qO1CY=;
 b=CmDDbFM4umFGkTRk7+rf64SqGPqQ73pQGPt2l0FW6KT0oM8x1hdPNStvtGNZsxZjGYDnvznebcoShhQkEUk6/RazRr9LUvc9KmLr4LWejlEXV5RgOjIysYaMOnENQzjEgHxLjN+X94sd9zIGaI+gxIBDfrmOAYu894Q73nTwx+4=
Received: from SA1P222CA0162.NAMP222.PROD.OUTLOOK.COM (2603:10b6:806:3c3::13)
 by SN7PR19MB7333.namprd19.prod.outlook.com (2603:10b6:806:348::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 11:28:06 +0000
Received: from PH4PEPF0000B60B.namprd21.prod.outlook.com
 (2603:10b6:806:3c3:cafe::80) by SA1P222CA0162.outlook.office365.com
 (2603:10b6:806:3c3::13) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.12 via Frontend Transport; Thu, 3
 Dec 2026 11:28:05 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=softfail (sender
 IP is 84.19.233.75) smtp.mailfrom=opensource.cirrus.com; dkim=none (message
 not signed) header.d=none;dmarc=fail action=oreject
 header.from=opensource.cirrus.com;
Received-SPF: SoftFail (protection.outlook.com: domain of transitioning
 opensource.cirrus.com discourages use of 84.19.233.75 as permitted sender)
Received: from edirelay1.ad.cirrus.com (84.19.233.75) by
 PH4PEPF0000B60B.mail.protection.outlook.com (10.167.243.86) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.0
 via Frontend Transport; Thu, 3 Dec 2026 11:28:04 +0000
Received: from ediswmail9.ad.cirrus.com (ediswmail9.ad.cirrus.com [198.61.86.93])
	by edirelay1.ad.cirrus.com (Postfix) with ESMTPS id BD6B7406540;
	Thu,  3 Dec 2026 11:28:02 +0000 (UTC)
Received: from opensource.cirrus.com (ediswmail9.ad.cirrus.com [198.61.86.93])
	by ediswmail9.ad.cirrus.com (Postfix) with ESMTPSA id A726B82026C;
	Thu,  3 Dec 2026 11:28:02 +0000 (UTC)
Date: Thu, 3 Dec 2026 11:28:01 +0000
From: Charles Keepax <ckeepax@opensource.cirrus.com>
To: arina.kharlamova@mbzuai.ac.ae
Cc: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
        patches@opensource.cirrus.com, linux-sound@vger.kernel.org
Subject: Re: [PATCH v3 2/2] ASoC: wm8994: free the Mic 2 short IRQ on
 component remove
Message-ID: <axFSQQryFpz6mWnU@opensource.cirrus.com>
References: <20261201-s2p-v07-v3-0-c6f80695b6dc@mbzuai.ac.ae>
 <20261201-s2p-v07-v3-2-c6f80695b6dc@mbzuai.ac.ae>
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
In-Reply-To: <20261201-s2p-v07-v3-2-c6f80695b6dc@mbzuai.ac.ae>
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH4PEPF0000B60B:EE_|SN7PR19MB7333:EE_
X-MS-Office365-Filtering-Correlation-Id: 062d3074-da8f-48b4-e7d3-08df51307f64
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|36860700016|61400799027|23010399003|376014|4143699003|6133799003|18002099003|16102099003|22082099003|10067099003|56012099006|11063799006|261026140227099003|261028144727099003|261022105027099003|261021121427099003|261102123227099003|261026121527099003;
X-Microsoft-Antispam-Message-Info:
	mFQ5+/LGev5MPlskjtTF93mkpWSI8AgQXHOUghOPS0oCQ80NyCbP1bDa+mEOwEraqtEJ8g3rpDT8Ng5jyZgKtihkIE4kPuNBsOq8+R8wfu1Jpwfv2IhxoeLRcEnwZ5RUWLJMp+rgWJiUi4umVmiv47tI7Q8Wf34BAUodn/OWZo42jVwvGykTsSNGBrOqDihelN7NhGeTS0ZZaL4LXMVdeULNXA/zNdE6i7qCOUng2/RnNt+12C8GPQnNH9ailuamDNMWnfXXojmpDQwrAJnIkikeoYTjcXXfZ8v8KXc6Ox9M2t/clc25TwyX2He4+ufUTSskioR/KAwiJBiMtDNvFa83bt+rKTGgmuZYBOnYSnrMD9y+LUUK3Ztsc5AuyItnU8jyEf8ZdMiZrB/faRt/DaugAztrqML3N2gf/ihbhzUA/XcT3wIY/aCpeILnsdrPEn+w21ak1QUMmhM45qEhmOEy02V/kBbKggXJQctQGvu7RpEjrtLwHTv6iowXqnEcI/a/lLPGvHn4S45aZOa6XomFm+W1f/i1oy7JPVKyqH6kxXVtNUW3wOrqiioZmk2VS+cMQylcV1ar9BeAzfJY2Er16OBX7hL+OCEdBo7b6nH6S/ePadKh4MF54OO4mm6PeaFh88uqG4FOxnPezQPAE755vyU4o1CAyr29Emk4/u+EsgneaE2ZRPpGh6nEoQdhrRsZqCgmlamdBOwMQPdRVw==
X-Forefront-Antispam-Report:
	CIP:84.19.233.75;CTRY:GB;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:edirelay1.ad.cirrus.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(36860700016)(61400799027)(23010399003)(376014)(4143699003)(6133799003)(18002099003)(16102099003)(22082099003)(10067099003)(56012099006)(11063799006)(261026140227099003)(261028144727099003)(261022105027099003)(261021121427099003)(261102123227099003)(261026121527099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	lXh0u0MFPCTOROShY+v+30dsKv/jfmNtvpiTki0XZUPQG+G/tnMYTWAGZbZWBHwiEioRb7PMfwcVUyilfNCZzLfKBEbeY8jliYl+dFJJ0dq5QxPb1ficxVudBlt8rKJttOvcrZCt/L65AKMyNm2Y/NDeyk6bfriQsDKCXZSPZwe8hTCT1BEg+PtK3GLvQwrHtiwQWPuWvfVT+mfV0ZwiR/wnNbDV6ApUdU73UJCgdKNCqds5pLaSNP/aAjHCz4sNYSNDLguD8Yf+6AutdvhgvIaUU/anw0qu5PL51/nPwX6hHRUrvB2UDg4lAtZ70WZ8y8v5qGj7uLrYssD0EZAXPGnQO8RKN+GyI76BUealH/ieMBzAYkE4XppmFNF7DrcSVxegCihMXfhxFMDUZLp3XLYxc+04AHjUhuELgjouaF0tweL+w5aZkoz/Dhm2ZlqN
X-Exchange-RoutingPolicyChecked:
	mZsMTbynoE91MZUI7LURYHdt0yF2TXAi2cy2t1Cbj0q0SVqCXSzK+RXr7GKLbti2qRcin0kHWVIIQ20TDvjfMSRB+kNiZ9Ibw4FTd+42wk8lmVab57bjMrTpACKOJLUSwoL2CYaL1aMC2tGJwPTidslvotaW3NWEAvL+78XQABylPlkJNSwMYCeh6Zm50TkgqYgXjbMOyJeLF58XQ3r9UV28YaAgHuRHd0m/QKBZPqldTecnpkFi2+RIzhSGxT45tz3ihfrL/5+yaEl0lhA75874JhwyC/lC3F7CaHaPWQEhKTFHU8vhQAyoDzGasLbn6meSTvdq4H/k7N4l0tO67w==
X-OriginatorOrg: opensource.cirrus.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 11:28:04.4449
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 062d3074-da8f-48b4-e7d3-08df51307f64
X-MS-Exchange-CrossTenant-Id: bec09025-e5bc-40d1-a355-8e955c307de8
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=bec09025-e5bc-40d1-a355-8e955c307de8;Ip=[84.19.233.75];Helo=[edirelay1.ad.cirrus.com]
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TreatMessagesAsInternal-PH4PEPF0000B60B.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR19MB7333
X-Proofpoint-GUID: pk6dcg7GqGwB92-vq0S3n0UZsheKSqTG
X-Proofpoint-ORIG-GUID: pk6dcg7GqGwB92-vq0S3n0UZsheKSqTG
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA0NSBTYWx0ZWRfXwijlzZkaMOyF
 e3IfTbx6OS15NjQ09Z5hFQEmdKEASy23qTE3u/lZKd+jl9sr0LhnUWTaqV0k3kor94cTilUf7Pf
 StyLdajLSUJxcUxZg2nzDa666w2noYg=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA0NSBTYWx0ZWRfX4y9tnPIkI5FA
 UAD1EAOEGVNFnOtYuD8jWvqnIdc+8tm+eLRSUjVGozftNCnI85dpLB0qeFMOEuYlES0RvrZdV08
 Akw6DTljDdh83tvhMO7mFtaUow9o91+82CXmiia7ppCRZXxf6GOkS2WEJlY62Y7eOnFIs0V0RKE
 BXTgE2IfZ130F0xnk6lSHs7jcAwHfFSyHsFPJdaHEzKumgE3hiKKpv48gDEtuzADLxtCoWszFkt
 u7Gp0ReCb1vnRPQ1x2wgvLSZqE3zzlP0uUP8K11xvpmWzBpiUdgv9qXXAzN/rdKxnVbdaNB+dbp
 FuZuDIDLwC41cQTBEJYsu01g5MWK0wA9zuXYg/5y6EbRvgyOQ0gOP4F5xu8KrF/ZV9mNm4Qt3vc
 W66DET/nuAV64UO1bcSCSzN9/a3llaHUmuZfbRjbA6Womzkcv1mP7Q0D8AhIuApcEcxh4oDty5M
 +zr29RqLbXXMWMizOBQ==
X-Authority-Analysis: v=2.4 cv=S7xMU4sP c=1 sm=1 tr=0 ts=6b1152c2 cx=c_pps
 a=pIxuDyK9WH7y4W83cC0qcg==:117 a=h1hSm8JtM9GN1ddwPAif2w==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10 a=RWc_ulEos4gA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=iX4cTi3TZMoOKdANLEfx:22 a=KfkQE9S9VqCBgivYGm0O:22
 a=w1d2syhTAAAA:8 a=PLzbJTWp-eIg_KYTrOYA:9 a=CjuIK1q_8ugA:10
X-Proofpoint-Spam-Reason: safe

On Tue, Dec 01, 2026 at 11:25:23PM +0400, Arina Kharlamova via B4 Relay wrote:
> From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
> 
> On WM8994, wm8994_component_probe() requests the MIC2_SHRT interrupt,
> but wm8994_component_remove() does not free it. The handler stays
> registered with the driver data as its cookie. A later probe of the
> component cannot request the interrupt again, and if the codec driver
> is unbound the handler can run with freed driver data.
> 
> Free it in remove() like the other microphone interrupts.
> 
> Fixes: 9b7c525dfaa9 ("ASoC: Support WM8958 direct microphone detection IRQ")
> Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
> ---

Reviewed-by: Charles Keepax <ckeepax@opensource.cirrus.com>

Thanks,
Charles
