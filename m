Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796734471;
	b=y9W5ZhEAY4fs7TNobxJucFmjHekb7acusvaEo5OCgnEH4BwslFe6NcQPROPAf07PXFAy
	 7yG4i0gr0vPFfjgH02O9NOLYNhvgODYkNRhcqxs+iO1T9FowNFIfmmpKsbkPtB3TIEqkM
	 bOkzFBV5KpCBiAJVmQJcJpegqunAcF+jKpbKx/yjJEcavKYY4G/+CI+DwUQOGXdhpiGGV
	 a2OND2PwcG1xThdF+59oBdLw1hgnhMv1FBhLBvHOpy3kVwQMt78S+QEu481n33v9ewwu1
	 h5VtCeGLBt8Es/PYa5LD/f3RUyu7FvN8Ugm107C6iERWssEqM2aiCgmTh0kzx4d+N3A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796734471;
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
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=2BT6q7qerMvs1O5hZaeuseDQAJaArY+0LlaHQT5oYm0=;
	b=brSImUABcKdFcVyLON+7EHsaRi1pl62VhjGhaDtlkjWiHlpeKzTRXG/rkGL/XbXSKkH/
	 k5pQe0iFDvgoiVC+oeS5+EW73rew6RGQ5CcrSEvZHim8bFxEfZ8brL8I/Jd7cwHbmobJI
	 0eTIT3jBeAk368lsu13iiR9Cz1E+RHentjLHO3WaZywURe/Husy9kwvm4U7iiSWiMCBFU
	 n66DHQKfQbDfewNRV2C+2ZZ0dsCoCM+94z7W965/kh/gP9uBe5EiTUTEgpoY7rVfbewwY
	 X+vr0LOXXiUs1fmtiwaiiFADsRSiXh7pTBalUOM/PdhsO/kco/yjigPewD0k+CxnzTw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=TIvAI1UP;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=oQwd4Xc6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com [148.163.154.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AFD8606A32D;
	Tue,  8 Dec 2026 12:54:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0AFD8606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=TIvAI1UP;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=oQwd4Xc6
Received: from pps.filterd (m0374955.ppops.net [127.0.0.1])
	by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8CQgI13141601;
	Tue, 8 Dec 2026 06:54:13 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=2BT6q7qerMvs1O5hZaeuseDQAJaArY+0LlaHQT5oY
	m0=; b=TIvAI1UP+aJpfHOOfpvT0WSf4csQmDMxAcMDEEY3LFxY3z6mXNmWhIkBf
	rxZvMYPscmF/KI+q+kEbZDQ7MkxTjKgD8VS4F1h8XAKJkLmL8sHkqCnItwKr8JTp
	BgR0pYF0crxL7EvGpttwfR4NH00ARMSB9VqHe61ZzD15AuY3KjtBEim72CDY7Pn1
	Msk19pKKtNDbgv0mkdGXnuA6Pc39do7y7QdRq4ZAAUmReMYO4WabUP9X684Sg2UK
	lzRWiD7rcuq1Bvk5nAowQeOtTsNATp46s83N/yLKZOJKfjTTduAOGM3H11jBYr3w
	G5wPMVqUWwgEkRLvQt/maNK9JX5XQ==
Received: from byapr05cu005.outbound.protection.outlook.com (mail-westusazon11010071.outbound.protection.outlook.com [52.101.85.71])
	by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4je6vnu4x5-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 06:54:13 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=TcQGGoR/9QKMYekLru5EnUirhQBTcI6fekKJj/92j3kGFirP3nwQT1AAp1aoULKlvHpZblFuUbb83VCd9guij76535Y2LhrrXGbnTsE5XGfmpvc8escBLHdeYWNh3f27eqtivq6gkjK9ZiE7P9271ZD9LwLQSfm8OnJnnrftUGTJv9gxd63RGJGTFnUBSuymW3KkLRgfFhucURJgke4uAADjTFJgOQdjJ+TUGxRqXKR7iNQU7wrlCzr2Q/H871RYmLcmAZtHwTVPCUy3aDpwl8gu3/svLIfyR1+6Yw/2O07lOngz+TTlxTeQsYN0S8f06po/MECQ0N8OZKgwSukG7w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2BT6q7qerMvs1O5hZaeuseDQAJaArY+0LlaHQT5oYm0=;
 b=q07mkGQIDDcA7pVBtgaGzCsT1aBFWh8FCJtdjewM2uWlBGj3v1JygJFXxJarAYL8DZproLIhX6M6HLeI4SbMQitoQjqHAMIH0R+lIuVRDKNpoNMctU/UN0qQd+Mig2u6SLply2Une24xejJC8Qgl49dCEGPeYL4exXKkMVTtuAEPNEVSFI+YLT3UfcOdnvKJPfMXdVoqG5KNZWf4yHxyhqgUzIjdp4g1D6f1cjrxV2+63Z85gmKSNVyHoIX8QE0DIXWCDY8rvWkRbjm3XtCA15XrcCZtXloMWTMoKtzdocbiw1hCLm81tv8CGD+WFsPbFuAugduOmQrtcq3UZDynug==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.195) smtp.rcpttodomain=linux.dev smtp.mailfrom=ti.com; dmarc=pass
 (p=quarantine sp=none pct=100) action=none header.from=ti.com; dkim=none
 (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=2BT6q7qerMvs1O5hZaeuseDQAJaArY+0LlaHQT5oYm0=;
 b=oQwd4Xc6H81WkAOSS0Hf4xCje3eBzd+M+Gpugesz/jXFvHjrZlKF7/FFS8FcW96B8jrqIN85NLFvATeru8NRpEbAqUTp0MPhnOo0a6K3XPZcqrzUuvLsX3xI0277g9E525l5qIpHMYYLyvee08EGbT02FBWGokIe8uQgnKHCaHM=
Received: from CY5PR19CA0047.namprd19.prod.outlook.com (2603:10b6:930:1a::6)
 by DS6PR10MB997849.namprd10.prod.outlook.com (2603:10b6:8:464::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 12:54:11 +0000
Received: from EA8PEPF00000009.namprd05.prod.outlook.com
 (2603:10b6:930:1a:cafe::76) by CY5PR19CA0047.outlook.office365.com
 (2603:10b6:930:1a::6) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Tue, 8
 Dec 2026 12:54:10 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.195) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.195; helo=lewvzet201.ext.ti.com; pr=C
Received: from lewvzet201.ext.ti.com (198.47.23.195) by
 EA8PEPF00000009.mail.protection.outlook.com (10.167.249.232) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Tue, 8 Dec 2026 12:54:09 +0000
Received: from DLEE213.ent.ti.com (157.170.170.116) by lewvzet201.ext.ti.com
 (10.4.14.104) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 8 Dec
 2026 06:53:45 -0600
Received: from DLEE215.ent.ti.com (157.170.170.118) by DLEE213.ent.ti.com
 (157.170.170.116) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 8 Dec
 2026 06:53:44 -0600
Received: from lelvem-mr05.itg.ti.com (10.180.75.9) by DLEE215.ent.ti.com
 (157.170.170.118) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Tue, 8 Dec 2026 06:53:44 -0600
Received: from LTPW0EX92E.dhcp.ti.com (ltpw0ex92e.dhcp.ti.com [10.82.26.37])
	by lelvem-mr05.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6B8CrWpr1151585;
	Tue, 8 Dec 2026 06:53:39 -0600
From: Niranjan H Y <niranjan.hy@ti.com>
To: <linux-sound@vger.kernel.org>
CC: <linux-kernel@vger.kernel.org>, <broonie@kernel.org>,
        <ckeepax@opensource.cirrus.com>, <lgirdwood@gmail.com>,
        <perex@perex.cz>, <tiwai@suse.com>, <cezary.rojewski@intel.com>,
        <peter.ujfalusi@linux.intel.com>, <yung-chuan.liao@linux.intel.com>,
        <kai.vehmanen@linux.intel.com>, <pierre-louis.bossart@linux.dev>,
        <baojun.xu@ti.com>, <shenghao-ding@ti.com>, <sandeepk@ti.com>,
        <v-hampiholi@ti.com>, Niranjan H Y <niranjan.hy@ti.com>
Subject: [PATCH v2 2/2] ASoC: tac5xx2-sdw: use raw regmap for ACPI init-table writes
Date: Tue, 8 Dec 2026 18:23:16 +0530
Message-ID: <20261208125316.1322-2-niranjan.hy@ti.com>
X-Mailer: git-send-email 2.33.0.windows.2
In-Reply-To: <20261208125316.1322-1-niranjan.hy@ti.com>
References: <20261208125316.1322-1-niranjan.hy@ti.com>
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
X-MS-TrafficTypeDiagnostic: EA8PEPF00000009:EE_|DS6PR10MB997849:EE_
X-MS-Office365-Filtering-Correlation-Id: 5928938b-047e-4f1a-b558-08df552a5a33
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|36860700016|82310400026|23010399003|7416014|376014|22082099003|18002099003|10067099003|261102124527099003|56012099006|261102123227099003|261022105027099003|261026140227099003|261028144727099003|261026121527099003|261022075727099003|261021121427099003|261021123027099003|261009223027099003|6133799003;
X-Microsoft-Antispam-Message-Info:
	9YPuzzm+moSrSnGDrW8/4D58CYbKMZaBPb2X7/+MrTT6nWoqtnuNdEVlHV93JXvCAPWHg+uYRyJ9GqrxNeJsRN/lJW23iefXp7jxc/yaODRjn+MQ297Ok/ZCbbP91eCDzcW5nLS9sNPKqQ+t+siqh/PaZKsBDqWcTgqGCOlEpAnD6tUGrVHNHOQoq/K+dlqt/vdopEOKKnl6dQLMGYGJqe/Mfl4y+UxLGdj/NjHqaUZn7mHWNztdkqLzxp4H3Lin26FLsjP+ivYDJ58dKWGjU79+xWG9yuVvD2ZA6QPNxBJEBVp9OpuBGprhkkJOfaiIPogKTbTZXoeK+leQCw6xYtMVss0s05qINLv686w5Hf1woj8Kp5y/46E+up+GeCg+RUN/U5S5JDa4IW2Oa2R9f9Df5AYcZsKIzKpNNMjQtF6Su7Wuu898Q84IlPWh34iCUcXr0ky8LNwak23sBcjjzW9r6ydAaSF4S1dHjXU9DcUoiOd5DwF2pVyzI3rUSCFr0pdJa7boEXDE0qUSQlHLjbvGLXCbU+Bfuu5kAv1GVcj6/k0NjHX55Q8mel7zCMQImn/pFiuqD7dEIqKrNACotcVlre0DKUSqxS8zR26VE9B9V76fe9zYKCEaKm3z27pm5GiExSaalTe7OI/QO4C0DNhtFSg5Dvpk+/99Rsktll72jSlgDxu6diX6dXORTjTESu+grrfho0RQuUW84HZciw==
X-Forefront-Antispam-Report:
	CIP:198.47.23.195;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet201.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(1800799024)(36860700016)(82310400026)(23010399003)(7416014)(376014)(22082099003)(18002099003)(10067099003)(261102124527099003)(56012099006)(261102123227099003)(261022105027099003)(261026140227099003)(261028144727099003)(261026121527099003)(261022075727099003)(261021121427099003)(261021123027099003)(261009223027099003)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	uCt1ADl7zNYCjrY3sSrukD4piwNOxOZY6+DcfWnA3//BBILDp48radi9zrLVe1++rN/vi9igqZWXLTRJ4XsZeW+ZTLLoM6+xkd9YoF8XLc1XH0kuPSli5ONfnWQmzGeNp12oGUi60flMXem4+JUltDEchTw5cUiNRi3SMNtRLJfy92WBNSTaaD0vNlFURRVW8PTCKLmld8hJwKeTkizidwcjm2bW2y6jdH2q/yQyUszUJpcx+MHjHPcOPP16C3AUj7tvdRwlrj0LJd5XEaufUqlhkrC3e/ZFHYHLPxIrAPBCYa+TKYH/MUIoHsWOGTWqALkmPRXNEdPlS0WiqzaTkI+qRo/Ww+NA5IztbmNA8WN0h21j8IfxISd9tQJ7oR98lw9KcuP4Zk0jdVS+ML28qxR67DMZnEwuaPmwvNL5DDlMT4dPyuoAN9lC/F7L+rNB
X-Exchange-RoutingPolicyChecked:
	mpAPlnazOqjHsEfjRG2ycrWXgk81HDVg41PggwAFC6E8EV2U5n5s3iuSsHMl8u4zhxcQkbgRmN1U80h4C4pj3ts9SOC8DyeOTUGdB3N2NhRHMqFk3ZG178iuMftA+4DksviBOP7IkiOeTgV14+VM8bXc0Yu3YJLdSGf2Jxi2HPGkFct2/hB4kHCOGKDr8SusHFwJTvH36kahN71cgNJkOC2OHzr4QyKvKQJt9iWgHFUPE85TF+ZVf6s9oE+DWT3x+ZZ4FvC/PktCSe3dJzrknAensYNmG4DzjX3AGxvWjCEoT1F/ZYktBNyJps6Rk7Nm9C7SZsi8FRPCqt6cBrA8Yg==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 12:54:09.8926
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 5928938b-047e-4f1a-b558-08df552a5a33
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.195];Helo=[lewvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	EA8PEPF00000009.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS6PR10MB997849
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA0NCBTYWx0ZWRfX2RT9HkJ++NUc
 ncQld6FJfa6axFG1v70N1uOioKwkgvbHz1V3rIt0+IzvCLv5cd4ovsGYTYyZfnNm/HxLI4PlTtr
 JDboDyjcyrENxToBCc+gSlHBZdHASOo=
X-Proofpoint-ORIG-GUID: Z4LH3NuuTRrb0QPtZC8FDjArVxHA78Hv
X-Authority-Analysis: v=2.4 cv=a4ClZkSF c=1 sm=1 tr=0 ts=6b17fdf5 cx=c_pps
 a=OGRNNHJcR/XwrOfql3gobQ==:117 a=f+v6EHfkeJbVwR46tk4DMg==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s63m1ICgrNkA:10 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=Z8NIEmU8O1QQgoT56wFK:22 a=fPAWb5peG099m5CrUpKH:22 a=sozttTNsAAAA:8
 a=6Y11bQI1HOVW0CEUHCkA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA0NCBTYWx0ZWRfX04JR0y9nIdml
 Bjhc+TKI3lLe6mG1eidnuMJY3IKQIRN+fTDowVjnuZlAUu6Kl8bsw5fE7Lx8x1Vhnp/SDuGymXE
 kI+6PhFkyuW40CGD2WqT2nlbQ8VYgaL8f6pIPODuXRyvQwbIHZ4zWO0N9cHA8jiunoBJXFRwiTE
 h0yurTBpQHhWA2QeF6JPnoXsiZvQ0cUoMfxF3AMoYWLbRz5Kx/tJJW+M8sjXpd01IsAZxJue50c
 84xd33VYKU985bYKXyWjMXcCnvRmOwzqMAnwwxqVplh3ut22wtIHNitOf4fpkcMsrog1c7nTP7y
 M8J5GfonbWlPEjfuErM6zcP4j9ib4rQZoBBCeFnGo1+IzGkogJ90ko1rt2kQUUFmduoC581BQhB
 UZq6tBRlP8DvwhgGlOpVhkSkOmq9DuUR4rZjM7dYhiNXnoB9Tazl7h0IILKeo7Nc3YNHU6m9w0Q
 b8SIO08RBkmKpNLNq1A==
X-Proofpoint-GUID: Z4LH3NuuTRrb0QPtZC8FDjArVxHA78Hv
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-08_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 malwarescore=0 impostorscore=0 clxscore=1015 priorityscore=1501
 adultscore=0 bulkscore=0 spamscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080044

The ACPI function init-table uses paired 8-bit entries: a write to
SDW_SDCA_MBQ_CTL(reg) for the high byte followed by a write to reg
for the low byte. Using the MBQ regmap for these writes corrupts the
high byte because the second (low-byte) entry triggers MBQ sequencing
which overwrites MBQ_CTL with (u8_val >> 8) = 0x00.

Add a raw 8-bit non-MBQ regmap with no cache for sdca_regmap_write_init().
The existing MBQ regmap continues to handle all driver register access.

Fixes: 38c89fededd5 ("ASoC: tac5xx2-sdw: add soundwire based codec driver")
Signed-off-by: Niranjan H Y <niranjan.hy@ti.com>
---
Changes since v1:
- This is newly added based on the AI review comment to handle the
  initialisation table correctly
---
 sound/soc/codecs/tac5xx2-sdw.c | 24 ++++++++++++++++++++----
 1 file changed, 20 insertions(+), 4 deletions(-)

diff --git a/sound/soc/codecs/tac5xx2-sdw.c b/sound/soc/codecs/tac5xx2-sdw.c
index 6a658449d..66eb14ebe 100644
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
@@ -581,6 +582,15 @@ static const struct regmap_config tac_regmap = {
 	.use_single_write = true,
 };
 
+/* Raw 8-bit regmap for ACPI init-table writes — bypasses MBQ sequencing */
+static const struct regmap_config tac_raw_regmap = {
+	.reg_bits = 32,
+	.val_bits = 8,
+	.max_register = 0x47FFFFFF,
+	.use_single_read = true,
+	.use_single_write = true,
+};
+
 /* Check if device has UAJ (Universal Audio Jack) support */
 static bool tac_has_uaj_support(struct tac5xx2_prv *tac_dev)
 {
@@ -1805,7 +1815,7 @@ static int tac_io_init(struct device *dev, struct sdw_slave *slave, bool first)
 	}
 
 	if (tac_dev->sa_func_data) {
-		ret = sdca_regmap_write_init(dev, tac_dev->regmap,
+		ret = sdca_regmap_write_init(dev, tac_dev->raw_regmap,
 					     tac_dev->sa_func_data);
 		if (ret) {
 			dev_err(dev, "smartamp init table update failed\n");
@@ -1824,7 +1834,7 @@ static int tac_io_init(struct device *dev, struct sdw_slave *slave, bool first)
 	}
 
 	if (tac_dev->sm_func_data) {
-		ret = sdca_regmap_write_init(dev, tac_dev->regmap,
+		ret = sdca_regmap_write_init(dev, tac_dev->raw_regmap,
 					     tac_dev->sm_func_data);
 		if (ret) {
 			dev_err(dev, "smartmic init table update failed\n");
@@ -1834,7 +1844,7 @@ static int tac_io_init(struct device *dev, struct sdw_slave *slave, bool first)
 	}
 
 	if (tac_dev->uaj_func_data) {
-		ret = sdca_regmap_write_init(dev, tac_dev->regmap,
+		ret = sdca_regmap_write_init(dev, tac_dev->raw_regmap,
 					     tac_dev->uaj_func_data);
 		if (ret) {
 			dev_err(dev, "uaj init table update failed\n");
@@ -1854,7 +1864,7 @@ static int tac_io_init(struct device *dev, struct sdw_slave *slave, bool first)
 	}
 
 	if (tac_dev->hid_func_data) {
-		ret = sdca_regmap_write_init(dev, tac_dev->regmap,
+		ret = sdca_regmap_write_init(dev, tac_dev->raw_regmap,
 					     tac_dev->hid_func_data);
 		if (ret) {
 			dev_err(dev, "hid init table update failed\n");
@@ -2044,6 +2054,11 @@ static s32 tac_sdw_probe(struct sdw_slave *peripheral,
 	tac_dev->rev_id = 0x0;
 	dev_set_drvdata(dev, tac_dev);
 
+	tac_dev->raw_regmap = devm_regmap_init_sdw(peripheral, &tac_raw_regmap);
+	if (IS_ERR(tac_dev->raw_regmap))
+		return dev_err_probe(dev, PTR_ERR(tac_dev->raw_regmap),
+				     "Failed to init raw regmap");
+
 	regmap = devm_regmap_init_sdw_mbq_cfg(&peripheral->dev, peripheral,
 					      &tac_regmap, &tac_mbq_cfg);
 	if (IS_ERR(regmap))
@@ -2052,6 +2067,7 @@ static s32 tac_sdw_probe(struct sdw_slave *peripheral,
 
 	regcache_cache_only(regmap, true);
 	tac_dev->regmap = regmap;
+
 	tac_dev->jack_type = 0;
 	init_completion(&tac_dev->fw_caching_complete);
 
-- 
2.34.1

