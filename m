Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798213295;
	b=2FDdMQXUqYbRIZV8U/DwtEJkwVL1oTK3ezvHSeyBS69x8U0SbQxwZ/EvD5tub56AOj81
	 YbP6tyKXM4db1BtkP78HYTUYqlblPBnm3MrtQDIh6T5BHxqOHDNbLrG9jTasJtd9QITiy
	 UGi0/XcN0IV4w2MSmmfZNw4Xk3ZeqYJ4IXEUnpX7K3T7BhuX8r2g+YuguZSIQyn9Bmvx8
	 jQRgpyv/1Jd/L7XLWNUDwJOwE0hLihqL3kcxeZtSLRuw1sI25ksbe+pVXUjEA7xXfslTW
	 WHKKPjolMbCi/emXWhal0qo4G0n0DvTkuQfQPO7ZCQkOdqW2qtoKfKq7xtRuyjYSyYQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798213295;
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
	bh=cLIZyoBFsgIO6/MlrhKMvmflj1UPyztPRI30D/jJMcE=;
	b=fLO0EuWU+KZnh2nNnSfA1xu4Ja1n0tgeVV5Uplv2mnHP0w0PUA0nlKkd3JPoKv8QMQXG
	 smsRNN283SESeEpxPu6Ln1x4ia6fgUKLNIioscl4y4eO143RPUk4fLPM5Pof0R3SaeKEs
	 ON3ndEvw/daJoKxUe8R2U0CD0PPow1xHs5HPgmyRcWvWuRYut96iY3G/BhcyjXSlNRSid
	 tIq0X/ecKabac/WRsgK7ya8tM31r9VsIu08mWdTdIAYyVSTbNVNSUG1EG8qEkHLykUz/7
	 Ya0qDAkTiv+m8oPM3JdF+Jf1qpt1qfoNQsbT2O4jOufGTnBVaZX5uelCXtiFArbsBGw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b="X+/Ovhr4";
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=X1N1JRL9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com [148.163.150.75])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFE4E606A31A;
	Fri, 25 Dec 2026 15:41:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BFE4E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=X+/Ovhr4;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=X1N1JRL9
Received: from pps.filterd (m0380145.ppops.net [127.0.0.1])
	by m0380145.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6BPCAQWP3354092;
	Fri, 25 Dec 2026 09:41:18 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=cLIZyoBFsgIO6/MlrhKMvmflj1UPyztPRI30D/jJM
	cE=; b=X+/Ovhr4UlmDsc/XOXPWEywN1sNzjwYi5EvbQH+64AnhjIIbepq6d3aor
	sa87HCgptPiy55VtKmrpk6z72Oh87Yflj7ZQ18cKzQSHnmJJztdoYHVl8Iyb5CgO
	077+HxXinfIqq1p3dcmouHVzBsRwIuH5z2hl+6D5QvcfvRShEClubgZmiMeXAFKo
	VzR8X4Wl7AgKx2oG3zptOXdtRAkE0AfRActSI6rigfi2yZd4b8r/GqJElxJG+XJK
	H02730FnECFXSk5M6mPwXy3FVa1dg6twz6WwWPQyS1RDmkcbajbwI4sQrhfxKMBT
	xkjoku8OkWqsyr87qiA9WcIR+14Kg==
Received: from byapr05cu005.outbound.protection.outlook.com (mail-westusazon11010051.outbound.protection.outlook.com [52.101.85.51])
	by m0380145.ppops.net (PPS) with ESMTPS id 4jrxs1eh9u-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 25 Dec 2026 09:41:10 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=v+B7YiJ5hzP+dgQPGLPBE08JLSNLlSBwmK1He9rCGe56hs4Jc/Oo5tTji7TIadGB6HBVgwuCBD91U7I+3KEZUTg/vOgI3HHnQlmbkNe9IktxcS/CLnbvsINrN4Z/h/p7xhOamscO0a0yXaVcVIv1X86qRFsQthr4AQF1FiapLhXpW/1KrSucBo2kZ+NH5SwMShJkefOWzOlYRgJmweN42aAWbLhygyDNp4qDVD5f6EDFX1JqYk56KjdjHPC1KgsB+CvI/z2STYEPgdPAWB86KhWdf0t8m3Ssmv93+wcV8gSEcFZHjf7ZqOYiq2VjNg1kzzuqB8s4qg/c88uT62a6UQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=cLIZyoBFsgIO6/MlrhKMvmflj1UPyztPRI30D/jJMcE=;
 b=t0mNb+jl7FIMgHQvnvRtZsLNBJ6zYGYnKj0143B1LnBx4v+gEVyBapU0hEaCJ/pzJ5b6/3XHlMr2wE+iLAwM2ucT/juIlIUEDN58Hz5WMikG1aJfBExP9BTqS8MLpLUu6KLrznamVvdECKEQ1qXARBw3MxngmGUucNH2vyIz58RxG6mURCh/CAy17epnlfq1d01p9Lo6PxMq2jhZZe72KX7eNpTB7NAJLGahj98O6hJVBG0RS1tSodO0GOaaai1trb9VOGcos5kUGDefGiHuL9vRq5J+OqNM5gq5ohaOjNYt+XXFLRqF4pkWg3hMxWcrzQOnTdl7crQoiqUhY39L4w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.21.195) smtp.rcpttodomain=linux.dev smtp.mailfrom=ti.com; dmarc=pass
 (p=quarantine sp=none pct=100) action=none header.from=ti.com; dkim=none
 (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=cLIZyoBFsgIO6/MlrhKMvmflj1UPyztPRI30D/jJMcE=;
 b=X1N1JRL9zK1SrS0TXa/sIDqLHsBR80skDer3AHcJmg93xR6MIyUhEk7x8wh5NJYlDrk2Gys3e2wAF+bQQheb/ihbUKNEAtgbRmm3Ei6KmzaJ4aOFpGT5JAPZzmiRITShHBqSTAcO/vah4OA6aFluIeaWngprRaU7OlqCkJFLj54=
Received: from CH2PR18CA0022.namprd18.prod.outlook.com (2603:10b6:610:4f::32)
 by IA3PR10MB8369.namprd10.prod.outlook.com (2603:10b6:208:582::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.13; Fri, 25 Dec
 2026 15:41:07 +0000
Received: from CH7PEPF00000018.namprd21.prod.outlook.com
 (2603:10b6:610:4f:cafe::2c) by CH2PR18CA0022.outlook.office365.com
 (2603:10b6:610:4f::32) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.13 via Frontend Transport; Fri,
 25 Dec 2026 15:41:07 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.21.195) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.21.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.21.195; helo=flwvzet201.ext.ti.com; pr=C
Received: from flwvzet201.ext.ti.com (198.47.21.195) by
 CH7PEPF00000018.mail.protection.outlook.com (10.167.244.167) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.804.0 via Frontend Transport; Fri, 25 Dec 2026 15:41:05 +0000
Received: from DFLE205.ent.ti.com (10.64.6.63) by flwvzet201.ext.ti.com
 (10.248.192.32) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Fri, 25 Dec
 2026 09:40:29 -0600
Received: from DFLE208.ent.ti.com (10.64.6.66) by DFLE205.ent.ti.com
 (10.64.6.63) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Fri, 25 Dec
 2026 09:40:29 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DFLE208.ent.ti.com
 (10.64.6.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Fri, 25 Dec 2026 09:40:29 -0600
Received: from LTPW0EX92E.dhcp.ti.com ([10.249.129.114])
	by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BPFeBJv855190;
	Fri, 25 Dec 2026 09:40:24 -0600
From: Niranjan H Y <niranjan.hy@ti.com>
To: <linux-sound@vger.kernel.org>
CC: <linux-kernel@vger.kernel.org>, <broonie@kernel.org>,
        <ckeepax@opensource.cirrus.com>, <lgirdwood@gmail.com>,
        <perex@perex.cz>, <tiwai@suse.com>, <cezary.rojewski@intel.com>,
        <peter.ujfalusi@linux.intel.com>, <yung-chuan.liao@linux.intel.com>,
        <kai.vehmanen@linux.intel.com>, <pierre-louis.bossart@linux.dev>,
        <baojun.xu@ti.com>, <shenghao-ding@ti.com>, <sandeepk@ti.com>,
        <v-hampiholi@ti.com>, Niranjan H Y <niranjan.hy@ti.com>
Subject: [PATCH v1 3/3] ASoC: tac5xx2-sdw: add support for rev_id 0x40
Date: Fri, 25 Dec 2026 21:09:55 +0530
Message-ID: <20261225153955.1021-3-niranjan.hy@ti.com>
X-Mailer: git-send-email 2.33.0.windows.2
In-Reply-To: <20261225153955.1021-1-niranjan.hy@ti.com>
References: <20261225153955.1021-1-niranjan.hy@ti.com>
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
X-MS-TrafficTypeDiagnostic: CH7PEPF00000018:EE_|IA3PR10MB8369:EE_
X-MS-Office365-Filtering-Correlation-Id: 416974f8-b610-4876-d1fb-08df629d7cc8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|261223233116899003|23010399003|36860700016|376014|7416014|1800799024|56012099006|18002099003|22082099003|261021123027099003|261021121427099003|261102123227099003|261028144727099003|261009223027099003|261009221227099003|261022105027099003|261022075727099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	2h2Cn28dfVcI1S3vN4j5obuAOf2L/C+aATzeGAN11NirKxEZAEjJOIyXqBv+OdXOpj3Z9FGO1G+itqcYr++cfZG5/RiM3T0h4yt13qeNR9w1SkKpTvVaT+35hslF4wYF5QBdk9kRhmnkJXA36jCOZZ5nnpIaVhcpS6B7x4Y+AcABYcWG9hntyPGYHUf4kUbwKQdRgHJqzS4JYdJKxeK7hw0C4jZSAYjm/EzryXcWiOvagogR56rPuTQxp1WAghbCBwSKhZFgeOEBmfqGQMtpB3Igi2H2UTpoOrJ89ivMMxLsv4bveYAGL+f7TP2T6cxOk8GCYDr29jVf08jit5Y3Ef3t/jKFmbNbNatq9QZazXNRQrCwf6ni6kiTnyBrQXiGy7JjamQ7D2Na/q7E1lYCOGlVePzxUY05NJ9wDDrE9V/e4kwNqizZyWhIZcg2Gg2wpI8Z/gk1eLZ6XgdfGkVi6wp1vSBVjerlWP4389xKo9EbSBCMUHF6cCWYWyxcfKIqiahtU78huoTfTxg6Odi31SxNdpSfN/+e9+AGSz6ZoVIQRHNaC96awTYU5D+rDSbsdV5Sv/XW2JB6AYSzljA+KxeailOJUAJZ4/zn8AKgPOKTeQ6iwy9L2kfVLDJHqGo4CED8erB4zs/DuZv1kebNnavm1dJhsNErl6wcQKx9zwI=
X-Forefront-Antispam-Report:
	CIP:198.47.21.195;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:flwvzet201.ext.ti.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(82310400026)(261223233116899003)(23010399003)(36860700016)(376014)(7416014)(1800799024)(56012099006)(18002099003)(22082099003)(261021123027099003)(261021121427099003)(261102123227099003)(261028144727099003)(261009223027099003)(261009221227099003)(261022105027099003)(261022075727099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	V/zm1CoIpn3qNuUOUJmL+QmBJW631SUw6dHtxMFkbxe+EDiHKrTrBW/MZGdRRUQjQBZoIqvP+GFO36ewUgsgS/0WtZJCw8C/ss4BT2EVUAIc7CGSRniLUSFu2w8GPOTddJfkDBAwEmD2ocV/vSZ6LJqEMzyW7U+dLlVk0hTl0h+tmuOpJBUoCLGucCOvfm0N2paRqq1ScoldZiA/WFjku2vYCfkO1qRxhYEL1GCNFThje9ZdtTuaVOL8OHepWsO+nEBQCPQ/I/lx1/7LcTZXl9ZEuUSAVqWUIkFX7qhXeHXXKK8bI9YD66iY8DqdfplLnW9IsMTOAIVVFr7dCB+nhC4BdVZUwITks0citu5Baz02N5QZz94hZeHAysJYPS1Uz5WqE/yvoDX+OCBPw8Wx8NdJ6vApnd8Q+VMILCrCHpT3BsRyRVqYcN3GHvIkJ58z
X-Exchange-RoutingPolicyChecked:
	Ol66FlH4X7ZdCr36BtYN+pDR3dHEpg0ABha8hYOCB1h3WUeoybO7aUePlZh+zajlQ8jE1EkeajE8nEjwPJhaN4bMX9BqqXUxGqgyF0z/I6hMkgCnfG8T5n6RGRRN2ksppgYsNWW5/Mfe5JdWTag2cLOm/86NssuWRT4VzB1ZOU78MFtAX7whNYLb2qoofej/aDgtB049J3CeJ738tMaefrudmTGXvCKUfWOx+v4Kb0Y/n6n4gnkVPWF3oioVLplc2ZVSPSTWmampc9UU2Wgb5VodWzOm2XlWABt63cZ9AmKRWfZjEyBFD600iwBWBybQa7xkB6hfHLXMgras5FJu0Q==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 25 Dec 2026 15:41:05.1874
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 416974f8-b610-4876-d1fb-08df629d7cc8
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.21.195];Helo=[flwvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CH7PEPF00000018.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PR10MB8369
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDA2MiBTYWx0ZWRfX9A0HorBtOYvU
 jpexzZ06RtolYUuPIwZUFZVQHzFxpvbjKfl97K4DclGgX+60+lCQIBDIFzzFPb8g7Mlx/O6bhNu
 w1YGtKurNOBovtPBCxrW1aVEloDJ0at90+yelVB3XTk3Uxrd5/4fQUSj1R6prlopoLUll8x7GVQ
 bI8acMyGFVO0XG/TfayFd8tvA6et+CceTiV7D+gba8KCssH9ZPVFK/1KqEbFtiRLBNIPc3pHeTR
 zjH0YV9jvQgn593EYTW1EuaVMXh1e1LyXGkIyeGmTDYTNDH1Ln1Uvn1eMMdxbJzoL8vxqhdQEKG
 3UthS56d12xQvP/VF2oNzKQc2S+Hy46XnlNniKNNu6YLKN+Tuap5CHJxKezt0sxVJ4NdkYC2hlG
 SOwPfwaMpeNB8iLhk8SjZdzrIHNoEg==
X-Authority-Analysis: v=2.4 cv=S8JMU4sP c=1 sm=1 tr=0 ts=6b2e8e96 cx=c_pps
 a=QABtpIB3qQ7RK8WoHHm5GQ==:117 a=tJyPKKxUohctrY4NYmUjkA==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=AlMIdn_sM9wA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22 a=gO1vWkAQAl3rybz1DQOp:22
 a=sozttTNsAAAA:8 a=aeIfFUYsgeVWsP-DOFwA:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDA2MiBTYWx0ZWRfXzFgN46nG95XM
 9sXoR5Y7AMstRfHO2QF+Si5iUFO3I4MD04PZHrpqtNyaJmZ+LFgvDvrEMEVOtG9fJ02X/f6dDkU
 tdHbLCC7VzvRWhMuYFoa6y1TgaXdiDM=
X-Proofpoint-GUID: qoTfnNXYqY-ukOUe7_nB8vyGEajAX0qB
X-Proofpoint-ORIG-GUID: qoTfnNXYqY-ukOUe7_nB8vyGEajAX0qB
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 spamscore=0 malwarescore=0 bulkscore=0
 phishscore=0 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc=
 authcc= route=outbound adjust=0 reason=mlx scancount=1
 engine=8.22.0-2612040000 definitions=main-2612250062

Rework the interrupt handling for rev_id 0x40 and later:

 1. clear the SDCA interrupt bits first,
 2. handle the jack detection right away,
 3. handle the button detection from a work item.

Earlier revisions keep the existing flow. All revisions now share one
button detect helper, which processes every queued HID message.

Signed-off-by: Niranjan H Y <niranjan.hy@ti.com>
---
 sound/soc/codecs/tac5xx2-sdw.c | 199 ++++++++++++++++++++-------------
 1 file changed, 123 insertions(+), 76 deletions(-)

diff --git a/sound/soc/codecs/tac5xx2-sdw.c b/sound/soc/codecs/tac5xx2-sdw.c
index 3a043d6d4..eedc9fca5 100644
--- a/sound/soc/codecs/tac5xx2-sdw.c
+++ b/sound/soc/codecs/tac5xx2-sdw.c
@@ -20,6 +20,7 @@
 #include <linux/soundwire/sdw_type.h>
 #include <linux/time.h>
 #include <linux/unaligned.h>
+#include <linux/workqueue.h>
 #include <sound/pcm_params.h>
 #include <sound/sdw.h>
 #include <sound/soc.h>
@@ -156,6 +157,7 @@ struct tac5xx2_prv {
 	struct completion fw_caching_complete;
 	bool fw_dl_success;
 	u8 fw_binaryname[64];
+	struct work_struct hid_work;
 };
 
 static const struct reg_default tac_reg_default[] = {
@@ -748,59 +750,78 @@ static int tac5xx2_sdca_btn_type(unsigned char *buffer, struct tac5xx2_prv *tac_
 	}
 }
 
-static int tac5xx2_sdca_button_detect(struct tac5xx2_prv *tac_dev)
+static void tac5xx2_jack_button_detect(struct tac5xx2_prv *tac_dev)
 {
-	unsigned int btn_type, offset, idx;
-	int ret, value, owner;
+	u32 jack_report_mask = SND_JACK_BTN_0 | SND_JACK_BTN_1 |
+			       SND_JACK_BTN_2 | SND_JACK_BTN_3 | SND_JACK_BTN_4;
+	unsigned int owner, offset, next_offset, idx;
+	u32 next_val;
+	int ret, value, btn_type;
 	u8 buf[2];
 
-	ret = regmap_read(tac_dev->regmap,
-			  SDW_SDCA_CTL(TAC_FUNCTION_ID_HID, TAC_SDCA_ENT_HID1,
-				       TAC_SDCA_CTL_HIDTX_CURRENT_OWNER, 0), &owner);
-	if (ret) {
-		dev_err(tac_dev->dev,
-			"Failed to read current UMP message owner 0x%x", ret);
-		return ret;
-	}
-
-	if (owner == SDCA_UMP_OWNER_DEVICE) {
-		dev_dbg(tac_dev->dev, "skip button detect as current owner is not host\n");
-		return 0;
-	}
-
-	ret = regmap_read(tac_dev->regmap,
-			  SDW_SDCA_CTL(TAC_FUNCTION_ID_HID, TAC_SDCA_ENT_HID1,
-				       TAC_SDCA_CTL_HIDTX_MESSAGE_OFFSET, 0), &offset);
-	if (ret) {
-		dev_err(tac_dev->dev,
-			"Failed to read current UMP message offset: %d", ret);
-		goto end_btn_det;
-	}
-
-	dev_dbg(tac_dev->dev, "button detect: message offset = %x", offset);
+	while (true) {
+		ret = regmap_read(tac_dev->regmap,
+				  SDW_SDCA_CTL(TAC_FUNCTION_ID_HID, TAC_SDCA_ENT_HID1,
+					       TAC_SDCA_CTL_HIDTX_CURRENT_OWNER, 0),
+				  &owner);
+		if (ret) {
+			dev_err(tac_dev->dev, "button detect: failed to read owner: %d\n", ret);
+			break;
+		}
+		if (owner == SDCA_UMP_OWNER_DEVICE)
+			break;
 
-	for (idx = 0; idx < sizeof(buf); idx++) {
 		ret = regmap_read(tac_dev->regmap,
-				  TAC_BUF_ADDR_HID1 + offset + idx, &value);
+				  SDW_SDCA_CTL(TAC_FUNCTION_ID_HID, TAC_SDCA_ENT_HID1,
+					       TAC_SDCA_CTL_HIDTX_MESSAGE_OFFSET, 0),
+				  &offset);
 		if (ret) {
-			dev_err(tac_dev->dev,
-				"Failed to read HID buffer: %d", ret);
-			goto end_btn_det;
+			dev_err(tac_dev->dev, "Failed to read HID message offset: %d\n", ret);
+			break;
 		}
-		buf[idx] = value & 0xff;
-	}
 
-	if (buf[0] == 0x1) {
-		btn_type = tac5xx2_sdca_btn_type(&buf[1], tac_dev);
-		ret = btn_type;
-	}
+		for (idx = 0; idx < sizeof(buf); idx++) {
+			ret = regmap_read(tac_dev->regmap,
+					  TAC_BUF_ADDR_HID1 + offset + idx, &value);
+			if (ret) {
+				dev_err(tac_dev->dev, "Failed to read HID buffer[%u]: %d\n",
+					idx, ret);
+				break;
+			}
+			buf[idx] = value & 0xff;
+		}
+		if (ret)
+			break;
 
-end_btn_det:
-	regmap_write(tac_dev->regmap,
-		     SDW_SDCA_CTL(TAC_FUNCTION_ID_HID, TAC_SDCA_ENT_HID1,
-				  TAC_SDCA_CTL_HIDTX_CURRENT_OWNER, 0), 0x01);
+		/* peek at the next FIFO slot to detect queued events */
+		next_offset = (offset + 2) % 8;
+		regmap_read(tac_dev->regmap, TAC_BUF_ADDR_HID1 + next_offset, &next_val);
+		if ((next_val & 0xff) == 0x1) {
+			u32 next_btn;
 
-	return ret;
+			regmap_read(tac_dev->regmap,
+				    TAC_BUF_ADDR_HID1 + next_offset + 1, &next_btn);
+			dev_dbg(tac_dev->dev,
+				"button detect: next slot offset=0x%x buf[0]=0x%02x buf[1]=0x%02x\n",
+				next_offset, next_val & 0xff, next_btn & 0xff);
+		} else {
+			dev_dbg(tac_dev->dev,
+				"button detect: next slot offset=0x%x buf[0]=0x%02x (empty)\n",
+				next_offset, next_val & 0xff);
+		}
+
+		if (buf[0] == 0x1) {
+			btn_type = tac5xx2_sdca_btn_type(&buf[1], tac_dev);
+			if (tac_dev->jack_type != 0 && tac_dev->hs_jack)
+				snd_soc_jack_report(tac_dev->hs_jack,
+						    tac_dev->jack_type | btn_type,
+						    jack_report_mask);
+		}
+
+		regmap_write(tac_dev->regmap,
+			     SDW_SDCA_CTL(TAC_FUNCTION_ID_HID, TAC_SDCA_ENT_HID1,
+					  TAC_SDCA_CTL_HIDTX_CURRENT_OWNER, 0), 0x01);
+	}
 }
 
 static int tac5xx2_sdca_headset_detect(struct tac5xx2_prv *tac_dev)
@@ -961,14 +982,48 @@ static int tac5xx2_set_jack(struct snd_soc_component *component,
 	return ret;
 }
 
+static void tac5xx2_jack_work(struct work_struct *work)
+{
+	struct tac5xx2_prv *tac_dev = container_of(work, struct tac5xx2_prv, hid_work);
+	int ret;
+
+	ret = pm_runtime_resume_and_get(tac_dev->dev);
+	if (ret < 0) {
+		dev_err(tac_dev->dev, "failed to resume for HID work: %d\n", ret);
+		return;
+	}
+
+	tac5xx2_jack_button_detect(tac_dev);
+
+	pm_runtime_mark_last_busy(tac_dev->dev);
+	pm_runtime_put_autosuspend(tac_dev->dev);
+}
+
+static void tac_clear_sdca_int(struct tac5xx2_prv *tac_dev,
+			       unsigned int sdca_int2, unsigned int sdca_int3)
+{
+	int ret;
+
+	if (sdca_int2) {
+		ret = regmap_write(tac_dev->regmap, SDW_SCP_SDCA_INT2, sdca_int2);
+		if (ret)
+			dev_dbg(tac_dev->dev, "Failed to clear jack interrupt\n");
+	}
+
+	if (sdca_int3) {
+		ret = regmap_write(tac_dev->regmap, SDW_SCP_SDCA_INT3, sdca_int3);
+		if (ret)
+			dev_dbg(tac_dev->dev, "failed to clear hid interrupt\n");
+	}
+}
+
 static int tac_interrupt_callback(struct sdw_slave *slave,
 				  struct sdw_slave_intr_status *status)
 {
-	unsigned int sdca_int2, sdca_int3, jack_report_mask = 0;
+	unsigned int sdca_int2, sdca_int3;
 	struct tac5xx2_prv *tac_dev = dev_get_drvdata(&slave->dev);
 	struct device *dev = &slave->dev;
 	u32 headset_detect_chk, hid_detect_chk;
-	int btn_type = 0;
 	int ret = 0;
 
 	if (status->control_port) {
@@ -1006,45 +1061,35 @@ static int tac_interrupt_callback(struct sdw_slave *slave,
 		hid_detect_chk = SDW_SCP_SDCA_INT_SDCA_16;
 	}
 
+	if (tac_dev->rev_id >= 0x40) {
+		tac_clear_sdca_int(tac_dev, sdca_int2, sdca_int3);
+		if (sdca_int2 & headset_detect_chk) {
+			ret = tac5xx2_sdca_headset_detect(tac_dev);
+			if (ret < 0)
+				return ret;
+			if (tac_dev->hs_jack)
+				snd_soc_jack_report(tac_dev->hs_jack, tac_dev->jack_type,
+						    SND_JACK_HEADSET);
+		}
+		if (sdca_int3 & hid_detect_chk)
+			schedule_work(&tac_dev->hid_work);
+		return 0;
+	}
+
 	if (sdca_int2 & headset_detect_chk) {
 		ret = tac5xx2_sdca_headset_detect(tac_dev);
 		if (ret < 0)
 			goto clear;
-		jack_report_mask |= SND_JACK_HEADSET;
-	}
-
-	if (sdca_int3 & hid_detect_chk) {
-		btn_type = tac5xx2_sdca_button_detect(tac_dev);
-		if (btn_type < 0)
-			btn_type = 0;
-		jack_report_mask |= SND_JACK_BTN_0 | SND_JACK_BTN_1 |
-			SND_JACK_BTN_2 | SND_JACK_BTN_3 | SND_JACK_BTN_4;
+		if (tac_dev->hs_jack)
+			snd_soc_jack_report(tac_dev->hs_jack, tac_dev->jack_type,
+					    SND_JACK_HEADSET);
 	}
 
-	if (tac_dev->jack_type == 0)
-		btn_type = 0;
-
-	dev_dbg(tac_dev->dev, "in %s, jack_type=%d\n", __func__, tac_dev->jack_type);
-	dev_dbg(tac_dev->dev, "in %s, btn_type=0x%x\n", __func__, btn_type);
-
-	if (!tac_dev->hs_jack)
-		goto clear;
-
-	snd_soc_jack_report(tac_dev->hs_jack, tac_dev->jack_type | btn_type,
-			    jack_report_mask);
+	if (sdca_int3 & hid_detect_chk)
+		tac5xx2_jack_button_detect(tac_dev);
 
 clear:
-	if (sdca_int2) {
-		ret = regmap_write(tac_dev->regmap, SDW_SCP_SDCA_INT2, sdca_int2);
-		if (ret)
-			dev_dbg(tac_dev->dev, "Failed to clear jack interrupt\n");
-	}
-
-	if (sdca_int3) {
-		ret = regmap_write(tac_dev->regmap, SDW_SCP_SDCA_INT3, sdca_int3);
-		if (ret)
-			dev_dbg(tac_dev->dev, "failed to clear hid interrupt\n");
-	}
+	tac_clear_sdca_int(tac_dev, sdca_int2, sdca_int3);
 
 	return 0;
 }
@@ -1955,6 +2000,7 @@ static s32 tac_sdw_probe(struct sdw_slave *peripheral,
 	tac_dev->regmap = regmap;
 
 	tac_dev->jack_type = 0;
+	INIT_WORK(&tac_dev->hid_work, tac5xx2_jack_work);
 	init_completion(&tac_dev->fw_caching_complete);
 
 	tac_generate_fw_name(peripheral, tac_dev->fw_binaryname,
@@ -1988,6 +2034,7 @@ static void tac_sdw_remove(struct sdw_slave *peripheral)
 {
 	struct tac5xx2_prv *tac_dev = dev_get_drvdata(&peripheral->dev);
 
+	cancel_work_sync(&tac_dev->hid_work);
 	pm_runtime_disable(tac_dev->dev);
 
 	dev_set_drvdata(&peripheral->dev, NULL);
-- 
2.34.1

