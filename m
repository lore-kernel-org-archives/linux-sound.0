Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.149.25
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796297160;
	b=HvdJfZXxJCbZEMiKpATaAIxKY6WXsz1nZpxlGOD+YMH2Fvn+Iif7V8IJOf1k17kpO3GA
	 45ywD1g/T8GbLgeXrtUFeMMwn1Cbzsm5jjFnu9gVJ66UN5zk22ZbktYuPzksDuhrcAVQE
	 0fcCD4cx0Se1VF1mMQ2XOJd5G/zOagdyKYM88yHExsPcyhd76DXhe7BI0csEoOwQVjSOu
	 S9i7TUi0/09/mS4mHhWBfrU60KNC1W24V3Dm+2BbCdbl+hLYCQKAdV0or1LIz0O+8dlhF
	 p8uBBUQMH63BHOAKgAjvCcTakh6kjeHaU809N5zWW2c/NVKjE1sv7ERCsJ3PuRJGwIQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796297160;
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
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Reason;
	bh=3JwpgaYorvltdceNmxhjkH1X2ZX5lU09eOiXQCRTO7U=;
	b=e5uOzxGnpu2HuBMEeyOdY4Wlui9qhQi1rf0Z60HbHmq3OtgRzeGHPIcFoFNYEnS8CBwq
	 QEZFUSxVyW9OmSw27jYfpSAGjHhU70hkrhVN/FMSLkT28Iw8/e6KS1gGins5ac1a6TCnZ
	 RAjwlYdHXAFV0Y/CuJD+7AtdJIQk3E1xf8IufcAJrqy0SIIerE4gElEYCLYUa/mkOo+py
	 OfiIyndTKlkms7W74P7wo18gIJqfUmqacVxlEQOnaWENZcxPRq/KxDzI0E58o8WHGOmbW
	 q4OHhIoqTerH6P5x8GdsPwdyNCZTq3aipp+v7yu9qYctDuhR77dBva6q5/wAwV2p+WA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=opensource.cirrus.com;
	spf=pass smtp.mailfrom=opensource.cirrus.com;
	dkim=pass header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=oHkVja5W;
	dkim=pass header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=pe5nNZYH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.149.25
Received: from mx0b-001ae601.pphosted.com (mx0a-001ae601.pphosted.com [67.231.149.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E553606A322
	for <linux-sound@vger.kernel.org>; Thu,  3 Dec 2026 11:26:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E553606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=oHkVja5W;
	dkim=pass (1024-bit key) header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=pe5nNZYH
Received: from pps.filterd (m0077473.ppops.net [127.0.0.1])
	by mx0a-001ae601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3AUvvq3451053;
	Thu, 3 Dec 2026 05:25:46 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cirrus.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=PODMain02222019; bh=3JwpgaYorvltdceNmx
	hjkH1X2ZX5lU09eOiXQCRTO7U=; b=oHkVja5W224Blr24WciykhMUb/KA2M82fx
	W/FwO4lf4IVaS5tkIxKGUej7CAIBrHEAtkj6o9dIB/YHGKLvJdGyctoURZDLf/CV
	DGUVgijLIdOJEJ6cNboxgD+sMb+h9iZpiUo42WHFzejSYkxJhKOzS/RMmEZXzE/6
	bGogKoQvTmlaR6YY+GVXNl4NYeR1EnD/bO4FPEYwE7lKmFOkRDvV+bDrKSuWYv2q
	i82WCVwYFWDefPAyFZkWzWPPXZ0YPl+n52d+Nz0aiPjK/FLKyhA9Tl1FIKLavw7y
	il+LXA6v+5hOWP7m/XOk6SR10/dqs1eXIi59eCo1q4amTjyEQhpw==
Received: from sa9pr02cu001.outbound.protection.outlook.com (mail-southcentralusazon11023076.outbound.protection.outlook.com [40.93.196.76])
	by mx0a-001ae601.pphosted.com (PPS) with ESMTPS id 4ja81vjagn-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 05:25:38 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=XEqIViZsTzATAWCIlYOi9j80Ot0DFjf5DSWkvfywLa/BsBhCSR0NiHwBdpLUc/5M+76MSupEg+IVFDo5PocKBm06k7y/37wv/sOWyvCjyUoZAz0SDrZWK7BEAZf8afx87H0AZ9n1Oj59LSlrQIuuOaRsmEQQ8x9MOLzMiOVC8LJ+0Ql2YzAJzWGO40B52njuOHayfYFLUYDvDZOXVki2wbxhYoX0l1RvUOOZYp00gDUOvdY1u8gCXAzwQ5n8gDrsiKRQLR2bS4Mb/0fOHg1GKkH94w1S4TAmduI4aJtGw+79vJOGBtIPjJT6bofEAO4qg174DImRHVNiV4QZc55jaA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=3JwpgaYorvltdceNmxhjkH1X2ZX5lU09eOiXQCRTO7U=;
 b=L2eVdp6sxDhDaT5Es++irpW4olWR5sl1Iyn8XxwfFSjo8lpWy/Hp1j6iqiFoTXRzhN+9uIxyYaBfCBY+qnyvHRcRuBS+qoeKFPN2hCNV6grdrcXgz6wjMcgh+LpKselfpZypTCv+kiOU5HX16AR1RUgxBR627csNLvG+R8cFzY8vloxu4HQl1ta5Bnvaxf3037ekXSAI4CC0o/KVTcHmalF32es9Sw5WVoHWQcqSj35g1fLQACgUcqtAFopamRq+K+DCU/DjqxmlibWhQ+fuFqy0XheqhT95TiU+yqPCcVoLeBH3C0ceRdkFHL1CzqaYM4zE1a4gNWwmXZo08bFhFw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=softfail (sender ip
 is 84.19.233.75) smtp.rcpttodomain=cirrus.com
 smtp.mailfrom=opensource.cirrus.com; dmarc=fail (p=reject sp=reject pct=100)
 action=oreject header.from=opensource.cirrus.com; dkim=none (message not
 signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=cirrus4.onmicrosoft.com; s=selector2-cirrus4-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=3JwpgaYorvltdceNmxhjkH1X2ZX5lU09eOiXQCRTO7U=;
 b=pe5nNZYHaim16cB3WwefRNmazyHlFxbxDn+nHn8AKla5XSWAIe5zGbTyYEueLdeiwVBCJwauWicTsfXxWSCUNp6sJVd06rKI3rtsyiDp+qnFYjB7duts78x0MNgQXcdNGwIPmZOFiO19EoVmQeMb9ZCob3aIvTwP/6RALbTXw3M=
Received: from CH5PR03CA0008.namprd03.prod.outlook.com (2603:10b6:610:1f1::26)
 by DSVPR19MB997499.namprd19.prod.outlook.com (2603:10b6:8:3bc::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 11:23:52 +0000
Received: from CH2PEPF00016D4A.namprd02.prod.outlook.com
 (2603:10b6:610:1f1:cafe::2d) by CH5PR03CA0008.outlook.office365.com
 (2603:10b6:610:1f1::26) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.12 via Frontend Transport; Thu, 3
 Dec 2026 11:23:52 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=softfail (sender
 IP is 84.19.233.75) smtp.mailfrom=opensource.cirrus.com; dkim=none (message
 not signed) header.d=none;dmarc=fail action=oreject
 header.from=opensource.cirrus.com;
Received-SPF: SoftFail (protection.outlook.com: domain of transitioning
 opensource.cirrus.com discourages use of 84.19.233.75 as permitted sender)
Received: from edirelay1.ad.cirrus.com (84.19.233.75) by
 CH2PEPF00016D4A.mail.protection.outlook.com (10.167.244.119) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6
 via Frontend Transport; Thu, 3 Dec 2026 11:23:51 +0000
Received: from ediswmail9.ad.cirrus.com (ediswmail9.ad.cirrus.com [198.61.86.93])
	by edirelay1.ad.cirrus.com (Postfix) with ESMTPS id 16B8B406540;
	Thu,  3 Dec 2026 11:23:50 +0000 (UTC)
Received: from opensource.cirrus.com (ediswmail9.ad.cirrus.com [198.61.86.93])
	by ediswmail9.ad.cirrus.com (Postfix) with ESMTPSA id F3C4A82026C;
	Thu,  3 Dec 2026 11:23:49 +0000 (UTC)
Date: Thu, 3 Dec 2026 11:23:48 +0000
From: Charles Keepax <ckeepax@opensource.cirrus.com>
To: arina.kharlamova@mbzuai.ac.ae
Cc: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
        patches@opensource.cirrus.com, linux-sound@vger.kernel.org
Subject: Re: [PATCH v3 1/2] ASoC: wm8994: free only the mic detect IRQ that
 was requested
Message-ID: <axFRRGRp6RCgPqZd@opensource.cirrus.com>
References: <20261201-s2p-v07-v3-0-c6f80695b6dc@mbzuai.ac.ae>
 <20261201-s2p-v07-v3-1-c6f80695b6dc@mbzuai.ac.ae>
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
In-Reply-To: <20261201-s2p-v07-v3-1-c6f80695b6dc@mbzuai.ac.ae>
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH2PEPF00016D4A:EE_|DSVPR19MB997499:EE_
X-MS-Office365-Filtering-Correlation-Id: 07f4b6d8-eaf0-403c-ef57-08df512fe88e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|61400799027|36860700016|23010399003|82310400026|376014|18002099003|22082099003|16102099003|10067099003|56012099006|261028144727099003|261102123227099003|261021121427099003|261022105027099003|261026140227099003|4143699003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info:
	4bnJsR+j2yOj1PNoPx+jPKqwuIhABD9gMgyjIv/FbIr9FbHQSVH3AjXOBEhLT4reorDEopYKTI+U8rpnZ8t9xIO4J62fys0qHDpzIjqW7t1xSzUKGb/Y+ABK6L1kuA3oXFoxXbclhtFzw2VjEutvYQFQvKWTz9zyJLT+qOMmQPjh2JU8evxiRleEybXjeVjsrKnuBRQ+xFqtZfESmyDQgTxxVWGIrK0Ky5CRMdMc0yeXQeplGKVMEyRHifb20mQuNmJRpKvAS8wGOrUjH2ytOsTEu2YihFTg2hqmSeEmM88Hu4/0HYhNVlAdENF42YEehtPn5VaP8RcZaSUKhKeWIIMaT5RdZ79UG0kq8XabAiokWcPRmzkLIt/XSCZZLPlwWrIojdkDWkluJanFIjWgyH2BjGbA2LBy1foohbEA1pwMkSag4hltyaHBXcDRwKS9rOVlAck1nuwcv93xz16VlQoELYwZo+yYzpBIMTo70PeTfTycZ4R+suPZTJLdx38rmefTD7sFCNEfzg72GzZOguC/9tOMRnzCSbA12K6idPRyBxPAuXafZgI0vxScgHuZD1ssKKP4erJfzxXNrkJqB24/PGgjrjwjXFyF880Nr3CYrhML/dAok5XHVLcOuHtR87lvNsB9NZv5rDsqfLMFZlwOmFiDh8guyUyFvklr3MObgHgmLTAfZDHdkDcQLGziewQFDONiUzIvT0kRlntt7g==
X-Forefront-Antispam-Report:
	CIP:84.19.233.75;CTRY:GB;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:edirelay1.ad.cirrus.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(61400799027)(36860700016)(23010399003)(82310400026)(376014)(18002099003)(22082099003)(16102099003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261021121427099003)(261022105027099003)(261026140227099003)(4143699003)(11063799006)(6133799003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	H35RxuaO3f3bVCD/VWxB5iaSstQ2ilVSD5MDim5A+CDSdJTRCwTAvi2pCXhlyqddtKotMOR9a8hfaHkw0M3URvq4Fe9eyW2OneCA8hMb5QYHze4VG82cuqTgtex6ZeYpdjLjOTC8+x3bl66l3DwhPoqO54onVd4DdmyyqZgiLPTiiFe0srs4KLdoxGtxJMJn6VpF0RKjvM/Kg/uG1iNQtWpmHoJWqSvnwtpaZ1ouarwFqBtcH8GYymf6X90aBddqxa3+1hJPO4YvZBpqvMJRxWaFmT2mkywj6VfS40hXGHkxfJUKr9bTj4o2jcRdrt6QJ3TrWDSpua9cy/in7dhEzkRC9EgkvHakLz6togTAQIDUktjajQBIXUKUdFRmOKAocTcuBm2m7OLQECDJBYNsZGK7fFpoDgTQcZu8gwOGc/iY6aNy+uFJkujkz2kRbJ0/
X-Exchange-RoutingPolicyChecked:
	AKpZ0imRGg6al98MSBef26/e6cmyMEyifjoTPUxo/HrAgOeIdpWZzHtXcg9vjgxdwmZnqOGZ5NunpBMTFve6kxkJ1R6/qjoUCVs7xIP84FITsSAgAb+77ACws1ToqkjvgTVtCLdlgCKxrWptIPi+T0WWIoNDm1whtaGAP+glQ4pGDAcbzSNOZqCGkqNSwlrujIgc23GjXY8OTzdzG7xIFIvv4vgRE0z9sqUqaUJ+xd2efn0JGoXvZDG+hFXwF9FrgrZONv7veHxf7UV+Fkpet3FU3EJMMJPREixGt5EJCJ3MrWlVPlQeZWUhTcJUHWAmbDI9ONUk+ByH0qpd6PlGNg==
X-OriginatorOrg: opensource.cirrus.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 11:23:51.4529
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 07f4b6d8-eaf0-403c-ef57-08df512fe88e
X-MS-Exchange-CrossTenant-Id: bec09025-e5bc-40d1-a355-8e955c307de8
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=bec09025-e5bc-40d1-a355-8e955c307de8;Ip=[84.19.233.75];Helo=[edirelay1.ad.cirrus.com]
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TreatMessagesAsInternal-CH2PEPF00016D4A.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DSVPR19MB997499
X-Proofpoint-GUID: M12r8LqxCoiikRGPO4z7edKMlJRkIr4E
X-Proofpoint-ORIG-GUID: M12r8LqxCoiikRGPO4z7edKMlJRkIr4E
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA0NSBTYWx0ZWRfXz4j59naEje5C
 fM12hK6i7+YdFGDABNCoIt9C7AvCLfd5vhvBFmJmi1Kr4ELHcy31wFVKndZYu8g/Hkg3BpY+itC
 pL0ATA8ZVWPtP4Ue5lY2g08TNfmd+1w=
X-Authority-Analysis: v=2.4 cv=L7+I0OT8 c=1 sm=1 tr=0 ts=6b1151b2 cx=c_pps
 a=WCj0fYrPW/3OlnWPEMveVg==:117 a=h1hSm8JtM9GN1ddwPAif2w==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=RWc_ulEos4gA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=iX4cTi3TZMoOKdANLEfx:22 a=Dj2-6B8FqX4mGL0U3gbX:22
 a=w1d2syhTAAAA:8 a=azaVcKHBFZvKcFClgVQA:9 a=CjuIK1q_8ugA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA0NSBTYWx0ZWRfXwYIlYmbTm8ss
 yPuSJWfLfXfZ1ud2sfVi94N7+jnvOEHb+okws3Tj7mqALvh+rIja93oZ7+UlubFflwMzcDmJFlC
 roGfTpChXQDP95BlvK6n6VhuVSvphUwqpuEIJBLJUOWoYhviSkS96oWXPfyUIqsvgGLfYUUFz9D
 RaBhPADoYSm/3UuzMQChJfyjSefvNJ+7VvDqCs4v2KpvhJ21lJI22v7ZiDS6B8I1GC3KnDYYCVb
 6KbSUrvzJM8/vFqLNoyohuFFHBpVl8vwoISjS6BbEIoKzZj3J2HgCZUGRiYCekN4ZV0AW/yeIuM
 vEkNv+IeSYu2141RYQLzwSZg+/T64DtipLwbg+e/QWlMxDr+ETMq9gH/ka8r/Tpu63TYZx57bi4
 nFk4HBIBw3BQRBkQwSOuLmFFxPlblgItaZeanHgZqTykX2jENTZHuPW68w4nxuQEaBq1lTyWY3n
 N/p5Y3RvarZ3fZ3DQDQ==
X-Proofpoint-Spam-Reason: safe

On Tue, Dec 01, 2026 at 11:25:22PM +0400, Arina Kharlamova via B4 Relay wrote:
> From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
> 
> wm8994_component_probe() requests either the platform mic detect
> interrupt or the internal MIC1_DET one. When the platform request
> fails, it only warns and keeps micdet_irq set, so the probe error path
> and remove() call free_irq() on an interrupt this driver never got.
> remove() on WM8994 also frees the internal MIC1_DET interrupt when the
> platform one is in use, and on WM8958 and WM1811 it never frees the
> internal one.
> 
> When the platform request fails, clear micdet_irq and fall back to the
> internal interrupt. On the probe error path and in remove(), free the
> platform interrupt if micdet_irq is set and the internal one otherwise.
> 
> Fixes: 9b7c525dfaa9 ("ASoC: Support WM8958 direct microphone detection IRQ")
> Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
> ---

Reviewed-by: Charles Keepax <ckeepax@opensource.cirrus.com>

Thanks,
Charles
