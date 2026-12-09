Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796806305;
	b=eyi6O5khnktB93Y4WJs5s2HMXbAXMmteK9tEDgRsR1NWZK6EVj2Zr5OOJ2qsk17s9IBz
	 b0B81DimJg6NSBJRiTx1O2BFZaNU/ZiDSNoWnX8M7lwuennV0unIYIgdINyDLsrCFmEOA
	 5AgW7ogC8l9NKnIj8ivnoqMtKeH5Cnux1dPR7bZngazSGjy2QsN0uJQoIRNGImg+44WPf
	 dd3CuWq47z8jvQEemPtwWaT0/Hie2+Pbj2j4nlvji6m4KU1FfEJ3XnTs4CRRDaaZnJP/I
	 EqB/iSw5fXHkvIIsHKPHdC71JC+dtDwUQFCKCn3kTbKwFnfun/IXgLH6rT5y7yV9cbQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796806305;
	h=DMARC-Filter:Received:DKIM-Signature:Received:DKIM-Signature:
	 Received:Received:X-MS-Exchange-Authentication-Results:Received-SPF:
	 Received:Received:Received:Received:Received:From:To:CC:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Type:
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
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Ulc9qtWnVJM0KJ6OnbjaIbVh3q2f/RdJNpacRCLZ1Zo=;
	b=x+ZSbMTLt5Nw9hwnD7LHgZ4SpoYtk7YSG2acvTvKBSlQ4Q5tANWB5AYGUCwlD7RtHyo2
	 kMSf9HDlzCI5QjGQpiik4eYtsbRa0VznnZY62Hb2KT8OLMY4qVF6iRAY2CCYqHCFQ7CLT
	 0/ylWUQTGa70/hhaYdiFG4NlmzcDwjsado1gpoZRwN08jIsmSWiqeeAzaiLh17CqIVWKu
	 2mFeJHpgT/rGa/4c3upyU60x9C91tvBSoI4YkWUuV9sTrkcHEQC/xTKGURr53m4YGJVNX
	 AwcIdMoNpu2/ZUsaQVi37IsN64EDfWTx7lTsRTxUSrRq98z46ZnkHUtKVO3kzNs9ViQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=ACwPctZ1;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=JCNNb0qT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com [148.163.150.75])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BB5F606A32D;
	Wed,  9 Dec 2026 08:51:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BB5F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=ACwPctZ1;
	dkim=pass (1024-bit key, unprotected) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=JCNNb0qT
Received: from pps.filterd (m0380145.ppops.net [127.0.0.1])
	by m0380145.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6B97ZPhf871513;
	Wed, 9 Dec 2026 02:48:44 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=proofpoint-05-2026; bh=Ulc9qtWnVJM0K
	J6OnbjaIbVh3q2f/RdJNpacRCLZ1Zo=; b=ACwPctZ1MV5TfVnVpo/KDtSUbJ2s0
	uF/ARFQQ6HK3JkLXh51wp8zHBxAsZteaTx26IOVzk89HJ6sT4Z4qai5O/cqb0aGU
	Ebd/PpThVuUZjUpYx7pghbAqOEGi1p04K4nEE5svkg3NSq2ETE9/gVrrcTar413V
	llD7Ugj8yQb0HQ2rtKicMCvt6C00AlBKd3Vw75dv1vcX4ia9UrSZAkH+xsPeqEQn
	ti9HIks3w4xx6so9T2Pdw86FxPWRoSD1iSjt5jTQ5QHSrdRBCJq26Sb2MqLBy1JG
	rMMg3ePXPjeJHAtfRzHg0G3NCcGBgwrs2Ljm3R3nvNJc9tn3dU/dP8kqg==
Received: from sn4pr2101cu001.outbound.protection.outlook.com (mail-southcentralusazon11012069.outbound.protection.outlook.com [40.93.195.69])
	by m0380145.ppops.net (PPS) with ESMTPS id 4jevvqhy6q-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 09 Dec 2026 02:48:44 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vkUPD8fL/R5mI68ukidEzoTsS6duWUmkAk7sWRqYNFTlVdRARhxUWZ+qoKimH3csVZQ/fL0aUDfEszzyt17xTJTVbJABs3LEw4mR/OBb76lzE4fvKobIHlu/YL9qfEI39BbdCHl7l5N59IQEtFltr3TEojFtJIaDD+Flr3C5Lv4t21k8czkQ9HwT8nSTODCO8ZI+jWjG7qKqCzMMuSezTUYlkBnYIf4c523hEQUV6GrolJA0aszs5hlitKUFinqhX25+Rv0B7DKEkJfUXpsVUNw56/S80OlMyLkZyURuZd/StCU0AX2nVmYOAX/4W0EAmAyH8+XIax8L8Jp423GQeA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Ulc9qtWnVJM0KJ6OnbjaIbVh3q2f/RdJNpacRCLZ1Zo=;
 b=VJE4bvJnGlEUUQWUE6s2P377313q9dG04c804wq8IOTh9suJFQcr4S91hqnnOEUcv9s3IA8lLtS3JDdyU5RdCN9HpPE7vau9g1cuxc9ebmQ3Rqf1Eprr2Ce+ToCKrZpfrGE22Ucon0ceOmC/MN04DQZ5M7ktYkWVFPYsE68976YEgoJR/cK/JcgkFM2Or2OtHhFsQwRmTokZEsJE+HdbBhoFdj3zDFzDFVsBJngqP5hVTilZE+YNDzIWJaZ+zZUkcQzDs6KfPssXrLkV3LWFjwqOz3UW2NfhXJ8jCcsZ40ly+iH0DBL9Okr4UE13ob5of0gEspIMx1IYefwPBkjMhA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.195) smtp.rcpttodomain=linux.dev smtp.mailfrom=ti.com; dmarc=pass
 (p=quarantine sp=none pct=100) action=none header.from=ti.com; dkim=none
 (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Ulc9qtWnVJM0KJ6OnbjaIbVh3q2f/RdJNpacRCLZ1Zo=;
 b=JCNNb0qTIceRnE4/OR3laGCd7MR2/0wU96cHjaQoySik6obHrFhjfKa3GOESCByOQfI85Qn0UXNiWwy3IUMOel05F6os+pqLMypjEiDbDaLRqTWdvoHCF/8WbGS32zrhqazUrxWsuvQVlmkm2QyWRGjJ6RiBE0cywQ6HPpm4m+0=
Received: from BYAPR05CA0007.namprd05.prod.outlook.com (2603:10b6:a03:74::44)
 by BN0PR10MB5159.namprd10.prod.outlook.com (2603:10b6:408:116::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 08:48:38 +0000
Received: from SJ5PEPF000001EC.namprd05.prod.outlook.com
 (2603:10b6:a03:74:cafe::a1) by BYAPR05CA0007.outlook.office365.com
 (2603:10b6:a03:74::44) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.0 via Frontend Transport; Wed, 9
 Dec 2026 08:48:37 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.195) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.195; helo=lewvzet201.ext.ti.com; pr=C
Received: from lewvzet201.ext.ti.com (198.47.23.195) by
 SJ5PEPF000001EC.mail.protection.outlook.com (10.167.242.200) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 08:48:36 +0000
Received: from DLEE209.ent.ti.com (157.170.170.98) by lewvzet201.ext.ti.com
 (10.4.14.104) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 9 Dec
 2026 02:48:12 -0600
Received: from DLEE201.ent.ti.com (157.170.170.76) by DLEE209.ent.ti.com
 (157.170.170.98) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 9 Dec
 2026 02:48:12 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DLEE201.ent.ti.com
 (157.170.170.76) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Wed, 9 Dec 2026 02:48:12 -0600
Received: from LTPW0EX92E.dhcp.ti.com (ltpw0ex92e.dhcp.ti.com [10.82.26.37])
	by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6B98m6Qd1992301;
	Wed, 9 Dec 2026 02:48:07 -0600
From: Niranjan H Y <niranjan.hy@ti.com>
To: <linux-sound@vger.kernel.org>
CC: <linux-kernel@vger.kernel.org>, <broonie@kernel.org>,
        <ckeepax@opensource.cirrus.com>, <lgirdwood@gmail.com>,
        <perex@perex.cz>, <tiwai@suse.com>, <cezary.rojewski@intel.com>,
        <peter.ujfalusi@linux.intel.com>, <yung-chuan.liao@linux.intel.com>,
        <kai.vehmanen@linux.intel.com>, <pierre-louis.bossart@linux.dev>,
        <baojun.xu@ti.com>, <shenghao-ding@ti.com>, <sandeepk@ti.com>,
        <v-hampiholi@ti.com>, Niranjan H Y <niranjan.hy@ti.com>
Subject: [PATCH v3] ASoC: tac5xx2-sdw: use raw regmap for ACPI init-table writes
Date: Wed, 9 Dec 2026 14:17:53 +0530
Message-ID: <20261209084753.2533-1-niranjan.hy@ti.com>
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
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ5PEPF000001EC:EE_|BN0PR10MB5159:EE_
X-MS-Office365-Filtering-Correlation-Id: fb5aaa21-f6ab-4a77-19b2-08df55d136f7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|36860700016|23010399003|1800799024|376014|7416014|6133799003|261009223027099003|3023799007|56012099006|18002099003|261102124527099003|10067099003|261102123227099003|261021121427099003|261028144727099003|261022075727099003|261022105027099003|261026140227099003|261022113327099003|261026121527099003|261021123027099003;
X-Microsoft-Antispam-Message-Info:
	9uHrxAsJAUOZ5YmpskVB9DT9xKhBFWjZB7USp3Isr38IiURdp0D4SpDSh2iu8zCk237vDEL+bQ05TC0/SKLGL/eUwKvvsVqTJ3HD34QAZFYXAbVQfBEC88wy+GMpUJ5dixeYs1LjFQbQqxhoK1ylsRzykCT/8Nb0eZOXRqAFdPSypIz1Yc9qCExJ45d8W/HE/jAHhrsgeEWFXRFoOEH16NCplUtfJqW1hNlmiSl0Hf4xiFl+b9sQuZrg505a5YGoqxIuqgIcasTr2WxTB+5fLHDcA18rxDjQYZWpAN454tq9Jq9bHadDlX9bMVX1DKbtp3BaL4TViszTdelalInrtx2/h3/YvvEfuO4HeqQMkjub/ZETWKplj8FNegJJQEgeYOOIK3sqAM+8WVbrSD+k4r6ik/eIZDpFDYDr4wLzYHgNTKrSB/qcI/hqSFyhlFiG0xF1qEGrwzwH1IMJh7aHUlkQQnCtgDydy5MPwHPOcdWFK4VfyXTfHfMr1ci2DQzzAM3zZlxwQM/nRLDbgQk9FpnEPLTOsvC6dIUgcfOK5+9ET6lFb10Y2waLH8C7zJ+wbWYN+Qix3rbfOJoWfmVbFRfz5/FAvdB5kLuBJSLocs+bHDSRTpoQQ4dRgI3ruhji7b0oDrEFtqPB0xTf4r3eOvyaX6jFWbxmBQ/jAtiBuHpYFRzgKVohZZgHDim57Pw7p3bEjvE6v+CQVPAWUsYDEQ==
X-Forefront-Antispam-Report:
	CIP:198.47.23.195;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet201.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(36860700016)(23010399003)(1800799024)(376014)(7416014)(6133799003)(261009223027099003)(3023799007)(56012099006)(18002099003)(261102124527099003)(10067099003)(261102123227099003)(261021121427099003)(261028144727099003)(261022075727099003)(261022105027099003)(261026140227099003)(261022113327099003)(261026121527099003)(261021123027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	8MylMs55G98z8HvMTa2tHyoDBmsjpkrhMN4FQKHmw4uz1exKyDuFkAaEZZQVVuxScgnM+esXiaPO6HDNj2yXSMvutUaAVAbU+Kk4PxvmgzLbnENmfYQY1L4m6KIq9G5Rdek2T02r1WrPRNQ3dTCol+GNU043dnFr27JnrKYQiH1ArbBBUobvXwAUoHBkMyqkGZ39Jg+Gei1MrX8sRf5RLhsadixzB5I+sUoxgEm8yGLmHx7jYQD4kwYV6KiOG/H6dmXGkO8pvnAiqYMohEaRE/tFcKO5G98WvOlmiQCXKKv+conKgRyW9PQTe6Y7ZLpuuGbOyAFD4clMSGYfaaPy7Muy9JpfWkIFFGIVos40QkLqEhni1jGNituyQoe0TKeHQpNpDfATpsPVmWGNAUKqmza9WMlpQd9Hhnm8h2ZEjJZ6jXC+2EaN8Meiq4+CbVa5
X-Exchange-RoutingPolicyChecked:
	RaxSPeedwjzmVrFfg4KBIO7qhHRQBB96a5f8YY+9ajL+d16VqIFNVs0Us0PSDh/J5D8S7zdfHMNSWfDL9AcBcfJ6KDj6IkMdzffcZ0DA+ZsPuxHXDGb/fbY0LXjP0VDqClJgn9wQkxbwdOtzYPutPGioOlpL8Ld/Zx1fRJNtaRAV17UvqkaZdy9uXDF9j2FAK4gmnaKoUZCSXnlDP95zOnlThdNs674/vzIjT1+p65qpLXrUgjhASKmhVZpMG0D9Yljglr7dG0dm+5Lt0NjzeEHiyPIDAZwa61STj6/OOWIDZWuKXrEZOqyc8ctzhQnASkm7qXVpDrQcF9/Uux/rgA==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 08:48:36.7195
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: fb5aaa21-f6ab-4a77-19b2-08df55d136f7
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.195];Helo=[lewvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	SJ5PEPF000001EC.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN0PR10MB5159
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzMSBTYWx0ZWRfXyFk5RIl0Z1yy
 +vsZD09oi7oKjlIo0tTzM4YLjO9MuW832DuZyPugK1N2DskkP3pvZvEhX+/0jklK1KM+7twBqV2
 ceRXCRNw+1liHhZBDM0iXzS5tO3IRqUAePIBf5Ql08KzsAkqqbCX9o3HEHqnrEYvL3Nqds4a3HP
 mbXbthyhSmmPq0zMo0RfzRSNnWyAMF7+UjEOd2Zhae2g+vdi/Zy86uaRpVCi1vjvA33T8WMpKVC
 QgTfE8MVXFo8jIpJOymDHR9fQGuxoZsNtJzfHapYxiJt7/jbPjsDr7LXDABqQmjz60GL16MYbHu
 LCBaNHJxkBfp28Crm6B0FjAk1QeR+BM0TKTbLR+JZd10X44C8iO6atGgGtaNn/+6g7YxaOlI6eF
 4riMrD6eiaMbMPcdkCPDbDR61R+fiG5bZVejzurmfFRR/smtvbRa6OG6rMfJRi6BJrNRJ5Ta6t8
 DOhCJGhw3Y088LzQsjg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzMSBTYWx0ZWRfX0knDKqcpSZiI
 SR5Z/oLsqUmdkovLRbLb1Uav3gHYNm4QX1//smxFE8/RcT+MzEHAxrkMIWMz5dcUoFUC5pr1hRz
 B1dFjSay2Vh62+jAZRS8z5DU9SJh8us=
X-Proofpoint-GUID: N1Ejf1ik7DMpxIhYov_ttGF-IUeuET7n
X-Authority-Analysis: v=2.4 cv=LusHWXdc c=1 sm=1 tr=0 ts=6b1915ec cx=c_pps
 a=LyZwXkN/zJaPlZXKe3eCLA==:117 a=f+v6EHfkeJbVwR46tk4DMg==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s63m1ICgrNkA:10 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=Z8NIEmU8O1QQgoT56wFK:22 a=gO1vWkAQAl3rybz1DQOp:22 a=sozttTNsAAAA:8
 a=Oky2-qioA4Tx0tgsukYA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: N1Ejf1ik7DMpxIhYov_ttGF-IUeuET7n
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 lowpriorityscore=0 clxscore=1015 spamscore=0
 suspectscore=0 impostorscore=0 malwarescore=0 bulkscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090031

The ACPI function init-table uses paired 8-bit entries: a write to
SDW_SDCA_MBQ_CTL(reg) for the high byte followed by a write to reg
for the low byte. Using the MBQ regmap for these writes corrupts the
high byte because the second (low-byte) entry triggers MBQ sequencing
which overwrites MBQ_CTL with (u8_val >> 8) = 0x00.

Add a raw 8-bit non-MBQ regmap with no cache for sdca_regmap_write_init().
The existing MBQ regmap continues to handle all driver register access.

Also reduce the reg_default list so that MBQ register cache doesn't
overwrite the values on top of init table with default values during
regcache sync.

Fixes: 38c89fededd5 ("ASoC: tac5xx2-sdw: add soundwire based codec driver")
Signed-off-by: Niranjan H Y <niranjan.hy@ti.com>
---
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
 sound/soc/codecs/tac5xx2-sdw.c | 279 ++++++---------------------------
 2 files changed, 46 insertions(+), 234 deletions(-)

diff --git a/sound/soc/codecs/Kconfig b/sound/soc/codecs/Kconfig
index bc3f6a51c..d05018de4 100644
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
index 6a658449d..6e268c3c2 100644
--- a/sound/soc/codecs/tac5xx2-sdw.c
+++ b/sound/soc/codecs/tac5xx2-sdw.c
@@ -143,6 +143,7 @@ struct tac5xx2_prv {
 	struct sdca_function_data *hid_func_data;
 	enum sdw_slave_status status;
 	struct regmap *regmap;
+	struct regmap *raw_regmap;
 	struct device *dev;
 	bool hw_init;
 	bool first_hw_init_done;
@@ -159,234 +160,8 @@ struct tac5xx2_prv {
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
+	{TAC_AMP_LVL_CFG0, 0x8},
+	{TAC_AMP_LVL_CFG1, 0x8},
 	/* SA */
 	{TAC_MUTE_REG(SA, FU21, LEFT), 0x1},
 	{TAC_MUTE_REG(SA, FU21, RIGHT), 0x1},
@@ -581,6 +356,25 @@ static const struct regmap_config tac_regmap = {
 	.use_single_write = true,
 };
 
+/*
+ * Raw 8-bit regmap for ACPI init-table writes — bypasses MBQ sequencing.
+ *
+ * disable_locking is set intentionally: this regmap is used exclusively
+ * during probe for sequential ACPI init-table writes and is never accessed
+ * concurrently, so locking overhead is unnecessary.  As a side effect,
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
@@ -1771,6 +1565,7 @@ static void tac_generate_fw_name(struct sdw_slave *slave, char *name, size_t siz
 static int tac_io_init(struct device *dev, struct sdw_slave *slave, bool first)
 {
 	struct tac5xx2_prv *tac_dev = dev_get_drvdata(dev);
+	unsigned int val;
 	u64 time;
 	int ret;
 
@@ -1788,7 +1583,7 @@ static int tac_io_init(struct device *dev, struct sdw_slave *slave, bool first)
 	}
 
 	if (!tac_dev->rev_id) {
-		ret = regmap_read(tac_dev->regmap, TAC_REV_ID, &tac_dev->rev_id);
+		ret = regmap_read(tac_dev->raw_regmap, TAC_REV_ID, &tac_dev->rev_id);
 		if (ret) {
 			dev_err(tac_dev->dev, "failed to rev id, err=%d\n", ret);
 			goto io_init_err;
@@ -1805,7 +1600,7 @@ static int tac_io_init(struct device *dev, struct sdw_slave *slave, bool first)
 	}
 
 	if (tac_dev->sa_func_data) {
-		ret = sdca_regmap_write_init(dev, tac_dev->regmap,
+		ret = sdca_regmap_write_init(dev, tac_dev->raw_regmap,
 					     tac_dev->sa_func_data);
 		if (ret) {
 			dev_err(dev, "smartamp init table update failed\n");
@@ -1813,6 +1608,15 @@ static int tac_io_init(struct device *dev, struct sdw_slave *slave, bool first)
 		}
 		dev_dbg(dev, "smartamp init done\n");
 
+		/*
+		 *Align amp gain cache with init-table values so regcache_sync
+		 * does not overwrite them.
+		 */
+		if (!regmap_read(tac_dev->raw_regmap, TAC_AMP_LVL_CFG0, &val))
+			regmap_write(tac_dev->regmap, TAC_AMP_LVL_CFG0, val);
+		if (!regmap_read(tac_dev->raw_regmap, TAC_AMP_LVL_CFG1, &val))
+			regmap_write(tac_dev->regmap, TAC_AMP_LVL_CFG1, val);
+
 		if (first) {
 			ret = regmap_multi_reg_write(tac_dev->regmap, tac_spk_seq,
 						     ARRAY_SIZE(tac_spk_seq));
@@ -1824,7 +1628,7 @@ static int tac_io_init(struct device *dev, struct sdw_slave *slave, bool first)
 	}
 
 	if (tac_dev->sm_func_data) {
-		ret = sdca_regmap_write_init(dev, tac_dev->regmap,
+		ret = sdca_regmap_write_init(dev, tac_dev->raw_regmap,
 					     tac_dev->sm_func_data);
 		if (ret) {
 			dev_err(dev, "smartmic init table update failed\n");
@@ -1834,7 +1638,7 @@ static int tac_io_init(struct device *dev, struct sdw_slave *slave, bool first)
 	}
 
 	if (tac_dev->uaj_func_data) {
-		ret = sdca_regmap_write_init(dev, tac_dev->regmap,
+		ret = sdca_regmap_write_init(dev, tac_dev->raw_regmap,
 					     tac_dev->uaj_func_data);
 		if (ret) {
 			dev_err(dev, "uaj init table update failed\n");
@@ -1854,7 +1658,7 @@ static int tac_io_init(struct device *dev, struct sdw_slave *slave, bool first)
 	}
 
 	if (tac_dev->hid_func_data) {
-		ret = sdca_regmap_write_init(dev, tac_dev->regmap,
+		ret = sdca_regmap_write_init(dev, tac_dev->raw_regmap,
 					     tac_dev->hid_func_data);
 		if (ret) {
 			dev_err(dev, "hid init table update failed\n");
@@ -1901,13 +1705,16 @@ static int tac_update_status(struct sdw_slave *slave,
 	pm_runtime_get_noresume(tac_dev->dev);
 
 	regcache_mark_dirty(tac_dev->regmap);
-	regcache_cache_only(tac_dev->regmap, false);
+
+	/* Keep MBQ regmap cached during io_init to avoid race with raw_regmap. */
+	regcache_cache_only(tac_dev->regmap, true);
 	ret = tac_io_init(&slave->dev, slave, first);
 	if (ret) {
 		dev_err(dev, "Device initialization failed: %d\n", ret);
 		goto err_out;
 	}
 
+	regcache_cache_only(tac_dev->regmap, false);
 	ret = regcache_sync(tac_dev->regmap);
 	if (ret)
 		dev_warn(dev, "Failed to sync regcache after init: %d\n", ret);
@@ -2044,6 +1851,10 @@ static s32 tac_sdw_probe(struct sdw_slave *peripheral,
 	tac_dev->rev_id = 0x0;
 	dev_set_drvdata(dev, tac_dev);
 
+	tac_dev->raw_regmap = devm_regmap_init_sdw(peripheral, &tac_raw_regmap);
+	if (IS_ERR(tac_dev->raw_regmap))
+		return dev_err_probe(dev, PTR_ERR(tac_dev->raw_regmap),
+				     "Failed to init raw regmap");
 	regmap = devm_regmap_init_sdw_mbq_cfg(&peripheral->dev, peripheral,
 					      &tac_regmap, &tac_mbq_cfg);
 	if (IS_ERR(regmap))
-- 
2.34.1

