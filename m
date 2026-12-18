Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797591565;
	b=SpuBXaQClcG5wsxOD0I56ADMVRzA6MOzxuilEVV8GSfCVbohY47ksVWFDR01Y/fERpvf
	 RzEAaaclZl6kC/GXmWE/YPyUpB1SAxgx1dS7wDSfo/i8s3b7DjS/Fv+AvDfqbzbS4RW3C
	 7wSxEwHp+VGezVejzX45CLeqDi3PsvVHbPW0Z/pKKDicEnOTVCzaJt7Aa5KWK+K7fjfQL
	 gOiDbsGSFS3qKYlIDGRlXtvfuKsZlX4S/HHALFSEfMxi8rsum4N0WIsKolyeRJzlKRDGd
	 awE/wY6OXWdMPbl4hOk56m8g8/mJQJoQ/x82195nwwdjen6E5YGsFIe1uu4ADKT0HZQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797591565;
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
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=mJ4dygFiXYPuD1CzMa+6TOsBXFm6lHlR5Cn2QS88Z9E=;
	b=mrfF6jWXOZsYBag0ec6LGEal9ibLpjhSjMaRvzkGDKV2xfg2jxsa1i5Y8JLOHweC3UNv
	 4/Lm7WG42T//MABxgmBgUZtRNRB0j9WJFkwQ7UgzJJevQXMjLEAD6S2ScG63wG7Ve56j3
	 gncXz1+KHm9Yyb5nLioOaV0RX5rDlntn9mY93AUlDs85zckkoDIFbUzBStMg9qnIvoulD
	 VZ35VgjSAa8Qnbvm0wO3Xpl8DefZJDO2kzHb8PEoMkJEPgAFeoacjZ78vCaWl19xntww8
	 Eu2TgrtzyRVEzqirR7cFM8sx/YQNp2gJbjg0ggq42FElWOTu1KT6/7spTJiR5uSEQiQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=nbUminXd;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=KC2MZNn8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com [148.163.154.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABFE1606A338;
	Fri, 18 Dec 2026 10:59:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABFE1606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=nbUminXd;
	dkim=pass (1024-bit key, unprotected) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=KC2MZNn8
Received: from pps.filterd (m0374956.ppops.net [127.0.0.1])
	by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7PjgE168441;
	Fri, 18 Dec 2026 04:59:06 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=proofpoint-05-2026; bh=mJ4dygFiXYPuD
	1CzMa+6TOsBXFm6lHlR5Cn2QS88Z9E=; b=nbUminXdV0wGoiGzZbaabne20MBS5
	XmCQgUpgdarURHlVi9uG98GxlvFw259+CHt6HPjBfxLMJlaTyw3/Qy+JQDbvFasY
	YbHXR29noeSBIeFHQR6p6Svr70hpFtSUcdSaLj3O77jMFAK/XsE9Siq0ayBFul+D
	gyFjrI+dcOrGEaoukDwO7XZN2OszL2wKml9f0ZEYRGTzRuv/1tlEDrEefuk+9iyz
	dB6f+mvv9jFO9nXNzz0Rge71hNcVT+otZNCNxEWct9CcKmG9f7H8pfr1IgcFu6Rg
	LOsLkroHOrj/KzIUYdUCLAqHpw9RNxNItS0A/+uSkFq4a6f0QkOE1QvMA==
Received: from ph8pr06cu001.outbound.protection.outlook.com (mail-westus3azon11012043.outbound.protection.outlook.com [40.107.209.43])
	by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4jmtrpjfsr-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 18 Dec 2026 04:59:06 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DjUM7KB68pOCYOdN02lzgXfTjqC9wX3VO1NbcM9jiufZ3kg9DLmBxpgh8xSLIWFaaQ+h6wQYWBVPCXntdiV+zUJm8SqMBT68r8yLe0f20FWK3cnuyFLYvm6EkbyHKnmQSiiC8LbuPm14Zc1mHYfawmTrG9l1taIDY0Hhu/q4E9pi2FYPUZq2ONLZlT53Fxw626cGk7zCWhzQ5K/2TvD4OFhe7I1d9ucfuQVKMN0yizVhA01WOPv6hUP/zHIs31TKbEkgqCItQ1EPgcUM+cAIG0eLim89yxfBDiiHzU2FgmJjuycftZ81PXlHB3ClEx5FOMoF2kJNMYVR4VqAOW3PqA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=mJ4dygFiXYPuD1CzMa+6TOsBXFm6lHlR5Cn2QS88Z9E=;
 b=RUDS/IA6D3oRwHjoAXStIMDODz6D4Sk8gIP09rRLy4G4G59SSYzQUnaIrommmPSg5oy528ooefnY12RIgZ3eusWMH224fTlJrCWFFGBossAuxwE7yx+ILuM0y4GCGnwRz8AuJ0grnwmM9M7ZKE9By2siN0n0zevTxcZy6TFRDaMx8/uCT8QvhsNGFXS4C3xD6VOJ+EdZYN4snFqGOzlmp9YQ/9gI5au6ubypXUcWTiIda4TuRKgSe48ES0Nxb0H5TxkXJPtR52kqGwgCgPiPI7thkuP6cVZdv/O6ywfzxv1h+oqif0n8QvVhedPTFktz0kw3p5GetOl1YKJ0WtCluw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.194) smtp.rcpttodomain=linux.dev smtp.mailfrom=ti.com; dmarc=pass
 (p=quarantine sp=none pct=100) action=none header.from=ti.com; dkim=none
 (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=mJ4dygFiXYPuD1CzMa+6TOsBXFm6lHlR5Cn2QS88Z9E=;
 b=KC2MZNn8mVZWkgqa6ab9ALZNJtNTI+DcKpByN6b1fKAcLGtYjAVb7XwHO6oseMrkYQW/o/mZhzwo+A+x7jU9REIWu1M+DMVccENWiWm+FpKCxqiN+GDS58EBw98dC9mw+HVpHDl0Hqh0vg7UAD1jxG32cwBbKIsWPao+HkOCndk=
Received: from BN1PR10CA0026.namprd10.prod.outlook.com (2603:10b6:408:e0::31)
 by PH7PR10MB6283.namprd10.prod.outlook.com (2603:10b6:510:1a9::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Fri, 18 Dec
 2026 10:59:03 +0000
Received: from BN3PEPF00022BD8.namprd03.prod.outlook.com
 (2603:10b6:408:e0:cafe::62) by BN1PR10CA0026.outlook.office365.com
 (2603:10b6:408:e0::31) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Fri,
 18 Dec 2026 10:59:02 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.194) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.194; helo=lewvzet200.ext.ti.com; pr=C
Received: from lewvzet200.ext.ti.com (198.47.23.194) by
 BN3PEPF00022BD8.mail.protection.outlook.com (10.167.248.104) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Fri, 18 Dec 2026 10:59:02 +0000
Received: from DLEE203.ent.ti.com (157.170.170.78) by lewvzet200.ext.ti.com
 (10.4.14.103) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Fri, 18 Dec
 2026 04:58:49 -0600
Received: from DLEE201.ent.ti.com (157.170.170.76) by DLEE203.ent.ti.com
 (157.170.170.78) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Fri, 18 Dec
 2026 04:58:49 -0600
Received: from lelvem-mr05.itg.ti.com (10.180.75.9) by DLEE201.ent.ti.com
 (157.170.170.76) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Fri, 18 Dec 2026 04:58:49 -0600
Received: from LTPW0EX92E.dhcp.ti.com (ltpw0ex92e.dhcp.ti.com [10.82.26.37])
	by lelvem-mr05.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BIAwgFA147472;
	Fri, 18 Dec 2026 04:58:43 -0600
From: Niranjan H Y <niranjan.hy@ti.com>
To: <linux-sound@vger.kernel.org>
CC: <linux-kernel@vger.kernel.org>, <broonie@kernel.org>,
        <ckeepax@opensource.cirrus.com>, <lgirdwood@gmail.com>,
        <perex@perex.cz>, <tiwai@suse.com>, <cezary.rojewski@intel.com>,
        <peter.ujfalusi@linux.intel.com>, <yung-chuan.liao@linux.intel.com>,
        <kai.vehmanen@linux.intel.com>, <pierre-louis.bossart@linux.dev>,
        <baojun.xu@ti.com>, <shenghao-ding@ti.com>, <sandeepk@ti.com>,
        <v-hampiholi@ti.com>, Niranjan H Y <niranjan.hy@ti.com>
Subject: [PATCH v1] ASoC: tac5xx2-sdw: fix vol down button detection
Date: Fri, 18 Dec 2026 16:28:33 +0530
Message-ID: <20261218105833.11325-1-niranjan.hy@ti.com>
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
X-MS-TrafficTypeDiagnostic: BN3PEPF00022BD8:EE_|PH7PR10MB6283:EE_
X-MS-Office365-Filtering-Correlation-Id: dfee3bae-9a0c-4126-60a8-08df5cf5ed5b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|36860700016|23010399003|82310400026|7416014|376014|56012099006|18002099003|261021121427099003|261021123027099003|261102123227099003|261009223027099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	vpx0JKFyqKn7n2nt1wp/VvIiXcJxf36B0iEuGF4cwDjGP0BoKZM4PkQ0g7IFcUpBy6Zk3pKFZgZjHsGww+BFbXAcYyQoCTmhZY/M4Qe5J0VPgggnlcPR/vfqjAlJD5NVobpas2olW/iCsOVvQoiMVy3E2tinLQdS+e8tIDp5xCW0xT+WYlQlSVfFisffn1qrRxoGrCYfkTEfTIxyxyhzTqj7qHWZ0ZY/tCRVcrfPcdQCbBE419xD1lFjDOuimMrnZ3C+6uohD/qDnuG5b0G9wHhLaG2nPP1ykb1/s3oSqVlUGXWKkYVLMVdimkJhd1HPcodZI/XmNog2JLhzpZ+/wD+JrgO8+8grOIdoLKQ8UyTZZgmfvgTVByUzZF8omjrh1eP/9ddI5R5zGq9PNbaSeCgNWfIb0I0Qgdeua3jixPxYY9bpT4QwXiOJ6P5h04BlzXjAvKXnMVi838TPFFwwbt+EfJHYbFYjUpEXGtV18bgxZBXJHa6s8xlcFpXuxEVkrD7due9MQtP3ZjuRFvJoEa6pE71KJIpUxC4sGSD6rL8BfJyu4D10WSuJAtZ3pMSYiBCJY0nge1X2CKZajQU4rASFQRCqhD/LPvgXGQHlxLmnbxtCMtnGZcvem/MlHxcyezOPITgMx9p71LS0xUWUz/o87i8EhcHRofeF3D15tGz+y8LPsdI/7AzURIbqaiG46bCOpWpCsCPc9IsR8DDDKw==
X-Forefront-Antispam-Report:
	CIP:198.47.23.194;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet200.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(1800799024)(36860700016)(23010399003)(82310400026)(7416014)(376014)(56012099006)(18002099003)(261021121427099003)(261021123027099003)(261102123227099003)(261009223027099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	Ux0+SA1BUL/J0JsJrz4HMeyauFXJEYfGq+dG/b0aupi/eC9lTbQwP7CsF8ZOlVsITZxsv2YudPK9bYYkByRu7EJkBwwEACkiBCRYP6j7JDLZTVHQY95COdTy3E69w8PrsI+XPZiE8O/2+KLsmzk+d7lPMQiIohLJE8wMbEcVpo7+uC+RFkVZiwB3+pn75mSQxxcLRaWFwmTd35KMZEVikwqG26p9zBbda0VwHV07mfQGt+Cbnn46AfsTQTce6Uw2xI5tqsBceqRsduh4iO/1x9xaIJi6EDdJBbPDQ5HaOtvfjtbo7lnXtWEjGxQh6CWLbjh7jRubM27FfBE5nIyld23rrhBsyZIX78SBro11XQ58zNA2+vrYZBtjVTp4qDQhARVDFe8cPQ7024X0yi3EZ/tKl1Cg3MkpKG2zbAjOTz2Q42eSyJtqJMvx1urGMvz6
X-Exchange-RoutingPolicyChecked:
	d487eQtCgxBVaxtFD8Ajqg+htQl/V6Ixi6cvk0+q57sN7VdnwPd5u0Hxq1+g0jNcLxuyNhf2qhTY0qWxmEIHBMU3pe7/OK2phoGLPAYIrHviZAQVf5Liu/0lC7JjA/ay1E1Mf/prJLjq26VcyzA5l/Cxmf9JmX8P+3mQ8lf+OGCxHWTlMnsztSS8WFLl78SKEzxCRJ9idoWfPHdZbQtlt6aNfb5NrGaTpsvD3EBrVzJYLM9maRVKYX2MCBnHjiE7k668Vb3tU2kyWkJS7NUmWygN8b96yEMVt2GLMNjiPYVJHAGJ35wvqeOTwZG5q0s1fL6cE5JBgD5jGZmMgtfuwA==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 10:59:02.7625
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: dfee3bae-9a0c-4126-60a8-08df5cf5ed5b
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.194];Helo=[lewvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BN3PEPF00022BD8.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR10MB6283
X-Authority-Analysis: v=2.4 cv=JNuuIMKb c=1 sm=1 tr=0 ts=6b2511fa cx=c_pps
 a=HCsVV3dTzGSkd59CkKbNuQ==:117 a=WotqVVQAdb04rnGuttW3Kw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10
 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=jwouBfj2j3NM8CExmVVE:22 a=sozttTNsAAAA:8 a=IVaP4zImtETE2MMpGG8A:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0MyBTYWx0ZWRfX2LM8ICJO1+ti
 CIy0XB3Cha691g1oC2njSPTwBdAR3EhiOtbzOoNHfVzR5e+mM935/Tf0NgeS91JSM5lXHq6Cb5d
 g4EIzIT+iAbBaNJjmEcKTHyL7jjKqv4=
X-Proofpoint-ORIG-GUID: Yx8V5ucIB2t2M59enJjZ0vcxI2ZIZZEk
X-Proofpoint-GUID: Yx8V5ucIB2t2M59enJjZ0vcxI2ZIZZEk
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0MyBTYWx0ZWRfX1uaWK6FPnPv0
 3w68u1j0/WiCCSgGy6nbEjS8kSPfrq+HPQ9CHznxJcT+cnatEml8og0LUIQ383jDsk6Yc/cOYi3
 4ZpKo8DnB6NF5fRKZ1znltP0kmkUin446IWnveOcywOgpckKheKw8ji1JiYivV0klpbk2ZOpP8p
 livErB8OJZzyRku6Vs2qzqksDkSKWWOkux9hej4KE3mSEqNQDb6iOvg/hedOoadjrrPhfKJ+kb6
 za04ca/bacDa+BHUKIrlUFQkQC2rnPbOtBuObjDFzYnnpIwHftnJWed0+yWHRo7CAJvK1YCyJ1g
 PicdBVjIH/U1ArLe79pe7DcVzFXD6oLmaF3uI9rgad3XiDsjE+WX3sZfX16bsKV5xEi+F8jag74
 Up5N71p1n2Ecz8psdSoTRRvStJYo40OkuO2z+Yfhw+1HggbB+rKEoyhbvxLr8mER/8vQ8YXD4SQ
 /GgKozKsZo3aK1UU5gg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 clxscore=1015 malwarescore=0 adultscore=0
 phishscore=0 lowpriorityscore=0 bulkscore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180043

The vol down button value was incorrectly set to 10 instead of 16.

Fixes: 38c89fededd5 ("ASoC: tac5xx2-sdw: add soundwire based codec driver")
Signed-off-by: Niranjan H Y <niranjan.hy@ti.com>
---
 sound/soc/codecs/tac5xx2-sdw.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/sound/soc/codecs/tac5xx2-sdw.c b/sound/soc/codecs/tac5xx2-sdw.c
index 6a658449d..26a7a0673 100644
--- a/sound/soc/codecs/tac5xx2-sdw.c
+++ b/sound/soc/codecs/tac5xx2-sdw.c
@@ -932,7 +932,7 @@ static int tac5xx2_sdca_btn_type(unsigned char *buffer, struct tac5xx2_prv *tac_
 	switch (*buffer) {
 	case 1: /* play pause */
 		return SND_JACK_BTN_0;
-	case 10: /* vol down */
+	case 16: /* vol down */
 		return SND_JACK_BTN_3;
 	case 8: /* vol up */
 		return SND_JACK_BTN_2;
-- 
2.34.1

