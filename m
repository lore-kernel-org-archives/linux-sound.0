Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798116333;
	b=mTopfsp4/OHaRW0JFzEGuiFela5YzJlpAHyKAijAVV/nLUuWihtxhs9DIW5WyDCKNfRc
	 LO5RV31GcF8m4/Hq7xpW6LRgQEBKs4ZwBVjcNobwYh5EczP9eauWGXsgAw9LsqFosF74J
	 EBpl7eKklc5nQd6Jm2yD6YqRVMOKPxReRqUgkWpMFm+nKAoxmcczhtmtnKr6OOVzWzzWx
	 FqRZmfBhmXjDfloanH3GmKB9qFSh7EYzoUTCP+64G4Oo+pBi7zVRHYkXOM0Pc7NmEK2NF
	 OpDLk1wOB1wkYhDgGv/pzZQw6KXj+I+rqaaR4BdLVyMKigW69QeKbynm+h+3GNXXP+g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798116333;
	h=DMARC-Filter:Received:DKIM-Signature:Received:DKIM-Signature:
	 Received:Received:X-MS-Exchange-Authentication-Results:Received-SPF:
	 Received:Received:Received:Received:Received:From:To:CC:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-EOPAttributedMessage:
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
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Q6Xv7k4XL5x1KcWqQUE9Sa7iU5ZQgdwc5mbZcaIcxN8=;
	b=eW3ihlqLXxtgpIkq1VJC8vRjBIpEbdVgW+i1fFXMahFAuAPDI4pLaokeapt/lFJJ1Bv8
	 M8pPwV4OouBOliTKocreeZHUCZexQpLd4XY6QqjiWVZ8TRdcRdJJNzvNzmkuNnACx/iZ7
	 awWZV9BkI86d80CqFnY5GXeKvFR7HtuMRHKuNcsYtu+7yb772w0h9tpYDysMEZzjbmZvf
	 C11Jtj20rwtlj44Z5NckKrxv5jaZ26Qmx74dB5CQHbpM8MPVIIto7G26AHj2TF4CR6ZHU
	 AviXtHMdF81Oc8piodsqfYklw+pPLEoYSCvBvi4t9OM+qZoisVr/EyMTiqIkTa1TH3w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=ahIkUWM4;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=b9gWN6qm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com [148.163.154.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 624A4606A322;
	Thu, 24 Dec 2026 12:45:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 624A4606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=ahIkUWM4;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=b9gWN6qm
Received: from pps.filterd (m0374956.ppops.net [127.0.0.1])
	by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO95pXQ4163975;
	Thu, 24 Dec 2026 06:45:15 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=Q6Xv7k4XL5x1KcWqQUE9Sa7iU5ZQgdwc5mbZcaIcx
	N8=; b=ahIkUWM4v4Lyc5/SZPENRKB7BOxEibJGO54eWo6x4M/3WZWVy1ZboMwHi
	XQVa6ueqfUeeA3Sn0WEG+CXGVxNAbaOKCH7jWF5LPbE7KMF4wE6TpPoQxy5o2Zpj
	ToCkVy4zST1HKD0EJrqWU1C0nWpx3qJqdi2Q7k+cfw+W5zhEbYTmIfL69qHG/H/G
	FWEzuTqvhyUCSN6L8xJKaTyQW0Wo9b4W2Uq1lRW86aD4QupurHk7kPMp+n403Pl1
	jonpG9uIoCD0XIP+Lf+YhbEo1cmSHV5ise6r3u3BQH4qH1VYZZzgGCKvywvHWj0Z
	/Nl6gQ8fDBN7dADSn6dOMJo61s1mQ==
Received: from sj2pr03cu001.outbound.protection.outlook.com (mail-westusazon11012019.outbound.protection.outlook.com [52.101.43.19])
	by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4jrjanmqqu-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 24 Dec 2026 06:45:14 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=kLX2ucIcV18FoUw2KokCIwOhJWgu2hODbP1Ol/pD3ImE21jguJ8TCSA1vc8v6QnCD/R+POLTsIHh+AUAwfA7zXpiK/sls5qERxEULDC7fi1q8KKJOF2Te1K4HGGgYEhxTN3YrgEMSXjMm2lSS6jLkJwAsBrAAyKhMe/stIq/2xn/Pz9Wh5Ek86ZiMBdCAhqDg3yl5ZW/MQM8GDeVhWCY5+84PyxTHBD93mfO3EzimNPOkLRiiEaZgEOU/1giqy/tW4+of/80dp3ehcPZLymre70ooXPpP2+IVn/4J6gNt3Ela0PgNC4vi2UPqzpk8WBNPUqrFr7pNFj5Qbls6DPMfQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Q6Xv7k4XL5x1KcWqQUE9Sa7iU5ZQgdwc5mbZcaIcxN8=;
 b=QAwN0YkvpAA3LrIqTQH3LHbzlSptvpzliq/6gY1zU3QOugg4Hjv2aayEYu6aRi4CXtfRcmKBGcvRuz+/AEn0XEuIX6aC+WYKFCBqLqDOHKN23YZ652r4LELVvE2eFf2RYUmyjn1VDmKP6PLLP5DdQYIjJn26L4+9zqWFpLhHMFvxlcbguT472J/f5FjIMqFBSUvMEx86g2KSsr451azcJLK26J1J2eCUPJ4Gsn5BNhXk/KZfD7utI4Wzb5hvG5X/jUnToCwmr0LYGbaZA/RPYdehCL9j4/sXwBJE4LK3vHumIKKPdKnWRkpHNzUOhM4i+iobdyo3/wIIXapkxvVGAA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.195) smtp.rcpttodomain=linux.dev smtp.mailfrom=ti.com; dmarc=pass
 (p=quarantine sp=none pct=100) action=none header.from=ti.com; dkim=none
 (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Q6Xv7k4XL5x1KcWqQUE9Sa7iU5ZQgdwc5mbZcaIcxN8=;
 b=b9gWN6qmJRrSouPnE5/dXJNs7V2qWzvWgAkmarSyBpiv9xekSTqQULYSLwJbcEjdp8EXB96AyIC9OByYHRB5ODHGu3am/XrZMnFr7u534t2J4C1z71mGArZkqyeufANoXQ534Hye05jIusqZDwIqBqlefiYpaFAYgX2EhBLLNFw=
Received: from PH7P222CA0018.NAMP222.PROD.OUTLOOK.COM (2603:10b6:510:33a::12)
 by SA2PR10MB4427.namprd10.prod.outlook.com (2603:10b6:806:114::23) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Thu, 24 Dec
 2026 12:45:09 +0000
Received: from BY1PEPF000264B5.namprd02.prod.outlook.com
 (2603:10b6:510:33a:cafe::21) by PH7P222CA0018.outlook.office365.com
 (2603:10b6:510:33a::12) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.12 via Frontend Transport; Thu,
 24 Dec 2026 12:45:09 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.195) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.195; helo=lewvzet201.ext.ti.com; pr=C
Received: from lewvzet201.ext.ti.com (198.47.23.195) by
 BY1PEPF000264B5.mail.protection.outlook.com (10.167.242.122) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.755.12 via Frontend Transport; Thu, 24 Dec 2026 12:45:08 +0000
Received: from DLEE207.ent.ti.com (157.170.170.95) by lewvzet201.ext.ti.com
 (10.4.14.104) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Thu, 24 Dec
 2026 06:45:01 -0600
Received: from DLEE212.ent.ti.com (157.170.170.114) by DLEE207.ent.ti.com
 (157.170.170.95) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Thu, 24 Dec
 2026 06:45:01 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DLEE212.ent.ti.com
 (157.170.170.114) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Thu, 24 Dec 2026 06:45:01 -0600
Received: from LTPW0EX92E.dhcp.ti.com (ltpw0ex92e.dhcp.ti.com [10.82.26.37])
	by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BOCii212977342;
	Thu, 24 Dec 2026 06:44:56 -0600
From: Niranjan H Y <niranjan.hy@ti.com>
To: <linux-sound@vger.kernel.org>
CC: <linux-kernel@vger.kernel.org>, <broonie@kernel.org>,
        <ckeepax@opensource.cirrus.com>, <lgirdwood@gmail.com>,
        <perex@perex.cz>, <tiwai@suse.com>, <cezary.rojewski@intel.com>,
        <peter.ujfalusi@linux.intel.com>, <yung-chuan.liao@linux.intel.com>,
        <kai.vehmanen@linux.intel.com>, <pierre-louis.bossart@linux.dev>,
        <baojun.xu@ti.com>, <shenghao-ding@ti.com>, <sandeepk@ti.com>,
        <v-hampiholi@ti.com>, Niranjan H Y <niranjan.hy@ti.com>
Subject: [PATCH v4 2/4] ASoC: tac5xx2-sdw: use raw regmap for ACPI init-table writes
Date: Thu, 24 Dec 2026 18:14:31 +0530
Message-ID: <20261224124434.881-2-niranjan.hy@ti.com>
X-Mailer: git-send-email 2.33.0.windows.2
In-Reply-To: <20261224124434.881-1-niranjan.hy@ti.com>
References: <20261224124434.881-1-niranjan.hy@ti.com>
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BY1PEPF000264B5:EE_|SA2PR10MB4427:EE_
X-MS-Office365-Filtering-Correlation-Id: cddd41f1-31bb-4913-edfc-08df61bbbdf9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|82310400026|261223233116899003|36860700016|23010399003|1800799024|56012099006|6133799003|261009223027099003|3023799007|22082099003|18002099003|261102123227099003|261102124527099003|261021123027099003|261022105027099003|261028144727099003|261026140227099003|261026121527099003|261022075727099003|261022113327099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	CVGSnDVVbZe+E0NeUQrSLxIC+ODrmjwTshxR0wpZP9kKnlXrlF8m2ZJYztZ7EdlNczTsaw98arcbJDwcXuPBE48SfiPsTw/NrcB+MlMeYE/vdVVZpIenFSpMuA/Kbz4HtimANCgQ4RMYsFbjeb00YFX5k85XQffDqd0A/jUH5VAu3R4RdFU3F81XOCfbxVLZJPQYp4MnQ/jev9cSqX0cbxTOHBObuyzYb3p4jF1Tip2BoWd9aOTFhtSlvCUmlwuLdR2ore2HjHeyB9X5MI/UeRAWjEEyEutqzHy0MoH7Hqw6eYr4+4jm0NUBsVXzCc4AZPimjzyZ79FVR9RzRd7HTTtAuc+qfBOlV6EmPVqhXHhljeiEvkFHZKeqxf/wCHREYTjf3202IQ4Gm7MNpRe04KxJVv14soPnFAkWZ7/mgDQUK0xcP6jYAERW+qCGv/jTEIpvKm8OTOmyPnCZHZqUF+3o6lMCunzWYRfSNuOxfoBVvordiYvEIuenY8ScH9DgrUIYeR6N7+T0M5lcMxcXZPCLYWPfWXF9BPcq+5g+JdjifVEsHQOYUtTg7S0K/t03korSv1AliGjqytoHWlOaXevS/TGWAJvDdoOoYb0QXVxnOuvWs5ZP5AqHf/zniGvksQQS78VzM/eNLjuWjr+n+mVMsqB9NJOFXMlgtUZ+i/juGCwDBw1EXTgzzwtETQ1H5AttF9/rAl/K+LeaQjmbrQ==
X-Forefront-Antispam-Report:
	CIP:198.47.23.195;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet201.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(7416014)(82310400026)(261223233116899003)(36860700016)(23010399003)(1800799024)(56012099006)(6133799003)(261009223027099003)(3023799007)(22082099003)(18002099003)(261102123227099003)(261102124527099003)(261021123027099003)(261022105027099003)(261028144727099003)(261026140227099003)(261026121527099003)(261022075727099003)(261022113327099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	Vr111l2o1BkwXwToYW2K4V72FZOSZ7/tlAGKMjrXXDIUBwfSeQfh7fN4ld1fzrclus+JF9INH+YSmE/AnOvCCNrsweQbWuf7cqs9HNWf7wJs7PzF3HVbq04LEzIZsvKabt7XGPum/vnSjHeUyCSVHPtslXhMqGZ+o4XAw3vqIa4N5kCu5z7PNYtvqLO34RLRU1hgNfD98kUiyKAY4ey4/9LIcAcbC7ZXByRu+qJIkMs3MaxVZf2WqVmODMOTCcXLyeINntTD/KDqW0+QokGt1pWU0DiXEBsttoAauTvBaPUNyHCIG4fcWj6M164FlwCIn066LRrP9psv+M3qEHrfiuYQasWCFFuB0DPzGMj3K2IGDcWefynZsCiwpe+zh27vKDfeoL1vTRf5cx8LJtokIg0d2hsGeuqChJ5zvvBrWDSKMyzZYJE1U24tRvH6b/P8
X-Exchange-RoutingPolicyChecked:
	JgbSCA1sNfRWQzJ4nKjirOXkfvCidDVSV8+YU4HSDQ8I8gw4iET6iN7d94slBBq5XeUcLZ6bsMGFWlurpzJyuiNERhnevAdO3w6/tdN/EPt3iZWMC+iZmhzHYRDHW8kDoJp8Mj2UwuDL2PkUjeerzWUylXpMf/BN0WexoKWE07VL97h/UpKfQuyEs+IjPc236O+ntlFbJW68otuRs69CzcMpMI9o5JjSZDuXAuzyldM+XU5f2khFEOZrU+vLkP2BEvkNAr5lneqjwuiPXqq9I5QzgNGsW/rJ6Dzw68JIfgj3xpbPWGVFA+nOJbCun5U3kYqgqUEOyrpDwipapyk7KQ==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 24 Dec 2026 12:45:08.2603
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: cddd41f1-31bb-4913-edfc-08df61bbbdf9
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.195];Helo=[lewvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BY1PEPF000264B5.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA2PR10MB4427
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDA1MCBTYWx0ZWRfX4rM92u4pyPCN
 4Ns4tMHCO/Q58h0PPSRgtL+uJSTXFyi/4Yo5zhXqqjwSnDdplWGKTg1Nw2vy1iCpPL3rqFzegUq
 BovtYP+Q1Ku0EV+uHbx9zpJd+s532WHNX0ivcJRX7pG0cLw8AbWoMik0GuWscHaKeIa0KH4RkrP
 oRxL2xR8rrHhLh27JFK0P75hoPSaMCexcbN9+d8rY24rvGpmuAUF1zvgJEdY0pWO1vV8bMGPrlW
 e/7NQ3prxBNtpTJCZjZEy8HEy5H3eJtmhjIwpR5oEMiW0lpKAA7d+dx10L6doRra0zdIwve+C5T
 VMV+KP67r1fKmGllczL0u4tOdVZgHbsYuWrpxr1cQ4wZFBJSanpxKDjHkPpyHzk8pfJE0OZCz4H
 6KNEBzM9Hams2clvRUm5DkzMx1MzoL+luibr3C4AE6jfjrGea/ykrFUDxz0IHoeQhHeV9F/S1WZ
 P8XIN5HLl7NMYMjT5Bw==
X-Proofpoint-GUID: ybWlwV8t2581EiKY30OCstme2Mdo_6Kt
X-Proofpoint-ORIG-GUID: ybWlwV8t2581EiKY30OCstme2Mdo_6Kt
X-Authority-Analysis: v=2.4 cv=OeoNnRTY c=1 sm=1 tr=0 ts=6b2d13da cx=c_pps
 a=/2P0sUepIMZl1V3lWabuzw==:117 a=f+v6EHfkeJbVwR46tk4DMg==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s63m1ICgrNkA:10 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=Z8NIEmU8O1QQgoT56wFK:22 a=jwouBfj2j3NM8CExmVVE:22 a=sozttTNsAAAA:8
 a=_CHv6IMkjCEwdNnBXFkA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDA1MCBTYWx0ZWRfX9mbbdIMJuzd7
 ur2tPfV0FD32DKsmw0DUqKSbzVo9/3vMFpMXYm1gpriUXW9ZPyAykw7E6JP+RYkN0EijkSrxil9
 /PhSdYZmPD/MCVeJDd8OHt7p9+C1fvk=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 clxscore=1015 malwarescore=0 bulkscore=0 impostorscore=0
 phishscore=0 lowpriorityscore=0 priorityscore=1501 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240050

The ACPI function init-table uses paired 8-bit entries: a write to
SDW_SDCA_MBQ_CTL(reg) for the high byte followed by a write to reg
for the low byte. Using the MBQ regmap for these writes corrupts the
high byte because the second (low-byte) entry triggers MBQ sequencing
which overwrites MBQ_CTL with (u8_val >> 8) = 0x00.

Add a raw 8-bit non-MBQ regmap with no cache for sdca_regmap_write_init().
The existing MBQ regmap continues to handle all driver register access.

The raw regmap is also used for the REV_ID read. Keep the MBQ regmap in
cache-only mode while tac_io_init() runs, to avoid a race with the raw
regmap, and fail the init if the regcache sync after it fails. Drop the
registers that are only programmed by the init-table from
tac_reg_default[] so that regcache_sync() does not overwrite them, and
copy the amp gain registers TAC_AMP_LVL_CFG0/1 into the MBQ regmap
cache on first probe. Select REGMAP_SOUNDWIRE for the raw regmap.

Fixes: 38c89fededd5 ("ASoC: tac5xx2-sdw: add soundwire based codec driver")
Signed-off-by: Niranjan H Y <niranjan.hy@ti.com>
---
Changes since v3:
- set hw_init only after the regcache sync, this is done in patch 1
- drop the unused TAC_GAIN_REG() macro and the gain entries from
  tac_reg_default[], they are only programmed by the init-table
- sync TAC_AMP_LVL_CFG0/1 from the raw regmap into the MBQ regmap cache
  only on first probe, with a new helper tac_sync_cache_from_raw_cache()
- re-enable the MBQ regmap before checking the tac_io_init() result
- fail the init if regcache_sync() fails
- update the comment about the serialization of the raw regmap

Changes since v2:
- make this as standalone patch
- add REGMAP_SOUNDWIRE in Kconig
- drop unwanted register defaults and restrict them to only for what
  is updated by mixer controls.
- add .name for the raw_regmap entry and use .disable_locking
- make mbq regmap cache_only=true to cache_only=false only after
  initilisation writes are complete to synchronize potential issues
- update the amp gain register values to show correct value from
  initialisation table.

Changes since v1:
- This is newly added based on the AI review comment to handle the
  initialisation table correctly
---
 sound/soc/codecs/Kconfig       |   1 +
 sound/soc/codecs/tac5xx2-sdw.c | 307 +++++++--------------------------
 2 files changed, 63 insertions(+), 245 deletions(-)

diff --git a/sound/soc/codecs/Kconfig b/sound/soc/codecs/Kconfig
index 9060f4a21..833ffb9ad 100644
--- a/sound/soc/codecs/Kconfig
+++ b/sound/soc/codecs/Kconfig
@@ -2247,6 +2247,7 @@ config SND_SOC_TAC5XX2_SDW
 	tristate "Texas Instruments TAC5XX2 SoundWire Smart Amplifier"
 	depends on SOUNDWIRE
 	depends on SND_SOC_SDCA
+	select REGMAP_SOUNDWIRE
 	select REGMAP_SOUNDWIRE_MBQ
 	help
 	  This option enables support for Texas Instruments TAC5XX2 family
diff --git a/sound/soc/codecs/tac5xx2-sdw.c b/sound/soc/codecs/tac5xx2-sdw.c
index 77011387e..859cdc5fd 100644
--- a/sound/soc/codecs/tac5xx2-sdw.c
+++ b/sound/soc/codecs/tac5xx2-sdw.c
@@ -58,9 +58,6 @@
 #define TAC_VOLUME_REG(func, fu, ch) \
 	SDW_SDCA_CTL(TAC_FUNCTION_ID_##func, TAC_SDCA_ENT_##fu, \
 		     TAC_SDCA_CHANNEL_VOLUME, TAC_CHANNEL_##ch)
-#define TAC_GAIN_REG(func, fu, ch) \
-	SDW_SDCA_CTL(TAC_FUNCTION_ID_##func, TAC_SDCA_ENT_##fu, \
-		     TAC_SDCA_CHANNEL_GAIN, TAC_CHANNEL_##ch)
 
 /* mute registers */
 #define FU21_L_MUTE_REG  TAC_MUTE_REG(SA, FU21, LEFT)
@@ -143,6 +140,7 @@ struct tac5xx2_prv {
 	struct sdca_function_data *hid_func_data;
 	enum sdw_slave_status status;
 	struct regmap *regmap;
+	struct regmap *raw_regmap;
 	struct device *dev;
 	bool hw_init;
 	bool first_hw_init_done;
@@ -159,234 +157,9 @@ struct tac5xx2_prv {
 };
 
 static const struct reg_default tac_reg_default[] = {
-	{TAC_SW_RESET, 0x0},
-	{TAC_SLEEP_MODEZ, 0x0},
-	{TAC_FEATURE_PDZ, 0x0},
-	{TAC_TX_CH_EN, 0xf0},
-	{TAC_REG_SDW(0, 0, 0x5), 0xcf},
-	{TAC_REG_SDW(0, 0, 0x6), 0xa},
-	{TAC_REG_SDW(0, 0, 0x7), 0x0},
-	{TAC_REG_SDW(0, 0, 0x8), 0xfe},
-	{TAC_REG_SDW(0, 0, 0x9), 0x9},
-	{TAC_REG_SDW(0, 0, 0xa), 0x28},
-	{TAC_REG_SDW(0, 0, 0xb), 0x1},
-	{TAC_REG_SDW(0, 0, 0xc), 0x11},
-	{TAC_REG_SDW(0, 0, 0xd), 0x11},
-	{TAC_REG_SDW(0, 0, 0xe), 0x61},
-	{TAC_REG_SDW(0, 0, 0xf), 0x0},
-	{TAC_REG_SDW(0, 0, 0x10), 0x50},
-	{TAC_REG_SDW(0, 0, 0x11), 0x70},
-	{TAC_REG_SDW(0, 0, 0x12), 0x60},
-	{TAC_REG_SDW(0, 0, 0x13), 0x28},
-	{TAC_REG_SDW(0, 0, 0x14), 0x0},
-	{TAC_REG_SDW(0, 0, 0x15), 0x18},
-	{TAC_REG_SDW(0, 0, 0x16), 0x20},
-	{TAC_REG_SDW(0, 0, 0x17), 0x0},
-	{TAC_REG_SDW(0, 0, 0x18), 0x18},
-	{TAC_REG_SDW(0, 0, 0x19), 0x54},
-	{TAC_REG_SDW(0, 0, 0x1a), 0x8},
-	{TAC_REG_SDW(0, 0, 0x1b), 0x0},
-	{TAC_REG_SDW(0, 0, 0x1c), 0x30},
-	{TAC_REG_SDW(0, 0, 0x1d), 0x0},
-	{TAC_REG_SDW(0, 0, 0x1e), 0x0},
-	{TAC_REG_SDW(0, 0, 0x1f), 0x0},
-	{TAC_REG_SDW(0, 0, 0x20), 0x0},
-	{TAC_REG_SDW(0, 0, 0x21), 0x20},
-	{TAC_REG_SDW(0, 0, 0x22), 0x21},
-	{TAC_REG_SDW(0, 0, 0x23), 0x22},
-	{TAC_REG_SDW(0, 0, 0x24), 0x23},
-	{TAC_REG_SDW(0, 0, 0x25), 0x4},
-	{TAC_REG_SDW(0, 0, 0x26), 0x5},
-	{TAC_REG_SDW(0, 0, 0x27), 0x6},
-	{TAC_REG_SDW(0, 0, 0x28), 0x7},
-	{TAC_REG_SDW(0, 0, 0x29), 0x0},
-	{TAC_REG_SDW(0, 0, 0x2a), 0x0},
-	{TAC_REG_SDW(0, 0, 0x2b), 0x0},
-	{TAC_REG_SDW(0, 0, 0x2c), 0x20},
-	{TAC_REG_SDW(0, 0, 0x2d), 0x21},
-	{TAC_REG_SDW(0, 0, 0x2e), 0x2},
-	{TAC_REG_SDW(0, 0, 0x2f), 0x3},
-	{TAC_REG_SDW(0, 0, 0x30), 0x4},
-	{TAC_REG_SDW(0, 0, 0x31), 0x5},
-	{TAC_REG_SDW(0, 0, 0x32), 0x6},
-	{TAC_REG_SDW(0, 0, 0x33), 0x7},
-	{TAC_REG_SDW(0, 0, 0x34), 0x0},
-	{TAC_REG_SDW(0, 0, 0x35), 0x90},
-	{TAC_REG_SDW(0, 0, 0x36), 0x80},
-	{TAC_REG_SDW(0, 0, 0x37), 0x0},
-	{TAC_REG_SDW(0, 0, 0x39), 0x0},
-	{TAC_REG_SDW(0, 0, 0x3a), 0x90},
-	{TAC_REG_SDW(0, 0, 0x3b), 0x80},
-	{TAC_REG_SDW(0, 0, 0x3c), 0x0},
-	{TAC_REG_SDW(0, 0, 0x3e), 0x0},
-	{TAC_REG_SDW(0, 0, 0x3f), 0x90},
-	{TAC_REG_SDW(0, 0, 0x40), 0x80},
-	{TAC_REG_SDW(0, 0, 0x41), 0x0},
-	{TAC_REG_SDW(0, 0, 0x43), 0x90},
-	{TAC_REG_SDW(0, 0, 0x44), 0x80},
-	{TAC_REG_SDW(0, 0, 0x45), 0x0},
-	{TAC_REG_SDW(0, 0, 0x47), 0x90},
-	{TAC_REG_SDW(0, 0, 0x48), 0x80},
-	{TAC_REG_SDW(0, 0, 0x49), 0x0},
-	{TAC_REG_SDW(0, 0, 0x4b), 0x90},
-	{TAC_REG_SDW(0, 0, 0x4c), 0x80},
-	{TAC_REG_SDW(0, 0, 0x4d), 0x0},
-	{TAC_REG_SDW(0, 0, 0x4f), 0x31},
-	{TAC_REG_SDW(0, 0, 0x50), 0x0},
-	{TAC_REG_SDW(0, 0, 0x51), 0x0},
-	{TAC_REG_SDW(0, 0, 0x52), 0x90},
-	{TAC_REG_SDW(0, 0, 0x53), 0x80},
-	{TAC_REG_SDW(0, 0, 0x55), 0x90},
-	{TAC_REG_SDW(0, 0, 0x56), 0x80},
-	{TAC_REG_SDW(0, 0, 0x58), 0x90},
-	{TAC_REG_SDW(0, 0, 0x59), 0x80},
-	{TAC_REG_SDW(0, 0, 0x5b), 0x90},
-	{TAC_REG_SDW(0, 0, 0x5c), 0x80},
-	{TAC_REG_SDW(0, 0, 0x5e), 0x8},
-	{TAC_REG_SDW(0, 0, 0x5f), 0x8},
-	{TAC_REG_SDW(0, 0, 0x60), 0x0},
-	{TAC_REG_SDW(0, 0, 0x61), 0x0},
-	{TAC_REG_SDW(0, 0, 0x62), 0xff},
-	{TAC_REG_SDW(0, 0, 0x63), 0xc0},
-	{TAC_REG_SDW(0, 0, 0x64), 0x5},
-	{TAC_REG_SDW(0, 0, 0x65), 0x3},
-	{TAC_REG_SDW(0, 0, 0x66), 0x0},
-	{TAC_REG_SDW(0, 0, 0x67), 0x0},
-	{TAC_REG_SDW(0, 0, 0x68), 0x0},
-	{TAC_REG_SDW(0, 0, 0x69), 0x8},
-	{TAC_REG_SDW(0, 0, 0x6a), 0x0},
-	{TAC_REG_SDW(0, 0, 0x6b), 0xa0},
-	{TAC_REG_SDW(0, 0, 0x6c), 0x18},
-	{TAC_REG_SDW(0, 0, 0x6d), 0x18},
-	{TAC_REG_SDW(0, 0, 0x6e), 0x18},
-	{TAC_REG_SDW(0, 0, 0x6f), 0x18},
-	{TAC_REG_SDW(0, 0, 0x70), 0x88},
-	{TAC_REG_SDW(0, 0, 0x71), 0xff},
-	{TAC_REG_SDW(0, 0, 0x72), 0x0},
-	{TAC_REG_SDW(0, 0, 0x73), 0x31},
-	{TAC_REG_SDW(0, 0, 0x74), 0xc0},
-	{TAC_REG_SDW(0, 0, 0x75), 0x0},
-	{TAC_REG_SDW(0, 0, 0x76), 0x0},
-	{TAC_REG_SDW(0, 0, 0x77), 0x0},
-	{TAC_REG_SDW(0, 0, 0x78), 0x0},
-	{TAC_REG_SDW(0, 0, 0x7b), 0x0},
-	{TAC_REG_SDW(0, 0, 0x7c), 0xd0},
-	{TAC_REG_SDW(0, 0, 0x7e), 0x0},
-	{TAC_REG_SDW(0, 1, 0x1), 0x0},
-	{TAC_REG_SDW(0, 1, 0x2), 0x0},
-	{TAC_REG_SDW(0, 1, 0x3), 0x0},
-	{TAC_REG_SDW(0, 1, 0x4), 0x4},
-	{TAC_REG_SDW(0, 1, 0x5), 0x0},
-	{TAC_REG_SDW(0, 1, 0x6), 0x0},
-	{TAC_REG_SDW(0, 1, 0x7), 0x0},
-	{TAC_REG_SDW(0, 1, 0x8), 0x0},
-	{TAC_REG_SDW(0, 1, 0x9), 0x0},
-	{TAC_REG_SDW(0, 1, 0xa), 0x0},
-	{TAC_REG_SDW(0, 1, 0xb), 0x1},
-	{TAC_REG_SDW(0, 1, 0xc), 0x0},
-	{TAC_REG_SDW(0, 1, 0xd), 0x0},
-	{TAC_REG_SDW(0, 1, 0xe), 0x0},
-	{TAC_REG_SDW(0, 1, 0xf), 0x8},
-	{TAC_REG_SDW(0, 1, 0x10), 0x0},
-	{TAC_REG_SDW(0, 1, 0x11), 0x0},
-	{TAC_REG_SDW(0, 1, 0x12), 0x1},
-	{TAC_REG_SDW(0, 1, 0x13), 0x0},
-	{TAC_REG_SDW(0, 1, 0x14), 0x0},
-	{TAC_REG_SDW(0, 1, 0x15), 0x0},
-	{TAC_REG_SDW(0, 1, 0x16), 0x0},
-	{TAC_REG_SDW(0, 1, 0x17), 0x0},
-	{TAC_REG_SDW(0, 1, 0x18), 0x0},
-	{TAC_REG_SDW(0, 1, 0x19), 0x0},
-	{TAC_REG_SDW(0, 1, 0x1a), 0x0},
-	{TAC_REG_SDW(0, 1, 0x1b), 0x0},
-	{TAC_REG_SDW(0, 1, 0x1c), 0x0},
-	{TAC_REG_SDW(0, 1, 0x1d), 0x0},
-	{TAC_REG_SDW(0, 1, 0x1e), 0x2},
-	{TAC_REG_SDW(0, 1, 0x1f), 0x8},
-	{TAC_REG_SDW(0, 1, 0x20), 0x9},
-	{TAC_REG_SDW(0, 1, 0x21), 0xa},
-	{TAC_REG_SDW(0, 1, 0x22), 0xb},
-	{TAC_REG_SDW(0, 1, 0x23), 0xc},
-	{TAC_REG_SDW(0, 1, 0x24), 0xd},
-	{TAC_REG_SDW(0, 1, 0x25), 0xe},
-	{TAC_REG_SDW(0, 1, 0x26), 0xf},
-	{TAC_REG_SDW(0, 1, 0x27), 0x8},
-	{TAC_REG_SDW(0, 1, 0x28), 0x9},
-	{TAC_REG_SDW(0, 1, 0x29), 0xa},
-	{TAC_REG_SDW(0, 1, 0x2a), 0xb},
-	{TAC_REG_SDW(0, 1, 0x2b), 0xc},
-	{TAC_REG_SDW(0, 1, 0x2c), 0xd},
-	{TAC_REG_SDW(0, 1, 0x2d), 0xe},
-	{TAC_REG_SDW(0, 1, 0x2e), 0xf},
-	{TAC_REG_SDW(0, 1, 0x2f), 0x0},
-	{TAC_REG_SDW(0, 1, 0x30), 0x0},
-	{TAC_REG_SDW(0, 1, 0x31), 0x0},
-	{TAC_REG_SDW(0, 1, 0x32), 0x0},
-	{TAC_REG_SDW(0, 1, 0x33), 0x0},
-	{TAC_REG_SDW(0, 1, 0x34), 0x0},
-	{TAC_REG_SDW(0, 1, 0x35), 0x0},
-	{TAC_REG_SDW(0, 1, 0x36), 0x0},
-	{TAC_REG_SDW(0, 1, 0x37), 0x0},
-	{TAC_REG_SDW(0, 1, 0x38), 0x98},
-	{TAC_REG_SDW(0, 1, 0x39), 0x0},
-	{TAC_REG_SDW(0, 1, 0x3a), 0x0},
-	{TAC_REG_SDW(0, 1, 0x3b), 0x0},
-	{TAC_REG_SDW(0, 1, 0x3c), 0x1},
-	{TAC_REG_SDW(0, 1, 0x3d), 0x2},
-	{TAC_REG_SDW(0, 1, 0x3e), 0x3},
-	{TAC_REG_SDW(0, 1, 0x3f), 0x4},
-	{TAC_REG_SDW(0, 1, 0x40), 0x5},
-	{TAC_REG_SDW(0, 1, 0x41), 0x6},
-	{TAC_REG_SDW(0, 1, 0x42), 0x7},
-	{TAC_REG_SDW(0, 1, 0x43), 0x0},
-	{TAC_REG_SDW(0, 1, 0x44), 0x0},
-	{TAC_REG_SDW(0, 1, 0x45), 0x1},
-	{TAC_REG_SDW(0, 1, 0x46), 0x2},
-	{TAC_REG_SDW(0, 1, 0x47), 0x3},
-	{TAC_REG_SDW(0, 1, 0x48), 0x4},
-	{TAC_REG_SDW(0, 1, 0x49), 0x5},
-	{TAC_REG_SDW(0, 1, 0x4a), 0x6},
-	{TAC_REG_SDW(0, 1, 0x4b), 0x7},
-	{TAC_REG_SDW(0, 1, 0x4c), 0x98},
-	{TAC_REG_SDW(0, 1, 0x4d), 0x0},
-	{TAC_REG_SDW(0, 1, 0x4e), 0x0},
-	{TAC_REG_SDW(0, 1, 0x4f), 0x0},
-	{TAC_REG_SDW(0, 1, 0x50), 0x1},
-	{TAC_REG_SDW(0, 1, 0x51), 0x2},
-	{TAC_REG_SDW(0, 1, 0x52), 0x3},
-	{TAC_REG_SDW(0, 1, 0x53), 0x4},
-	{TAC_REG_SDW(0, 1, 0x54), 0x5},
-	{TAC_REG_SDW(0, 1, 0x55), 0x6},
-	{TAC_REG_SDW(0, 1, 0x56), 0x7},
-	{TAC_REG_SDW(0, 1, 0x57), 0x0},
-	{TAC_REG_SDW(0, 1, 0x58), 0x0},
-	{TAC_REG_SDW(0, 1, 0x59), 0x1},
-	{TAC_REG_SDW(0, 1, 0x5a), 0x2},
-	{TAC_REG_SDW(0, 1, 0x5b), 0x3},
-	{TAC_REG_SDW(0, 1, 0x5c), 0x4},
-	{TAC_REG_SDW(0, 1, 0x5d), 0x5},
-	{TAC_REG_SDW(0, 1, 0x5e), 0x6},
-	{TAC_REG_SDW(0, 1, 0x5f), 0x7},
-	{TAC_REG_SDW(0, 1, 0x60), 0x98},
-	{TAC_REG_SDW(0, 1, 0x61), 0x0},
-	{TAC_REG_SDW(0, 1, 0x62), 0x0},
-	{TAC_REG_SDW(0, 1, 0x63), 0x0},
-	{TAC_REG_SDW(0, 1, 0x64), 0x1},
-	{TAC_REG_SDW(0, 1, 0x65), 0x2},
-	{TAC_REG_SDW(0, 1, 0x66), 0x3},
-	{TAC_REG_SDW(0, 1, 0x67), 0x4},
-	{TAC_REG_SDW(0, 1, 0x68), 0x5},
-	{TAC_REG_SDW(0, 1, 0x69), 0x6},
-	{TAC_REG_SDW(0, 1, 0x6a), 0x7},
-	{TAC_REG_SDW(0, 1, 0x6b), 0x0},
-	{TAC_REG_SDW(0, 1, 0x6c), 0x0},
-	{TAC_REG_SDW(0, 1, 0x6d), 0x1},
-	{TAC_REG_SDW(0, 1, 0x6e), 0x2},
-	{TAC_REG_SDW(0, 1, 0x6f), 0x3},
-	{TAC_REG_SDW(0, 1, 0x70), 0x4},
-	{TAC_REG_SDW(0, 1, 0x71), 0x5},
-	{TAC_REG_SDW(0, 1, 0x72), 0x6},
-	{TAC_REG_SDW(0, 1, 0x73), 0x7},
+	/* Only mixer-controlled registers are listed here. */
+	{TAC_AMP_LVL_CFG0, 0x8},
+	{TAC_AMP_LVL_CFG1, 0x8},
 	/* SA */
 	{TAC_MUTE_REG(SA, FU21, LEFT), 0x1},
 	{TAC_MUTE_REG(SA, FU21, RIGHT), 0x1},
@@ -394,19 +167,13 @@ static const struct reg_default tac_reg_default[] = {
 	{TAC_VOLUME_REG(SA, FU21, RIGHT), 0x9c00},
 	{TAC_MUTE_REG(SA, FU23, LEFT), 0x1},
 	{TAC_MUTE_REG(SA, FU23, RIGHT), 0x1},
-	{TAC_GAIN_REG(SA, FU23, LEFT), 0x0},
-	{TAC_GAIN_REG(SA, FU23, RIGHT), 0x0},
 	/* SM */
 	{TAC_USAGE_REG(SM, IT11), 0x0},
 	{TAC_USAGE_REG(SM, OT113), 0x0},
 	{TAC_MUTE_REG(SM, FU113, LEFT), 0x1},
 	{TAC_MUTE_REG(SM, FU113, RIGHT), 0x1},
-	{TAC_GAIN_REG(SM, FU113, LEFT), 0x0},
-	{TAC_GAIN_REG(SM, FU113, RIGHT), 0x0},
 	{TAC_MUTE_REG(SM, FU11,  LEFT), 0x1},
 	{TAC_MUTE_REG(SM, FU11,  RIGHT), 0x1},
-	{TAC_GAIN_REG(SM, FU11,  LEFT), 0x0},
-	{TAC_GAIN_REG(SM, FU11,  RIGHT), 0x0},
 	{TAC_XU_BYPASS_REG(SM, XU12), 0x1},
 	{SDW_SDCA_CTL(TAC_FUNCTION_ID_SM, TAC_SDCA_ENT_CS113,
 		      TAC_SDCA_CTL_CS_SAMP_RATE_IDX, 0), 0x0},
@@ -581,6 +348,25 @@ static const struct regmap_config tac_regmap = {
 	.use_single_write = true,
 };
 
+/*
+ * Raw 8-bit regmap for ACPI init-table writes — bypasses MBQ sequencing.
+ *
+ * disable_locking is set intentionally: accesses are serialized by
+ * slave->sdw_dev_lock held by the SoundWire core around update_status()
+ * callbacks, so locking overhead is unnecessary.  As a side effect,
+ * disable_locking suppresses debugfs registration for this regmap, which
+ * is desirable since reads without MBQ sequencing would corrupt the high
+ * byte of any MBQ register.
+ */
+static const struct regmap_config tac_raw_regmap = {
+	.reg_bits = 32,
+	.val_bits = 8,
+	.max_register = 0x47FFFFFF,
+	.use_single_write = true,
+	.disable_locking = true,
+	.name = "raw",
+};
+
 /* Check if device has UAJ (Universal Audio Jack) support */
 static bool tac_has_uaj_support(struct tac5xx2_prv *tac_dev)
 {
@@ -1768,6 +1554,20 @@ static void tac_generate_fw_name(struct sdw_slave *slave, char *name, size_t siz
 			  part_id, bus->link_id, unique_id);
 }
 
+static void tac_sync_cache_from_raw_cache(struct tac5xx2_prv *tac_dev, unsigned int reg)
+{
+	unsigned int lo, hi = 0;
+
+	if (regmap_read(tac_dev->raw_regmap, reg, &lo))
+		return;
+
+	if (tac_sdca_mbq_size(tac_dev->dev, reg) > 1 &&
+	    regmap_read(tac_dev->raw_regmap, SDW_SDCA_MBQ_CTL(reg), &hi))
+		return;
+
+	regmap_write(tac_dev->regmap, reg, lo | (hi << 8));
+}
+
 static int tac_io_init(struct device *dev, struct sdw_slave *slave, bool first)
 {
 	struct tac5xx2_prv *tac_dev = dev_get_drvdata(dev);
@@ -1788,7 +1588,7 @@ static int tac_io_init(struct device *dev, struct sdw_slave *slave, bool first)
 	}
 
 	if (!tac_dev->rev_id) {
-		ret = regmap_read(tac_dev->regmap, TAC_REV_ID, &tac_dev->rev_id);
+		ret = regmap_read(tac_dev->raw_regmap, TAC_REV_ID, &tac_dev->rev_id);
 		if (ret) {
 			dev_err(tac_dev->dev, "failed to rev id, err=%d\n", ret);
 			goto io_init_err;
@@ -1805,7 +1605,7 @@ static int tac_io_init(struct device *dev, struct sdw_slave *slave, bool first)
 	}
 
 	if (tac_dev->sa_func_data) {
-		ret = sdca_regmap_write_init(dev, tac_dev->regmap,
+		ret = sdca_regmap_write_init(dev, tac_dev->raw_regmap,
 					     tac_dev->sa_func_data);
 		if (ret) {
 			dev_err(dev, "smartamp init table update failed\n");
@@ -1814,6 +1614,13 @@ static int tac_io_init(struct device *dev, struct sdw_slave *slave, bool first)
 		dev_dbg(dev, "smartamp init done\n");
 
 		if (first) {
+			/*
+			 * Align amp gain cache with init-table values so regcache_sync
+			 * does not overwrite them on first probe.
+			 */
+			tac_sync_cache_from_raw_cache(tac_dev, TAC_AMP_LVL_CFG0);
+			tac_sync_cache_from_raw_cache(tac_dev, TAC_AMP_LVL_CFG1);
+
 			ret = regmap_multi_reg_write(tac_dev->regmap, tac_spk_seq,
 						     ARRAY_SIZE(tac_spk_seq));
 			if (ret) {
@@ -1824,7 +1631,7 @@ static int tac_io_init(struct device *dev, struct sdw_slave *slave, bool first)
 	}
 
 	if (tac_dev->sm_func_data) {
-		ret = sdca_regmap_write_init(dev, tac_dev->regmap,
+		ret = sdca_regmap_write_init(dev, tac_dev->raw_regmap,
 					     tac_dev->sm_func_data);
 		if (ret) {
 			dev_err(dev, "smartmic init table update failed\n");
@@ -1834,7 +1641,7 @@ static int tac_io_init(struct device *dev, struct sdw_slave *slave, bool first)
 	}
 
 	if (tac_dev->uaj_func_data) {
-		ret = sdca_regmap_write_init(dev, tac_dev->regmap,
+		ret = sdca_regmap_write_init(dev, tac_dev->raw_regmap,
 					     tac_dev->uaj_func_data);
 		if (ret) {
 			dev_err(dev, "uaj init table update failed\n");
@@ -1854,7 +1661,7 @@ static int tac_io_init(struct device *dev, struct sdw_slave *slave, bool first)
 	}
 
 	if (tac_dev->hid_func_data) {
-		ret = sdca_regmap_write_init(dev, tac_dev->regmap,
+		ret = sdca_regmap_write_init(dev, tac_dev->raw_regmap,
 					     tac_dev->hid_func_data);
 		if (ret) {
 			dev_err(dev, "hid init table update failed\n");
@@ -1898,16 +1705,21 @@ static int tac_update_status(struct sdw_slave *slave,
 	pm_runtime_get_noresume(tac_dev->dev);
 
 	regcache_mark_dirty(tac_dev->regmap);
-	regcache_cache_only(tac_dev->regmap, false);
+
+	/* Keep MBQ regmap cached during io_init to avoid race with raw_regmap. */
+	regcache_cache_only(tac_dev->regmap, true);
 	ret = tac_io_init(&slave->dev, slave, first);
+	regcache_cache_only(tac_dev->regmap, false);
 	if (ret) {
 		dev_err(dev, "Device initialization failed: %d\n", ret);
 		goto err_out;
 	}
 
 	ret = regcache_sync(tac_dev->regmap);
-	if (ret)
-		dev_warn(dev, "Failed to sync regcache after init: %d\n", ret);
+	if (ret) {
+		dev_err(dev, "Failed to sync regcache after init: %d\n", ret);
+		goto err_out;
+	}
 
 	tac_dev->hw_init = true;
 	if (first)
@@ -2044,6 +1856,10 @@ static s32 tac_sdw_probe(struct sdw_slave *peripheral,
 	tac_dev->rev_id = 0x0;
 	dev_set_drvdata(dev, tac_dev);
 
+	tac_dev->raw_regmap = devm_regmap_init_sdw(peripheral, &tac_raw_regmap);
+	if (IS_ERR(tac_dev->raw_regmap))
+		return dev_err_probe(dev, PTR_ERR(tac_dev->raw_regmap),
+				     "Failed to init raw regmap");
 	regmap = devm_regmap_init_sdw_mbq_cfg(&peripheral->dev, peripheral,
 					      &tac_regmap, &tac_mbq_cfg);
 	if (IS_ERR(regmap))
@@ -2052,6 +1868,7 @@ static s32 tac_sdw_probe(struct sdw_slave *peripheral,
 
 	regcache_cache_only(regmap, true);
 	tac_dev->regmap = regmap;
+
 	tac_dev->jack_type = 0;
 	init_completion(&tac_dev->fw_caching_complete);
 
-- 
2.34.1

