Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797393348;
	b=P5LDZcANkYrea9zx64NZDhuPrBnfXvHeL7Mb1oDlt4M+BL2n+oP0eAhDuz3YNUduQ9eQ
	 JaOd1rgAhG+lcrkdtBPN/7qzciHS48+lk0sfLDZ0QM3l4XrbaDAfrenKhZt9gce8f5IDf
	 IThTAjG1jEj7y6KvGAitbI1yXCtUb7M9afbo1AKADGViaHFvFdqwnRouTN+tyyqIZ2JXa
	 Z2BTnv/p1be22Wi4r6EmHw1Ij2TLKIYKnw1+kSlKMT79WGCkHDyrc5VH2bBAi+5slDEvK
	 KpsvdDYGBy6kCZFk4D+0NFV4EpGgoXuNctP3WmfTuvIgnD+GqDOFkY3uwgzCKQQwpuQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797393348;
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
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=W7l8omskg/X+AsBgQ+A3P2bWuZwP10+s0uxr1+4b5ic=;
	b=snV7wJvtDBuELzpZpadiQIZA8UyTxMNrqdjsfG0bezE3kJ1+qe5lbKO/YIPhGMcaZ+qW
	 Rh4Enm22SkNSLJNDxqc/Y1MKds7zxSfF2XZf9KGXgDDuDR1DHX198wnwv61mhTHY7WlDi
	 KWHj0HS/D17kYUmTxLH/+Edt1/inba8c3hDUtSeVmjhuGfCeDkzuAvBap80cHdgYcQxMt
	 MKD0Mi8mxsBvkHYjRJdgOYnsP1FP+WcbCC8iZBTSJbFf+HQad+CqMH6Xjwli2L4Dvrh2c
	 xzMsmxbCHYx9mXUPqQXpazytbOFYJMBHm1JiS8SYcSK5FbRHd+dCXlmq5EzorPpRNow==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=EwNL5n+8;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=JBFPptjY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com [148.163.150.75])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCCFE606A31F;
	Wed, 16 Dec 2026 03:55:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCCFE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=EwNL5n+8;
	dkim=pass (1024-bit key, unprotected) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=JBFPptjY
Received: from pps.filterd (m0384305.ppops.net [127.0.0.1])
	by m0384305.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6BG1asWn1073817;
	Tue, 15 Dec 2026 21:55:28 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=proofpoint-05-2026; bh=W7l8omskg/X+A
	sBgQ+A3P2bWuZwP10+s0uxr1+4b5ic=; b=EwNL5n+8LJ/r17Xu5lwOj/vBGxn92
	RD+Widij/9sUnPVQxfZBOJlqQdET6XlmxIvHTThnD8UceJkpnM9VlHsZN4kAd4kE
	FdCtQnmlCLFmRe+80m3qUYtzepXl7kKmEHVfrbIlX2UmRU5L06PZTKBroCA4XGDl
	NFfX6it9v8O9dUiCxQYiLGkTL1qOjdw+B7xfM2H/qG8JPw5uISFWXhFh4IMkYfe5
	0QLdlt+L5BQl+byg97wPz4Xxrd0ZWVd6Yum7A9AuNYCCONHo8B40iBd37k1NIKyG
	x7SicMPpISNZ7OqEvk2hayooNbBC+a+/ID1lVDhSiNXhtI4toIpXMaUYA==
Received: from co1pr03cu002.outbound.protection.outlook.com (mail-westus2azon11010017.outbound.protection.outlook.com [52.101.46.17])
	by m0384305.ppops.net (PPS) with ESMTPS id 4jkgq38unx-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 21:55:28 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=BZKklY9mZR4u0n8+ePatt2Qh+RanzXFlTk11UvaVHUJC3FfozBYGWYa+usCRg3s7Kbx2ep9lA/RNfZUMntW2Y22KSToFim4ZRR1PJW4eNUv2Xfm/33mkr7hYUwc/vWRwoMIzTHmqd6cHIYi00wcBFR2MXs4Wjv4MBu5pZq+MpdzJ1wYrymSIQSpuR78XIGzB9MNJNyBZPozmKnH+k8kxa8GbNGpqEgRujD5U0bZ8kBRhMAGRodt+RMO7eHQE1uBcheu8OZwOzFcZtZiOnUx3OJlxtjp4Jgrhyk4mwB8BHg6RXnDfy+dC+y8b8fKwVMYQ1aUBwQ8Hn+SbqbZUD4M2Tg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=W7l8omskg/X+AsBgQ+A3P2bWuZwP10+s0uxr1+4b5ic=;
 b=GSn1AiQ0rX3ILVjG+2STMYTYIAQ7WZOdfs168GUqOtNB8LH2aRO7xkHw9WfnkpWwIYuhw10vVq1atlkRAJEJh2EtDW5SjtlKSsud086VnJn6sGCxxKC316BGxWtEz6r4FarHzRHzxYN5g1KzQWD9/JE3I/YoHFTWM6ZK7QOoFZMS/PDIowIETMtttp2BG+il00hUVFH3GX5cCiV2EpoWiXr+SfXKbQO1kZdT6WPRu7HTUAw7UlJTJ1HBAiD5dvidEBEr9U6lkbdL1fJdPNvEffqxSz44hECJmwcjgfYy90+ftLolqP0OisCvx5vWTdq7mdRveI8I+ecQ8GtgOvSpXw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.195) smtp.rcpttodomain=linux.dev smtp.mailfrom=ti.com; dmarc=pass
 (p=quarantine sp=none pct=100) action=none header.from=ti.com; dkim=none
 (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=W7l8omskg/X+AsBgQ+A3P2bWuZwP10+s0uxr1+4b5ic=;
 b=JBFPptjYRH6nTE++1K4UFSh+iT+hj7TKgWIgh5++RVGKzfgEDVQayJ7LBu3y4+j+ct7ohsOm+qtQfQUbCwToZ/uk1ux4qvLr0XLn8yKuePu00e+JqRB4mPl0D+AwIDqOa4wyyNeZxJXovuGW78+uZ9W0jA/CHwu3YI+mebtwWdo=
Received: from DS7PR05CA0059.namprd05.prod.outlook.com (2603:10b6:8:2f::32) by
 SJ0PR10MB4559.namprd10.prod.outlook.com (2603:10b6:a03:2d0::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.18; Wed, 16 Dec
 2026 03:55:25 +0000
Received: from CY7PEPF000000E8.namprd04.prod.outlook.com
 (2603:10b6:8:2f:cafe::7) by DS7PR05CA0059.outlook.office365.com
 (2603:10b6:8:2f::32) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.4 via Frontend Transport; Wed, 16
 Dec 2026 03:55:25 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.195) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.195; helo=lewvzet201.ext.ti.com; pr=C
Received: from lewvzet201.ext.ti.com (198.47.23.195) by
 CY7PEPF000000E8.mail.protection.outlook.com (10.167.247.164) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Wed, 16 Dec 2026 03:55:24 +0000
Received: from DLEE210.ent.ti.com (157.170.170.112) by lewvzet201.ext.ti.com
 (10.4.14.104) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 15 Dec
 2026 21:55:01 -0600
Received: from DLEE204.ent.ti.com (157.170.170.84) by DLEE210.ent.ti.com
 (157.170.170.112) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 15 Dec
 2026 21:55:01 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DLEE204.ent.ti.com
 (157.170.170.84) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Tue, 15 Dec 2026 21:55:01 -0600
Received: from LTPW0EX92E.dhcp.ti.com (ltpw0ex92e.dhcp.ti.com [10.82.26.37])
	by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BG3ssvm2794408;
	Tue, 15 Dec 2026 21:54:55 -0600
From: Niranjan H Y <niranjan.hy@ti.com>
To: <linux-sound@vger.kernel.org>
CC: <linux-kernel@vger.kernel.org>, <broonie@kernel.org>,
        <ckeepax@opensource.cirrus.com>, <lgirdwood@gmail.com>,
        <perex@perex.cz>, <tiwai@suse.com>, <cezary.rojewski@intel.com>,
        <peter.ujfalusi@linux.intel.com>, <yung-chuan.liao@linux.intel.com>,
        <kai.vehmanen@linux.intel.com>, <pierre-louis.bossart@linux.dev>,
        <baojun.xu@ti.com>, <shenghao-ding@ti.com>, <sandeepk@ti.com>,
        <v-hampiholi@ti.com>, Niranjan H Y <niranjan.hy@ti.com>
Subject: [PATCH v2] ASoC: sdca: enforce platform_max in sdca_asoc_q78_put_volsw
Date: Wed, 16 Dec 2026 09:24:50 +0530
Message-ID: <20261216035451.5149-1-niranjan.hy@ti.com>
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
X-MS-TrafficTypeDiagnostic: CY7PEPF000000E8:EE_|SJ0PR10MB4559:EE_
X-MS-Office365-Filtering-Correlation-Id: 53738f62-a4f4-40bd-da5f-08df5b286a1c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|1800799024|7416014|23010399003|376014|82310400026|18002099003|10067099003|56012099006|261102123227099003|261028144727099003|261022105027099003|261026121527099003|261026140227099003|261021121427099003|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	OZeUzPpmwwJeuInfrD/p1UhnE8qvtcPcPq3lSKe922248DeDoMIAlK7rSQi15hx2D88ZYSnVXK/XoNQqVvcJBrZLIUKCAHEhqIiOAzgdTtIP1BJYkZcW6mbbENvFbgfScJgUdLWO+4FKYkmTzUs0N2ee22+d/fgJBCOALFpI90xIfhr1s3443nC0UQ3Ek1/pXLUYRIJrMO+BIEgv9zATPlK1WvLFTglswuWbr0v4eSkFKVohmJF7egS+57ppSRReLwxtvUj1CucbDd01ZyS0GSRIbJtsTy2r4OQ0mceIZQ9hmiqOMVYpHBuG73VgKdzLhtKHBXDs0mA9xOQUgoEFvY0NG0lhogcZhTab1hqR9E2kEGluCpVLNIHNUdt4SiJqhL9cngoG8KIAmteBcqEAC2zv9lmX2rNnrhkX1AeDEJ3GEFfjiSrdeANFuBgu5RgzRFJAkdVFKrsAnQcpbvQXBwxKJYaIRdJX2audsVz+g0/cQjLmG8uAvL2SWVfG+ubUnhGqsgG/RRSpjYYDkxtW8cye1XowDml/RyObC52D44TIIdLahWPl30JTg+VF8ako45ydSs832ktm5NJMx4RhyrbLsa1/Z8saPntLi9cvzEsWrFn7OgWZMybu4rXtWbPl6P6alIPLn0Cu/OTQny7cvO+7fEdvUtRmLD6qgby7Sx3nNE2mC609ilKMymjzWM/w7K/Es0TW5rVjBYiINW6wgg==
X-Forefront-Antispam-Report:
	CIP:198.47.23.195;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet201.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(7416014)(23010399003)(376014)(82310400026)(18002099003)(10067099003)(56012099006)(261102123227099003)(261028144727099003)(261022105027099003)(261026121527099003)(261026140227099003)(261021121427099003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	+/dx8lwtXc4E9dvKxPrI1pvDhkIj3N9fN868dl6x1EGhcihDSjPySE10W8hydxltG9CZJSW3dwYZTPReBqzN8Jn0WigVeHqv4KWG7cGk8h5gGmFbEw7t0ifrgNGHO2HlJEEnTbpyv7OWRNp+kx9am+ONlBQVRhHKYaPH6tPS+iOsfU6RDP23rtK4GadjgL+sSGIdmP9AyIyUbVHnhy5BgPQbNduN/0VnIICg0KhhzCJ52UUZtWOr7etIucz0X0057ejZ3on8JWKIE3oOVyAdDl2vzpS8ozdgk1xK4c1oFGaYTa+KQ/uMhE7j+rxQtDDcw6tNik3eR2kEHM7a2f7NcD9b65nK30mzlh4j7x0tkDmqTx45YOD+gyKjuGjcySP3uAMBHXDAa5F/p17qlN8vLvnsZGvqe/MMhNVTVbh8aP17+GGPQZLRMn3bhFgzHsHP
X-Exchange-RoutingPolicyChecked:
	oY8r5HOAsHtXvST7pLfl7yc+DPHkQ5FHRQlKEVZnVQQypMC1LR7aWSjGm4HsmcVUQoW1/J6wKlkN83owr6IUfHnot1IIj7aee7CkQJdhdmz15bSjTxI65YbgcPIZvpfZI3QUSZVCeEZzNW4oJTKRKTSYE/1kJQSdUQZG3sk2dVJ8pTTq4Se0A/yQ6nWWcIn4cu52Se0xNOcNT427r9sVpNe8cPuKd007CH9RaBC6/yu1N8g6pHVsK46MNze7fvbqfojKFpZBidi07tQ12jTvunB3n7lGk3j0yVnQKGwSHPznXB/YTLau+WT+643Czpb1lQY68E+GvzuaiJqdjjPLCQ==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 03:55:24.6155
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 53738f62-a4f4-40bd-da5f-08df5b286a1c
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.195];Helo=[lewvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CY7PEPF000000E8.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR10MB4559
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAxNSBTYWx0ZWRfX6DaIZcon0YhB
 OTMu6Fb2+yQOM2tvoOeQw+pC2p++07Vl3fnMYxXkiuVHoPa0jPBvoKl+3Q7mNEq6V+sqrRcl/q/
 JtnCmolQSzTP11NDvIBCoFUT/M5RNKVR5pNkG+3rvcfVg8UVOPxnWDZ3puCcXp5Wxlw9Kn90bIm
 5LV5lDP+q1xt3ZsflZJGfRMGo0iaZ6IVWrHf0dgDLc4tYIjAPRrT739PTZch6yHTNy/6OiBbT//
 yHeoCY1dYUegrusP4x5uwv3q1DWir+MKxMMgEmmoX8mzlG08bsTwZwJ3gsfbahsksoQLh6T6lsr
 KxNlh4/xSfU0gMYh1Pqtp6GemehP1XDUgrWJzOkdkjiMmVrCvxjyv6QYk0ObT1MPIXQNAohAifg
 sLq2Egu9s/DqI49QsuxJPs0BvB3Wt61aAIuuYgxZZ/GvgdZ7yu5kwM8Stmn9QfU6huXrVXowSVi
 Hdodwht11QPRaCDMlBQ==
X-Proofpoint-ORIG-GUID: -uP6W9vWoMrR3jOL4Gew5yBL-iMuS1pk
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAxNSBTYWx0ZWRfX0Abf5MQLnEOe
 a4r3jMvTfc2CVESJx2CoovTR/k3UvAK6ymYF3gqGvyS+qXJvqxkJPkZylfiZUb5jHLqUjClGKJP
 NC4MtBL1bR8R7EC9j1fAKICMOfwyzkI=
X-Authority-Analysis: v=2.4 cv=eLaGH3p1 c=1 sm=1 tr=0 ts=6b220bb0 cx=c_pps
 a=y6Y39UqQ09MdvbCyrKLMTw==:117 a=f+v6EHfkeJbVwR46tk4DMg==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10
 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=taLDd7a_hP9WKsMzeGRc:22 a=sozttTNsAAAA:8 a=EqNg8X-nbYLZURpvRloA:9
X-Proofpoint-GUID: -uP6W9vWoMrR3jOL4Gew5yBL-iMuS1pk
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 suspectscore=0 clxscore=1015
 impostorscore=0 bulkscore=0 lowpriorityscore=0 spamscore=0 adultscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160015

sdca_asoc_q78_put_volsw() validates mixer writes against the
full hardware range (mc->max - mc->min) but never checks
mc->platform_max, so a machine-driver cap set via
snd_soc_limit_volume() can be bypassed if raw ioctl is used
skipping the .info callbacks. So add this check to return error.

Add the same guard that soc_mixer_valid_ctl() already applies in
snd_soc_put_volsw() - platform_max == 0 means not set, skip
the check so there is no behaviour change for controls that do not
use snd_soc_limit_volume().

The check is placed in sdca_asoc_q78_put_volsw() rather than
q78_write() so that validation is done on the long integer values
from ucontrol before they are narrowed to int. This also ensures
both channels of a stereo control are validated before either
register is written, avoiding a partial update if the second
channel is out of range.

Fixes: 501efdcb3b3a ("ASoC: SDCA: Pull the Q7.8 volume helpers out of soc-ops")
Signed-off-by: Niranjan H Y <niranjan.hy@ti.com>
---
changes since v1:
- moved the check to caller function sdca_asoc_q78_put_volsw
  and check both channel for stereo control.
- add Fixes tag
---
 sound/soc/sdca/sdca_asoc.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/sound/soc/sdca/sdca_asoc.c b/sound/soc/sdca/sdca_asoc.c
index 1e69156ed..20b3847c0 100644
--- a/sound/soc/sdca/sdca_asoc.c
+++ b/sound/soc/sdca/sdca_asoc.c
@@ -877,6 +877,14 @@ int sdca_asoc_q78_put_volsw(struct snd_kcontrol *kcontrol,
 	struct snd_soc_component *component = snd_kcontrol_chip(kcontrol);
 	int ret;
 
+	if (mc->platform_max) {
+		if (ucontrol->value.integer.value[0] > mc->platform_max)
+			return -EINVAL;
+		if (snd_soc_volsw_is_stereo(mc) &&
+		    ucontrol->value.integer.value[1] > mc->platform_max)
+			return -EINVAL;
+	}
+
 	ret = q78_write(component, mc, mc->reg, ucontrol->value.integer.value[0]);
 	if (ret < 0)
 		return ret;
-- 
2.34.1

