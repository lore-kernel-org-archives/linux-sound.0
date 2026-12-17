Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797510832;
	b=t/zdXUca6RWYxeqm0ylmbMT8d10AwAQc0d2CV7XhjnVF3zZfImCbG+/+Bo/cJRDLmolv
	 TfRI5N4h26KaghNK5hO3qaNTSVi6xYq62lzh8NCxcUAxG5No1lWyICuDvpBXnvPgkJDsg
	 Ah6Rok+BpSnjeKVFzmTnataIXyBXqC/wP4OQwWe3tCrY+iPlENNshmfiZ5GUdUgpFSuHU
	 nkbdqZJ6vgZNZhFjiQxI8qx9VioCd9mhweAEFQJg7/Z9rX3DvCn3k/M/buXaDGr8cLIs0
	 f5e7KkwFsL0LN1ljrGORk3UOZfwyW5KX8lqU+3brOggHdXgtVCrg0/Njtwh56rxpOew==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797510832;
	h=DMARC-Filter:Received:DKIM-Signature:Received:DKIM-Signature:
	 Received:Received:X-MS-Exchange-Authentication-Results:Received-SPF:
	 Received:Received:Received:Received:Received:From:To:CC:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-EOPAttributedMessage:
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
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=dSmzYWKbsok1bG7gh7LcDm5xcvcMdnfkkmfPUPh5GQw=;
	b=ny1ACRPP8S7xu51BcZVb2My1zw9uRL+QadCt3xb5v4+Q3loobrVXNaFlzuOsRXSKNJpJ
	 pHaCm+5vG5Nd943WneIUCIhXio31NJ0uvEijwGZ2mtdSXvwMyhmbRre3tbPIZlfOF5ia0
	 yWVGuThIZlDwiM2i4HLMouuEbgOATHZirqh7ECNMdj0GX5d8gXQHkqfpsATQasFdH3gTV
	 V6DYxL/9U3q+PCBScLzH1cHbLkhwiAArWbUJjtgG3BI8agGGhFS/54u7UJPPjzK4ZwJxW
	 Divf9Lj0vufge8iWV/md8vQGC7u4H9ORWPUOBLsenkBEu9tjwaelg51RthePp0fIJkg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=WLiGZ9GM;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=Niv7OPR3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com [148.163.154.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6910606A333
	for <linux-sound@vger.kernel.org>; Thu, 17 Dec 2026 12:33:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6910606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=WLiGZ9GM;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=Niv7OPR3
Received: from pps.filterd (m0374956.ppops.net [127.0.0.1])
	by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHCALPA2108029;
	Thu, 17 Dec 2026 06:33:39 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=dSmzYWKbsok1bG7gh7LcDm5xcvcMdnfkkmfPUPh5G
	Qw=; b=WLiGZ9GM6swAj0ejOfadJbtdvHBUGPErFAVoQMAhIq9xNMrZDFfye8h6s
	Vs6fm+Gg0vMleyfay3IXscnCmSNT7/4K01ZOipxR/N9yUS7zWbredjrtLVbZWRbk
	sOZ4iJnZBNWFTNrQ4e4yasJQYvWEYyxbbGx3XCyiex0Oet2wXjLNL8+VAmpUy7bY
	I/pVhO1ho/8gfi0pxwnPoKs3XkbyeSN7VY+0hqeRWNuCmGiF0M6dDwsrWDHEhjde
	ipL17pmKBwmup4vHzu8Ye6r7iQOPNTKxLBHhcPo+Io2ZP0stw8D+U6ztixM4xgmr
	FfyqXjwdD/xTtOb1U8qYmeCiJFrng==
Received: from bl2pr02cu003.outbound.protection.outlook.com (mail-eastusazon11011022.outbound.protection.outlook.com [52.101.52.22])
	by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4jmfgtr2kk-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 17 Dec 2026 06:33:38 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=KQF0pb09fj+CXBGQP7x+qR54CDUmQF5wx6/CFVcFg7a83oWJTt4g+momDl1n+WuRQOsNpVveRT/g6sDgVghUlcXBkUFItUnwwXAoD3/6bE2J28523UcjEg5wGob/p0xyVbwD74PyawZDntMMKFiNSGdTp+MwOKMXXLLG1VpNKEFoxZSSKpapA9dE9RiGnpIxUKLIGHsqiZK8KvtvOe3uxggE8qri1PnPo7/vr16hAPGeOlyjx76MQGVDH1h3bdvDdBsQk6fLJNx26RwWsHiHtEqQQmmdEHOVRr+oN7h+YR4oUlQvvHUFhjtZqR5CcSWjtIZy6RKn/FYOZOyWFKBG2A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=dSmzYWKbsok1bG7gh7LcDm5xcvcMdnfkkmfPUPh5GQw=;
 b=mwPWmHm6jhkmDPgpOrqeh0zF9HLZ8LGLY55QBHNelE2ubBKzBkL+ZWEOBpugSuK1C8v86BE+jyF0rg8OEedwD4u3YjDZZPdaKIWohqDcilf4npFD2nfQljhyw8pe691J5E+pV6wxP0t2KfCWxsFmPNWuwvoW/OionqnmuO3UcsnR4mji/l3novL1ExYnMstC6j9md3hol8Td8kK/LYRe/RE16+22OUohbFuBH/XvrgxKRvUfXfxRsZhW7PHgqbt5vIhSZMfNCOUpa1PGHkwXKNkIgepZekCdPpc1o9iLtyKhKUtR/K2Ku2DEOVWQQ4xXtr5h/84HP4QU7pc/Pv2Gmw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.21.195) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=ti.com;
 dmarc=pass (p=quarantine sp=none pct=100) action=none header.from=ti.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=dSmzYWKbsok1bG7gh7LcDm5xcvcMdnfkkmfPUPh5GQw=;
 b=Niv7OPR3wSIB0CauGST/phvzUEmtKSXbJ08anKE8ThEpm9IwT0kCCBndWDXg+K1YTFFnGGkN2K4xqvjfPP5GubdBb3gGdEm3Ggr6gFqJOPGlQNYp2JTwP91/Iek8Y4WuBj75IOA64MrHji4nf5lBSgrzZyJ1wtUUixwXQms1rhU=
Received: from MW4P221CA0027.NAMP221.PROD.OUTLOOK.COM (2603:10b6:303:8b::32)
 by CY8PR10MB7268.namprd10.prod.outlook.com (2603:10b6:930:7d::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Thu, 17 Dec
 2026 12:33:35 +0000
Received: from EA8PEPF00000008.namprd05.prod.outlook.com
 (2603:10b6:303:8b:cafe::4d) by MW4P221CA0027.outlook.office365.com
 (2603:10b6:303:8b::32) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 17 Dec 2026 12:33:34 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.21.195) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.21.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.21.195; helo=flwvzet201.ext.ti.com; pr=C
Received: from flwvzet201.ext.ti.com (198.47.21.195) by
 EA8PEPF00000008.mail.protection.outlook.com (10.167.249.231) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Thu, 17 Dec 2026 12:33:33 +0000
Received: from DFLE213.ent.ti.com (10.64.6.71) by flwvzet201.ext.ti.com
 (10.248.192.32) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Thu, 17 Dec
 2026 06:32:44 -0600
Received: from DFLE209.ent.ti.com (10.64.6.67) by DFLE213.ent.ti.com
 (10.64.6.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Thu, 17 Dec
 2026 06:32:43 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DFLE209.ent.ti.com
 (10.64.6.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Thu, 17 Dec 2026 06:32:43 -0600
Received: from LT5CG31242FY.dhcp.ti.com (lt5cg31242fy.dhcp.ti.com [10.85.14.193])
	by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BHCWaIa1480588;
	Thu, 17 Dec 2026 06:32:40 -0600
From: Shenghao Ding <shenghao-ding@ti.com>
To: <broonie@kernel.org>, <krzk+dt@kernel.org>, <conor+dt@kernel.org>
CC: <tiwai@suse.de>, <13916275206@139.com>, <perex@perex.cz>,
        <lgirdwood@gmail.com>, <linux-sound@vger.kernel.org>,
        <baojun.xu@ti.com>, <k-lu@ti.com>,
        Shenghao Ding <shenghao-ding@ti.com>
Subject: [PATCH v1 2/2] ASoC: tas2781: Add support for TAS8501
Date: Thu, 17 Dec 2026 20:32:33 +0800
Message-ID: <20261217123233.2036-2-shenghao-ding@ti.com>
X-Mailer: git-send-email 2.33.0.windows.2
In-Reply-To: <20261217123233.2036-1-shenghao-ding@ti.com>
References: <20261217123233.2036-1-shenghao-ding@ti.com>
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
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: EA8PEPF00000008:EE_|CY8PR10MB7268:EE_
X-MS-Office365-Filtering-Correlation-Id: 11150d6a-c125-45f2-e695-08df5c39f6db
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|1800799024|376014|23010399003|36860700016|10067099003|22082099003|18002099003|56012099006|261026140227099003|261102123227099003|261021121427099003|261028144727099003|261021123027099003|261022075727099003|261022105027099003|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	o00YQrBoFXOvQELch5gusBO9in3VGv4E1EpTl3IeruMmt3gVJkHrg/yvWQQsMAk8lTe89+kdTmvOWNjV2VCkT/nFD5ig4CGEWfEaVvV+vt8OJM82Ae0oJsUYjtm/7uuTSb6El6ekbkUCIeeAsCIEK5XljKbmw9K9EUDySZ3fpaPffB+K/z/HCcaj9XHEkjM8OxtkhJydpp0fuAS7yF9ga62G0iX9+nMzpEwhmHpmKbvdeJAY1HBOr85H2EZBHcMjdw1UHpc1BTdZmOVmjphJcDmGiD6kegBSii0GuQXkOnyZYvB6Nu2C60mFVbpW/RzT7v+fyS6bLqIWaR0L6/60OoIzUkyC8mzosJszQCcJdrqSXx1kP7lgwJT5lYnd+vKB7Wr+h+p4sCN45+EYZNnEiwcs/TgWiZq7yHdUXOtt1bs+5OHwnycRx6g2zX3HmIngOzGwWxZI3LbORYUJto74g4uabvxW7XlGi/isLzKMHwUwybrgCsUiTHlhztJWglK3qPVY58PU6jw/hq3m0CS29YVgzPoL9m3BZ1hDA3P8bhC8SPkRBsYfmOqv7h8v5VFrAHo3z7BEK4cJtKeeHXvM1l9uLbmpV39+UyRQ4L5zaos4scfWIMlBuTsvtxgzd2X+vG8aE4hTLE28mbODvrF+RENa4h9y48yIYhPKnvFnWW0jiDQKOGwrrRUBlManctnLErq5Ta71i2YnFGUJcj3FaA==
X-Forefront-Antispam-Report:
	CIP:198.47.21.195;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:flwvzet201.ext.ti.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(82310400026)(1800799024)(376014)(23010399003)(36860700016)(10067099003)(22082099003)(18002099003)(56012099006)(261026140227099003)(261102123227099003)(261021121427099003)(261028144727099003)(261021123027099003)(261022075727099003)(261022105027099003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	tVsmoJXLQU1r9QTHV8uQBOQQy1hFF0jYA+lF/0iCKRHu190iuga/ynux3k+gTgXzLN7tp/7G2jWcE/d7uUIYkEpyEqLCg7fXvEbn5oLujP1ynR4hn5gyIeI72i7Z62mdRw2qb2akeRrofiZjdeBhzInzKvz74t2s4fEyYJfqX5jh+RxZ17wV5Vq7gOfH7ETkza5Pxc+93WK4fpEh79kMNmTmstBt4Ee6tPYyHz/Po0W8joWPYNCL0UaWFGJr4ZGfh3PErhQmSZRZ0vqdLzHEQt8feV9AMCCakPWTc0zFnCNJuypXfyLuu+YzbWTh4ix/xg9iUekl6bKB8AeF2JzgwOChCQ1ROsHgYfEgK2rpVHFWCg+7Or8zl3XXH9sX16HxWsTLgp2gs4uT8Z+ABd3DyNfTUOUmaPLgbbEydF/gXT+IdxL7HsYvMyYIrLCoWC/E
X-Exchange-RoutingPolicyChecked:
	LQWo7VAv74QOpTPePPbUN/oUmqA09AnzUo+GiMcJg5pB0D7yETHOlO0PV6Bfn/nEs0iwVsKRGLSdHJN19GOkZsuB+pYzXajNlnPSr5G1e3fgCRuMT0X4Mr5H3T+vB1JYePpOWPKkHpqjAh+qCldowEkZK5a+iNT5HI7dIvMmEd/gWPd3MImsXjRZ34r6AVX31cSzKJLQ1QMTIHpcgH3/ZALLdQWJdYILpm1ixSEtPg7zSUj7SMHc0UMziCa194ReCtHfv/i90iLgIg8fWnbw1WOTey0ScQa2Altn3av4u0Er3kwMN8HoG9p8fnknbd/UN9s852+06PS1NEe8Yl2+ww==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 12:33:33.3062
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 11150d6a-c125-45f2-e695-08df5c39f6db
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.21.195];Helo=[flwvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	EA8PEPF00000008.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR10MB7268
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0OSBTYWx0ZWRfX+j/mOo41/prU
 Uc8OX5u4LqEVaToffbae8/7YbgwV+p+4gW5Ld7T5uWGFPHTF3QFGSNrvGygdHs1Q8uHMj8nNg4D
 B0WrqgnWz+QOqlAGOh9jbLW+hLgEG+nU81DL205Ghft36Pn0rd2RVQC62GRuESjv7esqqhV+Z08
 23F8WQbCPlrDfKXTjNPdVhFn3/LMgb3a/Q3dn6NkDz3VpPm9h7nXG2uk3MdQKsOjhVPlPYuvu8k
 GlmCCKS3tSf2b7PPXWDJs34lQQNndt31YieUbYQ34UzIJ3PWkYN2CCuMk1MWXT2vjkfkZqYgkRW
 4P+X+UZfIcD8e6UNfOvevIk4aQEPZztcjsyq8Z/wfNyYjsnIz7kwmNsFmQh7hbM6kP4COkiW/pR
 X+So6rdNz5be2EJa7oYnln+cAhF1VBy/Tx4Hz8jVJqSgUc5pkP7Qu2aQCbrg/at334x9psO1Zis
 qUGYsKLUB7LLydvnhtg==
X-Authority-Analysis: v=2.4 cv=H9VOUOYi c=1 sm=1 tr=0 ts=6b23d6a2 cx=c_pps
 a=3RjCkzAZQHL7PUncwJf+GQ==:117 a=tJyPKKxUohctrY4NYmUjkA==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=AlMIdn_sM9wA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22 a=jwouBfj2j3NM8CExmVVE:22
 a=sozttTNsAAAA:8 a=YNhAwNp5RjGBjY8x4ucA:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0OSBTYWx0ZWRfXwlsSwzbyB1qb
 38AR8cFSDjq5NdEai9hXRgroXfDeSQ9eF5D/Zw2oxqnOL8iH77KptI/XjStAlnSR+eVohvKKIn2
 YfAqwfHXdvaDn//up9hmYA4dQZuvYNU=
X-Proofpoint-GUID: sK3r-0wIHI2AXWDISoyPLxDjqiW1Cr6E
X-Proofpoint-ORIG-GUID: sK3r-0wIHI2AXWDISoyPLxDjqiW1Cr6E
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 bulkscore=0 malwarescore=0 phishscore=0 suspectscore=0
 priorityscore=1501 adultscore=0 impostorscore=0 clxscore=1011 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170049

TAS8501 shares the same firmware loading, calibration and control
handling as TAS2781, so it is grouped with TAS2781 in the chip_id checks
across the firmware library and the I2C driver.

Signed-off-by: Shenghao Ding <shenghao-ding@ti.com>
---
v1:
 - Add TAS8501 device ID, I2C device ID and OF compatible.
 - Split the chipid and package format checks in tas2781_calib_start_put()
   into two separate error messages so the failure reason is clearer.
---
 include/sound/tas2781.h           |  1 +
 sound/soc/codecs/tas2781-fmwlib.c |  2 +-
 sound/soc/codecs/tas2781-i2c.c    | 27 +++++++++++++++++++--------
 3 files changed, 21 insertions(+), 9 deletions(-)

diff --git a/include/sound/tas2781.h b/include/sound/tas2781.h
index 8d2621f9d197..9aac0ea74d9a 100644
--- a/include/sound/tas2781.h
+++ b/include/sound/tas2781.h
@@ -140,6 +140,7 @@ enum audio_device {
 	TAS5828,
 	TAS5830,
 	TAS5832,
+	TAS8501,
 	TAS_OTHERS,
 };
 
diff --git a/sound/soc/codecs/tas2781-fmwlib.c b/sound/soc/codecs/tas2781-fmwlib.c
index 81a78581406e..6f09a36f42bb 100644
--- a/sound/soc/codecs/tas2781-fmwlib.c
+++ b/sound/soc/codecs/tas2781-fmwlib.c
@@ -2625,7 +2625,7 @@ static void tasdev_load_calibrated_data(struct tasdevice_priv *priv, int i)
 	}
 	k++;
 
-	if (priv->chip_id == TAS2781) {
+	if (priv->chip_id == TAS2781 || priv->chip_id == TAS8501) {
 		rc = tas2781_cali_preproc(priv, i);
 		if (rc < 0)
 			return;
diff --git a/sound/soc/codecs/tas2781-i2c.c b/sound/soc/codecs/tas2781-i2c.c
index 256a8068962c..6b657815c5b1 100644
--- a/sound/soc/codecs/tas2781-i2c.c
+++ b/sound/soc/codecs/tas2781-i2c.c
@@ -123,6 +123,7 @@ static const struct i2c_device_id tasdevice_id[] = {
 	{ .name = "tas5828", .driver_data = TAS5828 },
 	{ .name = "tas5830", .driver_data = TAS5830 },
 	{ .name = "tas5832", .driver_data = TAS5832 },
+	{ .name = "tas8501", .driver_data = TAS8501 },
 	{ }
 };
 
@@ -148,6 +149,7 @@ static const struct of_device_id tasdevice_of_match[] = {
 	{ .compatible = "ti,tas5828", .data = &tasdevice_id[TAS5828] },
 	{ .compatible = "ti,tas5830", .data = &tasdevice_id[TAS5830] },
 	{ .compatible = "ti,tas5832", .data = &tasdevice_id[TAS5832] },
+	{ .compatible = "ti,tas8501", .data = &tasdevice_id[TAS8501] },
 	{},
 };
 MODULE_DEVICE_TABLE(of, tasdevice_of_match);
@@ -489,10 +491,12 @@ static int tas2781_calib_start_put(struct snd_kcontrol *kcontrol,
 	int j = 0;
 
 	guard(mutex)(&priv->codec_lock);
-	if (priv->chip_id != TAS2781 || bytes_ext->max != dat[0] ||
-		dat[1] != 'r') {
-		dev_err(priv->dev, "%s: package fmt or chipid incorrect\n",
-			__func__);
+	if (priv->chip_id != TAS2781 && priv->chip_id != TAS8501) {
+		dev_err(priv->dev, "%s: incorrect chipid\n", __func__);
+		return 0;
+	}
+	if (bytes_ext->max != dat[0] || dat[1] != 'r') {
+		dev_err(priv->dev, "%s: incorrect package fmt\n", __func__);
 		return 0;
 	}
 	j += 2;
@@ -664,6 +668,7 @@ static int tasdev_calib_stop_put(struct snd_kcontrol *kcontrol,
 		tas2573_calib_stop_put(priv);
 		break;
 	case TAS2781:
+	case TAS8501:
 		tas2781_calib_stop_put(priv);
 		break;
 	default:
@@ -772,7 +777,7 @@ static int tasdev_tf_data_get(struct snd_kcontrol *kcontrol,
 	unsigned char *dst = ucontrol->value.bytes.data;
 	unsigned int reg = TAS2781_RUNTIME_RE_REG_TF;
 
-	if (tas_priv->chip_id == TAS2781) {
+	if (tas_priv->chip_id == TAS2781 || tas_priv->chip_id == TAS8501) {
 		struct tasdevice_fw *tas_fmw = tas_priv->fmw;
 		struct fct_param_address *p = &(tas_fmw->fct_par_addr);
 
@@ -799,7 +804,7 @@ static int tasdev_re_data_get(struct snd_kcontrol *kcontrol,
 	unsigned char *dst = ucontrol->value.bytes.data;
 	unsigned int reg = TAS2781_RUNTIME_RE_REG;
 
-	if (tas_priv->chip_id == TAS2781) {
+	if (tas_priv->chip_id == TAS2781 || tas_priv->chip_id == TAS8501) {
 		struct tasdevice_fw *tas_fmw = tas_priv->fmw;
 		struct fct_param_address *p = &(tas_fmw->fct_par_addr);
 
@@ -1270,6 +1275,7 @@ static int tasdevice_create_control(struct tasdevice_priv *tas_priv)
 	case TAS2573:
 	case TAS2574:
 	case TAS2781:
+	case TAS8501:
 	prof_ctrls = devm_kzalloc_objs(tas_priv->dev, prof_ctrls[0],
 				       nr_controls);
 	if (!prof_ctrls) {
@@ -1739,7 +1745,8 @@ static int tasdevice_create_cali_ctrls(struct tasdevice_priv *priv)
 		cali_ctrls = (struct snd_kcontrol_new *)tas2573_cali_controls;
 		nctrls = ARRAY_SIZE(tas2573_cali_controls);
 		break;
-	case TAS2781: {
+	case TAS2781:
+	case TAS8501: {
 		struct fct_param_address *t = &(fmw->fct_par_addr);
 
 		rc = snd_soc_add_component_controls(priv->codec,
@@ -1791,6 +1798,7 @@ static int tasdevice_create_cali_ctrls(struct tasdevice_priv *priv)
 		nctrls = 3;
 		break;
 	case TAS2781:
+	case TAS8501:
 		nctrls = 2;
 		break;
 	default:
@@ -1860,6 +1868,7 @@ static int tasdevice_create_cali_ctrls(struct tasdevice_priv *priv)
 		i++;
 		break;
 	case TAS2781:
+	case TAS8501:
 		rc = create_tas2781_cali_start_ktrl(priv, &cali_ctrls[i]);
 		if (rc != 0)
 			return rc;
@@ -2072,7 +2081,7 @@ static void tasdevice_fw_ready(const struct firmware *fmw,
 
 	/* There is no calibration required for TAS58XX. */
 	if (tas_priv->chip_id == TAS2563 || tas_priv->chip_id == TAS2573 ||
-		tas_priv->chip_id == TAS2781) {
+		tas_priv->chip_id == TAS2781 || tas_priv->chip_id == TAS8501) {
 		ret = tasdevice_create_cali_ctrls(tas_priv);
 		if (ret) {
 			dev_err(tas_priv->dev, "cali controls error\n");
@@ -2137,6 +2146,7 @@ static void tasdevice_fw_ready(const struct firmware *fmw,
 		case TAS5828:
 		case TAS5830:
 		case TAS5832:
+		case TAS8501:
 			/* If DSP FW fail, DSP kcontrol won't be created. */
 			tasdevice_dsp_remove(tas_priv);
 		}
@@ -2309,6 +2319,7 @@ static int tasdevice_codec_probe(struct snd_soc_component *codec)
 		tas_priv->dvc_tlv_table = tas2x20_dvc_table;
 		break;
 	case TAS2781:
+	case TAS8501:
 		p = (struct snd_kcontrol_new *)tas2781_snd_controls;
 		size = ARRAY_SIZE(tas2781_snd_controls);
 		break;
-- 
2.55.0

