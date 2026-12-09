Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.152.168
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796815620;
	b=bBwhRZVT6SjwcDfnVQVve+h6Ro1/p6ihqKMztPDCVGDOvcghRAaXIXhdmyNCvnF/ifqb
	 p2NeAfDHWPb1eHqVLLSM6lDo/kXdgbekAvJZ8iv/BWB4W5cuUNUbYP47a9EEOAp/FmKnl
	 3m6L5WhJcDf61IaNVVBVXzxcQim9wgL9bD1neEbQXFtNtCJFqgDWkwgGlCQ4k3fHfYXvX
	 ieWpmMREFAw5KvPdC26qzBwj2IYVhTF0ljtVhhdTPiW3rJmXOhg3wzrruEnE4++Fgg29l
	 gH2FuR7uaaljYMEDlS/NcQWYPotApSEQ4mmdsGSmnvaMBRT5QPhjyxWDXB9UdpsjDbw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796815620;
	h=DMARC-Filter:Received:DKIM-Signature:Received:DKIM-Signature:
	 Received:Received:X-MS-Exchange-Authentication-Results:Received-SPF:
	 Received:Received:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:From:To:Cc:References:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-EOPAttributedMessage:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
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
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Reason;
	bh=0yTxpZz9Wm+8XLptP4M3ByaAVcfYaClrx/BiNw1os/4=;
	b=v+PGhhoSRqX4QTWLF4d2dxWJocqekbK0rEkl9PItwxgflVp+tJNgEK+61rfMwnGU4qeX
	 jkoRoc8YDe3D0/yJzvDGNqZj87BwQMZ6bTVoEco75Ckwxhh8KaHgENMj9zOFDK3i6LG8u
	 sefiaEs5SqKiSCRPS3A6WwM7apUeL3rO1Rb4Gbs6bkgA/HHq1eesCmxMRPSvTdXzfjses
	 EraomWqHhSen0ZcjGkX4zfbUKg8KjwKBEPeGNI323FOoxzkvoVwhfjR/j76VaHBnQSXvo
	 7P5ENB/GO3NLQ3MGf0xoidL6ldCGXsozAZEll6cDrguTStt1x3qkvHelDx1wHWJ4SfA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=opensource.cirrus.com;
	spf=pass smtp.mailfrom=opensource.cirrus.com;
	dkim=pass header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=pPr+sQpG;
	dkim=pass header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=VHpGUHp5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.152.168
Received: from mx0b-001ae601.pphosted.com (mx0b-001ae601.pphosted.com [67.231.152.168])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 609BA606A31D;
	Wed,  9 Dec 2026 11:27:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 609BA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=pPr+sQpG;
	dkim=pass (1024-bit key) header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=VHpGUHp5
Received: from pps.filterd (m0077474.ppops.net [127.0.0.1])
	by mx0b-001ae601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9BO5MI890213;
	Wed, 9 Dec 2026 05:26:58 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cirrus.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	PODMain02222019; bh=0yTxpZz9Wm+8XLptP4M3ByaAVcfYaClrx/BiNw1os/4=; b=
	pPr+sQpGBfFtcnj9XmazkcYvjo79iT7F844w22vFLpUQxT6Y4vFGei26klyNtGRF
	hrW+3jNWYzPW6ERQYTqOYv5KfDuosFWngN1o/YoSQ8Bn1MVTdMe6m5jrLBeEZiNt
	C0kLMP2a6MqRQoZnI0GWmzxM5DuZG8CEru/0Ist8FN8ij0h9OXOIRsCIWRSYdC/K
	VssSCBdQEhpAbJeS5qH23CWgaA3/3uWstLIwmEQ1nJMd0psovWsz/lgfNom2TVti
	JguYA6078iRgzTQEuOSe/lvGryBIU9SQYOMoriDAlEj1JqaVHdj+FOLPcogIxP7h
	1+sll8SiqeBovLJjbVKe9Q==
Received: from dm1pr04cu001.outbound.protection.outlook.com (mail-centralusazon11020100.outbound.protection.outlook.com [52.101.61.100])
	by mx0b-001ae601.pphosted.com (PPS) with ESMTPS id 4jcfx1x23c-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 09 Dec 2026 05:26:58 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=K0krkeGjzI9R6kyYMxAOqZp4My/5mbtgYMZ6zwIL31u7d/3hM/T+x5y2qDjqk32D/i/suhqPAOjYiSHqbohS2DOI7e5GnZeH5FADb4P0QE/1dRKU1GdPpbfRzlDLEkMJRoNB6AolFCp0l9zChf531SF5+c+xi1HNNIVO07YzmoXToWMATd8ZUeADqnSu1FF71FlPoIX7zcTFc33mZbaO6matZFNDCvcUX7wbLiwqeQVhR0CSFBqZtvD7PNOTzT7kSxu4FfHq9eELXY4gY9xDz1gaV41/iSmdGHuPzXFxGqAMHDrFlzRx2JUyqRBhQQm6RDEdnSmdOTD6NY4hMI1c+Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0yTxpZz9Wm+8XLptP4M3ByaAVcfYaClrx/BiNw1os/4=;
 b=FitqCEKFrDaxzN9KvfHKQrV8yfAtsYigBGpNYmIKaQzfF/wz55Wc8zZbvHsG+FFI7AjcbQnxm+t9wxPu5iuywh5btWBgCWImBWu/B35AYNh1SXVrWci+cGT7f/zHPYipDwIcITEsU72I5IwveKUFuvFLz8FAvDgvIB7iwKeKpVMqgc6UMjBZUNupC3ihBB9hhTuGAGlWkNrA1bRinNv2ggv48Ymzel96so0hL+B9yoaHgb7SynaFpSQKUPZjCJglVMxh1jsjwwMHO+tAOFqlWAygoR8+S24eF2fJqoVTlUrljMihKNpN3Yjqq4yNp4BGLsIgBxdl4IBoHykCM90KQg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=softfail (sender ip
 is 84.19.233.75) smtp.rcpttodomain=cirrus.com
 smtp.mailfrom=opensource.cirrus.com; dmarc=fail (p=reject sp=reject pct=100)
 action=oreject header.from=opensource.cirrus.com; dkim=none (message not
 signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=cirrus4.onmicrosoft.com; s=selector2-cirrus4-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=0yTxpZz9Wm+8XLptP4M3ByaAVcfYaClrx/BiNw1os/4=;
 b=VHpGUHp5uizJbhlQO07TOsEnfdQ+YOfpv08v1PTCjGe+Hg4p4sTQ2wzb7r156XKxOK8B2v4MjRgWPsiqu3hjKTAFUA2FCzZEm1f58nfneekdKinimnugyPOZ2Ds89YJfhzqzd9RcjWVK0L3Q3uXcND789o+fz51GebPyHA0Tv2M=
Received: from BN1PR10CA0009.namprd10.prod.outlook.com (2603:10b6:408:e0::14)
 by BY3PR19MB5155.namprd19.prod.outlook.com (2603:10b6:a03:365::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Wed, 9 Dec
 2026 11:26:54 +0000
Received: from BN5PEPF0004698C.namprd02.prod.outlook.com
 (2603:10b6:408:e0:cafe::a6) by BN1PR10CA0009.outlook.office365.com
 (2603:10b6:408:e0::14) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Wed, 9
 Dec 2026 11:26:53 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=softfail (sender
 IP is 84.19.233.75) smtp.mailfrom=opensource.cirrus.com; dkim=none (message
 not signed) header.d=none;dmarc=fail action=oreject
 header.from=opensource.cirrus.com;
Received-SPF: SoftFail (protection.outlook.com: domain of transitioning
 opensource.cirrus.com discourages use of 84.19.233.75 as permitted sender)
Received: from edirelay1.ad.cirrus.com (84.19.233.75) by
 BN5PEPF0004698C.mail.protection.outlook.com (10.167.245.41) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6
 via Frontend Transport; Wed, 9 Dec 2026 11:26:53 +0000
Received: from ediswmail9.ad.cirrus.com (ediswmail9.ad.cirrus.com [198.61.86.93])
	by edirelay1.ad.cirrus.com (Postfix) with ESMTPS id 4FCDC406543;
	Wed,  9 Dec 2026 11:26:52 +0000 (UTC)
Received: from [198.90.208.12] (ediswws06.ad.cirrus.com [198.90.208.12])
	by ediswmail9.ad.cirrus.com (Postfix) with ESMTPSA id 49500820273;
	Wed,  9 Dec 2026 11:26:52 +0000 (UTC)
Message-ID: <b1bf2b66-de48-4a39-bd5f-1cc6143bf81c@opensource.cirrus.com>
Date: Wed, 9 Dec 2026 11:26:52 +0000
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] firmware: cs_dsp: Split coeff block header and footer
 into separate structs
From: Richard Fitzgerald <rf@opensource.cirrus.com>
To: tiwai@suse.com
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org,
        patches@opensource.cirrus.com
References: <20261208112935.651665-1-rf@opensource.cirrus.com>
Content-Language: en-GB
In-Reply-To: <20261208112935.651665-1-rf@opensource.cirrus.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN5PEPF0004698C:EE_|BY3PR19MB5155:EE_
X-MS-Office365-Filtering-Correlation-Id: 96087298-7bb3-4629-800d-08df55e75354
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|23010399003|61400799027|376014|82310400026|22082099003|18002099003|16102099003|56012099006|261026140227099003|261028144727099003|261026121527099003|10067099003|261022105027099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	sdeEu/JJQGjZSeMB72sw7U6cwsGZdHwCIOxCWBebU7xNh5U2Q5r01dwRvhva/3m2E0jKVyeobC4zVOgyaM02BGqcYuGGsz5wUOExR8KcKCAYrAV3enJS94ZKHATXsKJxlgUAucQe8S3OdpnqusXJk10AtzeDIgX0Zr6SxBl3gn48i/rzfQ4zHCcwKPwdQxT3h7B0xQ1Qr/rrsqje2zTR49wXO46LA+G1WFerpstsJVeFx+olTWQvMAYaNxwztdqIr+3u8WXWCnkE9Ywxcq05MJKjP8s81OyCaHCE8Q6zEf+8p3uTq86lF6o0l6FcLbxOh0IaGfapSdXHXNYGxN0uH6hOGcOvkDWQBqRMcVSau6qGfCVcJkBw0/9tLuL15iSvldBYC2ag+EbQX7yT91MzvVB2Tgh/HNXNspcln4UuLlZkfgIzYLYOTjSsndxh6yeL+xU/MqTvMEPSfAxGaPLSQ55TdN5h/K2PR7edY2zys3ns3SeTJ5q33WLaHhpKEDoS/sXAzcyplN5lTnJaM/OJ4qnwzphvuOzAZ7sdj+6rwEJvhiQ1Cnut/8fopg2/V2NJOpZLRQtmkYNxvDV2vzQQAzAQs+orTp6z6r7Td3VIev8eLQ9q3a7g7ut/uMnHJJ4yCIlLRK357Y/gIiP5IWMAko/oj8Gff2v8+KZIl98lLcIu4gDidsHdHSMbEU6MiQfSncSjLAmtG9eC+CdXtellPw==
X-Forefront-Antispam-Report:
	CIP:84.19.233.75;CTRY:GB;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:edirelay1.ad.cirrus.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(61400799027)(376014)(82310400026)(22082099003)(18002099003)(16102099003)(56012099006)(261026140227099003)(261028144727099003)(261026121527099003)(10067099003)(261022105027099003)(11063799006);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	CAnS8iT8zu+f6QDbvvTqJJnRg+XZZxCW3zVo7OQywtUtW4w51tS3eNRLyhZQbnb4bgjy8zdVDXIHPE99QsrK5B4fosnxSSVBOFIHdCrmzIwGcaKwY6q5eVFud0YnDxOWWaw+NMhQMYW8v/xQ4iu9lMxWQpQ58Dcd0mnN+pwHMNxszmskKWveLP2HSS68XoPrkJ89lkd02DE8hRQ9ZeRnJEfhNc0NajKcjlIz8ReIVzHF2ptYme8K7wBgawSRLHSFheJivEeJskPfN7Je7OFaUm5TS7IIdwWaX1YbDsTMAy4FYLuLlELiAZpbfK/7yIyGwP78TWsQSqfVZ8hFXu7QCWRmpPkuSYOGKCx8dHyzz7H8svge8mSDApUhyQUwj0s+VYFXOLDEM9ci9OS6oXRaGOqIdnyrTLr56NlqghgL3uz7T7BcMABLPE6xkdf2XTbO
X-Exchange-RoutingPolicyChecked:
	abQM6cntXfGMBLWEPhVUUGeV/t1IVhdLoDn0TLaNNm+DIm9Y0rGkNVyVeI0e4W14V1H6M/J+sjoh7rxUdhIIoL/tQGOe1d6neCefMndLPWo/4PzBv4e0+inNUF35PWkde63qoyb3J8NZvfNX8Y7IZT/OuNznbWHJZssV9LYlQlO2mvJfk/w42HM20n8Gxy0E6qYCbSOj6A06F1ISuGhQr/WXoZe4o2MxR4nhHROcPrlhX3wxvOPYL+uWTiUeTrmoQE43QXHDWgddzVfpLiHHcTHwQllh7mKNJJY7o1dcFmfO/5vFakh8j2WwWm0hWywk8JLDRIlXG7uhWgDDjlws+Q==
X-OriginatorOrg: opensource.cirrus.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 11:26:53.1616
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 96087298-7bb3-4629-800d-08df55e75354
X-MS-Exchange-CrossTenant-Id: bec09025-e5bc-40d1-a355-8e955c307de8
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=bec09025-e5bc-40d1-a355-8e955c307de8;Ip=[84.19.233.75];Helo=[edirelay1.ad.cirrus.com]
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TreatMessagesAsInternal-BN5PEPF0004698C.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BY3PR19MB5155
X-Proofpoint-GUID: 9LXyqKaP1EgulYq8kt4QIfGVOo0I_mxG
X-Proofpoint-ORIG-GUID: 9LXyqKaP1EgulYq8kt4QIfGVOo0I_mxG
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA0MiBTYWx0ZWRfX2e1XDHlj5jUo
 WGRk5F4Dbqz481OhnwjafS0zqY04ExwlFZjslchX0bnUFTNtm9ZedhLe8p/9RkpT9R4WP7f9kyA
 6w5PplODU5jLR/zwYcer/G53n802uC4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA0MiBTYWx0ZWRfX1YMngdyoDlSX
 E5bQjnV/9IG/hoUk0p2zN5AmgoQXPHxitoRKUT3Jc9T3baSs0o4kEJ4qqD/fbngH+ru87FhIPzh
 ywy1gD79PvtMjZ/LJX8lmQ8kRL9oPRxjfWg7AiJ29F+0WyWDv4xcDdKGaROC86yrvdhqOUl+Ish
 qRT9avSS3UxHfkiv+HSUHiSmTgJYjzCcZxFdOFLsxZpzgkCatkCQwPAV91CtYfqKlQq/6RY7AhI
 1BNRwmw2rjusw17w27cNLc2LWV40TE6T0tfQ/658oHjVPe/uDghP+5COGo4vTEsmf+8oKXTvOfr
 +iZrJFcWk+kksJTwsNW14vQCrneezAEAWYBCqeStFgnFwAgE75AmYBE4o4Qbd3yoNhmYKkKzo71
 cGteYnpJA2a3tmpMeDhDpNDsOqNctivRV2T6B9BhgZXoO+rCLs05IzkUh7JvwBwwLf3wW2dU7g7
 TjETsQGf3qyO5swmFsA==
X-Authority-Analysis: v=2.4 cv=CeCdd7rl c=1 sm=1 tr=0 ts=6b193b02 cx=c_pps
 a=jMJ9LDLnn2qgWNxml4ptOQ==:117 a=h1hSm8JtM9GN1ddwPAif2w==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10 a=RWc_ulEos4gA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=iX4cTi3TZMoOKdANLEfx:22 a=KfkQE9S9VqCBgivYGm0O:22
 a=u_9x0IxcDMOnmqdvQBQA:9 a=QEXdDO2ut3YA:10 a=QYH75iMubAgA:10
X-Proofpoint-Spam-Reason: safe

On 08/12/2026 11:29 am, Richard Fitzgerald wrote:
> Define separate structs for the coefficient block header and footer fields
> that are common across V1, V2 and V3 wmfw formats.

Aargh. Sorry, I sent this to the wrong maintainer. Should have gone to
Mark.

Ignore this and will do a resend to Mark.
