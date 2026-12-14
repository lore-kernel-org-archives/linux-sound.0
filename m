Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.149.25
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797249572;
	b=Xnu1ZGE6aCiIAMvr4/4CIlyavQvwMo3RyjnBebj7eNjdR9cfDRn/u1kz1Cpe0d27lMH9
	 7s3dCx0GLuJMUiIi/mCl0CEQOtQV5RJjCCz5EyIkia/L9WMMWmFg6NW5ADi0HYJLoeOrS
	 In/0GMZf8yMgWWyJowxkhyh2G7PEUGQlZM0EnVZfGhw1to74S67B2fAKlr2f3vHeGJdiA
	 LMpqxdHI4YdoPHpk/rnvWGq3BXu8BdPvfQfBNtYUHigH5WRSd7Ao0FMphsy+k+4gr0JgC
	 nKBiTshJ59BhFLfum7vPXQQi8/WUVsyTvlNvk0xUccsQI8De+1//K9gSKKb8cP1BsXA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797249572;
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
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Reason;
	bh=GgP9jZv1DtxCgCfzE+G1OI2ZyNeaOxES/g+P4APs5vM=;
	b=R0yTd8Xv/icXeJRlviY8iqqPl+twbQ8jQdNk43PzvgVCLAxALvY/TVG0XuVgdJLZPB7u
	 mfSehm6tLfVvURe8I2KPUgJ8mJZgkt/4W2LkDbCQfzRKUhmgPsfmMhyiAgePSeVvbByLy
	 s/IDKF/EAZyop9ch5O/GU+NAioSU1werouxkTkYKZSKJdpt+H9tN6tzY8yeUkTDG8E9we
	 blpdEryb/lWt8LYSBy5GT2p10VB1vVKYimn5Do/VEchMoRoGgDsZIoLbwnYeJctPdR3sE
	 1BMzkGpbEOXdAll2Nq/IqYIBpD5StW9PDKDJ86m12So5U92VWDW0vpQYtJJlgN44qDw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=opensource.cirrus.com;
	spf=pass smtp.mailfrom=opensource.cirrus.com;
	dkim=pass header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b="oNS/ktor";
	dkim=pass header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=Gyma5S+L;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.149.25
Received: from mx0b-001ae601.pphosted.com (mx0a-001ae601.pphosted.com [67.231.149.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52CBC606A31D;
	Mon, 14 Dec 2026 11:59:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52CBC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=oNS/ktor;
	dkim=pass (1024-bit key) header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=Gyma5S+L
Received: from pps.filterd (m0077473.ppops.net [127.0.0.1])
	by mx0a-001ae601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBv9ub3589826;
	Mon, 14 Dec 2026 05:59:30 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cirrus.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	PODMain02222019; bh=GgP9jZv1DtxCgCfzE+G1OI2ZyNeaOxES/g+P4APs5vM=; b=
	oNS/ktorHA/H191y6cRQrFj+0mJOi/15xNKG1KWERHQkMef1+G82Aw5EHop5Fokr
	w4lxwVThQXYd7YYMMUb9wRaZyG/kimz2qm54bse3Icoh/KBIYORKnPcRaB8MuaHC
	rI74Gz5eT5Awk7ssDM9Djqa/0Rl6CnQ6iDoSN0jEulGTSUORVlz3sHjqU/sHvzUH
	wlOoIUDec1H++uUKHXlkj39bBH23Zb13oye6Or0Af/RE7JYBPyuiY2vVPxFJycJB
	HlWLyhBylp3os4dnsZLwHoj+ZLfaZ1EW8/4A6LgrHgfnmtCHYrNe8bFiy7AGQFVH
	dwnnnJFWpcyZhs7iVduSyQ==
Received: from sa9pr02cu001.outbound.protection.outlook.com (mail-southcentralusazon11023130.outbound.protection.outlook.com [40.93.196.130])
	by mx0a-001ae601.pphosted.com (PPS) with ESMTPS id 4jh4jbt2cg-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 14 Dec 2026 05:59:29 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=rZLaEs7IwmASM4Vmpie5nGRLU0bzb99EPlAZ+3PlGsP/L1Yr0NPzQaY2fPFvAl9riNERSb+ARUvrv8XWhwfx//UdhaUnYdBar8GfasIQ9EEiaTtM1od598JzD0PCWJdONrZCRkjd7Zpo1HE/PG/B2qJtNWfZv6hSz5WynFo245u8Dl0Q304jV6Vn0aYACz6jZ97AVaCpldaW9hbkMao6gkJOHYzjEDjSC43Ga72TJO3J/Ky2YRxWR7pSjJspYgjsfBMBXwkxp4PAEubyl4PWIalpXeQpW7Jh3FBMCs4QkUksecjGTmgQbDSazYZRtKceNSrK1hEPwKNqZdtUDuWuTA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=GgP9jZv1DtxCgCfzE+G1OI2ZyNeaOxES/g+P4APs5vM=;
 b=lwyFimIrK8PuTlz/NQXQARuQkKkQEjS/wKrShyeAn2vTt8m+gW3i5z2EynjDvBHVNfnVEK5cSk97DjLxMZmowXe9DJQyj9AfuFYR5QC3s7mozhfw5C0DFUF70vgc5js65GEv9szAMMyySzHJTexsJ/M8slS9M1V0Ffs6JWqRIwaO34/iU2NazJwKUMELvihPlcl9mDH5qsLTqT+VEssNLZeICS+H8hTK4qIEDqPUsi3F+IFtooYjkw643xrElrsdPVpW87+eDgXXTUxZ/2BxI2vSay73OHnhYG0lXj9yRWQvOFkhG/U4XHwczLHMBpWNdkUw+YAwfL5NPcrD2nISaw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=softfail (sender ip
 is 84.19.233.75) smtp.rcpttodomain=cirrus.com
 smtp.mailfrom=opensource.cirrus.com; dmarc=fail (p=reject sp=reject pct=100)
 action=oreject header.from=opensource.cirrus.com; dkim=none (message not
 signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=cirrus4.onmicrosoft.com; s=selector2-cirrus4-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=GgP9jZv1DtxCgCfzE+G1OI2ZyNeaOxES/g+P4APs5vM=;
 b=Gyma5S+L4Rv2jNuK/ANDq3GVgvkxbeNlyrEDEGYx02ysg9EwrMI35BrjMx/U3PI0Bs5pgOIdttBGAatckfs6+BGhA/XExGiMj4uGIrqrIbz0xDQUf7ZEg4KLd1vkO3DKDXGp4iKS//q4VutgbEXxiG6bbwER5kzxpDyVDV3aF1U=
Received: from PH0PR13CA0002.namprd13.prod.outlook.com (2603:10b6:510:343::25)
 by CY5PR19MB6541.namprd19.prod.outlook.com (2603:10b6:930:36::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Mon, 14 Dec
 2026 11:55:22 +0000
Received: from CY7PEPF000000EF.namprd04.prod.outlook.com
 (2603:10b6:510:343:cafe::51) by PH0PR13CA0002.outlook.office365.com
 (2603:10b6:510:343::25) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.4 via Frontend Transport; Mon, 14
 Dec 2026 11:55:21 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=softfail (sender
 IP is 84.19.233.75) smtp.mailfrom=opensource.cirrus.com; dkim=none (message
 not signed) header.d=none;dmarc=fail action=oreject
 header.from=opensource.cirrus.com;
Received-SPF: SoftFail (protection.outlook.com: domain of transitioning
 opensource.cirrus.com discourages use of 84.19.233.75 as permitted sender)
Received: from edirelay1.ad.cirrus.com (84.19.233.75) by
 CY7PEPF000000EF.mail.protection.outlook.com (10.167.247.171) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.6
 via Frontend Transport; Mon, 14 Dec 2026 11:55:20 +0000
Received: from ediswmail9.ad.cirrus.com (ediswmail9.ad.cirrus.com [198.61.86.93])
	by edirelay1.ad.cirrus.com (Postfix) with ESMTPS id 13E14406556;
	Mon, 14 Dec 2026 11:55:19 +0000 (UTC)
Received: from ediswws06.ad.cirrus.com (ediswws06.ad.cirrus.com [198.90.208.12])
	by ediswmail9.ad.cirrus.com (Postfix) with ESMTPSA id 01145822540;
	Mon, 14 Dec 2026 11:55:19 +0000 (UTC)
From: Richard Fitzgerald <rf@opensource.cirrus.com>
To: broonie@kernel.org
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org,
        patches@opensource.cirrus.com
Subject: [PATCH 1/5] ASoC: cs35l56: Remove set_tdm_slot() callback from SoundWire DAI
Date: Mon, 14 Dec 2026 11:55:14 +0000
Message-ID: <20261214115518.175744-2-rf@opensource.cirrus.com>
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
X-MS-TrafficTypeDiagnostic: CY7PEPF000000EF:EE_|CY5PR19MB6541:EE_
Content-Type: text/plain
X-MS-Office365-Filtering-Correlation-Id: b9d58905-7e02-40f1-352a-08df59d920f2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|61400799027|23010399003|82310400026|376014|22082099003|16102099003|18002099003|10067099003|261026121527099003|261026140227099003|261028144727099003|261022105027099003|261021121427099003|261021123027099003|261102123227099003|261009223027099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	DQag4vT4HHcm6UmwJXBTzVkzdwSqJNYu2MlfhW8/baKVQmxP4BaBJl42Z/rwr0zKGburGw8OgFHcl5qUn6J86/V3JBrNOd1Uo9GvaRVY/k4OHnMxruCNh8QoR4TT+QU37+aP8MjJfeLHpZZSPsYVuZau/OM3OXgkYWbJYbplE2A6WcnJ6wDQ6iUqaBZ9fvj/CDFTK9T3FgDRmAqJ/tPgHmwSpoM7AUkRmwC/Xoy+sWV8C2JvzgQ9Hu5P0tGL+8OE0kHJXwW8ASv7lJ7NdV3wIksRAOG4RC8Krpr5qW5YnT0Ckucwyjxmaj+UVQB7ixJbK70iufeFkCbZ91PvEV3dcVnOUs+c4y9EbDYmnp0Gx/La2KK5fGu4U0vCiuQvAMgPHxCMD/HZdXFlSFfLDAkzQRSI8FX8/WJgrQVGLtnXdssFhDMNel+MN7QfhF7jZ4xW4nmw/9rma3JZh3I+lYLwgj6dTl12Hry9ILU9BiAVgW/P4cFSe/7aZ9IyUSLmf5Fk6m3JlcSvRHBihEz7xnno0cvFKDGIav7Qm222DtQlOQ8Q371zLyRs+oukoSBGdLe8QS3TYzIxHPdx4KWDtiTvOmQPOUMcEGkfC3zIdb1l735NqTV0lhZeqCQ8eoQ4Q8Ws78BYqLT7oA7Mxj5wgniYYBd8NbuBNMa1vJJiUqZpXMv3ewZuscUoJ00/Gytu9cJOxtWyn9KRSUsNNppq67EdYg==
X-Forefront-Antispam-Report:
	CIP:84.19.233.75;CTRY:GB;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:edirelay1.ad.cirrus.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(61400799027)(23010399003)(82310400026)(376014)(22082099003)(16102099003)(18002099003)(10067099003)(261026121527099003)(261026140227099003)(261028144727099003)(261022105027099003)(261021121427099003)(261021123027099003)(261102123227099003)(261009223027099003)(11063799006)(56012099006);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	UZjl+7k3PTBVvspFG9g1704ICZTSQGXWusC6Bp8iGE7iCbNuh1z/paoqnkU0OYkCTfLXwkwVAgognndmuG2TC59koBAuAlokcFsTN15y/pgLnbDf81Tah0+YoElBb5QRNsGKwsQUZDjfkpzkpTo5OzPKP/aZbV1NX1PqeiOhKazJ/Gr4XxiQHfTmShdwC2BUVD/vSBpPXdi7LEFaRNTCkSgyjWeBZGawPb3mg5nW2RQvitoVZ/Q3RTY8H4DR1v7eQaGG6B37sHfU52FMpKI4Cfq//lK5XTupB9kO/ltQnGfsZ8Y8oG5A+L6gHeYI1tq23jAa8+wzjDzbuWDauaIzIvhMtiSVtj+5DOr8SYPswgh2BVaeiYLbjGTEeKyKw+GswLYstongfSHSJ3stohIE4J9Id/0CgK78Xmlg/4FP5jY80imxt69rC6cujKLQcbs8
X-Exchange-RoutingPolicyChecked:
	lKyvU6dyRTfQY58AgG4wFv/ENn2FxKaZ8wpvh8O0B6AMMeeijoBOjIwmqSEHGpvOlZauD4VFvYyeQlBqgKLbQaaEY0N0VIZrzt+mfvg0HMiCvGOlgjd0lYHhPSl6Nu1ftOgeUs4mBtyiszNAnZZN6vVp9iN9E3daSOn4OGYHVQGNNyRbtOKlZ6VvAde3TaMhtxDWfkLBsJgaakR33Sc4ncEq8+Sf7BM0b4aIQ3uRuj4NsMEN+JBJMZ4m0aZCUR6oBg0g07NQeoGB6pxr3H6ra2tHapNZfq3yZXUTjejZG95pzROqMdf1qipMYdKjKa+J6z7Fki38v4fjfP0+txwF+A==
X-OriginatorOrg: opensource.cirrus.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 11:55:20.2471
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: b9d58905-7e02-40f1-352a-08df59d920f2
X-MS-Exchange-CrossTenant-Id: bec09025-e5bc-40d1-a355-8e955c307de8
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=bec09025-e5bc-40d1-a355-8e955c307de8;Ip=[84.19.233.75];Helo=[edirelay1.ad.cirrus.com]
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TreatMessagesAsInternal-CY7PEPF000000EF.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY5PR19MB6541
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0NyBTYWx0ZWRfX0vBKd5/VQgcG
 tm2iOjHi0ko327aIbpHA1H/RbShJqmbPrf9Ouin3RzbOJrJPRXfIr6bfFZATDyudY247zRi8way
 eHAycBpTepZ3yWg7Mw7sisBWku7mX+Yf3JOdXIE0rTElhyA4tK5AP8BBq84NkYqki1YV2ns4sRl
 /86fTbJlSvxwadX1IMzW/ZXEyPFAdT0NoyF+b2wFobuB5eYR1CCx9ExHn2euKzI6a1Ze8KgZQLY
 rYO+fl4i6xYWgdXDSDCo23hZ/5I+6q+LqRPaxZNoRoFxAckjRWZ/+PsCKTk4Eg32whmwZ5fXTQZ
 dl3UCQYYGJrOn7v+2p1k5PTuht6E/4apYGizQdmGg3nuDkrW9U78VaX7Y11IAE6zKW2jilbX5YN
 TzefePMwQ1i4MA1xgZVGdQiJnez8KTnJz7Xl2D2QeUYbyglbi9GCdZKOhTesz8lR4W5sCcZOgVd
 TVLUHFFvoR7a+VLrxWQ==
X-Proofpoint-ORIG-GUID: DYON7WAIIwwtt3eaLCElWecvYj_s5ONf
X-Proofpoint-GUID: DYON7WAIIwwtt3eaLCElWecvYj_s5ONf
X-Authority-Analysis: v=2.4 cv=VsO2kO2n c=1 sm=1 tr=0 ts=6b1fda21 cx=c_pps
 a=IVKdG2MezXXsalPeTMxobg==:117 a=h1hSm8JtM9GN1ddwPAif2w==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10 a=RWc_ulEos4gA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=iX4cTi3TZMoOKdANLEfx:22 a=Dj2-6B8FqX4mGL0U3gbX:22
 a=w1d2syhTAAAA:8 a=o0YfpifvDEKkzeTgu14A:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0NyBTYWx0ZWRfX0C1IdvAWLLVP
 iglEjjUOqK9+XnFFjQMUrAFZ7qmp545muMAQBRmaBkiKUCSWkmb8XPqwpfvPDVLLCk/qWOxEYDG
 Nq7zl5vQazuTz1hH+RgBduneoIF1+bg=
X-Proofpoint-Spam-Reason: safe

Remove the .set_tdm_slot() DAI callback on the SDW1 and OT127 SoundWire
DAIs. The SoundWire core handles bit slot allocation for SoundWire ports;
the codec driver does not need to do this.

The SoundWire TDM masks were a workaround for a bug in the ASoC dai-link
channel map handling, which was fixed by

commit 6b382bdfe26a ("ASoC: soc-pcm: Apply
snd_soc_dai_link_ch_map.codec_ch_mask to codec params")

and

commit 290845e151cd ("ASoC: sdw_utils: Set
snd_soc_dai_link_ch_map.codec_ch_mask for capture").

The snd_soc_dai_set_tdm_slot() calls were removed from the machine
driver in commit b5b00a57868b ("ASoC: sdw_utils: cs_amp: Delete bogus and
incorrect capture channel fixup").

But the code in the codec driver wasn't removed at that time.

Signed-off-by: Richard Fitzgerald <rf@opensource.cirrus.com>
---
 sound/soc/codecs/cs35l56.c | 23 ++---------------------
 sound/soc/codecs/cs35l56.h |  2 --
 2 files changed, 2 insertions(+), 23 deletions(-)

diff --git a/sound/soc/codecs/cs35l56.c b/sound/soc/codecs/cs35l56.c
index 6be0e7eb23d7..086d0bd8d1b9 100644
--- a/sound/soc/codecs/cs35l56.c
+++ b/sound/soc/codecs/cs35l56.c
@@ -660,18 +660,6 @@ static void cs35l56_sdw_dai_shutdown(struct snd_pcm_substream *substream,
 	snd_soc_dai_set_dma_data(dai, substream, NULL);
 }
 
-static int cs35l56_sdw_dai_set_tdm_slot(struct snd_soc_dai *dai, unsigned int tx_mask,
-					unsigned int rx_mask, int slots, int slot_width)
-{
-	struct cs35l56_private *cs35l56 = snd_soc_component_get_drvdata(dai->component);
-
-	/* rx/tx are from point of view of the CPU end so opposite to our rx/tx */
-	cs35l56->rx_mask = tx_mask;
-	cs35l56->tx_mask = rx_mask;
-
-	return 0;
-}
-
 static int cs35l56_sdw_dai_hw_params(struct snd_pcm_substream *substream,
 				     struct snd_pcm_hw_params *params,
 				     struct snd_soc_dai *dai)
@@ -699,19 +687,13 @@ static int cs35l56_sdw_dai_hw_params(struct snd_pcm_substream *substream,
 	if (substream->stream == SNDRV_PCM_STREAM_PLAYBACK) {
 		sconfig.direction = SDW_DATA_DIR_RX;
 		pconfig.num = CS35L56_SDW1_PLAYBACK_PORT;
-		pconfig.ch_mask = cs35l56->rx_mask;
 	} else {
 		sconfig.direction = SDW_DATA_DIR_TX;
 		pconfig.num = CS35L56_SDW1_CAPTURE_PORT;
-		pconfig.ch_mask = cs35l56->tx_mask;
 	}
 
-	if (pconfig.ch_mask == 0) {
-		sconfig.ch_count = params_channels(params);
-		pconfig.ch_mask = GENMASK(sconfig.ch_count - 1, 0);
-	} else {
-		sconfig.ch_count = hweight32(pconfig.ch_mask);
-	}
+	sconfig.ch_count = params_channels(params);
+	pconfig.ch_mask = GENMASK(sconfig.ch_count - 1, 0);
 
 	ret = sdw_stream_add_slave(cs35l56->sdw_peripheral, &sconfig, &pconfig,
 				   1, sdw_stream);
@@ -777,7 +759,6 @@ static int cs35l56_ot25_dai_hw_params(struct snd_pcm_substream *substream,
 }
 
 static const struct snd_soc_dai_ops cs35l56_sdw_dai_ops = {
-	.set_tdm_slot = cs35l56_sdw_dai_set_tdm_slot,
 	.shutdown = cs35l56_sdw_dai_shutdown,
 	.hw_params = cs35l56_sdw_dai_hw_params,
 	.hw_free = cs35l56_sdw_dai_hw_free,
diff --git a/sound/soc/codecs/cs35l56.h b/sound/soc/codecs/cs35l56.h
index c70283fb4986..9c55ae0edbcc 100644
--- a/sound/soc/codecs/cs35l56.h
+++ b/sound/soc/codecs/cs35l56.h
@@ -47,8 +47,6 @@ struct cs35l56_private {
 	struct completion init_completion;
 
 	int speaker_id;
-	u32 rx_mask;
-	u32 tx_mask;
 	u8 asp_tx_input[4];
 	u8 asp_slot_width;
 	u8 asp_slot_count;
-- 
2.47.3

