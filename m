Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.149.25
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796912971;
	b=VlTm6o1KFzQJ+BFscgpczklAyrGhIWr72DYNWdZ2xafBXHRMDEfOHgACR+r4+XOCEvM7
	 aiR4RsBmf/Oh6nxcN6/6CGXbMWB94ElSlV85glFCTmZl8OREWNhYdtoXb7BQeskVsyeoE
	 U9jyFi21q13CVLqIxO/Yv23HUMNFwWIgbPbyNwcWnobI/Xgbt2EAI71bnnqpyUlxrq09P
	 bqU0hfDymGjrcn9vDN6ZXDQKrAriYXXJcpk/3Cf3IE6iv3LC1sNSDQfPPrVMJ3FDFSuL4
	 HfkEyWDMw/Cw3K9/Br+pdMFiVHWtWK7BPrKTJjV9nh1mjSv8Whyt8TYl4aJTt83ZRaw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912971;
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
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Reason;
	bh=9fJ4uXE2cFE4HPxjCxMgP5N6bC8TDAEteZIign8/mo4=;
	b=zhtsKxzx79QG4smYnfSdzGktxJQh3+jl1lFAr1jFfvdvBQA4FhL5Xl8EaC5RCBTmFlhJ
	 o160JH6eiadqJfK/omkgXqB7940e7j0di7OvtuX4CI389eiD/XD4K0xXbgzUIdYeUrigm
	 BEqNgs0g0D7bbUtAbhV9FMGUcMbGMgpbocBISeNphr5Kczmce8IjfJfSKhuInZ1vxZLNJ
	 DJRs64Ot1+VDBycrcXLEQ/7w7cVELJgA9t3Y7S8avEEV9+Do4NmiDnw65tl10Avx9PPgY
	 ik5yRfuZ7+OKP3sszZa1j3WhVTimvB1i6VzG4EASW7kUrQwxZP2AlxERMF8p2CqyDuw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=opensource.cirrus.com;
	spf=pass smtp.mailfrom=opensource.cirrus.com;
	dkim=pass header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b="Gx/3c6TA";
	dkim=pass header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=cThMc3vM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.149.25
Received: from mx0b-001ae601.pphosted.com (mx0a-001ae601.pphosted.com [67.231.149.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 811BA606A331;
	Thu, 10 Dec 2026 14:29:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 811BA606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=Gx/3c6TA;
	dkim=pass (1024-bit key) header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=cThMc3vM
Received: from pps.filterd (m0077473.ppops.net [127.0.0.1])
	by mx0a-001ae601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BADqkcp3006870;
	Thu, 10 Dec 2026 08:29:01 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cirrus.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	PODMain02222019; bh=9fJ4uXE2cFE4HPxjCxMgP5N6bC8TDAEteZIign8/mo4=; b=
	Gx/3c6TAIQQrkNAzED3LpHhOqfQAKAQh6DsGmHCcukZxJP1w4AUEBHn0Ae5PEieG
	xCUz3KHak5Z5a7VpzyUhsvIOU3gSWBeFRota0znblo8rZsNBQQaCBlwgvCIWd346
	TOw/yQZ9iI37cR9CvxNk4DM8A6INoFG9TKjjtmk/A4HCsrttD74sFC+NAyqAv2yW
	tKORhArLCqjQRWqfCJlyHMDxMIDogoxBklY9RGsRN8+GQx4cK/ydur3dsV+HkZZn
	v4dX9bOCK3c83aO4DwsR0YP2uwRczxcfJkDS8pxgFLCJPO1r84Q1ZR7mrOFq0sAn
	2h7MYE8H4am86g7CTEgfXQ==
Received: from sn4pr2101cu001.outbound.protection.outlook.com (mail-southcentralusazon11022089.outbound.protection.outlook.com [40.93.195.89])
	by mx0a-001ae601.pphosted.com (PPS) with ESMTPS id 4jeqveb4da-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 08:29:01 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Ca83ZdWTx7F/HeBpCVZsp/A9np/egxTwvKe1F1Wh3q2AfNI+Nq30eGpXHP+6q+fFMlXouSga9btXXlnGxC52mCGKSMY6rx8gjH99RI7VDO0ZReRz7hRDLOzihS6CfIsNfZl95+hjHiqHthn32uuOJJaZ0yk/b0xNqIIFlgAW5PDreoJhbDs+Wexj2d8PxbyfBGajeHhQToYJx2FetGgr89aBVEOsl5RvmDdbHVCjE+l5SAf+9ZDx5NsHp0OlWCheS0oCrGDiUG7LP4jTY42vHKtpPv5aJKZRo/V1aBucAEh+Y9Nih92zwZ635KDdjemI7ezsaw+pSVa4yq2JzK0yjQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9fJ4uXE2cFE4HPxjCxMgP5N6bC8TDAEteZIign8/mo4=;
 b=b5uvYxvcXZjBjpx1/M7FbgXfaafy3pz/VMMfjALK6kzArkDVPB8HpTd989m5d4y23TG0XxAN4Xjqu/MiohGlm+AUbK7vh2uucPmdbIp9ITAreTWUeiLydKMmGl2oHrcHaKpqoTPZ7MIrIwTcvVsqumNdOGMq388wvagcJiX/ppn5aydgyXtZFou1eae+p7IIrbsTpHjIMTdsQiSQHt8T4GwepOmdj9hWVCPTXSPSk5m14zhibfKbvtWWVZk8auwg6STY9WTnx38h4n+V6uyc6RyZOEUv3Vkq37wmPJCPO2tmJpgnU5nRTTd+RPlbw4Uwe5HjRvDh257gHoI+YQkCXA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=softfail (sender ip
 is 84.19.233.75) smtp.rcpttodomain=cirrus.com
 smtp.mailfrom=opensource.cirrus.com; dmarc=fail (p=reject sp=reject pct=100)
 action=oreject header.from=opensource.cirrus.com; dkim=none (message not
 signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=cirrus4.onmicrosoft.com; s=selector2-cirrus4-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=9fJ4uXE2cFE4HPxjCxMgP5N6bC8TDAEteZIign8/mo4=;
 b=cThMc3vMYVI40QAo7pb8mss15vfYwUNio8TtdsqpFjziALAxuPdJ/HuvSHYbu3rJlGH4UcdJulzlJqVZLmk86BixacTdSLusyzKL0L+TVx8lUXX2yD1O6l4glaNfXzJ2WlY7X1kfdWJEzFLGSB9NOqdDs9J8dRXE4uzUgFn/1Lw=
Received: from DS1PR04CA0022.namprd04.prod.outlook.com (2603:10b6:8:243::9) by
 SADPR19MB556589.namprd19.prod.outlook.com (2603:10b6:802:106::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 14:28:58 +0000
Received: from DS2PEPF00006E23.namprd05.prod.outlook.com
 (2603:10b6:8:243:cafe::72) by DS1PR04CA0022.outlook.office365.com
 (2603:10b6:8:243::9) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Thu,
 10 Dec 2026 14:28:58 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=softfail (sender
 IP is 84.19.233.75) smtp.mailfrom=opensource.cirrus.com; dkim=none (message
 not signed) header.d=none;dmarc=fail action=oreject
 header.from=opensource.cirrus.com;
Received-SPF: SoftFail (protection.outlook.com: domain of transitioning
 opensource.cirrus.com discourages use of 84.19.233.75 as permitted sender)
Received: from edirelay1.ad.cirrus.com (84.19.233.75) by
 DS2PEPF00006E23.mail.protection.outlook.com (10.167.23.216) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6
 via Frontend Transport; Thu, 10 Dec 2026 14:28:57 +0000
Received: from ediswmail9.ad.cirrus.com (ediswmail9.ad.cirrus.com [198.61.86.93])
	by edirelay1.ad.cirrus.com (Postfix) with ESMTPS id 1FC0E406556;
	Thu, 10 Dec 2026 14:28:46 +0000 (UTC)
Received: from ediswws03.ad.cirrus.com (ediswws03.ad.cirrus.com [198.90.251.17])
	by ediswmail9.ad.cirrus.com (Postfix) with ESMTPSA id 0338D822552;
	Thu, 10 Dec 2026 14:28:46 +0000 (UTC)
From: Maciej Strozek <mstrozek@opensource.cirrus.com>
To: Mark Brown <broonie@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>,
        Takashi Iwai <tiwai@suse.com>,
        Bard Liao <yung-chuan.liao@linux.intel.com>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
        Srinivas Kandagatla <srini@kernel.org>,
        Johan Hovold <johan+linaro@kernel.org>, patches@opensource.cirrus.com,
        linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org,
        Maciej Strozek <mstrozek@opensource.cirrus.com>
Subject: [PATCH 2/2] ASoC: sdw_utils: cs42l43: Limit headphone volume on ASUS UX5406AA
Date: Thu, 10 Dec 2026 14:28:20 +0000
Message-ID: <20261210142820.1907103-3-mstrozek@opensource.cirrus.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261210142820.1907103-1-mstrozek@opensource.cirrus.com>
References: <20261210142820.1907103-1-mstrozek@opensource.cirrus.com>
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
X-MS-TrafficTypeDiagnostic: DS2PEPF00006E23:EE_|SADPR19MB556589:EE_
Content-Type: text/plain
X-MS-Office365-Filtering-Correlation-Id: 2b0f7ead-ec77-4cdd-b971-08df56c9ed19
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|82310400026|61400799027|376014|23010399003|7416014|18002099003|22082099003|16102099003|56012099006|261026121527099003|10067099003|261102123227099003|261026140227099003|261028144727099003|261022075727099003|261022105027099003|261021121427099003|11063799006|6133799003|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	JpfsFm4266Jzz0dVp2FGw2KtnBLEjbwGDrvuvToyeig24ROxN+yRSE5E1iLfqrmQNQUj+R5DVHuCCXQuVvv4tFVW6KeWMDy3dTzacbnl3oX7Skx7z8ebM1ssctA/RKKoRDdOVy3xWTSooCMmfJh7j6n1umAc/ElY82fbU7kTm2R3fz6wXF0jLCE7U1bYGSizfzBx9u0SrmjupE4s7FLCz0nr8yx6Fg2R0ObNxCg0dPG1fuBl3y4I/wqciapnovWDy5kPi2ZkLwBM/1JutKqqo7X4VseJEwiTqmPHgClnshV8US3A7pKH6YOxIminY2ZyluSmuyBRfwVls9e1zdMzkZSiusyS9aBskpOy6ie3OxczdUFjTEN0vDOKTTxYzLkqwoegzInzY0+Db4TozjZtDuMQd5N8Rgwtpc/X648FE1YpmgBN3HmIQ5BWCG9r7Xza5Z8G2Wk06fP1M99Yy+BTPL+v1uuVmDwsREg2yrfh7W5mm0bU3I9EnaahZBpwqV7eezjB4Nmz1ChqOS5t1QCGkaUs/lBtmRzihQT8gqlnDbcFsSoPt3+I1eD7GxN2UtN2mC/l0LgYCfr+2q2sWiKg8WUO6RDyIVtwVNEUD/szJCyxHXYnyQ/s1f05B5W/wC9S7/glll400PQ8fJiVdU0XdjjsseO+zKxyn77FY1i8NOzMZgASDBu6fJtGYoOLNsQn79xzGXwFrkEeGIgXp0NooQ==
X-Forefront-Antispam-Report:
	CIP:84.19.233.75;CTRY:GB;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:edirelay1.ad.cirrus.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(82310400026)(61400799027)(376014)(23010399003)(7416014)(18002099003)(22082099003)(16102099003)(56012099006)(261026121527099003)(10067099003)(261102123227099003)(261026140227099003)(261028144727099003)(261022075727099003)(261022105027099003)(261021121427099003)(11063799006)(6133799003)(261009223027099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	mTkh8x32XKec41DftTYyTpyEcrs4LgJ5bFivPPXaZTeH0mLqRgAJxj3ce6J2dRstE4MKmhzfonMJCQ7fkypUVpKEPX+aEtTg1vaIAQFXmEIhNWK6RgNkSsbW6iEcbMHM3Ih5FLzPqKetjAqXVXrL6ulHxRu/cHu6LzYW8sqMeFzR2niEgT3MqF9+7hMdjWeY94n4kHELvH6+utfKwHpuutZKoN9ugiuKVg6pZgDICgJpSmyO/EdC4xedxc9F15JJ1xAu3aRHYT0ak7tyKElnb3r9WCeE8Di08NHJqEb8A06nZPIRK23wtKWXJ3ir/2SXMvY/Ud6mHU82BYm11N/dPxScNYYZOq3BOknpThxcpqQEvc1YbP/TCChX9oQ4mC2wkcp5wkvQ9ecbDL/bd9KvQ8Z9QGcbAm7oJ7Bq2Wp+rDnO+VPSwVYLbGIzz6O4VfZM
X-Exchange-RoutingPolicyChecked:
	LwgmAaV327lETd09hJK5icNBde88L/GhJLR7Acm33c6yZfyizNuHHx1U2NZSLPBDTROf0BlilYQUVJ0JqKlelnUMGUVExFo8LbPQRLYA3Qro4JdAQLC4uG6NYWBM9XuEsbWInNzhmyuxpg+VEJuw0avbEiafQTwWejlxxRapiMSL8JVcFm7O1R8Yw02Jh20cmCBk2ppR5vpWzrpIvp/iJPtDiI0oD2e/WtLHfyTotC3kvsoyr614QWnUnnDKn6azkLKGjWvtyszxuJGRbQA/fjejmie6UOQwjfwmFepD2sSqKjyzOG3+weP4/k7Sudyyr7fsZ8q8nQBb3ntFvd4IYQ==
X-OriginatorOrg: opensource.cirrus.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 14:28:57.3590
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 2b0f7ead-ec77-4cdd-b971-08df56c9ed19
X-MS-Exchange-CrossTenant-Id: bec09025-e5bc-40d1-a355-8e955c307de8
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=bec09025-e5bc-40d1-a355-8e955c307de8;Ip=[84.19.233.75];Helo=[edirelay1.ad.cirrus.com]
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TreatMessagesAsInternal-DS2PEPF00006E23.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SADPR19MB556589
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA1NyBTYWx0ZWRfX6oDq67s+wanl
 KrRmhSb8Qc4ovlQYpMKFaRQ0hzXPn9jO1kd7bDKNVIZdwKo0bMC3svnDghp89FXWHCrlC70L4qB
 0CLua8mNhMfFXQzuQkALrmpHFTbJBNQ=
X-Proofpoint-GUID: MQYcVcVV4zO8qEIkOP_GZY0BFE4PGJ18
X-Proofpoint-ORIG-GUID: MQYcVcVV4zO8qEIkOP_GZY0BFE4PGJ18
X-Authority-Analysis: v=2.4 cv=KJ7Pn1Fo c=1 sm=1 tr=0 ts=6b1ab72d cx=c_pps
 a=kxmFeFNFoFP9kiE4Ycxc9A==:117 a=h1hSm8JtM9GN1ddwPAif2w==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10 a=RWc_ulEos4gA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=iX4cTi3TZMoOKdANLEfx:22 a=Dj2-6B8FqX4mGL0U3gbX:22
 a=w1d2syhTAAAA:8 a=qx2jD81iAHK8yXbnDw4A:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA1NyBTYWx0ZWRfX9ixReSd9C8Sm
 rhqOjbtoDhuAXlZO8i89OPNMRmMp8mpk6zb8GKYSLGJj/2wsKgz8KTtmuKxOy93OK7qGTFjv42q
 CslWZtM1XsEwiIxNqOf2z5yaJL6vraV0bldPPdLgLan44EIRJFk4QUYqzSu2O+4JoSZpAilM+xQ
 LDpL8w9d6b9EbIdzc9YGfke0wdniIkQp63t8AZz4zeTM6bpb9+p0tE/o6fFxyYmnoLIY0m2VtwW
 Oy8poBTFCU4STtWPzkbHiGMxe5QFVly20BERCyVGgUO2Bk2CzVQBW0AFt54OoEA+0R91CjlSyNn
 vpo0/Zqimu2mH3rXUeGPJZzt985TgjlHLx5qmk+0+u8U2k8Vbwbkihp6suye7WHNeZ7izRZ/gRj
 2i65IMM2AHrKq2sMsRCkC1SMdHfHDDvfDfa3H6Aa5TIGTvsaZBCfttz3RVm8TpilBRPbblezGZD
 XFEhC8BPFIsp1c/gKDw==
X-Proofpoint-Spam-Reason: safe

Loud playback on the Zenbook S14 UX5406AA can trigger false button
interrupts with an OMTP headset. Limit the CS42L43 headphone digital
volume to -2.5 dB for that laptop only, which is the highest setting
that produced no spurious fake button interrupts on a test unit.

Signed-off-by: Maciej Strozek <mstrozek@opensource.cirrus.com>
---
 sound/soc/sdw_utils/soc_sdw_cs42l43.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/sound/soc/sdw_utils/soc_sdw_cs42l43.c b/sound/soc/sdw_utils/soc_sdw_cs42l43.c
index e99ea3c4e5dde..e19e7f65bbcaa 100644
--- a/sound/soc/sdw_utils/soc_sdw_cs42l43.c
+++ b/sound/soc/sdw_utils/soc_sdw_cs42l43.c
@@ -10,6 +10,7 @@
 #include <linux/device.h>
 #include <linux/errno.h>
 #include <linux/input.h>
+#include <linux/pci_ids.h>
 #include <sound/jack.h>
 #include <linux/soundwire/sdw.h>
 #include <linux/soundwire/sdw_type.h>
@@ -21,6 +22,7 @@
 #include <sound/soc_sdw_utils.h>
 
 #define CS42L43_SPK_VOLUME_0DB	128 /* 0dB Max */
+#define CS42L43_HP_VOLUME_MINUS_2P5DB	224 /* -2.5dB Max expressed in number of steps */
 
 static const struct snd_soc_dapm_route cs42l43_hs_map[] = {
 	{ "Headphone", NULL, "cs42l43 AMP3_OUT" },
@@ -59,8 +61,17 @@ int asoc_sdw_cs42l43_hs_rtd_init(struct snd_soc_pcm_runtime *rtd, struct snd_soc
 	struct snd_soc_jack *jack = &ctx->sdw_headset;
 	struct snd_soc_card *card = rtd->card;
 	struct snd_soc_dapm_context *dapm = snd_soc_card_to_dapm(card);
+	unsigned short vendor, device;
 	int ret;
 
+	if (!snd_soc_card_get_pci_ssid(card, &vendor, &device) &&
+	    vendor == PCI_VENDOR_ID_ASUSTEK && device == 0x1464) {
+		ret = snd_soc_limit_volume(card, "cs42l43 Headphone Digital Volume",
+					   CS42L43_HP_VOLUME_MINUS_2P5DB);
+		if (ret < 0)
+			return dev_err_probe(card->dev, ret, "Failed to limit headphone volume\n");
+	}
+
 	card->components = devm_kasprintf(card->dev, GFP_KERNEL, "%s hs:cs42l43",
 					  card->components);
 	if (!card->components)
-- 
2.47.3

