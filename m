Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.152.168
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796212734;
	b=qnTGMTQVWkTNXKeF7bG1LFq3wk8pcwvV5/DSNOTGNj4x13kFRAn1ptfRMikUMiSxXiV0
	 UoWjKjVHkqMn90DRxUeehh2id2+GQXELUr0gfxWIUrCEzxbYvziEIIX/V4InBybgRnGo4
	 RXkvyFAKJZzuolMWO1elwYcz2bURB2kSlk9Bu4yJ8N9aF1jSzwTTtyyO7rkZLzQGkcZ3H
	 Lvcfw2xPInG7X9xiytV7q5TyL7xCHRAtnpsvJ+SyN/evZAYboI4Yh//fSda1MYcZSBJye
	 Hln/5vw1uhr8KFFuNhzmYghzHZ/UE9Xr9MkZaXp+enIRT2X/2S2sVmtl41/04BfMLbg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796212734;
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
	bh=/yz0bdTz+awVQq0fl3jQeE+TC0V4X1vYS5YQw+jLoCI=;
	b=bSXJQsj14mOTeFlBpfRihZ+DLsW1j3rmAuhe3d04tn/qR89N1N+2wNcKyhn1ih6R/OfA
	 KdoKDxHW7D8llH+rlh4mymgRLZkcfb/6NxFYEOdzfMeJyF9cdStTVYi3vTOxq1ZACY1iP
	 /lh7hUs9Pb8iuv7uyk7Hf/Vd/Q3UzCAmyECcxs71REVFt6SYquCJtbidWzWV6AMCrjrqQ
	 f58INir/lGLNaKrJBCuq/C60aw64FP0goOzQsW8XMRzx3Qd2YIB15ad5Nzmuk3zqN/Guo
	 mu8P9RH3TRA2IF8uR1IOfj5vbYtSEwiz993GCuRStnkcioXi3vRKDvUyoONR4+mxJ6g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=opensource.cirrus.com;
	spf=pass smtp.mailfrom=opensource.cirrus.com;
	dkim=pass header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=RPvGdMnM;
	dkim=pass header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=R0aujWSM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.152.168
Received: from mx0b-001ae601.pphosted.com (mx0b-001ae601.pphosted.com [67.231.152.168])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98401606A31A
	for <linux-sound@vger.kernel.org>; Wed,  2 Dec 2026 11:58:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98401606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=RPvGdMnM;
	dkim=pass (1024-bit key) header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=R0aujWSM
Received: from pps.filterd (m0077474.ppops.net [127.0.0.1])
	by mx0b-001ae601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2Bqpft433101;
	Wed, 2 Dec 2026 05:58:22 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cirrus.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=PODMain02222019; bh=/yz0bdTz+awVQq0fl3
	jQeE+TC0V4X1vYS5YQw+jLoCI=; b=RPvGdMnMK8td9Gs4J8RgR3F+inMe32aysT
	ZINAln5ra2z22mg3z+07RgddkBJrDvrZXNdvsQxecJ2hxL/TF4jAr3s4W9PTOHtv
	cs8stn3eY1908cuEDxVWcj7syA5od2p7vUUHsX4I7L+hYhCTbfov+GYmrqKW4P5a
	dekMf6wanz9YnAGBdPB7/X/HgxAZaZ2QvnJ52C8fbs15sKHpwmy50on5jlJtxIAc
	n5lZd4vQaczrWRpNnV4dP9RJasbS4MVK8gd8fTtjukTXcMKs5LL41t015z9vuTd4
	8Fsh1C5J9GIxu43h9Rcd+g+cd7c/rKuwlycM/m9a3vqQ/WYc3G6A==
Received: from sn4pr0501cu005.outbound.protection.outlook.com (mail-southcentralusazon11021125.outbound.protection.outlook.com [40.93.194.125])
	by mx0b-001ae601.pphosted.com (PPS) with ESMTPS id 4ja81fgsn6-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 02 Dec 2026 05:58:22 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=CEgtx4tg0bvQmOG25Zhg+wg37PNQjZha9RNPWbcmJT0dG560e+jKdZ0brOfLnlPs9o0Ort2s56sJS5zaKKZPK4+tJ4n+8jwPQ7pTJFsGMuHYC303FYVXK9LP25ToMpMQHiyQGgLUP7Vtt3LQZ3JkWscQMgK9q0dm7iPGyropLzaTdLe5S4Mmmk+BA5z9DR8AKG1hdpxyEZ4J2/Eo0ayYHdEJlGXDn9a37B/fceh93nP0pA8oW589davc9FbfPSq6rE2IEbmRgP9EweDfEMcb+gq3sbj2CEnLRs6fzZoQAZv1rcs0/KXjYTUcjJLx2ENgGvGx/BLPzV0iV423tK1PFA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/yz0bdTz+awVQq0fl3jQeE+TC0V4X1vYS5YQw+jLoCI=;
 b=MHZ29ZwGVSebIFqmeZ20cuVkn1uLqaU8+0l6o5P+38Js2I75Hf4UnL/vOrRFo7/nrkXeSamVrrGl6L2JFMy0dzaSHjajIy1KluUAOz6LNGRvqTvwBlesIG9sh0XUThnw8T9urrVcH/JJFL8Gbgr68t419jkeD2CEvQPJKgzeBCOvQKNsIdXzW+Fghm0S78rJP04Sz+mtChT4jxu0iVPxmkksb2VS2f1zW97pNE+uZVM7mrVheL8lUdFyFiAFffy6lsC/24P3K+B/jpcSk/VgXUeYlOC0/fzeVAPCUMEDOYZguFVCvE2gVcxmjXhE2j7ptmeyZ1IrYpsYS+DZ2/ndXQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=softfail (sender ip
 is 84.19.233.75) smtp.rcpttodomain=cirrus.com
 smtp.mailfrom=opensource.cirrus.com; dmarc=fail (p=reject sp=reject pct=100)
 action=oreject header.from=opensource.cirrus.com; dkim=none (message not
 signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=cirrus4.onmicrosoft.com; s=selector2-cirrus4-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=/yz0bdTz+awVQq0fl3jQeE+TC0V4X1vYS5YQw+jLoCI=;
 b=R0aujWSMFKC07SBY6aBCTEz2vtacGKk9FSnpmko7Gi95IeQ3dJDaOaHbQVvggjuWb7eZemm+q4neQF28N3tHJ0LWmdcovC5NF4m4lUFnHcByU5CqQ2fWNxgGnG3y91BN9cQXYvdBj/+gTNJL5VdzBqr8SqQYQ1J7rFV8/aIwvUk=
Received: from SJ0PR05CA0027.namprd05.prod.outlook.com (2603:10b6:a03:33b::32)
 by PH7PR19MB7607.namprd19.prod.outlook.com (2603:10b6:510:26b::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 11:58:16 +0000
Received: from MW1PEPF0001888D.namprd03.prod.outlook.com
 (2603:10b6:a03:33b:cafe::73) by SJ0PR05CA0027.outlook.office365.com
 (2603:10b6:a03:33b::32) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.615.6 via Frontend Transport; Wed, 2
 Dec 2026 11:58:09 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=softfail (sender
 IP is 84.19.233.75) smtp.mailfrom=opensource.cirrus.com; dkim=none (message
 not signed) header.d=none;dmarc=fail action=oreject
 header.from=opensource.cirrus.com;
Received-SPF: SoftFail (protection.outlook.com: domain of transitioning
 opensource.cirrus.com discourages use of 84.19.233.75 as permitted sender)
Received: from edirelay1.ad.cirrus.com (84.19.233.75) by
 MW1PEPF0001888D.mail.protection.outlook.com (10.167.249.164) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.5
 via Frontend Transport; Wed, 2 Dec 2026 11:58:08 +0000
Received: from ediswmail9.ad.cirrus.com (ediswmail9.ad.cirrus.com [198.61.86.93])
	by edirelay1.ad.cirrus.com (Postfix) with ESMTPS id 146AE406542;
	Wed,  2 Dec 2026 11:58:06 +0000 (UTC)
Received: from opensource.cirrus.com (ediswmail9.ad.cirrus.com [198.61.86.93])
	by ediswmail9.ad.cirrus.com (Postfix) with ESMTPSA id AEEBA82024C;
	Wed,  2 Dec 2026 11:58:05 +0000 (UTC)
Date: Wed, 2 Dec 2026 11:58:04 +0000
From: Charles Keepax <ckeepax@opensource.cirrus.com>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: arina.kharlamova@mbzuai.ac.ae, Kevin Lu <kevin-lu@ti.com>,
        Baojun Xu <baojun.xu@ti.com>, Sen Wang <sen@ti.com>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
        Peter Rosin <peda@lysator.liu.se>,
        Sylwester Nawrocki <s.nawrocki@samsung.com>,
        Shenghao Ding <shenghao-ding@ti.com>, linux-sound@vger.kernel.org,
        patches@opensource.cirrus.com
Subject: Re: [PATCH 2/2] ASoC: wm8994: Put the MCLK clocks when the codec is
 unbound
Message-ID: <axAHzIYdefdhQ+kY@opensource.cirrus.com>
References: <20261201-s2p-lpr-asoc-v1-0-bd21e3a7a9ae@mbzuai.ac.ae>
 <20261201-s2p-lpr-asoc-v1-2-bd21e3a7a9ae@mbzuai.ac.ae>
 <60ac068f-94d1-43fe-89ba-8c6868e66d7d@kernel.org>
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
In-Reply-To: <60ac068f-94d1-43fe-89ba-8c6868e66d7d@kernel.org>
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW1PEPF0001888D:EE_|PH7PR19MB7607:EE_
X-MS-Office365-Filtering-Correlation-Id: 90528800-2e92-4881-1646-08df506b8843
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|36860700016|23010399003|376014|7416014|61400799027|4143699003|6133799003|18002099003|22082099003|16102099003|11063799006|10067099003|56012099006|261028144727099003|261022105027099003|261026121527099003|261026140227099003|261021121427099003|261102123227099003|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	wZL09ihZNqg2TMf5MbHq4psDPvJXNZbCCAnMs7BGTVVIWAN3eOO+1IjzdGyQx5AIWIulQaPR2JZr8xqcSY9L6RBmIRq9PHSfB2C4D6RNh+p2KnXVfcOFIYJWlxwMZgMm24lQ2YlLHihwrti1KRJdZCOYmhEkOxxHFAUuoNlLE+zeeglkFRXjllFZFs/h5SjqPJ0fO+NYGncbvDDTBuLPFQIj21ywuQcC9W0Caxz9yWk2CtOGuiX7VAHr6Eurkhe8YI0qo836ffB71aBGXuxwNKIk/05okxg1zLkud0VOimKo6Pf0YVeCjPdePaLNBwKZfZ4r5H//+Ku83e0J2YVpVgwQSlU+Gfwfs8rorLCaniCUNVCy2dMAtRWNVT3uL0mtsjc6Xz4MGn4r5TJg7d9Zv7AzAxXK5RalPSHIVRp2I82209MXHSHNM5pNf79D7XpYk/gUVySQydX1q3bLCWF/2kPEZh44oS52EbnIfvekrKpGTOdHLPMBifPeP6xWE4xJA9DvTujUfG62cnFwTBIpzYxxKeJnnJ9Z7/MxOBbG15ynUC9lhKN8IIc+ohwfJDaHtSHesF6mAJZRlR12WWO4moD+f3jIvVlkX8oGLx9k72bSBpni6mrUzXDPcuzd/d1MfeFk6x66NFuKkykXdUb5cF212O2FhWvC5mcRAGNHCtwACZcCEjVLtbnimb0a8b/xke397ARph3QJSf5jpVAjvA==
X-Forefront-Antispam-Report:
	CIP:84.19.233.75;CTRY:GB;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:edirelay1.ad.cirrus.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(36860700016)(23010399003)(376014)(7416014)(61400799027)(4143699003)(6133799003)(18002099003)(22082099003)(16102099003)(11063799006)(10067099003)(56012099006)(261028144727099003)(261022105027099003)(261026121527099003)(261026140227099003)(261021121427099003)(261102123227099003)(261009223027099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	Zs4YjJTHqhDXDjIyEsJ/i4lbMQ3uNwfvluOPzIRmyCS5Tza9dqTGJ1DNFQpaqfp8O0dZIKfB2yMhavjURt+R+apcl1G6ZgsNPY9rfbSgwf00F1g+qmwEnELqaD55tlshcPAUzmHWFcG0bG8ApbF8fp3ymtbZPtLOwYPl5QAZEtwg98wj5VE5Lg4cyJs9teIkC9g7sg/++Yp5qTUBQ4oWGYpIT83aSmTkE9tpEjpeeQ8ZbAigzdkjii2ST2CHtJhYrY4rqJjD2lbNalVQ70HwtZK7NaX/ufDa7OSER8Hw4EjKNFBsD7d9aPOWaa4lnvMrjqvVsI+uWJ5BgrvzrgF9ggtbBMQIbbMDJgvJk/66FnDazMEM5pv27aKxM0LRIlJd/dq2/P4aAsMRZ0bQbDRdUbFpCjIVXAsFMgSiX/eGDPrtkAG5vg+LXLhf/M37JwTY
X-Exchange-RoutingPolicyChecked:
	AyO6i0UJuxKI1HBonhc5IIsSUdpasd2soYIXWZdbT7BoH9E/DhfN70nWAEZfm4PTBsiaO6CD2zYTxKZDbacqxfUmejzNGX79nKAJVdUwZV184wqDfEVmobmpidu2kZ+PyqM8oNCHGod9sV4wFosfH59LytgtpbeBu1c5AEg3VVLb8dpuR+t59ut2Q6qMH2KH0QOuOzSRhfmIkueXmqPnBuocaf0PdbdGqzKoIWPO4Y4pgMwS2V1HRXwTGkr1CuUxehZfYIAGuCgzBo61DBvgLoeaSFELYy0S5E1owTHSLcK2F/ugfMZdjOt9nmKh3YCUgOYrvsAk4ymoJSbK4r/TNg==
X-OriginatorOrg: opensource.cirrus.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 11:58:08.4465
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 90528800-2e92-4881-1646-08df506b8843
X-MS-Exchange-CrossTenant-Id: bec09025-e5bc-40d1-a355-8e955c307de8
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=bec09025-e5bc-40d1-a355-8e955c307de8;Ip=[84.19.233.75];Helo=[edirelay1.ad.cirrus.com]
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TreatMessagesAsInternal-MW1PEPF0001888D.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR19MB7607
X-Proofpoint-GUID: LBVI8Mw478TjstUC-cUXiosLgt7kKbx2
X-Proofpoint-ORIG-GUID: LBVI8Mw478TjstUC-cUXiosLgt7kKbx2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA0NyBTYWx0ZWRfX3hJtgrrdxlP/
 a5d3LQqjL60Vzz8kBYzvCrvf68EJtX4E1T26xuZGwPqKLEHZqVLSwegTFRFaTOk6xDzybZZ64jL
 82rSEuT89EG+0s+u7PwPcAjrjaymFvk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA0NyBTYWx0ZWRfXzx5h7PAZTaQP
 sZwFzs0AYpb5ZSIFIFLnCX7DguFQSE0x8uVSiwH9uWYQh3TsG8QAZsLz+tg8q4FRkcnYrTtzt8F
 qSS7FIwmpMn/b2wVLN2ZlnxN+ZG0Yt7qDeaXKuQMV6UmS/4iQUwiJ5wcYfMB7YzVnnaahjZh6a0
 avyfNkUgb3yarTjfJB1BJMQEPlmSKD4yReu/ZJjo7sxBpuJWoI6cbWKNr9jknH4u1T7wbVPDq7L
 p/Y+NKu64boo5zO7ogLxmm59EFbOBhpdMoMKWSy++l1UFFF2DQIyJ7sUVcj6SViz2TYhDwbPmlX
 qOsGAFo4ipC6gTVT7RKSUcxeMegTu7ycMIZxS65U/8fBq2Op3NJWaEtuVUaiQRtz+3ZgNRn828l
 /FEaU9Aqhc8MiiCClSluihazl/yys1dVyR5a8xOUUxKW08/RtQ9Zf7ETXKp8zYEtdFnb5fBNY+K
 wXmZ4/tft8aEINX/6Hw==
X-Authority-Analysis: v=2.4 cv=S7xMU4sP c=1 sm=1 tr=0 ts=6b1007de cx=c_pps
 a=zgxwnwFdFZm2O07vxbsARg==:117 a=h1hSm8JtM9GN1ddwPAif2w==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10 a=RWc_ulEos4gA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=iX4cTi3TZMoOKdANLEfx:22 a=KfkQE9S9VqCBgivYGm0O:22
 a=v5HWEovUeIOxjS0XKRAA:9 a=CjuIK1q_8ugA:10
X-Proofpoint-Spam-Reason: safe

On Wed, Dec 02, 2026 at 12:24:29PM +0100, Krzysztof Kozlowski wrote:
> On 01/12/2026 20:25, Arina Kharlamova via B4 Relay wrote:
> >  static int wm8994_probe(struct platform_device *pdev)
> >  {
> >  	struct wm8994_priv *wm8994;
> > @@ -4720,13 +4727,17 @@ static int wm8994_probe(struct platform_device *pdev)
> >  	wm8994->mclk[WM8994_MCLK1].id = "MCLK1";
> >  	wm8994->mclk[WM8994_MCLK2].id = "MCLK2";
> >  
> > -	ret = devm_clk_bulk_get_optional(pdev->dev.parent, ARRAY_SIZE(wm8994->mclk),
> > -					 wm8994->mclk);
> > +	ret = clk_bulk_get_optional(pdev->dev.parent, ARRAY_SIZE(wm8994->mclk),
> > +				    wm8994->mclk);
> 
> 
> I don't get why the clocks are get on the parent device, looks like some
> copy-paste code, so I think this should be fixed instead by
> devm_clk_bulk_get_optional() on this device, not on the parent.

I believe this is because its an MFD and uses a node for
the whole chip. Maybe could do something with copying the fwnode
to the child first the getting against yourself but not really
thought through if that would work.

Thanks,
Charles
