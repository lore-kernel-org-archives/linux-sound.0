Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.149.25
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797242231;
	b=V7R6tpU3nqidYIczK7tJaEcG9A4FNUmxLGycHezAKfa+eTLtwmTley2G9USgZzpoqrAT
	 2IXQeVHyZz0kzvDu3Ryff4GKz85Zk9ORHeOzWenCDeF8l0aLaWaQomL1iZfJ2Z/VYwxVr
	 R5u6ch4UUQoktgAlP8C/wGzS1+Z5huH/V7Ec2JBktaS3hN0/hIrKwXZt/HpgUMQ6iVMbQ
	 8aSTp/mcAoE0UdyxP0Ub/oVdJYwz0BwM7mItO72ZElft/TdukFPxUWpNOTaOF3cxPV+Z8
	 IYqgbZ+oSlUYvq4Xl0s4bAEmyJO0HhuM4cwEsUNOu/7M9VxF3wCEau//5zy9h3LO2HQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797242231;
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
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Reason;
	bh=oWbz/8Z1s7G4U4vdoZjchqSb03pLCB1HD2n3rGwksYg=;
	b=PVZzl7GF3tKNM8zHeI7oZ9apwRAvkFvf0Ek7Azbve/Js7Uk8j5nIGSZm7SaoXLOjrob5
	 4SqV0aTwFI79afcY+os/HMjlHX96zRUGLz6XgBMDyv2VlcDYDMUO9NxPRzACC9cq4kRa6
	 R1rEtd4/Gqaz/7MbmVzsLErQfnJxufHTVooI+SSHvWvgaKQJL5sALId0mWdGjjzl8uwot
	 8mhx2/f3Au1iWENyElh9BCxKa9biXrS34VWlWkAgCO6waj9x9WXCs053fvSaRFLmNog0M
	 pPwdXRU0q3on1B13srb6WOw2hDeu7nAJ8lang0cr8ktBlt41AiqqAzziYZxpgfUkF1w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=opensource.cirrus.com;
	spf=pass smtp.mailfrom=opensource.cirrus.com;
	dkim=pass header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=bCPRMnng;
	dkim=pass header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=dp2SqnaU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.149.25
Received: from mx0b-001ae601.pphosted.com (mx0a-001ae601.pphosted.com [67.231.149.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17EAE606A31D;
	Mon, 14 Dec 2026 09:57:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17EAE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=bCPRMnng;
	dkim=pass (1024-bit key, unprotected) header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=dp2SqnaU
Received: from pps.filterd (m0077473.ppops.net [127.0.0.1])
	by mx0a-001ae601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE5P8U12964085;
	Mon, 14 Dec 2026 03:56:50 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cirrus.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=PODMain02222019; bh=oWbz/8Z1s7G4U4vdoZ
	jchqSb03pLCB1HD2n3rGwksYg=; b=bCPRMnngzsux4LC47gupnLDIHXr3PmDKwr
	zXGO46sUIlGYMWJj2752+nDS4G1l27qEnXMbwmkeseLuUhFWf8BrHcRwnxS655Cp
	VBuUFcHJCDRx+UrTcfG1OMB+jDGrnM6NrNgkxced9Fjma8UjCx/YATfOZmDYhbeS
	3LmG+veozRhINZIDO1JUM03vQs8HsU8wxwGxQk9pngr0y2MAjtGDOw0pZSfScxta
	J27NyLYArQJLv6KFwKrynyjZ5pL9ZEiStQx3Hfc2f2fqgyivDUfyhMPNXoBs5WVJ
	7Jmi/ydF+rdp6Rr9OxmWPGv79v6tlPf+CJUNOGf9QPVp5DVg8S0w==
Received: from ph0pr06cu001.outbound.protection.outlook.com (mail-westus3azon11021110.outbound.protection.outlook.com [40.107.208.110])
	by mx0a-001ae601.pphosted.com (PPS) with ESMTPS id 4jh4jbsvau-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 14 Dec 2026 03:56:49 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=S+xNVafXn3JdAh3QTV+cqH/QANxSFBjRCAdSQA0keobMMnycpFI2SZM3ZQTRirblLvEXVhl7DcLqmkYCbueSw04s/CoYddrmnlwn3glNBsN8ymul1FlbkRVqgAY8oG5kGQEJo+f8oTQsB0/DhukKmfipE2QUgLTUGnL4OAFPkx3x7Jh0l/0NoTdLofXVXpxYTiOPWOBZCRmrv+Nxz0CeZsxX3wU0z7i2RTv7UnFacNt9WW5kAZxd2pb6n7SCO+fv8VS4ObKWszd9/cwKtoI/t4YPfcSwVh987kXf/gJ4JpMHoc8UpcBpDCsq6Qx+fTzUC8baq3pbec/QDTBch3QA0g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=oWbz/8Z1s7G4U4vdoZjchqSb03pLCB1HD2n3rGwksYg=;
 b=nnmwuCKFogCrkIX9aKA6ZcPogLelN874LqkPYjHjtH9DT6dlDRaxWSL2sIfCUjdQ7xtn+k3HooyE8rqjJZi+EW9La/8KtyPdKDvoLGpE4o1Mz0Hyu3nJPbFpaXVa44hKMGdVj0phISk1HWD7kBQzUaTC969WWANdzPn/n553B2QksEc0qMXHq7wRvNugClqSMZLdNayHVZIHl44bQYGFIv1RpO2CC045N+T0KUF5QvGAsSMtdwTtJxefNcZRqW0ZFYxbbYST5QaHmDhZqDUwx+Twx5oRNllCFiPaPokry8nkXRkem6KYA+xBkt2heKBLlVvVU63W8tfxrR4JiLEYUQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=softfail (sender ip
 is 84.19.233.75) smtp.rcpttodomain=cirrus.com
 smtp.mailfrom=opensource.cirrus.com; dmarc=fail (p=reject sp=reject pct=100)
 action=oreject header.from=opensource.cirrus.com; dkim=none (message not
 signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=cirrus4.onmicrosoft.com; s=selector2-cirrus4-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=oWbz/8Z1s7G4U4vdoZjchqSb03pLCB1HD2n3rGwksYg=;
 b=dp2SqnaUMYRii2yM5l1MIgcQj01gs9N+YiLBRWlY9gETPLt7nK1h8VKjMaDLbSlxIgyyEQ+zcI27sIK++nXHzKiiJMzLbIgeQQ2ZGmZzMo1KhhMHokvQ91J3hye6wFC7XoIzf/reUTHjHelOhQr21V9DN/OmUop5Mb08JA3C2rw=
Received: from CYZPR11CA0003.namprd11.prod.outlook.com (2603:10b6:930:8d::6)
 by LY0PR19MB715110.namprd19.prod.outlook.com (2603:10b6:404:225::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Mon, 14 Dec
 2026 09:56:46 +0000
Received: from CY5PEPF00000E81.namprd05.prod.outlook.com
 (2603:10b6:930:8d:cafe::9a) by CYZPR11CA0003.outlook.office365.com
 (2603:10b6:930:8d::6) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Mon,
 14 Dec 2026 09:56:46 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=softfail (sender
 IP is 84.19.233.75) smtp.mailfrom=opensource.cirrus.com; dkim=none (message
 not signed) header.d=none;dmarc=fail action=oreject
 header.from=opensource.cirrus.com;
Received-SPF: SoftFail (protection.outlook.com: domain of transitioning
 opensource.cirrus.com discourages use of 84.19.233.75 as permitted sender)
Received: from edirelay1.ad.cirrus.com (84.19.233.75) by
 CY5PEPF00000E81.mail.protection.outlook.com (10.167.247.180) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.6
 via Frontend Transport; Mon, 14 Dec 2026 09:56:44 +0000
Received: from ediswmail9.ad.cirrus.com (ediswmail9.ad.cirrus.com [198.61.86.93])
	by edirelay1.ad.cirrus.com (Postfix) with ESMTPS id 6E48F406554;
	Mon, 14 Dec 2026 09:56:43 +0000 (UTC)
Received: from opensource.cirrus.com (ediswmail9.ad.cirrus.com [198.61.86.93])
	by ediswmail9.ad.cirrus.com (Postfix) with ESMTPSA id 4FAA182026C;
	Mon, 14 Dec 2026 09:56:43 +0000 (UTC)
Date: Mon, 14 Dec 2026 09:56:42 +0000
From: Charles Keepax <ckeepax@opensource.cirrus.com>
To: Rafael Diniz <rafael@riseup.net>
Cc: broonie@kernel.org, lgirdwood@gmail.com, linux-sound@vger.kernel.org,
        linux-kernel@vger.kernel.org, patches@opensource.cirrus.com
Subject: Re: [PATCH] ASoC: wm8731: Power blocks before ACTIVE and OUTPD
Message-ID: <ax+9WuRG1FSVbjiX@opensource.cirrus.com>
References: <20261209112127.3269002-1-ckeepax@opensource.cirrus.com>
 <axlCcWKwd2vSnWhe@opensource.cirrus.com>
 <0e537849-8aac-4cbd-ad2d-d8777670edfc@sirena.org.uk>
 <0e537849-8aac-4cbd-ad2d-d8777670edfc@sirena.org.uk>
 <372124e9-3c2d-4cc5-afeb-5fba4a5d32fa@riseup.net>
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
In-Reply-To: <372124e9-3c2d-4cc5-afeb-5fba4a5d32fa@riseup.net>
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY5PEPF00000E81:EE_|LY0PR19MB715110:EE_
X-MS-Office365-Filtering-Correlation-Id: 36943322-78e0-4036-c1b5-08df59c88fd2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|61400799027|36860700016|376014|82310400026|22082099003|18002099003|16102099003|10067099003|261021121427099003|261026121527099003|261102123227099003|56012099006|11063799006|4143699003|3023799007;
X-Microsoft-Antispam-Message-Info:
	nMoS8H4XVy4KSEeswUvf6nTL8YsFOSiYvO3a6ZcymHWW21vWYGdxFBLuPxmklXUwgwt54XDm0PtQZwe2qvBxs5l/CAnW0fjp4KeouHUic6f1O0euj+5KFma8Sj3td2hyTq0Z0KVifcdZfyGyAKIOsAJFu1KnH+ZY4ubOBcYnPJoI9FALBs9qcBTUdDrLBidR5bHfq+TjoIpmyOO6W0NUHEZoqGr1XUuH4UwYCoz3CF9k7fapSCUvKgCHEa7wK28jAYmXWMgl8TAtaj9jb14OGVLnr38vYu5HGrjagIL+BWI2HJ6Bwt3LuRCxiRCvNTul4EqOjBmgiXGJvdQk7qRkNC9SXJ+3Vt848u06TP62y11ZqBldLJ3Sb0VH1WaSnBWcNGzXb7dySEBibdCx8bkXJr+H9nSrbMtE9uiP4Rl4bW+Bi9WB5mkcLV3A5LuDgSvWdFMjoxtt50wvHeSOFBByIA+UC97tfN56S3qLD9fFxA5lkVeOpGvqmmSH2hfKxZSTGXxn87sqIKfuSPZxLZ/iN5MCYdrg8MINLbxPwkGnqMpjWGV0uo0csBYc5wpdHyeLPnP6Ck0sKK701KB//E3sZerlES+ZxNhnmOVyh0I3xfo5BOVAFo43CnXNnyTBayfy4VPJ4Zh4TV3Ez+cNzsVQVSFI6H4QinUxUIEj1gXRJkOpR5zT6nVGh70Bc4hFnYDP7q4TpkC2KBJ6E+aQtR94bQ==
X-Forefront-Antispam-Report:
	CIP:84.19.233.75;CTRY:GB;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:edirelay1.ad.cirrus.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(23010399003)(61400799027)(36860700016)(376014)(82310400026)(22082099003)(18002099003)(16102099003)(10067099003)(261021121427099003)(261026121527099003)(261102123227099003)(56012099006)(11063799006)(4143699003)(3023799007);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	oYL+9UQuYdTsoS6alIl1K4anO23padihq3j5Dv+BQLFAbqK3b/+hyaLbsHmD+ct3tfpzgPZ8tyQQ5gZXZh0K+YJTk72UuLF8LQ2ezuIik6rGHuiOSHgN1UYr5VjL2Wn+eMIDlymi7ATNmavbIlD6ZOKlEF1lRElOMC/Y1iYjBdkZZYZRGCuOPSq/brv2cvD10WSF8OIBzJcF09zetTf8Wg3e2uLPnMQ+w4s/FSZJFZareCUg17PNTgQY/pkOhrA268Er2JqsWlpLmTEw7PGh/k79xBgjtfPt9DOjz16/ptZaGPPH3ls0AAMIq6R0ig49enOALyUgM1WO4fG+cR0Pnbh4sOeU6Vu433EO7T9HDKkZTJhNz8cogtsFM1wLtIySj4Z4IRxQ2bV4ilosfRpi/Q/ZGnJSc7n715PrWJCvytn0Fexpvy8LSxn7cKw5vgpr
X-Exchange-RoutingPolicyChecked:
	nW8wH23iQg8+NXFGG+D5aJFLrpIkKEtaDN3EGAiEliXYGkOA8tIa5G4w+blIGXzWGc0ggtjijDVnevgpKeMNT0F7Xg/uur7MyOt1Ah2jVdsNxC1dcECQr/vvhDDd+Lg1oWkHHMoJKrnRC1Sp35Uunf9Rk0usnmfk8VBGJk+AAXLbCtaLFoeYLsWo6xXDDWDFyBowwzB4kt3vxC3bIK5iozuNtRKUx9+whFJhrHOLafLi5vcMuCXUdc7hlUXZ3XGFHfX/IeLfYxYNqiKKo9uURXnL9BJfxTxmdj9U5V7NKIfCQPB8IawOcmmb9ZlY3185jfmaXqith/5eLbt90+tP0A==
X-OriginatorOrg: opensource.cirrus.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 09:56:44.8238
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 36943322-78e0-4036-c1b5-08df59c88fd2
X-MS-Exchange-CrossTenant-Id: bec09025-e5bc-40d1-a355-8e955c307de8
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=bec09025-e5bc-40d1-a355-8e955c307de8;Ip=[84.19.233.75];Helo=[edirelay1.ad.cirrus.com]
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TreatMessagesAsInternal-CY5PEPF00000E81.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LY0PR19MB715110
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAzOSBTYWx0ZWRfX7Fj3acZMHhjQ
 siTbiv1E9M+K1xa489z/n6rlLxZA5emqqaqa8eMusK4n02kLMhFcNtMpzRfIzytUTanDbPR3L7d
 Z4NB8TWyoC8m0fS/Ko6NnaSbT09Yv7M0qhBXVDTCk80lxZsIWtj1NSP2XTlOzyA6xBmrqCHvoCH
 FIM8hGpDFCiXgD/t2ianI+mmy7nE/XxGRKbvdfH9LDQC9cOrOsoXTcFckq/EHmnlcgx/cQecIt4
 LFkuSZbyUuZLXNxpjJUFKvzHErEsIFr2zKIDssOXZGAXP2Ryg+jqykOKtlN1VJDjwd2TWZvTSZo
 5Qjhlap40wFZQfXsWzEobLI4hp4T0coi9KN8QFHGQkmvlA2DlJz5cJamaGm4V8Tm2ls94NvoKlV
 bmqjaXtHGXBEMGluYJLnjStTn/u05VeXm/GPSgS6Z+4j6DuAJnmM0Gw9BsahJoWs8mjBPTqcWa2
 vNniRw4UsusxL72uhyg==
X-Proofpoint-ORIG-GUID: 45ZKzA2d8Gl2qh3LwV02WgEqYq1P0Ssl
X-Proofpoint-GUID: 45ZKzA2d8Gl2qh3LwV02WgEqYq1P0Ssl
X-Authority-Analysis: v=2.4 cv=VsO2kO2n c=1 sm=1 tr=0 ts=6b1fbd61 cx=c_pps
 a=Ag07q676f2ng1MTlaQzx3A==:117 a=h1hSm8JtM9GN1ddwPAif2w==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=RWc_ulEos4gA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=iX4cTi3TZMoOKdANLEfx:22 a=Dj2-6B8FqX4mGL0U3gbX:22
 a=bBqXziUQAAAA:8 a=vtBLrkXZubf2pS5Yge8A:9 a=CjuIK1q_8ugA:10
 a=BjKv_IHbNJvPKzgot4uq:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAzOSBTYWx0ZWRfXxtwgasN/NaZw
 /eMeptuoVJDL+R1QaU237SspHJkv3AYVjDYEhNh0RLbFyLCEZq+Oa2pR4xLBNqXGrnJKjnbk41r
 vXHwqaplo67Acu5zvofjRsB+HtL2e0Q=
X-Proofpoint-Spam-Reason: safe

On Sat, Dec 12, 2026 at 12:23:49AM +0000, Rafael Diniz wrote:
> On Wed, Dec 09, 2026 at 12:20:17PM +0000, Mark Brown wrote:
> > On Wed, Dec 09, 2026 at 11:58:41AM +0000, Charles Keepax wrote:
> > > Probably a bit of a question if one wants the converters to power
> > > up in that case as well, since I guess it might well make sense
> > > to start a capture from the line bypass case.
> > 
> > > In which case the Converters Power widget probably needs linked
> > > to Output Mixer too. But let me know what you think.
> > 
> > I don't super care but the capture and bypass case does sound like a
> > plausible thing you might want to do (record and monitor).
> 
> So I'd leave the routes as they are. The bypass is analog and doesn't
> need the interface; the driver never set ACTIVE for it before either.
> Linking ACTIVE alone to the Output Mixer would bring back the problem
> this patch fixes: with the bypass on, ACTIVE would be set while the
> converters are down, and a capture started later would power the ADC
> and DAC with ACTIVE already set. Linking both ACTIVE and Converters
> Power to the Output Mixer would be correct, but it keeps both
> converters powered whenever only the bypass is in use, and a capture
> brings them up in the right order anyway.
> 
> Tested-by: Rafael Diniz <rafael@riseup.net>

Thank you for testing. It is a good point that the driver didn't
set ACTIVE for the bypass before, so lets stick with it.

Thanks,
Charles
