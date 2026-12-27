Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798358426;
	b=Ltc/0mvp/1sXWi40kUsEDqigzCCia4c4E4VTvkp1KNT9fzIdBPzE4V6YKCdunjUNuuur
	 EcieYQKwJPCWINJg1m24Pcrb3okxMmGTeYlAFIoM4iY+h11Bv7EZY0FipHKbe4zaUT+dr
	 flS2pE+OVS2sOjHjHSzB3tSa18QVvtJeanZ4Fw5a/8ZJwvXcYFaPwidxP9qLFde2Zjb/i
	 +cV8bDDxUxPyWS2/eSSfa32RHEZUIGFrwWomtWnitkDUd0AghhIjpWDvUtSN+wP3fw0NS
	 OaCMgTuvQfguNO9k6DAoP8a0DAUVqwPfZpZ04Rf9zF7ZFtZiWxbZv67ICjI9HfBME8g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798358426;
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
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=a3vT+7MMzN7Bd9SK8c9ZpXZ7OfE17m39/oZqiTXJqhk=;
	b=41i4eBerfkVH+THbvDknjmTOXieAOBRrIxh39dQBRr2r3oKUpiblCHeNMwHRXgL6/Y7J
	 gwQTMrfGUsVZeiau20TTcestcYU/QbP3KdILOlxTfQ0qSpqiDmab38Ng5D4diZO1vFZxs
	 UFJGgCByTgNWkT3XBOlEjKcVJ+rA1IEKEinOyomRYh6xsVJX3wrFDNvxTRoQoZ5rVGeix
	 s/P7DNa2mcZ+qTmkiGQMIZiwnDsD7A9+iDTkSIJsRVfNlMthlBAO9fsyULXtwhviaxB9O
	 thEXmLz/gFQQuSYKxjPPoB/Yw9cj8p3fEj4snWy5dcT/kfPOL6gfoM/9mTsSvSMw1Ww==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=YQPHizzh;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b="fWZKCR/L";
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com [148.163.154.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BDD4606A31A
	for <linux-sound@vger.kernel.org>; Sun, 27 Dec 2026 08:00:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BDD4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=YQPHizzh;
	dkim=pass (1024-bit key, unprotected) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=fWZKCR/L
Received: from pps.filterd (m0374956.ppops.net [127.0.0.1])
	by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BR7vh8C3528601;
	Sun, 27 Dec 2026 01:59:52 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=proofpoint-05-2026; bh=a3vT+7MMzN7Bd
	9SK8c9ZpXZ7OfE17m39/oZqiTXJqhk=; b=YQPHizzh6W4QTZHqWtbXKCvbDw3My
	AaBtmw64Do+a3ILwTa2Xlh79MqElytC6/ef6a2TsVGSodPSNJAeRm2SYNq9lm5Ci
	smRoxYRbgI6N3VoAe8INKwfGqHKUmWtg+vPs1739/haZCJZGgjt2jFMUjs7+Q4DD
	eMj2mbOGUv22gS/RpVgwS7bTvaRMDVL2zuJtZVM6s7rESVsUA9hzpNxVWfud3SsT
	cXp1eWnBG8L43NdaecBixuRSk2+Osk0qiw2qYJT07tF7g9OGGa22v70LQwEh65IA
	9zaW5+jCn5KUeu7ZzSqeW4ttPY157XA9KdUK+DZY3rGRPyXz/1LAxKzOg==
Received: from bn8pr05cu002.outbound.protection.outlook.com (mail-eastus2azon11011021.outbound.protection.outlook.com [52.101.57.21])
	by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4jtwksg4ur-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Sun, 27 Dec 2026 01:59:52 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=anSBdvS6yPsIjE6gpa8kldjH6FlO12/fPLzK/R+wZkLaSEdOq+r8jPHZ1FCZ+rfwmWPPzkRg37mNyu1msxmVJ4DdsrLWMbhd60oXpMGDQ2eTd7zSPmMvYESPxme6sNEUNrvcK3INxWvfd4gHiuIH0BjWEdefb/kVnflremRQ1VGFNp+a8OmMe84JdYYf11yzyJpnG9bLM38Cz9cgBwvKZZm/UKZGJiGue3sQ7ECK320M6cblQZwCE6RGzMVqCwNgBLKE6G0KxMXXrlx4bC1DvfuOnCrbCkeq9gqxix6ho7nF/mdWYkK+LbB4xFlz6J3BoqAru01vtbfhkoIp5jiSTQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=a3vT+7MMzN7Bd9SK8c9ZpXZ7OfE17m39/oZqiTXJqhk=;
 b=UuP8R0YSGLgF+9qDuJrXWb/Y9LDKg6iYwv6wVQOYYaS+VB3orWhvDY7dluAlmVcqBJPMKP8jcbdIMIDFus9B6O4EEHoeiBhMfnpEufUBifZXyYsvuBRlHNZDvMMe4jV8bqCZJO8ay8c/1zMRWHjmh1L9NAUeC4ajuuOnvhNyxFqn97FHlmrEO36QkQxskBvy7DvJgdpybUnf5SEGDwAeT1wf1mYDCZWijrf4gI7fvw6yxMHBISMO7YiJ/ubALBSblhrvjvwrtDLg/0pMPBKTUwgOKqjFxSS2bh37kMxyyRXD+h//Ww5+x4u/GXukCGWhJX+oKvNrRXl1IDUkBseygg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.194) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=ti.com;
 dmarc=pass (p=quarantine sp=none pct=100) action=none header.from=ti.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=a3vT+7MMzN7Bd9SK8c9ZpXZ7OfE17m39/oZqiTXJqhk=;
 b=fWZKCR/LBCqUU76aIkFtHYilUmGZhFzJm5fvPvq64zAV3p2z3JCwB0l6wvItdNTfg4Tdo+Ww7nwmNK+7fjcsHMxo9Jz1QyvMBZDXFsdDawcPq3zkKllEswtSnZq23/cwzrMcfJYOyfR8y9W0L3qV6NmUqURVFzrna5LYYIfsTfI=
Received: from PH7P220CA0001.NAMP220.PROD.OUTLOOK.COM (2603:10b6:510:326::35)
 by SJ2PR10MB7672.namprd10.prod.outlook.com (2603:10b6:a03:53e::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Sun, 27 Dec
 2026 07:59:49 +0000
Received: from SJ1PEPF000037A5.namprd04.prod.outlook.com
 (2603:10b6:510:326:cafe::42) by PH7P220CA0001.outlook.office365.com
 (2603:10b6:510:326::35) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.14 via Frontend Transport; Sun,
 27 Dec 2026 07:59:49 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.194) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.194; helo=lewvzet200.ext.ti.com; pr=C
Received: from lewvzet200.ext.ti.com (198.47.23.194) by
 SJ1PEPF000037A5.mail.protection.outlook.com (10.167.244.137) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.6 via Frontend Transport; Sun, 27 Dec 2026 07:59:49 +0000
Received: from DLEE213.ent.ti.com (157.170.170.116) by lewvzet200.ext.ti.com
 (10.4.14.103) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Sun, 27 Dec
 2026 01:59:35 -0600
Received: from DLEE205.ent.ti.com (157.170.170.85) by DLEE213.ent.ti.com
 (157.170.170.116) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Sun, 27 Dec
 2026 01:59:35 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DLEE205.ent.ti.com
 (157.170.170.85) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Sun, 27 Dec 2026 01:59:35 -0600
Received: from LT5CG31242FY.dhcp.ti.com ([10.250.163.69])
	by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BR7xWiJ3823458;
	Sun, 27 Dec 2026 01:59:32 -0600
From: Shenghao Ding <shenghao-ding@ti.com>
To: <broonie@kernel.org>
CC: <tiwai@suse.de>, <13916275206@139.com>, <perex@perex.cz>,
        <lgirdwood@gmail.com>, <linux-sound@vger.kernel.org>,
        <baojun.xu@ti.com>, <k-lu@ti.com>,
        Shenghao Ding <shenghao-ding@ti.com>
Subject: [PATCH v1] ASoC: tas2781: add ACPI ID TXNW8501 for TAS8501
Date: Sun, 27 Dec 2026 15:59:27 +0800
Message-ID: <20261227075928.2057-1-shenghao-ding@ti.com>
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
X-MS-TrafficTypeDiagnostic: SJ1PEPF000037A5:EE_|SJ2PR10MB7672:EE_
X-MS-Office365-Filtering-Correlation-Id: 9ccc3c74-c352-4ed8-c427-08df63ef6171
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|376014|23010399003|82310400026|261223233116899003|1800799024|18002099003|10067099003|261021121427099003|261102123227099003|261009223027099003|56012099006;
X-Microsoft-Antispam-Message-Info:
	dS/DF8cMifMsBW1eUkelG3BfOhlwxxUOFlopO/H3I8x9Avl2Gmd0NsKD/wxypGWVnlmCAQUfLmJ+PE9Jlm9DgnalGMCci9RA5dcb0EiMthTbrcBa+wksZs7vg/8ryKd3r3uyNrV/n0OiiG64PsCYwyhtKtSr4kzgFpzvEeQWNszf807VoEOF9omC4l1wi4LP19avFnaavxwydIQg9eICA25vmz6jKtoaQwxVd37Nppq28Cr3NhGaxq/b/7pYkFs4wRrA3KpDylv+kaCpZfUhRfRrn7b4vVIKReu3NssXIrFeEUq4f6UZZqH6pFHXxegYCejB+GDjnixZTQfIumFYAVfHnOngULGcnzSlRhOWw0qybCpmxt+9snFN2RJs3utEyPK5338/J5h5piDaHUkgGNMO3fTOgK//eiG7IEW6C4PTPn+hi8QgkGRaiZc2q+hz7Y6qS/t0kyPrRTgdPQeiCKtv9hEqX7zVTglEb4vQGaxOJi23FLczk3ADNe6mm29AxcCbjccPay2W8suW3AfT7IT/Es4GzTZmc5LRrubB9qWUzhZKswfcVl1sGWNhXgD7to1IOsgdv1+0f/ISu0a77Rm6KNbVQBBkpU0MLiHq04nWClIxwDwRi6K95qRsRK4lbhNXI2DKxuG4stLBs6RruQfPNjbb4XlSIAlTiUY1wHbQK+r/Scmw759Xbaw9U4ohmDllluMkWKS0NOkhO62d2g==
X-Forefront-Antispam-Report:
	CIP:198.47.23.194;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet200.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(376014)(23010399003)(82310400026)(261223233116899003)(1800799024)(18002099003)(10067099003)(261021121427099003)(261102123227099003)(261009223027099003)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	x7rQPUnFJK2Su13NtvGdFelhm7bP2a4kKGareqpWHXx7KO6DnN5ughlCnrYWM/qlw7nW9L8hWlGQF+aSmhhgBa4jAbsKIknfNTM6umQOf5gt6gFuBG51LClnPzvLAUoMkCVNnBP4e9aJo9YKmXoMO92SDjef0adXkdWkcnBFRrrQ3lCcTqcGQXc9etTdOYXpTIJZ565CwuwZpTAArsRaiRF7dRjRwmBEsOPgQvo8bOa751F+PVWSutPIrQ48WEtN9HqYHoCFlYGUtdx+k6pIzq31fmcvTxMW4LhGwzXMc8coe08FqA5XcgW6vNUaKgrGCdmXsJ24xQrV84Z/dkj6j/KJD5IldQW2DEVwJCpkrKYlg5nuVTASHE4pnnbOCNdxcO8diYJUUsWu7jdqUrGSQxkqFtcVVkeqLXA3wHB6Z8qAothN1dwMa/9EiB3Sgaie
X-Exchange-RoutingPolicyChecked:
	Crg7Rbps51olXhLP40zQEbNVS13rhV4HuHpg6AaYtmqXisezWKPhPLURLVddaZp45bfovbK52Kd/18CpGA4OjyFdbxWzQKcoZ5CsKH7Jd1K0Ue9a4VOIa+DbfSL/4getk7xo1MvLnXrB5Q+98S7NiIAnBT2dZ/Fd9srFyk2rnuWt/Grm1OAuEa08CORToQeL93c5bPGMe+MSs+L8wL/kkcgrzIiBrMN+1FocprXc3ZJGQ/ID6RYgcaXrs0SVrbsrwU3obbe6jZEEZtxBqxpi/zzqQXlUvtDrE1tPtuoTN/vtakDWOuc2+wTh7mKBYPKpmGQbnWGbzoc8R4bsH76X+A==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 27 Dec 2026 07:59:49.1722
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 9ccc3c74-c352-4ed8-c427-08df63ef6171
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.194];Helo=[lewvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	SJ1PEPF000037A5.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR10MB7672
X-Authority-Analysis: v=2.4 cv=P7KvFSAu c=1 sm=1 tr=0 ts=6b30c578 cx=c_pps
 a=UGDxSQ6JIm3CXF+tY3HRSA==:117 a=WotqVVQAdb04rnGuttW3Kw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10
 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=jwouBfj2j3NM8CExmVVE:22 a=sozttTNsAAAA:8 a=_Vt2ii2e84DD34nj3CkA:9
X-Proofpoint-ORIG-GUID: 8jLGBchfciw2AsTgfjuOfLp8uNWSdoEN
X-Proofpoint-GUID: 8jLGBchfciw2AsTgfjuOfLp8uNWSdoEN
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI3MDAzMSBTYWx0ZWRfX+E6c/gs1NgSy
 cJ6W90qa+t6DDrApxrwlaPlapWJwqiEEUyThkAIGy/3e9e63xxMf4YVfiTiGXlEaDw3Ok0kDY2v
 3kF08ZjWAgj0A+6FfY5mVIWkPhgsyybkL2xBQt9vXvwaiXtw6tk2Xh4b4Hg33Qrwt72t0MSjrV+
 rr5Z6yfBeAdYuDfuL0BMNF3GEECgeEUJ89pFwOs56hUF06YN9+iBhVYAzMctLFZP7LSLaxjkk0t
 rFaMtfz3crwRO+F2/qgLyTQMt2Ll2rCICJbzPrNb/b29Jdg/ClTtnRnxNEDZqrKZ1Y0aebOB5wt
 ECLgNiSrgKTsM3MsJIeVglXF7Qsnn3CmAr0jDNV/JMwVbKBvcD4nIKXTjx/8nKllWNFYTuZCw6o
 CFtMWNpS78wBLgGiRUYXcTanDMPdtVLKNRvBw8UV6GHUH4fFGVyCDHkRnP4jtyKYHRvHPqHIgEd
 j6JW5hPs+9ZJ19FP8zQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI3MDAzMSBTYWx0ZWRfX1B57PEwsCt55
 e0X/mmLTpsmw4HcL65giSQ9R3F09856wtRLyPB9VZPfucGNdyxpC4M4/SVtMIyxxTh+ovwliVwZ
 yAz26EOsYJ1/2FSYNl/qewRlozr6/XA=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-27_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 priorityscore=1501 phishscore=0 bulkscore=0
 clxscore=1015 lowpriorityscore=0 adultscore=0 spamscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612270031

Add the ACPI HID "TXNW8501" to tasdevice_acpi_match[] so that the
TAS8501 amplifier is bound and probed through the existing tas2781
I2C driver on ACPI-based platforms, reusing TAS8501's entry in
tasdevice_id[].

Signed-off-by: Shenghao Ding <shenghao-ding@ti.com>
---
 sound/soc/codecs/tas2781-i2c.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/sound/soc/codecs/tas2781-i2c.c b/sound/soc/codecs/tas2781-i2c.c
index 6b657815c5b1..059e63c7cdd3 100644
--- a/sound/soc/codecs/tas2781-i2c.c
+++ b/sound/soc/codecs/tas2781-i2c.c
@@ -2521,6 +2521,7 @@ static const struct acpi_device_id tasdevice_acpi_match[] = {
 	{ "TXNW5828", (kernel_ulong_t)&tasdevice_id[TAS5828] },
 	{ "TXNW5830", (kernel_ulong_t)&tasdevice_id[TAS5830] },
 	{ "TXNW5832", (kernel_ulong_t)&tasdevice_id[TAS5832] },
+	{ "TXNW8501", (kernel_ulong_t)&tasdevice_id[TAS8501] },
 	{},
 };
 
-- 
2.55.0

