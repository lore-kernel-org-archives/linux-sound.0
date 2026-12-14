Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.152.168
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797249453;
	b=Sc84QmwOy8yb2phQcwn5gDvFcE/sXYZeGHZA3a+KxrbLyDwaw052TFvWps2NoLvAdVc3
	 dhuzCn7ovCe6+w17ZpJ3lWQgleKr7RIM1pEHVNq7mjO31R8qMcaTuxq7sCzNCZbQsJ9le
	 zSEC35WiBnGZSAR9IMOjxKN5stzM/CLAvqgdainx2zOMF3nhSS1UP4pmNgsExqvkuGGWH
	 wWdIlsuksaWMdsyTr9KW1H+xepBZDFCYElBOCvB/Mia8x2RNDBLIHr00u39bkc/LL6o+d
	 DI9a3kwR+gflzH4hE/uv909v7I4QVRySBvn+C6ZEBD+iZzVb93gmqolVdI5BeLn1Kuw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797249453;
	h=DMARC-Filter:Received:DKIM-Signature:Received:DKIM-Signature:
	 Received:Received:X-MS-Exchange-Authentication-Results:Received-SPF:
	 Received:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-EOPAttributedMessage:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:Content-Type:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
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
	bh=TSXZlwhgTC5JyjYmpVzRS7Emu7BIRqNVkDJuYXHS/QA=;
	b=r5Z+Z1hojn6Oc1v5cOTUEYw3rLT7ra7DGRUbxYDI9S58oMVnTKqifMKCQ0CYgPSkOIpF
	 ihDsLplAvPs+UXzrybBRh6zb5k0Twn9EUFzX7Fqol8LrqD6lvSTf/GoooJ5zSbAJTP0ap
	 CcayID4y2/Rh5JjzHF27alvDpcDYoWKQ0o+voF3HbHgYG0NcIXSN/E2nZegpZxEPjcFUt
	 aWsMByAgwL0VgLVF71yXPHhfJlut8pziMU6D9tDuN+K+Ig6W221dkZh8XUdQJDusFfhn1
	 /4lV6TqyNvsahnxHk9jTnI4rWL3bOpD6Z+5fsU/KPfHbKTf0vfls29+W803zZxST2Mw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=opensource.cirrus.com;
	spf=pass smtp.mailfrom=opensource.cirrus.com;
	dkim=pass header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=fcrhmZ1j;
	dkim=pass header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=Ofu2yJX1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.152.168
Received: from mx0b-001ae601.pphosted.com (mx0b-001ae601.pphosted.com [67.231.152.168])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56385606A31D;
	Mon, 14 Dec 2026 11:57:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56385606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=fcrhmZ1j;
	dkim=pass (1024-bit key) header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=Ofu2yJX1
Received: from pps.filterd (m0077474.ppops.net [127.0.0.1])
	by mx0b-001ae601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBv2BJ679527;
	Mon, 14 Dec 2026 05:57:30 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cirrus.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	PODMain02222019; bh=TSXZlwhgTC5JyjYmpVzRS7Emu7BIRqNVkDJuYXHS/QA=; b=
	fcrhmZ1j+XKl18l42ccGfKrdCCuwoz2IJjegYjf/lotaIMu8+ojFBe3wU2Aorryv
	+i5WU9KEwPP08wnmpbTW208vpr2vkaqdej5OLmgF7Aa6IlG8HrHfBOdJAIq9ztrM
	mP8KhW6CDjiJFR7xzMFohKGBZ+zc0lnS30pOd3AqprllihRTUuZHSLfgKrPKhfso
	DMtwGa3BGjddL8IQJIHwKcUzp6t4LpPu7JqxPgTo40YSANp9vMAlEKpayHr6RDbc
	0C1dnhp3Y7M3GvYnYoRfp6chUAdYNurHoqTInenBcSnGO/88F3gk5+yW64nn8sgW
	qWpogtxZEDNFhUUPxnqhhA==
Received: from co1pr03cu002.outbound.protection.outlook.com (mail-westus2azon11020080.outbound.protection.outlook.com [52.101.46.80])
	by mx0b-001ae601.pphosted.com (PPS) with ESMTPS id 4jhn5j1asq-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 14 Dec 2026 05:57:30 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=r7SkbIyw7FZNar77QgZt6OWvYnrO7QaC1qNVtYzvsKacVuxtneGFgsJiQpbQKanWmjLE89P4swF6XZsQdSwCyQO4Y1ggN3TVAEl5lBuYDR8aCzikBE5GUGte7rBfj9vJL/TsWoRhq1G2QIB65z/raWpLDk13yfe2cD/w1sg50u2c2RD7LPMu98P+7IVraCmV2g7FjAN/+KNqm95iIbwG/kt58yRY5KgwutFBPH7P08+sTUbjcgQKQmwn4OYbQkAH4xoseqsRLgO9fczH7uHJuyg85DjqE8CBxY5trEylrlGxyepgdg2Ya5wVe5ovrds4IWKdqoZCAN0La6wypJGzDw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=TSXZlwhgTC5JyjYmpVzRS7Emu7BIRqNVkDJuYXHS/QA=;
 b=T3gIVe+JZsujuC6mRBwUA7n99gz+bf3pFz3rdWIgXqNE4hZjMDCyI4iaK9jSPDVogs+hD0I7RhRC1d+nps82O7ByTeL2g3yTp1IqjlR4gsJuIXJDR1SdFKrFpeFcqojEXTHK/2CZYGu7TjSaYE7pZgGFN7bL7LeiWZQh3mQvYB+j3HrMwc//QRseXehkohNKvYL/NK+SFkyhlzV3ExqPMI6AtZ/5B7bG5XpU1fL4F83TZtd3XkhOBZmX0Txt3R4ZPkA1kf9X3OE1vRNLeT2HK6ytkpjL0uKWnd7CVVp7sBWTchQMbQ+OYVEDfsz7XCI8h7p5pLWssP/Id2y2ICSCpA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=softfail (sender ip
 is 84.19.233.75) smtp.rcpttodomain=cirrus.com
 smtp.mailfrom=opensource.cirrus.com; dmarc=fail (p=reject sp=reject pct=100)
 action=oreject header.from=opensource.cirrus.com; dkim=none (message not
 signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=cirrus4.onmicrosoft.com; s=selector2-cirrus4-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=TSXZlwhgTC5JyjYmpVzRS7Emu7BIRqNVkDJuYXHS/QA=;
 b=Ofu2yJX1iqimcPzxooOFZPhk+znQGHmQA1srmHQO+0EKrfR3ttcmBK913sLAbA9cD+BGzHGwM4vNKa1Bs0PBwE8/KZQMSeiZQDjGjUmHtNqPnPS/tnYX/wP1jHgOhJI3A0Ve0p6VWtx3z4XMS3OJOzRSc257SBgKEa+dKt+nj98=
Received: from CH2PR15CA0019.namprd15.prod.outlook.com (2603:10b6:610:51::29)
 by PH7PR19MB6039.namprd19.prod.outlook.com (2603:10b6:510:1de::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Mon, 14 Dec
 2026 11:55:25 +0000
Received: from CH01EPF000BE943.namprd02.prod.outlook.com
 (2603:10b6:610:51:cafe::23) by CH2PR15CA0019.outlook.office365.com
 (2603:10b6:610:51::29) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Mon, 14
 Dec 2026 11:55:24 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=softfail (sender
 IP is 84.19.233.75) smtp.mailfrom=opensource.cirrus.com; dkim=none (message
 not signed) header.d=none;dmarc=fail action=oreject
 header.from=opensource.cirrus.com;
Received-SPF: SoftFail (protection.outlook.com: domain of transitioning
 opensource.cirrus.com discourages use of 84.19.233.75 as permitted sender)
Received: from edirelay1.ad.cirrus.com (84.19.233.75) by
 CH01EPF000BE943.mail.protection.outlook.com (10.167.244.135) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.6
 via Frontend Transport; Mon, 14 Dec 2026 11:55:22 +0000
Received: from ediswmail9.ad.cirrus.com (ediswmail9.ad.cirrus.com [198.61.86.93])
	by edirelay1.ad.cirrus.com (Postfix) with ESMTPS id 3440F40655B;
	Mon, 14 Dec 2026 11:55:19 +0000 (UTC)
Received: from ediswws06.ad.cirrus.com (ediswws06.ad.cirrus.com [198.90.208.12])
	by ediswmail9.ad.cirrus.com (Postfix) with ESMTPSA id 19EEE822540;
	Mon, 14 Dec 2026 11:55:19 +0000 (UTC)
From: Richard Fitzgerald <rf@opensource.cirrus.com>
To: broonie@kernel.org
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org,
        patches@opensource.cirrus.com
Subject: [PATCH 3/5] ASoC: cs35l56: Merge the SoundWire DAI hw_params() callbacks
Date: Mon, 14 Dec 2026 11:55:16 +0000
Message-ID: <20261214115518.175744-4-rf@opensource.cirrus.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261214115518.175744-1-rf@opensource.cirrus.com>
References: <20261214115518.175744-1-rf@opensource.cirrus.com>
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH01EPF000BE943:EE_|PH7PR19MB6039:EE_
Content-Type: text/plain
X-MS-Office365-Filtering-Correlation-Id: 1debdf30-cac1-4b18-06dc-08df59d9228c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|61400799027|23010399003|376014|82310400026|16102099003|18002099003|22082099003|261021121427099003|10067099003|261028144727099003|261026121527099003|261026140227099003|261021123027099003|261102123227099003|261022105027099003|261009223027099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	BRdg+CgwZpcOqYAjf2YfHD5uLuRC4hO0XpHOkl5Qda8wXYeTsjIXXES4mFnlEYTZHv+B+bD3V3rTDaEp7y/JFVMP4hocis7dG9GwU4//E0D2f2D0XYFQ3WxtoW9OPbGHnhuKeIFXUzu6z88ub+PwOh2yfRlQWtNMsAg8R55ab7vfyggy5tsJd6URUz/T0rsauip/1zF40mGnTK0tVS5tpAcx6FLlIOv6J6AZv+wSODgkNbMKtoi/b4JGI4/RpFvQ1Z4VaOV9iudtVEYxHeTYWiEVFR4hXb4k76bw9l+WvpcTE6l7PCvzHss3io8w20wA3V8ZZNWqyGlCM7B95SaHN985f6Kl1rFawb10uHFca1nxkfhTlvypkSX7SjqE4rz+vkrojoeSa1CCXc08ldejJ6lUCyyA0t2GJrySLJprbHtPYY2AQoiR3xrkzne/VYQOImDOXJvohhl/iDLDNZGBwv5WDXBc9N/Fyz8mSlAruNKI9Tvv/Jx/uJF4G/NnBCZn73e+Ycwyjh+iRY6SdV76stcb7z2ShY5JtO8Ym/pjNk7cX82Zli+XCtx/A8rgROs3i4eK3Cx7nk79BNuuiff962BbGufZmkV8Xo4hZ/+nA2Xqztg/5icBz1vmBjgNIQx3KhlMgXlawMktj/EU2k8RAqxdrLpcraVpSbLqda75GeWOffUoCkS17iU8RRMGFAYMobqfM+e7WOV88goqLa/yXg==
X-Forefront-Antispam-Report:
	CIP:84.19.233.75;CTRY:GB;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:edirelay1.ad.cirrus.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(61400799027)(23010399003)(376014)(82310400026)(16102099003)(18002099003)(22082099003)(261021121427099003)(10067099003)(261028144727099003)(261026121527099003)(261026140227099003)(261021123027099003)(261102123227099003)(261022105027099003)(261009223027099003)(56012099006)(11063799006);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	QnyV1X6YbS8kPhKq+IFnZpUBfKyW12dBtc+9u8vwx7JCOvwhiqky12SFnZrz0uUjh5XGtH2VefMn8dcF0g69imCUvbl9/nrvsfa9yhAtFnn4ZdGM5d7gvv6RQJFtL+/+IhmJXKMLt29IPlCo3oE220Ho1WNt5X+Zb+7wDRFtsOSdu6sxe/ZEAyesyWDlE42+EZRUoF2EM1rh4guS0iZdJ2+01Dfaf+jGyFAS5tV2MYXw7Xc0HlFzHI0YeX/8exP1tuJ+KgYasr9U7ajQXRWGitVF95scoMqAHvtMfjR4Jtb/ewaWNo4E9b1HSMC7dMa1Y3EEXqeg20SeLCOAHZg2urj4vqjkltEwWp3DPeuRnz5ejmNgOVadeonGCAUZoen5gBO/j2CAiAjHWoVZsoxgX0uVAfOYkq0BUJsYPIABtPkfTJRMN/Maf8vX3RvbF2It
X-Exchange-RoutingPolicyChecked:
	J5CAYASVvwf5KqjGGpykh/vMGqqOBnumNzeq3oAVkSrn9Y1wIbVN3UM8LuEPWqPk3os1kza1TZr+r0WfqWM0RDL9JZKauLEshxH4KHCFdI0Gxu7zDYW55FHsgLdLFCJB4eLUnA6axjPHdpQnGeSrtCdl0Rq0WrmmQR9lepPfVycOrlx3y1Ng2QqdXzlSMngGV/+L+Pr07xS0ERwHj4oNRtBYM/cjXBXX83l6yTWI9XwzSAQobF48qFJEi0LlGO+3p8MV8rjDX2N+gelB5nioxN/ElvLZr8YuAQCfqiU39UFpODmv3W4xeerD84AyZHLe+f1cqrbtQhtjaCiXidFa9g==
X-OriginatorOrg: opensource.cirrus.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 11:55:22.9915
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 1debdf30-cac1-4b18-06dc-08df59d9228c
X-MS-Exchange-CrossTenant-Id: bec09025-e5bc-40d1-a355-8e955c307de8
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=bec09025-e5bc-40d1-a355-8e955c307de8;Ip=[84.19.233.75];Helo=[edirelay1.ad.cirrus.com]
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TreatMessagesAsInternal-CH01EPF000BE943.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR19MB6039
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0NyBTYWx0ZWRfX3kAXWpd33uC9
 DkzuJ9IWKHgV+ESPs30mItFIPKleuX1xIk2JbT/z0nujimDBjVaCIrSpqf1/OMP5kKAMZfA8ulr
 tFlDHId9J732UVKv17SrwRhXNU1ReSw=
X-Authority-Analysis: v=2.4 cv=eYmo7LEH c=1 sm=1 tr=0 ts=6b1fd9aa cx=c_pps
 a=mPoTjFGc+mEQF3C7Fih31Q==:117 a=h1hSm8JtM9GN1ddwPAif2w==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10 a=RWc_ulEos4gA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=iX4cTi3TZMoOKdANLEfx:22 a=KfkQE9S9VqCBgivYGm0O:22
 a=w1d2syhTAAAA:8 a=T4EG2zOiPyL-svjoTvoA:9
X-Proofpoint-GUID: zrh8LxUV8LnYvJlcbm9_wouGwRoY-XI0
X-Proofpoint-ORIG-GUID: zrh8LxUV8LnYvJlcbm9_wouGwRoY-XI0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0NyBTYWx0ZWRfX/+jC6JtVaZiU
 MJj5bMuA3/pXdiT6CU2X3miiUaoq7ABkVFL4tn8p6mif/uW02dxpBRjs7aVp1qA2I9vIEy7ZJlp
 oo81FO7DFu62hD3Q2A6i4sKTCBLmqt2RbIdQqpxsJOBQ+ForDyrFOGtecIWQhqTZDK+qo/HNc88
 hiY2d3EGVfyaE0/MuLu94dKxSux0GBJb8XWDuVg4FG00oiO4StpE/t2o8L/lXddejOwFRgCQ6Wh
 tmEYhTLJfaxoMKOWdYi5KQ/eDvrSHvxo5gQQTMf9+9AyoepjmSr5SdN3ZGbyBZQrCE6wntXAhKS
 4RxkBH5azfVeTIXxI7Rk6rXQb30siswj/5RSc4RPOP8HF0UXsF74ZKMV1w7aeEbXyOWjqUKy8rR
 P50dZJ+gcdulwaXB1ESgcg899Ml+Lr7Ryi8sLLvc/8P3xgckM8uPsBzMaIQZwwIzVGBtZKDHRSX
 yCNAlz2+ghQxw3ULGEw==
X-Proofpoint-Spam-Reason: safe

Use cs35l56_sdw_dai_hw_params() callback for all SoundWire DAIs.
Use struct snd_soc_dai_driver.base to pass the port number in to
cs35l56_sdw_dai_hw_params().

The code in cs35l56_sdw_dai_hw_params() was simplified by previous
commits so that the only difference between it and
cs35l56_ot25_dai_hw_params() was the hardcoded port number.

Signed-off-by: Richard Fitzgerald <rf@opensource.cirrus.com>
---
 sound/soc/codecs/cs35l56.c | 53 +++++---------------------------------
 1 file changed, 7 insertions(+), 46 deletions(-)

diff --git a/sound/soc/codecs/cs35l56.c b/sound/soc/codecs/cs35l56.c
index be86255fc15a..3f4d5782e6b6 100644
--- a/sound/soc/codecs/cs35l56.c
+++ b/sound/soc/codecs/cs35l56.c
@@ -670,7 +670,7 @@ static int cs35l56_sdw_dai_hw_params(struct snd_pcm_substream *substream,
 	struct sdw_port_config pconfig = { };
 	int ret;
 
-	dev_dbg(cs35l56->base.dev, "%s: rate %d\n", __func__, params_rate(params));
+	dev_dbg(cs35l56->base.dev, "%s: rate %d\n", dai->name, params_rate(params));
 
 	if (!cs35l56->base.init_done)
 		return -ENODEV;
@@ -679,16 +679,12 @@ static int cs35l56_sdw_dai_hw_params(struct snd_pcm_substream *substream,
 		return -EINVAL;
 
 	snd_sdw_params_to_config(substream, params, &sconfig, &pconfig);
-
-	if (substream->stream == SNDRV_PCM_STREAM_PLAYBACK)
-		pconfig.num = CS35L56_SDW1_PLAYBACK_PORT;
-	else
-		pconfig.num = CS35L56_SDW1_CAPTURE_PORT;
+	pconfig.num = dai->driver->base;
 
 	ret = sdw_stream_add_slave(cs35l56->sdw_peripheral, &sconfig, &pconfig,
 				   1, sdw_stream);
 	if (ret) {
-		dev_err(dai->dev, "Failed to add sdw stream: %d\n", ret);
+		dev_err(dai->dev, "%s: Failed to add stream: %d\n", dai->name, ret);
 		return ret;
 	}
 
@@ -717,37 +713,6 @@ static int cs35l56_sdw_dai_set_stream(struct snd_soc_dai *dai,
 	return 0;
 }
 
-static int cs35l56_ot25_dai_hw_params(struct snd_pcm_substream *substream,
-				      struct snd_pcm_hw_params *params,
-				      struct snd_soc_dai *dai)
-{
-	struct cs35l56_private *cs35l56 = snd_soc_component_get_drvdata(dai->component);
-	struct sdw_stream_runtime *sdw_stream = snd_soc_dai_get_dma_data(dai, substream);
-	struct sdw_stream_config sconfig = { };
-	struct sdw_port_config pconfig = { };
-	int ret;
-
-	dev_dbg(cs35l56->base.dev, "%s: rate %d\n", __func__, params_rate(params));
-
-	if (!cs35l56->base.init_done)
-		return -ENODEV;
-
-	if (!sdw_stream)
-		return -EINVAL;
-
-	snd_sdw_params_to_config(substream, params, &sconfig, &pconfig);
-	pconfig.num = CS35L56_OT25_CAPTURE_PORT;
-
-	ret = sdw_stream_add_slave(cs35l56->sdw_peripheral, &sconfig, &pconfig,
-				   1, sdw_stream);
-	if (ret) {
-		dev_err(dai->dev, "Failed to add OT25 stream: %d\n", ret);
-		return ret;
-	}
-
-	return 0;
-}
-
 static const struct snd_soc_dai_ops cs35l56_sdw_dai_ops = {
 	.shutdown = cs35l56_sdw_dai_shutdown,
 	.hw_params = cs35l56_sdw_dai_hw_params,
@@ -755,13 +720,6 @@ static const struct snd_soc_dai_ops cs35l56_sdw_dai_ops = {
 	.set_stream = cs35l56_sdw_dai_set_stream,
 };
 
-static const struct snd_soc_dai_ops cs35l56_ot25_dai_ops = {
-	.shutdown = cs35l56_sdw_dai_shutdown,
-	.hw_params = cs35l56_ot25_dai_hw_params,
-	.hw_free = cs35l56_sdw_dai_hw_free,
-	.set_stream = cs35l56_sdw_dai_set_stream,
-};
-
 static struct snd_soc_dai_driver cs35l56_dai[] = {
 	{
 		.name = "cs35l56-asp1",
@@ -787,6 +745,7 @@ static struct snd_soc_dai_driver cs35l56_dai[] = {
 	{
 		.name = "cs35l56-sdw1",
 		.id = 1,
+		.base = CS35L56_SDW1_PLAYBACK_PORT,
 		.playback = {
 			.stream_name = "SDW1 Playback",
 			.channels_min = 1,
@@ -800,6 +759,7 @@ static struct snd_soc_dai_driver cs35l56_dai[] = {
 	{
 		.name = "cs35l56-ot127",
 		.id = 2,
+		.base = CS35L56_SDW1_CAPTURE_PORT,
 		.capture = {
 			.stream_name = "OT127",
 			.channels_min = 1,
@@ -813,6 +773,7 @@ static struct snd_soc_dai_driver cs35l56_dai[] = {
 	{
 		.name = "cs35l56-ot25",
 		.id = 3,
+		.base = CS35L56_OT25_CAPTURE_PORT,
 		.capture = {
 			.stream_name = "OT25",
 			.channels_min = 1,
@@ -820,7 +781,7 @@ static struct snd_soc_dai_driver cs35l56_dai[] = {
 			.rates = CS35L56_RATES,
 			.formats = CS35L56_TX_FORMATS,
 		},
-		.ops = &cs35l56_ot25_dai_ops,
+		.ops = &cs35l56_sdw_dai_ops,
 	},
 };
 
-- 
2.47.3

