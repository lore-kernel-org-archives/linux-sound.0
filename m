Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.152.168
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797267153;
	b=dn2vA9NejYUqe1W6UHV/KUZlxk7f8G4uEMBxEijW1l2/YCRJTxNJKKpOPikv8GgWHdFN
	 m/HIBxJrFdWC7OY7iB5tvuJ0IFySer0n9eujBpt+uaZk9TNMXRJXC5bhwoNnqQuLmWgqi
	 q2teuTwxcpmSQahBdUaj4SkoQP90yGKwwyDpxFAC3sBGMXKhN/4f6MFrNhkHRIrlDYgsC
	 EQKA8X57oaY3aFltdV/VHn83FTzBCTDwuxShkjTuHG+076XFaHoDVtzTe2C/l1TcqvnMr
	 UE2YhC2oMOYzh05P4N2QkCFpVC1/4Bons9CuAU8X4LECEQ3jPuNLQ0lUDLP1iE05yUg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797267153;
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
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Reason;
	bh=Kh1Plr/jmpjRQPiH0epfRAx6A11yLkexjDUER3jq45M=;
	b=N1yPYSZOJW3PJwOGu/HNbnwu+Q+FPagk0VkpwSX7zWnJZ4XOmrwuR2v/hWE44ZRJ9G0v
	 jfhqlb5qTqYddVfOcMhQKEuq3dYHZdVbEXmMpNdfD+PqNXxojzf40XldlVfuuPabf6zGm
	 ECo9bQV1vUyknKE/FOmTxtOeoI17zQqNrVlJF/UQ15hM9WNZL8hPBRSaxXMdLcSCVhKCE
	 gyFlAQ+o5noM/Rci9tMw8HDz10y+EyDp7WeJ5ixMeS8Y758X5UZyk3/VMEconFpXZk9lc
	 JiF+Dw1vg4Cs+vbVYw+rYkfgQ5HRu3JZypAzp60prZZX9NBVj8D5hN4gOXDDDVcjw8A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=opensource.cirrus.com;
	spf=pass smtp.mailfrom=opensource.cirrus.com;
	dkim=pass header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b="d20B06n/";
	dkim=pass header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=CFoJPx5U;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.152.168
Received: from mx0b-001ae601.pphosted.com (mx0b-001ae601.pphosted.com [67.231.152.168])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE4D0606A31D;
	Mon, 14 Dec 2026 16:52:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE4D0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=d20B06n/;
	dkim=pass (1024-bit key, unprotected) header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=CFoJPx5U
Received: from pps.filterd (m0077474.ppops.net [127.0.0.1])
	by mx0b-001ae601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEG89JW1115868;
	Mon, 14 Dec 2026 10:52:25 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cirrus.com; h=cc
	:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=PODMain02222019; bh=Kh1Plr/jmpjRQPiH
	0epfRAx6A11yLkexjDUER3jq45M=; b=d20B06n/uW+gvBe9yYWbfgV2zJRhJ439
	QYIxSrc95bOKBSYm6K2zzWGfkSI3+L1Cx9h3QzwB+mvZnYauOfM7C0eqwddY66C9
	M4EVyImJ+9HWtw4HfrJV2A2LZvuIHdDIKMYNKDSzJVlgfFIS6slf784Ad5RXbkDi
	ZLqrS6CRp7FKXqs4/zcxVatT7deYK2cBp1hthaTH4EeqFtiG0Ndanb33gWpDQE9M
	ZuIlx0bK6lSPIoeeqboWDlhVl/fK4Aq5s9qiYklSB718SqmjBwyvXOgPdkf0Pb8q
	TkI/skafP4bADyHhyIaQi5M0uMAnkFXteYXnbhO5dP7+kvVO9m+Frw==
Received: from bn8pr05cu002.outbound.protection.outlook.com (mail-eastus2azon11021122.outbound.protection.outlook.com [52.101.57.122])
	by mx0b-001ae601.pphosted.com (PPS) with ESMTPS id 4jhn5j1xke-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 14 Dec 2026 10:52:25 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wXaRkKYJIcktOwZzBsUXN6gvtIHvyQLIPj8R9jYdQ/ddw2GGphuPwUdFXIjlyMTxbFykolO4gvJbYWaPNhDw1mtoUoVimKGysx8FkW82ZJO+2IE9nGDL9ic9OUzb5q2C0S6WkX30rDxrLwfxpg2k6W9yRBqFq/eg7mRYM3XiwXMGm/5IdDPutQTxrJ2oqLQk7kwzWuox1widHcE5t3KKI10oaf6BNndSoKzmaHcaezI7R8g1/ZW6UKp4lUPaEcaIMSBIb3lPS86Hf8CuNFN+CC+0copKyYO4UYoOYZgior5Re9pb9KNtWf+3Z11YwggI8RsVPWNhKRIX0NtAsbeiDg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Kh1Plr/jmpjRQPiH0epfRAx6A11yLkexjDUER3jq45M=;
 b=esbe/jeoGvrAlb17VS66lOLBDsMUUPBw40Fdre0btHPJLwJi4J0d8qJBZJyeaXM6In/ooUrJ4ofR+JxJlGjOr07iTRRrv/z/spUgHw/3uKg0t7FK1ZxCO3M1K+u97gLq30G1GdT1QIOcmqpQ4kUFlavzj3JEnxtMGlOsbMp7bubo34rkogXbjPqpIyBoTnWbJa4FXlEfgWXfJd2rkwdTGYVDLnKGNoRdlmpFYQEg6dxQivtnUFwlBeV5sd9wKH6jqC50FT4B1WmsgqwHsh+mFE+4yTXKat492D687rDbdABq2sNAqfpKUypjp5dOReGIMSj11vV4mIToKq78KPEWKw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=softfail (sender ip
 is 84.19.233.75) smtp.rcpttodomain=kernel.org
 smtp.mailfrom=opensource.cirrus.com; dmarc=fail (p=reject sp=reject pct=100)
 action=oreject header.from=opensource.cirrus.com; dkim=none (message not
 signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=cirrus4.onmicrosoft.com; s=selector2-cirrus4-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Kh1Plr/jmpjRQPiH0epfRAx6A11yLkexjDUER3jq45M=;
 b=CFoJPx5Uu4yorxDY3AKOI+q95SRUQv7fTjiCVKWI4R2SxGWnQAJ7pY6SLNy8W11WNKU0EIb0PueupuErMaZ7liYEPD8YqdKcqDklgSZj+8o1ceg7sa0GIdrjtILruObS7MsjYnM7GrNa6xAxMpHD8rkdGH9zz6WJkYgEKuI98zs=
Received: from MN2PR03CA0018.namprd03.prod.outlook.com (2603:10b6:208:23a::23)
 by BY5PR19MB4082.namprd19.prod.outlook.com (2603:10b6:a03:22b::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Mon, 14 Dec
 2026 16:52:20 +0000
Received: from BN2PEPF0000A891.namprd04.prod.outlook.com
 (2603:10b6:208:23a:cafe::ae) by MN2PR03CA0018.outlook.office365.com
 (2603:10b6:208:23a::23) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Mon,
 14 Dec 2026 16:52:19 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=softfail (sender
 IP is 84.19.233.75) smtp.mailfrom=opensource.cirrus.com; dkim=none (message
 not signed) header.d=none;dmarc=fail action=oreject
 header.from=opensource.cirrus.com;
Received-SPF: SoftFail (protection.outlook.com: domain of transitioning
 opensource.cirrus.com discourages use of 84.19.233.75 as permitted sender)
Received: from edirelay1.ad.cirrus.com (84.19.233.75) by
 BN2PEPF0000A891.mail.protection.outlook.com (10.167.248.183) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.6
 via Frontend Transport; Mon, 14 Dec 2026 16:52:18 +0000
Received: from ediswmail9.ad.cirrus.com (ediswmail9.ad.cirrus.com [198.61.86.93])
	by edirelay1.ad.cirrus.com (Postfix) with ESMTPS id 79E38406554;
	Mon, 14 Dec 2026 16:52:17 +0000 (UTC)
Received: from ediswws06.ad.cirrus.com (ediswws06.ad.cirrus.com [198.90.208.12])
	by ediswmail9.ad.cirrus.com (Postfix) with ESMTPSA id 64594820273;
	Mon, 14 Dec 2026 16:52:17 +0000 (UTC)
From: Richard Fitzgerald <rf@opensource.cirrus.com>
To: vkoul@kernel.org, yung-chuan.liao@linux.intel.com,
        pierre-louis.bossart@linux.dev, srini@kernel.org
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org
Subject: [PATCH v2] soundwire: Remove bus argument from sdw_extract_slave_id()
Date: Mon, 14 Dec 2026 16:52:17 +0000
Message-ID: <20261214165217.368627-1-rf@opensource.cirrus.com>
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
X-MS-TrafficTypeDiagnostic: BN2PEPF0000A891:EE_|BY5PR19MB4082:EE_
Content-Type: text/plain
X-MS-Office365-Filtering-Correlation-Id: 63ea4998-09ad-4089-523e-08df5a029d49
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|61400799027|36860700016|30052699003|23010399003|82310400026|376014|16102099003|18002099003|10067099003|261022105027099003|261021123027099003|261021121427099003|261026121527099003|261026140227099003|261028144727099003|261102130727099003|261102123227099003|261009223027099003|6133799003|56012099006|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info:
	sQRGk0LreuJWaOr5g+gLhvE70Chc9GhFZa+p7EQNVdIzey5N6kQguJ7C+lY2qAUQHUIkRKnisN2JCuO3o6o162YM8cXsvJFX0cEEZ7wThblT+HMiI1++KuUtl18rWJ0kMwPfEP9D8d2jhu2z6qtnGYMclqiO+skeZ1uel0LcoiyA00pR/xa0RMvqeGRXtuUisLRiNkDbEd/Wcy1m/NkVVatv6Amj1Nx0JLmKjYAaAG/iXs+9ELqkZ/5s/0n4XoiuO1KWo6R7+f5KpLjd+rDDRByJGKHIOrOdg5mbAxnw1cuad+4GB76Db5qQNWQvSvcFnqjp3p8mK2rnkFxDmC53PSLMLuiSJLoTyG0Lq/5WcwDOlZpxGS+LDP1zqh/brQTR6Yy+aWXIN2FD3/qhjd8TrCqnzgAeotxBucZ9oeN6ma3BU9WsMSfuzsqFfvI3zY9O7+5qRl3GFPQ4vTy4PWG+wvXrj4Gw756gRRQ5rqudvBlvSgG3pmOAGDJ2K+KQaoVh2qOi5NedfUM5TLXjLOOpzKGqytUExtV/zqjJjbTVnMWGhP6n+5Xz3vYtGY75YND35+Si0JbI0otd+gpAHKTt8fSv0A/UAw2aGdR2McyVR//g/sSL+Xbz/oK3ol+xCH0YTA+bxWFv3WR7KvHW50awhXNHCpDNui3zgfMzBNygA65Lg0N30rdhp7lzUKovnna/
X-Forefront-Antispam-Report:
	CIP:84.19.233.75;CTRY:GB;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:edirelay1.ad.cirrus.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(61400799027)(36860700016)(30052699003)(23010399003)(82310400026)(376014)(16102099003)(18002099003)(10067099003)(261022105027099003)(261021123027099003)(261021121427099003)(261026121527099003)(261026140227099003)(261028144727099003)(261102130727099003)(261102123227099003)(261009223027099003)(6133799003)(56012099006)(11063799006)(3023799007);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	WRueoXS5cuh+5sX2oqw6JL3DNtYN+G+sYYBDgHhvuJude1K2e5NhQai5VnKOLZefWl4yGX8iwOF+xQoLfcXXy5A9S2OD/IY2BqbQhjpIDKcDYJ1cszvgyoR2Lz0BYdlhKHJ4WzeFntqVFCqrolWYeh7o7oVuirHAdqdn1lfHDWTw5U7uFmONWeKQ/HqcGMSa+gWxeVULUXpXsB9Kge7qA+Hs0bY1Zb3f2jkd7f89QivYH5hZezzztkud/S74KDpTC3o7LFxcG4o/fgdMOAAmiQOaZUm4+phpUyBkTLn6k4HilRiRUJV9BI5g6vZ6338i0Sib88CLcVeqIa7v6JXywFpxPLq78EyQBIyPDTj59Q543oV3QjKXvHIE78wteo7KsqdLludaNt3Jubjco9jJwQ67ptLyCvaL8V7BOYXuiekc26OrCPO5bcZEE2oPbxtX
X-Exchange-RoutingPolicyChecked:
	KdRryO02fYODbgIH+SVvern9OZSpaQvHnpQGhw9RIRzek0gGOPLPBPVNahb9I3M0xtTPQZDj3Tk0wyeKYQWOXFZzuZb48uHNy1m8Ta1fZHOAxIfcsE2Ja7VHMbRJ3qkaA9ue95OEjfh0ouB1PRYMLlmmTBs5Vq8zbQF/MSLPp6x0I1Sof7Zo/RAyBczmvSGeZf2kHsdwgig93etqpe1ckIygVLC+lWiXSQDlfIaQ1eate471NfbkummQFvRbW5C/UK+qIsWJ/1q1dWbOAJaV+zYjLdj6gzsNh6trc4nyq2S/haJAYH+2K7CD1f3FaexJsY87rsgOeEAWznwMFdq54g==
X-OriginatorOrg: opensource.cirrus.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 16:52:18.3019
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 63ea4998-09ad-4089-523e-08df5a029d49
X-MS-Exchange-CrossTenant-Id: bec09025-e5bc-40d1-a355-8e955c307de8
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=bec09025-e5bc-40d1-a355-8e955c307de8;Ip=[84.19.233.75];Helo=[edirelay1.ad.cirrus.com]
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TreatMessagesAsInternal-BN2PEPF0000A891.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BY5PR19MB4082
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2NiBTYWx0ZWRfX+L8zQjII0LSr
 JII6QugVKJQ+fPAJOsZlfGaqA4QrYRwwtc0RxATq5ACo50qpZ6noGNAwRjGwqw/P6QfhNDHLuoG
 d6oId9d+Uu+WJJJxMoZmQ/RMxXBr42k=
X-Authority-Analysis: v=2.4 cv=eYmo7LEH c=1 sm=1 tr=0 ts=6b201ec9 cx=c_pps
 a=1dAPbmINT/BjSfFMotB1Dg==:117 a=h1hSm8JtM9GN1ddwPAif2w==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10 a=RWc_ulEos4gA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=iX4cTi3TZMoOKdANLEfx:22 a=KfkQE9S9VqCBgivYGm0O:22
 a=w1d2syhTAAAA:8 a=CX0iuFbgqn_M9Bnj-RgA:9
X-Proofpoint-GUID: 7rclB6jRQITB9zFOnmu4CXat5deONXa3
X-Proofpoint-ORIG-GUID: 7rclB6jRQITB9zFOnmu4CXat5deONXa3
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2NiBTYWx0ZWRfX54puZmPBYb+f
 aiTSy3MRxMR3oBPXEHIrjeCfLMP0fi2wFSiY34J/sl7COrjPHGNq70qIp3cxqqlCxz75JXCC0OR
 iKn/Y3LUhv+UNDe6e01axxWTxCA5ZcONyv5/mO78doOX0jOjKKkk2YVjWEU3TY0NYoQgct01xoh
 fdA7QDW73RkbaBMbLRnC0cLtL+0hVIo9qBYuR7FucT3dcPIOi0wfM/03ZO7R4znHYOfE1thMA9W
 JBXdxuByuHZqGX+1ndpX6Aj2cebg/VuAdmQ3wtIRt61nbBZSWra95vQbWZt34lmkgMPZre65s47
 5+nY6qgj4Ix1mjOsDxguif/jTWP5jsAje+C2Qh0g4iD9TaEHAN3w1bgDBJ/iRzXvt/buO9QgnNq
 KvB6xatMWZMTWZhYhkOMSPr0BiGidTycSY6X8gImvbK1Ck38Tme3PvPikCVdljGVXwF/ejWtw62
 GYeyom7TCG42jtDMdTg==
X-Proofpoint-Spam-Reason: safe

The struct sdw_bus * argument to sdw_extract_slave_id() isn't needed for
the ID conversion that this helper function performs.

The bus argument was only used to get a struct device * for two dev_dbg()
statements. This forced callers to have a valid struct sdw_bus object just
to convert an ID from u64 to struct sdw_slave_id.

sdw_extract_slave_id() doesn't have a stub for non-SoundWire builds
because there's no guaranteed safe stub behavior. An empty function could
leave uninitialized data in the caller that could then trigger a compiler
warning. Zero-filling the ID could cause code that compares fields in two
IDs to unintentionally take the path where IDs match, when we would expect
it to take the no-match path when SoundWire is disabled. It is safer to
require the caller to protect this call in code that can be built without
SoundWire support.

The debug logs are now in utility functions sdw_debug_log_slave_addr() and
sdw_debug_log_slave_id() that can be used anywhere and only require a
struct device *. They are split into separate functions because a caller
may only need to log one or the other type of ID.

Signed-off-by: Richard Fitzgerald <rf@opensource.cirrus.com>
---
Changes in V2:
- Don't delete the logging of the raw u64 address.
- Explain in the commit message why there isn't a stub for
  sdw_extract_slave_id().

 drivers/soundwire/bus.c       | 23 ++++++++++++++++-------
 drivers/soundwire/bus.h       |  2 --
 drivers/soundwire/qcom.c      |  4 +++-
 drivers/soundwire/slave.c     |  4 +++-
 include/linux/soundwire/sdw.h | 13 ++++++++++++-
 5 files changed, 34 insertions(+), 12 deletions(-)

diff --git a/drivers/soundwire/bus.c b/drivers/soundwire/bus.c
index 15c66effbf4f..267a57e9969a 100644
--- a/drivers/soundwire/bus.c
+++ b/drivers/soundwire/bus.c
@@ -794,22 +794,29 @@ static int sdw_assign_device_num(struct sdw_slave *slave)
 	return 0;
 }
 
-void sdw_extract_slave_id(struct sdw_bus *bus,
-			  u64 addr, struct sdw_slave_id *id)
+void sdw_extract_slave_id(u64 addr, struct sdw_slave_id *id)
 {
-	dev_dbg(bus->dev, "SDW Slave Addr: %llx\n", addr);
-
 	id->sdw_version = SDW_VERSION(addr);
 	id->unique_id = SDW_UNIQUE_ID(addr);
 	id->mfg_id = SDW_MFG_ID(addr);
 	id->part_id = SDW_PART_ID(addr);
 	id->class_id = SDW_CLASS_ID(addr);
+}
+EXPORT_SYMBOL(sdw_extract_slave_id);
 
-	dev_dbg(bus->dev,
+void sdw_debug_log_slave_addr(struct device *dev, u64 addr)
+{
+	dev_dbg(dev, "SDW Slave Addr: %llx\n", addr);
+}
+EXPORT_SYMBOL(sdw_debug_log_slave_addr);
+
+void sdw_debug_log_slave_id(struct device *dev, const struct sdw_slave_id *id)
+{
+	dev_dbg(dev,
 		"SDW Slave class_id 0x%02x, mfg_id 0x%04x, part_id 0x%04x, unique_id 0x%x, version 0x%x\n",
 		id->class_id, id->mfg_id, id->part_id, id->unique_id, id->sdw_version);
 }
-EXPORT_SYMBOL(sdw_extract_slave_id);
+EXPORT_SYMBOL(sdw_debug_log_slave_id);
 
 bool is_clock_scaling_supported_by_slave(struct sdw_slave *slave)
 {
@@ -862,7 +869,9 @@ static int sdw_program_device_num(struct sdw_bus *bus, bool *programmed)
 			((u64)buf[2] << 24) | ((u64)buf[1] << 32) |
 			((u64)buf[0] << 40);
 
-		sdw_extract_slave_id(bus, addr, &id);
+		sdw_debug_log_slave_addr(bus->dev, addr);
+		sdw_extract_slave_id(addr, &id);
+		sdw_debug_log_slave_id(bus->dev, &id);
 
 		found = false;
 		/* Now compare with entries */
diff --git a/drivers/soundwire/bus.h b/drivers/soundwire/bus.h
index 44e4f5193917..f1b4a493f1eb 100644
--- a/drivers/soundwire/bus.h
+++ b/drivers/soundwire/bus.h
@@ -19,8 +19,6 @@ static inline int sdw_acpi_find_slaves(struct sdw_bus *bus)
 #endif
 
 int sdw_of_find_slaves(struct sdw_bus *bus);
-void sdw_extract_slave_id(struct sdw_bus *bus,
-			  u64 addr, struct sdw_slave_id *id);
 int sdw_slave_add(struct sdw_bus *bus, struct sdw_slave_id *id,
 		  struct fwnode_handle *fwnode);
 int sdw_master_device_add(struct sdw_bus *bus, struct device *parent,
diff --git a/drivers/soundwire/qcom.c b/drivers/soundwire/qcom.c
index 65add9a74ffd..41340525280e 100644
--- a/drivers/soundwire/qcom.c
+++ b/drivers/soundwire/qcom.c
@@ -747,7 +747,9 @@ static int qcom_swrm_enumerate(struct sdw_bus *bus)
 			((u64)buf1[2] << 24) | ((u64)buf1[1] << 32) |
 			((u64)buf1[0] << 40);
 
-		sdw_extract_slave_id(bus, addr, &id);
+		sdw_debug_log_slave_addr(bus->dev, addr);
+		sdw_extract_slave_id(addr, &id);
+		sdw_debug_log_slave_id(bus->dev, &id);
 		found = false;
 		ctrl->clock_stop_not_supported = false;
 		/* Now compare with entries */
diff --git a/drivers/soundwire/slave.c b/drivers/soundwire/slave.c
index a7d2938b031d..4176c89764d7 100644
--- a/drivers/soundwire/slave.c
+++ b/drivers/soundwire/slave.c
@@ -135,7 +135,9 @@ static bool find_slave(struct sdw_bus *bus,
 	if (link_id != bus->link_id)
 		return false;
 
-	sdw_extract_slave_id(bus, addr, id);
+	sdw_debug_log_slave_addr(bus->dev, addr);
+	sdw_extract_slave_id(addr, id);
+	sdw_debug_log_slave_id(bus->dev, id);
 
 	return true;
 }
diff --git a/include/linux/soundwire/sdw.h b/include/linux/soundwire/sdw.h
index b8f5ad39e9b3..f59f1d8034ef 100644
--- a/include/linux/soundwire/sdw.h
+++ b/include/linux/soundwire/sdw.h
@@ -1089,7 +1089,7 @@ int sdw_bus_clk_stop(struct sdw_bus *bus);
 int sdw_bus_exit_clk_stop(struct sdw_bus *bus);
 
 int sdw_compare_devid(struct sdw_slave *slave, struct sdw_slave_id id);
-void sdw_extract_slave_id(struct sdw_bus *bus, u64 addr, struct sdw_slave_id *id);
+void sdw_extract_slave_id(u64 addr, struct sdw_slave_id *id);
 bool is_clock_scaling_supported_by_slave(struct sdw_slave *slave);
 
 int sdw_bpt_send_async(struct sdw_bus *bus, struct sdw_slave *slave, struct sdw_bpt_msg *msg);
@@ -1124,6 +1124,9 @@ int sdw_nwrite_no_pm(struct sdw_slave *slave, u32 addr, size_t count, const u8 *
 int sdw_update(struct sdw_slave *slave, u32 addr, u8 mask, u8 val);
 int sdw_update_no_pm(struct sdw_slave *slave, u32 addr, u8 mask, u8 val);
 
+void sdw_debug_log_slave_addr(struct device *dev, u64 addr);
+void sdw_debug_log_slave_id(struct device *dev, const struct sdw_slave_id *id);
+
 #else
 
 static inline int sdw_stream_add_slave(struct sdw_slave *slave,
@@ -1216,6 +1219,14 @@ static inline int sdw_update_no_pm(struct sdw_slave *slave, u32 addr, u8 mask, u
 	return -EINVAL;
 }
 
+static inline void sdw_debug_log_slave_addr(struct device *dev, u64 addr)
+{
+}
+
+static inline void sdw_debug_log_slave_id(struct device *dev, const struct sdw_slave_id *id)
+{
+}
+
 #endif /* CONFIG_SOUNDWIRE */
 
 /**
-- 
2.47.3

