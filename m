Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.149.25
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797249583;
	b=Php8YbMv9wqkEK/9Ap3AEXPlnN7uOFFXvVnZvel4Yf880665vJNNAI33H7+Cdwrw7Ktz
	 eA4p4sGC8CChKbCgLjSc3kYES+wQS1Z81z27tXrJPasOm1x2vy34qJnyXv3adwctTYv/N
	 YD0BWjT83uuvLznaLXRwXFqe9tGyMbmvF4ysilX0DaxaWWURZLZeAxg7xQo/WSX57rlrv
	 oZU6fmZFfEH6pqjMGdyENIw+BS1VKcAMkCFP4BgJIWpEdlXUeVjdAaog5JJhWfZZZNlIp
	 BISuRFtOpER63/HcKEez7PdH82fDfidHPVxaOO/xB+hog2gRA8tqDNRywsSnpeBXbJw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797249583;
	h=DMARC-Filter:Received:DKIM-Signature:Received:DKIM-Signature:
	 Received:Received:X-MS-Exchange-Authentication-Results:Received-SPF:
	 Received:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:Content-Type:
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
	bh=TwzV2aPAmDYQa7q+WjFlWMIFQXnpPlQYkhe3Yxcq0O4=;
	b=XDVzAMUz9FaIrd3NMIRt0+OgHFufZpalbpAQY3cRobbR/1+pzaVZn0360z/xcTEnTK/I
	 ZAV+kEawb/wAFC6LTYNvG7A4KgqyOQrKFppoVcxQKRap2XLWqe5Df0BWK39MLy3q08rhd
	 mNirE+ZTzarttG7FyBbqy48R0uMwUy1bYa+48mcVbqT6UPt3D9b2m0O2TaY3QM3PhQ44J
	 1S99BvZMSJ+dN4NbC9NGUmU7v5h/+l6MN0jcVWl1/eh/Y5sqFXnGGkJF+EMET2+dBu76q
	 QhzK/h7+fEOEcIOhO7ulgaxrBHWbk1cPahW3X5wRywmB3zEPNG4HfSKUP7VKX6ULEjw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=opensource.cirrus.com;
	spf=pass smtp.mailfrom=opensource.cirrus.com;
	dkim=pass header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=b1kwLxaf;
	dkim=pass header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=j9mAA1kV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.149.25
Received: from mx0b-001ae601.pphosted.com (mx0a-001ae601.pphosted.com [67.231.149.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E1CE606A336;
	Mon, 14 Dec 2026 11:59:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E1CE606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=b1kwLxaf;
	dkim=pass (1024-bit key) header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=j9mAA1kV
Received: from pps.filterd (m0077473.ppops.net [127.0.0.1])
	by mx0a-001ae601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBvDoW3589847;
	Mon, 14 Dec 2026 05:59:40 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cirrus.com; h=cc
	:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=PODMain02222019; bh=TwzV2aPAmDYQa7q+
	WjFlWMIFQXnpPlQYkhe3Yxcq0O4=; b=b1kwLxafCEQdMvy0emTmyaFrDTWTN4AR
	NO4/dzWLGpcgdjUzDo3/tBN3Pd/6TsAzcw/mEMu3s28eKMt+X//vCbzE1Z5Sx+gu
	P7cr90VPYJ+Q1TuLmSgwfQ9IQyM57LCDLncG2mfw652CSv2E8blWTLjqo5/STbD7
	l8AaNh4DNz2d0QcwY50T1UtYEjheJRdaaaZshcmgHa81BoYGgvScRMWyKIC3IZkA
	KoubH8OKlvocAlxqZWSTbAxtmrLRXseVplKzZ1LIdukmMU+u6tS830cQOQMpcdr7
	qwLBaugwIPs4x3tuCUYpH2eInbSd0bu4s1/AVxiPKfWO9JYhSnZfng==
Received: from ch5pr02cu005.outbound.protection.outlook.com (mail-northcentralusazon11022108.outbound.protection.outlook.com [40.107.200.108])
	by mx0a-001ae601.pphosted.com (PPS) with ESMTPS id 4jh4jbt2aw-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 14 Dec 2026 05:59:36 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fekBcFIN4tlHz25GkzFmtA82enRizjLTG0Fxh2HWyQss16k67fgAHFFZYd9cf/PaLAW3IPOayiQjdl4HPSB+8RdXtQmtaGnuDtpnkn1WWk0We+mzx1/A+UpMRlqIcDZjvjYRUbRujxLdI1z+UopQeQXMmHAWteQqdVcqojRkcu2xLt5yfTQ+By8Q1mVqR4j/Eo6xFRWUTStpMQA0BzaC4Xf1nEt9l3vvU36MU+0qdTljfvGK3kKayRGGw6VZgGRClkHgKAMEVBFMsDrZfdVbZ0P+FKwictnftwJxS2i2TZKQ7ojRy4ANwPCVcG+cDOUCZtkAAz2S4ETDmsznLLoj8g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=TwzV2aPAmDYQa7q+WjFlWMIFQXnpPlQYkhe3Yxcq0O4=;
 b=N2Dml5cCJGQfnRQJy5BmmaoCAi7XwVr5vpnlGasdGJwGz0lQ816Ew1JcsHFm6O/2QJSew0ClQf/pe5PMsX90zT9oXOAGp8jCixTiZxm7zaEa34Zdy0y+jFBJtoAsRtOo6KQXxxaLJwcUzPmYjMEgxs2OadGNBZqf4UZsPOx+uuYtkvWB3ZV49rxHPgtaY/zEkAe5R1+1ocsMbxXBbcRrZsBfp2d9p2Qx9pVqJOKn8ZUZXbnNtnay6wK9/+IdZz+flfeFsZvsqYrs/ivTA2N6QhchiFTsXxuZalOU9UdtBkkEAmgs7kvvCyi5AaXH/4tSyIU5HjQzl++Nj2dcfWkCVA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=softfail (sender ip
 is 84.19.233.75) smtp.rcpttodomain=cirrus.com
 smtp.mailfrom=opensource.cirrus.com; dmarc=fail (p=reject sp=reject pct=100)
 action=oreject header.from=opensource.cirrus.com; dkim=none (message not
 signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=cirrus4.onmicrosoft.com; s=selector2-cirrus4-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=TwzV2aPAmDYQa7q+WjFlWMIFQXnpPlQYkhe3Yxcq0O4=;
 b=j9mAA1kVpA9p1RBq05BRLFVXuDQkVcHXZ7J0/KQdFgfIwMhl3jIJsaKKn2hPAmwcq6D+pJ32nC3Zl2ytHbc4F1r5Ns7DUa11w7ET45ZweOoSeF7Ziu1E2ZvNELkW4y7X/PDZeyOVnOvloMS29R4C5lY3zK8ide6eo6X7npWogu4=
Received: from DS3P220CA0002.NAMP220.PROD.OUTLOOK.COM (2603:10b6:8:45f::16) by
 MN2PR19MB3869.namprd19.prod.outlook.com (2603:10b6:208:1e0::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Mon, 14 Dec
 2026 11:55:21 +0000
Received: from CY7PEPF000000ED.namprd04.prod.outlook.com
 (2603:10b6:8:45f:cafe::8b) by DS3P220CA0002.outlook.office365.com
 (2603:10b6:8:45f::16) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Mon,
 14 Dec 2026 11:55:21 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=softfail (sender
 IP is 84.19.233.75) smtp.mailfrom=opensource.cirrus.com; dkim=none (message
 not signed) header.d=none;dmarc=fail action=oreject
 header.from=opensource.cirrus.com;
Received-SPF: SoftFail (protection.outlook.com: domain of transitioning
 opensource.cirrus.com discourages use of 84.19.233.75 as permitted sender)
Received: from edirelay1.ad.cirrus.com (84.19.233.75) by
 CY7PEPF000000ED.mail.protection.outlook.com (10.167.247.169) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.6
 via Frontend Transport; Mon, 14 Dec 2026 11:55:20 +0000
Received: from ediswmail9.ad.cirrus.com (ediswmail9.ad.cirrus.com [198.61.86.93])
	by edirelay1.ad.cirrus.com (Postfix) with ESMTPS id 0B94B406554;
	Mon, 14 Dec 2026 11:55:19 +0000 (UTC)
Received: from ediswws06.ad.cirrus.com (ediswws06.ad.cirrus.com [198.90.208.12])
	by ediswmail9.ad.cirrus.com (Postfix) with ESMTPSA id F1793820273;
	Mon, 14 Dec 2026 11:55:18 +0000 (UTC)
From: Richard Fitzgerald <rf@opensource.cirrus.com>
To: broonie@kernel.org
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org,
        patches@opensource.cirrus.com
Subject: [PATCH 0/5] ASoC: cs35l56: More preparation for SDCA Companion Amp
Date: Mon, 14 Dec 2026 11:55:13 +0000
Message-ID: <20261214115518.175744-1-rf@opensource.cirrus.com>
X-Mailer: git-send-email 2.47.3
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
X-MS-TrafficTypeDiagnostic: CY7PEPF000000ED:EE_|MN2PR19MB3869:EE_
Content-Type: text/plain
X-MS-Office365-Filtering-Correlation-Id: cd77cc21-dc91-44e6-92bb-08df59d920e7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|61400799027|36860700016|376014|23010399003|10067099003|11063799006|56012099006|261009223027099003|261021121427099003|261021123027099003|261022105027099003|261026140227099003|261102123227099003|261028144727099003|6133799003|18002099003|16102099003;
X-Microsoft-Antispam-Message-Info:
	/b+wGRzulq/6X0AVmsp+qMRje0WAVPCl572yHOJXS4f3I9T4s3FekVMZHh+BBXp3Uy7s47cmbeoTKaoZkf8scGG9hnJ1bNlr1mkZi8fYaI0AR2mL+5EhY9G13Xn8fxe4M/2Ca21+CpSgNpS06pfX6opray6AtzhFNYI8HyI5thnHLKK0V/X+ppdcO0xTBoLT7gYrC9jQNrb2GEDoAMYolWBriDVH3w2W5gSiMoe9U6xdi290mGjQChWZ2V6lSJam4AhCDBJF9E2RBc+b9c9GajfMEta1OfXzK9SiJI3I+qLzw47gwUvc3yg20PR723X8Ua5yaRAP/wuGWZaUy3jQYH56w5k6a+WyHv4r7qAa87sWs409DPGF18chY6YYn6xGwz6icXKfh8NoDkRBILP6k4wzWj+tL0jK6BlaugObQTS3KOMo1yqDUhbea5y9PoOTodAyt5M031LDssmJ85rmJ/yNQZ86FFXaIFOzWB5mBPue/ocIlwVpi9FWcOVnLxB/v0f4eEhi5ZHMIHmna3S5CDGIc94XX3GhqYxu3wbrbwa4sRftFZ9VsGC+hX5wj8fzRICFLmzCq04cikb07BxQuTYL2DWFZKBUGICV6tDQeg0OHbDxPl+1HL2XI1UGCGOjS5bNoaNb9cIrOiTUofEs7byoStZ8KmcwE+nNEULBpAsMFNj0L3igfiTt3eSShEs0rzXD/BdabjRn8pKTHHIsnQ==
X-Forefront-Antispam-Report:
	CIP:84.19.233.75;CTRY:GB;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:edirelay1.ad.cirrus.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(82310400026)(61400799027)(36860700016)(376014)(23010399003)(10067099003)(11063799006)(56012099006)(261009223027099003)(261021121427099003)(261021123027099003)(261022105027099003)(261026140227099003)(261102123227099003)(261028144727099003)(6133799003)(18002099003)(16102099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	CrQDEMRwTR3LpcJ/QAOnWqnmbCqLdqmJ4xJX/MP6xgieYSp5ctXmqmyCI71cy8JhZNZeH4q816DceIVUjCw+2t7ZmWillmwTa3Pb720fttSPm+8HXQoJ1UJEdWQDsGTybQK43Iyd7G4TbUi+8kE1Mpo401PfWXJKrM6N9ksWTG6vsXh1beG4ZvdJzNMlcWc4UyrWWTDq2NtiP4R9+OHK0Dpqr0Yig+FMku4f3OXFLSn9UdqYBc8MxpXhfpSHrN76MXMSCyOaYUw9FtAqPr/eOTyhT5JCmr9/wxifQo3XVjOUMnov4pc6uD9PcV7Q9Gh7UOm0yyLQtB6Pn1viPprPCnhBUy4HYDnNRk0a/FUkik3Vbd0PITrMjpGZoa0wAo16GmDfFiiy63oKNGTczY+Rs01ut1CT/zmjF0nVgDWgLyJFYazT70w9U8d2BSX0TutA
X-Exchange-RoutingPolicyChecked:
	GmZi1u6r+0uZxxTr5k7cyj0x/ACXkKJa0xSkShWahCYKEU9DqV4T5N/pPVTjCJlknhNhZHa2/IVfMsjejrNhfVSrIMVLFxDBpSh5vrXf7NkV+v5yP37CmwCCMxxpk6bZ/iX75m5SKd51hpUy/+Xc2XexD6xJs0bQ6Ze/IQzNq8lM4XcSJO2FAs39XtO3Qo879marXki974MF22OAISdVOUQykHohb3Ev7sFSQgfWUXv+oKT1l9PbGYWW3B5wV39SnNp7oxGRRjfi/fkm48DV1vUN5ZTq2qOmwR1ecdewmqRICw1NwgoiDvNYz0ALGQYi0wofX+WIef8pDnguoB92OQ==
X-OriginatorOrg: opensource.cirrus.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 11:55:20.1899
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: cd77cc21-dc91-44e6-92bb-08df59d920e7
X-MS-Exchange-CrossTenant-Id: bec09025-e5bc-40d1-a355-8e955c307de8
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=bec09025-e5bc-40d1-a355-8e955c307de8;Ip=[84.19.233.75];Helo=[edirelay1.ad.cirrus.com]
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TreatMessagesAsInternal-CY7PEPF000000ED.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN2PR19MB3869
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0NyBTYWx0ZWRfXxXFC03xwx9TI
 xFsBzpL8NafxP7CVD1uUVn0+smpOhUwNs6Xu15nQ7Qe6WeK0IZClvO+Y3c/E4sEMyMyHQSyXW4R
 0DP0rCBgkXHEX1KD4MhRrhxW40Lz27pFYy3b3ge8QjtvtTfXr4rI4578qgbh+N1cxg3ggpvOE0S
 H/e5EBzSm0wRF72SC1yILB3a1Yf49hs/UbIMw6tf22ifA4mBlIyylGOxe+iVvlpbyKorOauuiqc
 Jcvk+wWGC/4Om2x64TkEEBs63cJerJXaUfX0e+rNcawklTv48RzhdEOyZHk4DvtReNy7IrZT0uY
 PknPMfUWKlbexLkSfTAoLJztoesW59cjtt85d6L2UW9uj4hNxXzCkEnbUs7acqiqwu2znFKpZLd
 bGYTWIyTFCB44p9+SQ0rl7fjd49U9SqJkgjv0goNDSguOxcJ3JCMiVmvK1xaTXC+FYjavaCqULw
 IzCdRL4fH9xfWMqaLyw==
X-Proofpoint-ORIG-GUID: 7Gkr7irTRyWg2o-I-VI94oOhHgMxKv8S
X-Proofpoint-GUID: 7Gkr7irTRyWg2o-I-VI94oOhHgMxKv8S
X-Authority-Analysis: v=2.4 cv=VsO2kO2n c=1 sm=1 tr=0 ts=6b1fda2c cx=c_pps
 a=s/l6Ps6BKnbfTvrvnp3tLg==:117 a=h1hSm8JtM9GN1ddwPAif2w==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=pUM-KoujPXoA:10 a=RWc_ulEos4gA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=iX4cTi3TZMoOKdANLEfx:22 a=Dj2-6B8FqX4mGL0U3gbX:22 a=N_ArNDAzwsnkjOznXVcA:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0NyBTYWx0ZWRfXymg0uWz9xLqX
 X54uY5Ijhf+8UlZLM2LYJQlJ/iSnnE92ewIAw5DNgqPryEy2BYGHrn58On3R/RHSuLPUv8kvD3h
 7QfypkGhyXzK/B2eXA2toX9Jy3fzOM8=
X-Proofpoint-Spam-Reason: safe

This series is a code cleanup in preparation for the machine driver
hooking up DP3 as an SDCA OT127 Companion Amp stream.

The focus of the cleanup is to remove deviation from standard SoundWire
DAI implementation, where that deviation is obsolete or can be replaced
by existing helper functions.

Richard Fitzgerald (5):
  ASoC: cs35l56: Remove set_tdm_slot() callback from SoundWire DAI
  ASoC: cs35l56: Use snd_sdw_params_to_config()
  ASoC: cs35l56: Merge the SoundWire DAI hw_params() callbacks
  ASoC: cs35l56: Rename SoundWire DP defines to their SDCA terminal
    names
  ASoC: cs35l56: Remove symmetric_rate on unidirectional DAIs

 include/sound/cs35l56.h        |  4 +-
 sound/soc/codecs/cs35l56-sdw.c |  8 +--
 sound/soc/codecs/cs35l56.c     | 90 ++++------------------------------
 sound/soc/codecs/cs35l56.h     |  2 -
 4 files changed, 16 insertions(+), 88 deletions(-)

-- 
2.47.3

