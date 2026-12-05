Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796453253;
	b=I4NcrNhbsk8OpygevsMGnA9AwZBXZLpP4JrAGOjpTBBQnD0LT+PayIsxjulNrVG8dtJA
	 xLTVrDw1ryV3pWAlyNYVXZMiyLF0ZPzELPs3aWdS5OeA1CHfwxz0aho47UyN1AQzXpcdQ
	 u379zJ+F57ZmEDPTRfPPR2AN9/IFQcsvd7CDGpi8y1VHBPSOAOwDYmT9z+dzv9YOuWEbR
	 VNos5peCqjJznuPVD4XQYtVM8lZvOXABz0iK+Inlv/caxg7kWhHaAnhwei/zeQ2Q2L5eF
	 mIfaOBovTL9O+8SW5Z4XVxSzCpeA0QvEzON3HUhyP0tcfyQmHPkfURUvrDY2CEDe27w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796453253;
	h=DMARC-Filter:Received:DKIM-Signature:Received:DKIM-Signature:
	 Received:Received:X-MS-Exchange-Authentication-Results:Received-SPF:
	 Received:Received:Received:Received:Received:From:To:CC:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-EOPAttributedMessage:X-MS-PublicTrafficType:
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
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=DBXM+CSZJ6gJK0lA3QBX0iyxniiYFGRpsTS4CMEhZpI=;
	b=vJ7YYsclAhUmRrFwoSDBN7a4NmGq6RsSAXZMifzap/vaKTt0ktVPVVFZ6VCbMpnWGMIP
	 5ysZOQ+QuOkXgw2z7E0uwQr9tEYHc5dJpIt9xUjbZVNc1Ee642PobA7kLizzDjRzzl7IW
	 +fSBlCGn65OdsOvL/WDxbLSz2t7bauZzdDr1aIUw3OdGYCiTRnNXgJb2bVhuNdUv13tfY
	 3Mw0y91oK2P9Z95E2PiLjmz5m568mSjJgHSMTyohY6wEZNRDhAznVr3m6zC26TYjezzso
	 RhrYggmpIUNUuepOslaxNgUuPGpf9PDEZFdETZGYQG2ri94C7ZhEmYl+hhU4/HVF32A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=mIzeLOT0;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=KHbgB9+x;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com [148.163.154.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C821F606A680
	for <linux-sound@vger.kernel.org>; Sat,  5 Dec 2026 06:47:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C821F606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=mIzeLOT0;
	dkim=pass (1024-bit key, unprotected) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=KHbgB9+x
Received: from pps.filterd (m0374955.ppops.net [127.0.0.1])
	by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B55FYM92628375;
	Sat, 5 Dec 2026 00:47:01 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=proofpoint-05-2026; bh=DBXM+CSZJ6gJK
	0lA3QBX0iyxniiYFGRpsTS4CMEhZpI=; b=mIzeLOT0AZRjsW+hBbqGE6J57SbJL
	oqI60EnzkHhsUVM8TjXGzCGpbcDgqD2QFsNvhtfW10/Cdn7I7tUu2eOL3LShRz/O
	f4DX4qs4sjqbruhR4c+EeGS8KYQpI41S4vF2V1jgzfWB60y2LljEeaDHMvZOIfyE
	607lNBUDH3FM4dD9ZlcBHT7CdJNehsGMn/bEI0gQ7OGk0dAKaLZxMFAb5Biz8ZTN
	gG82JSmTD1qL0TeEnJACDGSIzF4HFEyn8B6tyKhC1lPeXUoMIfN3QQtYsB48J4nO
	7hW89+6afs1nNtvcIxrqs9CiU7gkcS3TVkszUrP4lGIYtUvPmU3JQXJIw==
Received: from ph8pr06cu001.outbound.protection.outlook.com (mail-westus3azon11012017.outbound.protection.outlook.com [40.107.209.17])
	by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4jcbm1895w-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Sat, 05 Dec 2026 00:47:01 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ES3Uk59ST+5gazPjwkW6f6+LbHypetyNSj4Y8kLg4UCnMJCZIRwOLu+EHWZ4pUlZMYsHyVklTkL8UpDn03mPOJ5/R8fyfQ3uv/oqMRRJkODqim1Zktbiupk4xoXpnduvf/LBiUfVP2lxVZwxMjXzq9oobD4/IYsoKwXtSQE5pRupdjWA0ZtnvpFo3ChMJv4QIjsyHsDEKkLT229QpYiTrbma/4mukcaZvzucPmmXAwmtSuQf7j1+R4sfjI2HgMmgTDOpfFGeOcRP1rhLCxZsVmbKHzGhao2f65Lx9tfY7M16boeg7bt37/kztDuRy1mekRnfLvQlH4Lhz25XfT57Sw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=DBXM+CSZJ6gJK0lA3QBX0iyxniiYFGRpsTS4CMEhZpI=;
 b=gUiVd/nFVHAkl6Y5QqwI33QmEn6SMiqs40ylC3AkmSjhqjSdTXWAT2KuyvAG+n2oog+iO5gitXcxOn2ZFiyFW5b1jNwjwle7khUNXBI0VBkL0wx+TJ2L/4T4fEYm4VkYftMWvxGY9WS3zct4cimdnrBFoYmeB33aQNERy04iNLmQNvvxPFOtAocS+zToE68vdDUSpk794s5drjeS0yVQPFspaowcdbMj8pGJaiYuzjVQUfVAID10tKceGSfmG8ZbalZUm3sarC1Lz0yPVIe95SuvW41nnfamZzZhMRekapZqPUv4DjlqM2+SdU20Ob1/EkM0cI+cEAuub9iPHxP4ug==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.21.195) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=ti.com;
 dmarc=pass (p=quarantine sp=none pct=100) action=none header.from=ti.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=DBXM+CSZJ6gJK0lA3QBX0iyxniiYFGRpsTS4CMEhZpI=;
 b=KHbgB9+x/l1+53EJsGEcsMOmgGRDoi9gaJYzWcMq/C6h8mUpYez0T4yklrSgkkYx8p9WvsLR1dhjfiPTuEYimAqvxLv4GI0SfBw9twG+2oWhRM6AnDUOmePZkfn95+/56QHFmBTUP4uYScSrFrKo6SAlXclUepFvzVLizDktd4o=
Received: from MW4P222CA0010.NAMP222.PROD.OUTLOOK.COM (2603:10b6:303:114::15)
 by PH3PPF079E800A3.namprd10.prod.outlook.com (2603:10b6:518:1::786) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Sat, 5 Dec
 2026 06:46:57 +0000
Received: from MWH0EPF000C6195.namprd02.prod.outlook.com
 (2603:10b6:303:114:cafe::59) by MW4P222CA0010.outlook.office365.com
 (2603:10b6:303:114::15) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Sat, 5
 Dec 2026 06:46:57 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.21.195) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.21.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.21.195; helo=flwvzet201.ext.ti.com; pr=C
Received: from flwvzet201.ext.ti.com (198.47.21.195) by
 MWH0EPF000C6195.mail.protection.outlook.com (10.167.249.105) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Sat, 5 Dec 2026 06:46:56 +0000
Received: from DFLE209.ent.ti.com (10.64.6.67) by flwvzet201.ext.ti.com
 (10.248.192.32) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Sat, 5 Dec
 2026 00:46:15 -0600
Received: from DFLE209.ent.ti.com (10.64.6.67) by DFLE209.ent.ti.com
 (10.64.6.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Sat, 5 Dec
 2026 00:46:15 -0600
Received: from lelvem-mr05.itg.ti.com (10.180.75.9) by DFLE209.ent.ti.com
 (10.64.6.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Sat, 5 Dec 2026 00:46:15 -0600
Received: from LT5CG31242FY.dhcp.ti.com ([10.250.212.33])
	by lelvem-mr05.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6B56k9wU3027556;
	Sat, 5 Dec 2026 00:46:10 -0600
From: Shenghao Ding <shenghao-ding@ti.com>
To: <broonie@kernel.org>
CC: <tiwai@suse.de>, <13916275206@139.com>, <perex@perex.cz>,
        <lgirdwood@gmail.com>, <linux-sound@vger.kernel.org>,
        <baojun.xu@ti.com>, <k-lu@ti.com>,
        Shenghao Ding <shenghao-ding@ti.com>
Subject: [PATCH v1] ASoC: tas2781: Add TDM detection status to calibration status dump
Date: Sat, 5 Dec 2026 14:46:04 +0800
Message-ID: <20261205064605.511-1-shenghao-ding@ti.com>
X-Mailer: git-send-email 2.33.0.windows.2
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
X-MS-TrafficTypeDiagnostic: MWH0EPF000C6195:EE_|PH3PPF079E800A3:EE_
X-MS-Office365-Filtering-Correlation-Id: 36a49acd-42f8-4ed4-26cb-08df529b8e20
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|82310400026|1800799024|36860700016|23010399003|261009223027099003|18002099003|56012099006|261021123027099003|261022105027099003|10067099003|261022075727099003|261021121427099003|261028144727099003|261026140227099003|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	OA7Wac54k7XZzY2L33gYJKATOnyu6IBIROsHIB4A4WhT9sduPGZRcrQA84+W4U3m76OEZKfj8TvRnahlnbM+hphqsDKTrgdjuGOZNAR2dPG/xFYiEeenfeCFoqg/hMb6zjh67gio/1bKNhqXZDHPx8U1MJ25lGDAbYc/EuPOOL+nySMqDaiWmQ/lEI1YkSBdo6cUhwY7og4SY2Qf/QlAKfXipgZrAbUVIN/pRAoLktAxwgtAEfEtdzL5u21BGvwzD8qOdAjPwWSbUo8xqBQb1XEPgSZ1XGcJP0A3mryEdfxz2lL/eFdb6hZF3/F9optcYVOPkHL1GBWXZ0MvZnO6Cb1ImhjobCBLmkQ9SZYtYPtZQzHfG2hJ1IZv0gnxBm1EFcMNSjbone1+ZYK7+w5d6DnygzXPnjRKaqJmnhypmSYDn74r/CsGYSD8yfHbHxL2OTcDRefverTx//E6EFXq04+l+oEZzZpd+hInQ9mmqlq800P6NZFtfvgWAWjA3hD8a5v4vovNmMV4SMmRHtaCERuCRSmUiqd1zMu4JRjJsKUMxZQY1rEkqXsRXqY5z3MI7xaKPNiyrBjm8HhV0aN1c0EDT0C+hXvnZehq4okURet2EFPkI/Q9oXacN5VkWC5qIXiR1K0EYaf53zkq9ErtI9ajfQweypRYGxMyLoyLbD68n7zeze29lqACLTdUqhqufbpvxaICq1iJu1R1wVMKfQ==
X-Forefront-Antispam-Report:
	CIP:198.47.21.195;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:flwvzet201.ext.ti.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(376014)(82310400026)(1800799024)(36860700016)(23010399003)(261009223027099003)(18002099003)(56012099006)(261021123027099003)(261022105027099003)(10067099003)(261022075727099003)(261021121427099003)(261028144727099003)(261026140227099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	xt+rR+EAY4h57bF1xW+7QRv43fLov1k2h/R+UbJBiPB6RVskGtziSoZhgTS1Y5IMafBXq+xvqeZqXY/eRGoabvCzw0uAO26tJYu//ZZWSdK/z5slLdzTqCMe/Y7s4qJc4M5VPYQ1aoJhDjxzDGrBQK1ZzBxZTpUizWzmRHy8O4x5+G/7SBF1/s3u6inMJqwbHThMOhWSAquwhPsSXcFkl6cz0kubWla8sOaed9w7QjOlQaV9jtfcoxINefKwUQNhlVraQcARkFPN0NagTaiN4fUBCu2d7NDxG3HXF118h9wrQcbkBZH9lhf7Ybj5rTEynXZpIvOr5qHIOBCdf0RWCNH/q74eflUC2rEkhwWzrROpwMqmMOCv6dLM4O2yUWOAr61/3s/kro7wO4Wom5eO86QUcgV0xkd94g2EFePn7POr8wpbakV8rpR+DofSvtIy
X-Exchange-RoutingPolicyChecked:
	Kz2DPJ3J35hQnQYyJODuNm62SMxmzjtZg2XWgM/B4Kt4K/b1hAdzgO2m4vCnka5eOjESBuTCZOOAKxtlJRsT5TA8N/khGD7rVfilK92jxmvB/5JaowpLcvt1xZcISANWpYMZMWkJkJJXNRD8fIRMQffsOn6821iGs54DJJpcQjQXmBLsbCjBXf6zd7K3RwTPzAsVvTsTefseBgGiwwnU5m7+Z3i0N21GdthR4xxN1Twer37EzK9rr9SemRsPHDJ1wiK5T7FPJRxHTs42Mdv+fst/kd78NQ0IW/+rkz/I+uj7flrvPwlquUjfJf81bbzarKPTqKRDpg8y1ocYMw3wHw==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 05 Dec 2026 06:46:56.6426
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 36a49acd-42f8-4ed4-26cb-08df529b8e20
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.21.195];Helo=[flwvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MWH0EPF000C6195.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH3PPF079E800A3
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA1MDAyNiBTYWx0ZWRfXwGfXO2bT0WVD
 6lc/IJ160pJs6t49HRaHsnBE87wQo2ZOsCvjVv6tXUH96HubziSXyNggY/cyCzxVplCbQojs1uI
 RLp8RPr9PaiF6nc6tiCXO3Fex/mP77c=
X-Authority-Analysis: v=2.4 cv=UNhIjyfy c=1 sm=1 tr=0 ts=6b13b365 cx=c_pps
 a=5RlqQmsqPSmFSsyCuDtDZA==:117 a=tJyPKKxUohctrY4NYmUjkA==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=AlMIdn_sM9wA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22 a=fPAWb5peG099m5CrUpKH:22
 a=sozttTNsAAAA:8 a=uDTUj0VbpUSYzRI8WXMA:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA1MDAyNiBTYWx0ZWRfXykc07ATYNfHJ
 pAm50geF1MZFcdaWn98vNFV3mqSHpPaQ/41f4nZbjNjoxlIBPirm0ovxgqpghVc+tUi6RfnDRWR
 lnHiRnd5p9ZJk5URuO0hpYjDx0yo6XENKzpB/tjjbu0mm/jqWTGI4sUa9u+IGg4S8hc3lXGur1s
 JvEprXAfu8OTqAEtNo/wbSSjOF9ooNchhrIFRdulTnHg3OP1Hr8EFosXFqOwYbwlSbgG8yAMb1N
 GtNzNaiP4nBr9s+qOOvoxEsCjnT+MkwUbjUgvhlA2tBUZ0mzkj+7lsfKXENDlRXHcRxKQNFE0iq
 Mwz8Jx7+WJAIlMos09NzLrCMYISDzSvp8xAxEwNv5B+CrPvc9O0CqmphfsMl11yPY01RnmlRX9k
 p8ndq8JZaN9m6Su7Z/fcCkT9PAqaDmfHPgmprwx9+RyfsnucH3M/1py6PCySvlY46Rk6IkISr+s
 sWgSrrX7ZhPMt2RqiTA==
X-Proofpoint-ORIG-GUID: qBz2mfb5SEQ8PWrhz09TmdteFaUdn4Y9
X-Proofpoint-GUID: qBz2mfb5SEQ8PWrhz09TmdteFaUdn4Y9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-05_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 clxscore=1015 lowpriorityscore=0 bulkscore=0 spamscore=0
 suspectscore=0 phishscore=0 priorityscore=1501 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612050026

Add TAS2573_TDM_DET_REG to the FCT status register array so the system
TDM clock state is reported during calibration, helping customers
diagnose calibration issues. Use TASDEV_REG_ENTRY_B1() for this
single-byte register and update the package layout comment accordingly.

Signed-off-by: Shenghao Ding <shenghao-ding@ti.com>
---
 include/sound/tas2573-reg.h    | 1 +
 sound/soc/codecs/tas2781-i2c.c | 4 ++--
 2 files changed, 3 insertions(+), 2 deletions(-)

diff --git a/include/sound/tas2573-reg.h b/include/sound/tas2573-reg.h
index eea2263afe73..2dc8cef329ca 100644
--- a/include/sound/tas2573-reg.h
+++ b/include/sound/tas2573-reg.h
@@ -70,6 +70,7 @@ struct tasdev_reg_table {
 
 /* Register Array for the speaker calibration */
 static const __maybe_unused struct tasdev_reg_entry fct_status_regs[] = {
+	TASDEV_REG_ENTRY_B1(TAS2573_TDM_DET_REG),
 	TASDEV_REG_ENTRY_B1(TAS2573_FCT_INT_LATCH),
 	TASDEV_REG_ENTRY(TAS2573_FCT_STATUS_CTRL),
 	TASDEV_REG_ENTRY(TAS2573_FCT_STATUS_BINNING),
diff --git a/sound/soc/codecs/tas2781-i2c.c b/sound/soc/codecs/tas2781-i2c.c
index f59be9d7ac31..256a8068962c 100644
--- a/sound/soc/codecs/tas2781-i2c.c
+++ b/sound/soc/codecs/tas2781-i2c.c
@@ -1637,11 +1637,11 @@ static int create_tas2573_cali_status_ktrl(struct tasdevice_priv
 	 * package structure for tas2573 fct status:
 	 *	Pkg len (1 byte)
 	 *	Reg id (1 byte, constant 'r')
-	 *	book, page, register for fct status (total 36 bytes)
+	 *	book, page, register for fct status (total 39 bytes)
 	 *	Data Start Flag (1 byte, constant 'D')
 	 *	for (i = 0; i < Device-Sum; i++) {
 	 *		Device #i index_info (1 byte)
-	 *		Sine gain for Device #i (48 bytes)
+	 *		Calibration data for Device #i (52 bytes)
 	 *	}
 	 */
 	ext_cali_start->max = calib_status_map.nentries * 3 + 3 +
-- 
2.53.0

