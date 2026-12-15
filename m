Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797347800;
	b=pUxnAlHHHs7xKQyi21b14KYDMHXtkfkU9heAQUhHyJVLucRNrn6JyZboFcky1oH5J6od
	 y2AFPCEVckifsF7zdyM3vWgHfYcz+ddja7rsPWFN33AHwKpqOmySZXC24Nt/DfBP7PrCe
	 MfXYUotjVXYsWyPtzqNvF4wUfjMlFqEyKnlXPXYhbptWPYQc6d/IMa6kX9v8DqTBHkaVN
	 1shNoWtAvHXFu02Yw82UawTVIfL7OjIUnwkc1pNbuzPryDKfc9WVtJ/usfXQ3SbshewXU
	 kNHMIOKRMZt3Z0ynWjMEIzT8cX2VPd1xFSwUc12esMh1qAhlzYWGcgXA4+NoBAveXrg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797347800;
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
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=u8/45Am/zZ2BTbNxKhSy6AY2CB8AZnhGlgQJ7azGOco=;
	b=NT/kbpE7thOi9/mzNpSG635/qOOLvVtQK+MXUrzUxzrya2c9yupHpiKeSBiNHxsm5KWy
	 UxqxjVkUST3eRnm7XpD5y98iSR/bxJV/dZfc85/6ZMNXx7N1m1s1b/9r5CKHLvfvIc7MT
	 BFkJg8epkchcW2Q2W8fJoEgckuAn2DESeCBukQnKBSmGP3Ut68GcOfz0S0BxRryZhW4zM
	 zZWFC0MRKudyZVrfkbDrMZsB8ttIfbCuzYTwheQfMs27TYowa7EUVk/fXogCW3NPpQQsG
	 61N3qT5Xpayo4LmHIyxpluAj6NEoR0o8tp+BLSZV93XV33vDTs2b+ntf6WAQn2+tJdw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=jyy4ht7s;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=AiYtbT9h;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com [148.163.154.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F694606A31D
	for <linux-sound@vger.kernel.org>; Tue, 15 Dec 2026 15:16:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F694606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=jyy4ht7s;
	dkim=pass (1024-bit key, unprotected) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=AiYtbT9h
Received: from pps.filterd (m0374955.ppops.net [127.0.0.1])
	by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD0YBW1543513;
	Tue, 15 Dec 2026 09:16:20 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=proofpoint-05-2026; bh=u8/45Am/zZ2BT
	bNxKhSy6AY2CB8AZnhGlgQJ7azGOco=; b=jyy4ht7sWXTOlLGrLL/ZOB0ilMsMw
	Tj34hVQKiq8uYgHlW/iD+/42frYbNIv93z/mliLbVLe/hoBvAwmaKu5HI2sdLW14
	3o+394FGMBY1i25ZVHZy9yMx4NLudCQj4NR6BFVUsSAIjfNUpHGWlYJg+p9bs5rv
	nL68VvqqaX8A9Y698HM04yN/VH87gpQuc2DpUC84JQa00yw3n2oxfXxWLK/D9oCc
	JDx6L2x+CCuOMwnf89AyBDbU7or3YQhthobEsRfxTwm0RYYwabPm08vLlvxQp3TT
	ipqYVjkygZfht1J+ABgLP4t/p1Hh5+2eV+jHSLTqJ+HxllWNzuOXUHCmA==
Received: from bl0pr03cu003.outbound.protection.outlook.com (mail-eastusazon11012033.outbound.protection.outlook.com [52.101.53.33])
	by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4jk1ebt9bd-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 09:16:20 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=TUs86E47QuX6gLAdfRObUC0Iku5BZVrIyMDCfZqnqHC7cnuvCMpkNKbRsdSs0Dj6lXG9rfcvVnJGFEGKqO3PDvsHQKQrKQDwoapwUg0ozIAKMa+ipWYo4B8qAnFEengR1R5Et4+4P8R/BpNHvqt89wTxigRBSAbx5jshv/l1f6sPwPDLsT70FSTSsblBx9O4wQCxwrSFb0z5wadFpL+llLoUL++ZoP4+5t+MVv7MxzbwcHigWrjKTGwiUrI4HqkA0pceCeiZanKfXEVnTJ662YE4n/elc1DGl9YBykipMOK3Dlu9vpkeaX3SAisaHpF5Y4lr9RoYiF5RFrMjd4ctRA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=u8/45Am/zZ2BTbNxKhSy6AY2CB8AZnhGlgQJ7azGOco=;
 b=TC1Kxh6j04eWNGhlLKWvW9wmZsx9T8PKQNdKznOxFDCmUPWgeB6fe7HE/V6Kf8HLbcH8Dzw1RRgzV8sdKRbQd7hmyDETYYKQdIXdz7anQoAIaLwlCnnAse7WJpjy2CuXC3cuyIw9CEnoMCfFCvOangj6/9SdKxRjCM/rgMV9YXrGFj/Rt+8EOOzCQ0S7ZS4VC4n3zwgjI5hAThA/VfyPXSSo+uH7cbfh9+9uFIepuKT14Z3JzhwgqwgnYSOAUQyswAQB22lCmLO7yMVMSoBgP0qcyfqtUzGcWtHjMC/tKBDB0IDS1+o66lECaKyoYAUx88/ieem7iwl7YQw/xX75GA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.195) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=ti.com;
 dmarc=pass (p=quarantine sp=none pct=100) action=none header.from=ti.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=u8/45Am/zZ2BTbNxKhSy6AY2CB8AZnhGlgQJ7azGOco=;
 b=AiYtbT9h48F7fh+3ucdt+SF5sc4gYxNf2Rd/4cf07oVv2ztno5YUP0czJBd0TlsNJPYyo1mKrkRTKQos834QTvS1Jn3af9IkEgqK8RJRZR689vCRNK+NQdawZVQ4vvOgILYzSzLoEgUalcNLXg2BEklwjKu3eMhEhiDSk6Sa6hk=
Received: from DS7PR03CA0176.namprd03.prod.outlook.com (2603:10b6:5:3b2::31)
 by SN4PR10MB5543.namprd10.prod.outlook.com (2603:10b6:806:1ea::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.17; Tue, 15 Dec
 2026 15:16:13 +0000
Received: from CY7PEPF000000F4.namprd05.prod.outlook.com
 (2603:10b6:5:3b2:cafe::63) by DS7PR03CA0176.outlook.office365.com
 (2603:10b6:5:3b2::31) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Tue,
 15 Dec 2026 15:16:13 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.195) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.195; helo=lewvzet201.ext.ti.com; pr=C
Received: from lewvzet201.ext.ti.com (198.47.23.195) by
 CY7PEPF000000F4.mail.protection.outlook.com (10.167.247.152) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 15 Dec 2026 15:16:12 +0000
Received: from DLEE210.ent.ti.com (157.170.170.112) by lewvzet201.ext.ti.com
 (10.4.14.104) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 15 Dec
 2026 09:15:31 -0600
Received: from DLEE201.ent.ti.com (157.170.170.76) by DLEE210.ent.ti.com
 (157.170.170.112) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 15 Dec
 2026 09:15:31 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DLEE201.ent.ti.com
 (157.170.170.76) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Tue, 15 Dec 2026 09:15:31 -0600
Received: from LT5CG31242FY.dhcp.ti.com ([10.250.161.197])
	by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BFFFSpr1701015;
	Tue, 15 Dec 2026 09:15:29 -0600
From: Shenghao Ding <shenghao-ding@ti.com>
To: <broonie@kernel.org>
CC: <tiwai@suse.de>, <13916275206@139.com>, <perex@perex.cz>,
        <lgirdwood@gmail.com>, <linux-sound@vger.kernel.org>,
        <baojun.xu@ti.com>, <k-lu@ti.com>,
        Shenghao Ding <shenghao-ding@ti.com>
Subject: [PATCH v1] ASoC: tas2781: Remove redundant ppc3_mapping_table
Date: Tue, 15 Dec 2026 23:15:23 +0800
Message-ID: <20261215151524.954-1-shenghao-ding@ti.com>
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
X-MS-TrafficTypeDiagnostic: CY7PEPF000000F4:EE_|SN4PR10MB5543:EE_
X-MS-Office365-Filtering-Correlation-Id: f5d1d22b-9446-4b5e-853f-08df5abe5b2d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|36860700016|23010399003|82310400026|1800799024|261021121427099003|261021123027099003|261009223027099003|261022105027099003|261022075727099003|18002099003|56012099006|261028144727099003|261102123227099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	EV3bnDhbMHk4i3ZibDDAOEDhO6J2PURqsxdSWOK5zqpmRKBz9tGObVVWLsf7RYngQILsowOMUdYez8w0XI6lE01Kdpq414jXNdnD+tE/07xlQ3XL1fFesqjs5sTVIYKqL3yjlHj6PiDvzIev5ALBY68760yVrsjzYBO+RGOTY4Jw0AAIbom2pX4OsqFufSQy5NiJPxLHyILGks2+72PC6NlpBOuOv2fMWb2X2awJove+zw/NsTMR673vL8RSF8QtKCQoukboj+gsfBov+TIw32gcC6DW+Yx/E+S5R9xjTwawT3ZLY/JE/yBwi5n0BIO4VX2EfPkV0G1dPLSe2OnvhSypahRbTooFgAkXW/o3Nq+47TdcPa3sDBuAmaqil4+cYgfMqfBfRUFs2gOb2rsPhAyYYrsrfUuGMa0fdzhPbgLsl8J8L4oNjVK3EYWeNEiYRamOe5f8ENO4aqHYVIG5QnKqBZ4d2qEK+y/wg1YyOu1TljfBZ5Q1wSIauDtbldzPCjKR8COUUv4CNQLAJItKN0VUvseA8J47ILkwH4Jz9XoJImiq0nnWhQ4UQxQ825f5hWw8mUkj5ws3Z4rfv0upEZY7GHcW0sKxH8Fv8Bn8szs7420GauSKMTBghycL5DEJI13Gg4sq0Cd7kWJ4r+ChY/wabwOsbn6aLYcI9sguZXeieU+3onMhbYiuhtLkGFmJACpeAXpuZ9shMPy/MIOZEA==
X-Forefront-Antispam-Report:
	CIP:198.47.23.195;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet201.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(36860700016)(23010399003)(82310400026)(1800799024)(261021121427099003)(261021123027099003)(261009223027099003)(261022105027099003)(261022075727099003)(18002099003)(56012099006)(261028144727099003)(261102123227099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	OVrjtPPAxDkPhNRM62ZDCOioY1pcweY1VwtBR0UJRPOyvZkky4aAQozTKMg9zGpVsvW5jL4shoYeQkQiW/QI7sd4VrQVfbnZVFbL2eb6dBSLN50UEWXowwxub2/tyU77jxwRHobnlTAh8if7pnOegETsW6IKr/dtR6mLGgY6rMmXJXG6hKzIiQXJHHr2SWFGjYIPwWoy0Kgw8LOXuVlpnLJuI1+icJrhZlqbfzwXVuduQyV6OQfStN0RzpclF5ilchMEclatwrejgOJQLkEUzmVI2ME7mP/D6gj8tKJHricP+IDrhDeDP2wRQZz7t7qw/QjkQdk6xpSsbHlMxZJpiFnNelAZAqg8aoEASjI5pVZJG133TILOhTT0Z8K2/VPc9ecNgrXmwtZ2Vw/nJl9sZJ7pVZEiAR7ZXSj7dCRwE2R5BMEGQR3ATFlDASIbaOOv
X-Exchange-RoutingPolicyChecked:
	YcwjLNADGvWPRe2Dif90OmJ1Xnw5T0as0RBuub6DGwzr+lRa/7tovV3KRfugw2hnaeqG4szmNlVFPVBJy0F0KvtFZ5gejugG0AfUwEFeYLoHXCU0yihbJhnLVt0cHImCsgKPMXj/rbjWobI51CEBtRd54OZTSuUaiphG0w+tNuxAp+hvQjIsXVTXK9hFPTOcoiGJ9Fynnu2DGXnLNcsyjZEPbVCTh5Ewj/C0E1UVVa6dF8W6sunvHvJ3SZ33BEV8dylBdJ9acuRqjpDvSWE0NSJWSmh8lEIo/U4bBhINnvGZAfeC0kb/Namrh1FUIyJ8SC2bdfSAt7Y/+YEphYqCeQ==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 15:16:12.9030
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: f5d1d22b-9446-4b5e-853f-08df5abe5b2d
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.195];Helo=[lewvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CY7PEPF000000F4.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN4PR10MB5543
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2MCBTYWx0ZWRfX87T2q9C9PeFB
 nRZKKjJG3aUIS0NedSClGSQD0e8eZ/dG9EUjmhyiLrEtSIgA/hsBpWr20vr9fl9Oqz4DFeGHuEB
 taTIzhO7VxDOM/rYGPYz8kEaJlYEDoo=
X-Authority-Analysis: v=2.4 cv=DfqCOftW c=1 sm=1 tr=0 ts=6b2159c4 cx=c_pps
 a=CgODY3tvNtn0KPtxrBvszw==:117 a=f+v6EHfkeJbVwR46tk4DMg==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10
 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=fPAWb5peG099m5CrUpKH:22 a=sozttTNsAAAA:8 a=e6AyQHOH7XVa9YXDk74A:9
X-Proofpoint-ORIG-GUID: pBkBTVz4QraSNJT8Ib2935b4PVxsPcKF
X-Proofpoint-GUID: pBkBTVz4QraSNJT8Ib2935b4PVxsPcKF
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2MCBTYWx0ZWRfX2C0PdNREVMZi
 ZAxx6ymlUCR1eAs0gaoHfCu1h6jaMcpPe0F9q2ojDIYrq+g7Aob/NJuMg77aSx1x3zPNqc687Y2
 JQSVK46LHYU0YeY20hd2cG3dUkh3tokkdCLvjf+CCgkGH3EQNa7xhItWFR3Ugfx0CNPaZ3P6UrS
 1QQfbrkQiseB1pCP3b+AwBtAdoE7ZQo8uTqr/tFBDZZPkAMrpv9+YYfHXMlZmt8DAbc2N0UvBBk
 70goLhrFZyqETBtoLZxTXVulJb8K+5vgFQDJxu6BBnkrLQD9CWt4BU3G9pAYz1eyZZS9DxRpQMD
 NxsYlBXSgtUG8zXobL0Gsi1WV9jVHC9Za3ocRcMK2CO4givJzbG0x2ADew3h3Q5ZanZJEnOuydA
 61Rp3UZ6EEilVRvOIlumZ9NoWXLr7D37xRAL6BJWpweTyAYi8k46t5GAq/wCqX6RoFYc6WT/3kj
 imN6GyMNPo+KFkY97yw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 bulkscore=0 adultscore=0 impostorscore=0 suspectscore=0
 clxscore=1015 phishscore=0 spamscore=0 priorityscore=1501 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150060

The ppc3_mapping_table duplicates the dev_idx mapping already provided
by ppc3_tas2781_mapping_table, so the branch selecting it for
PPC3_VERSION_BASE <= ppcver < PPC3_VERSION_TAS2781_BASIC_MIN is dead
weight. Drop the table and merge the range into the existing
ppc3_tas2781_mapping_table path.

No functional change intended.

Signed-off-by: Shenghao Ding <shenghao-ding@ti.com>
---
 sound/soc/codecs/tas2781-fmwlib.c | 21 +--------------------
 1 file changed, 1 insertion(+), 20 deletions(-)

diff --git a/sound/soc/codecs/tas2781-fmwlib.c b/sound/soc/codecs/tas2781-fmwlib.c
index ede0ecaed002..81a78581406e 100644
--- a/sound/soc/codecs/tas2781-fmwlib.c
+++ b/sound/soc/codecs/tas2781-fmwlib.c
@@ -138,22 +138,6 @@ static const struct blktyp_devidx_map ppc3_tas2781_mapping_table[] = {
 	{ POST_SOFTWARE_RESET_DEVICE_D, 0xC4 },
 };
 
-static const struct blktyp_devidx_map ppc3_mapping_table[] = {
-	{ MAIN_ALL_DEVICES_1X, 0x80 },
-	{ MAIN_DEVICE_A_1X, 0x81 },
-	{ COEFF_DEVICE_A_1X, 0xC1 },
-	{ PRE_DEVICE_A_1X, 0xC1 },
-	{ MAIN_DEVICE_B_1X, 0x82 },
-	{ COEFF_DEVICE_B_1X, 0xC2 },
-	{ PRE_DEVICE_B_1X, 0xC2 },
-	{ MAIN_DEVICE_C_1X, 0x83 },
-	{ COEFF_DEVICE_C_1X, 0xC3 },
-	{ PRE_DEVICE_C_1X, 0xC3 },
-	{ MAIN_DEVICE_D_1X, 0x84 },
-	{ COEFF_DEVICE_D_1X, 0xC4 },
-	{ PRE_DEVICE_D_1X, 0xC4 },
-};
-
 static const struct blktyp_devidx_map non_ppc3_mapping_table[] = {
 	{ MAIN_ALL_DEVICES, 0x80 },
 	{ MAIN_DEVICE_A, 0x81 },
@@ -434,12 +418,9 @@ static unsigned char map_dev_idx(struct tasdevice_fw *tas_fmw,
 	int i, n = ARRAY_SIZE(non_ppc3_mapping_table);
 	unsigned char dev_idx = 0;
 
-	if (fw_fixed_hdr->ppcver >= PPC3_VERSION_TAS2781_BASIC_MIN) {
+	if (fw_fixed_hdr->ppcver >= PPC3_VERSION_BASE) {
 		p = (struct blktyp_devidx_map *)ppc3_tas2781_mapping_table;
 		n = ARRAY_SIZE(ppc3_tas2781_mapping_table);
-	} else if (fw_fixed_hdr->ppcver >= PPC3_VERSION_BASE) {
-		p = (struct blktyp_devidx_map *)ppc3_mapping_table;
-		n = ARRAY_SIZE(ppc3_mapping_table);
 	}
 
 	for (i = 0; i < n; i++) {
-- 
2.55.0

