Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798116368;
	b=Uo01YBnSRBktx7qPvyvI2LN3qlDqQoThKHIJQD8sbHUbNnZgcHhLf7XGupVcy+O/7tvi
	 d3n/9s0vQ6TTePTgRZiMPGuxNS/H/SvGl47OgC7bHctDoxxA7fLFbfN+aXHuaQ49tHLEt
	 FCvcs+l0DBly1um/MRFHsOYxRz4FqneBmBrPiMTsI8Trtr7RifMwoz2dbWx+k0Ka/JEWk
	 0y9MlKu85jDT6zZfR3P7ztGBlNKZC3Do4kDR87c7nv9tfhwbOYyU/Y/DfJlRse018NXMm
	 JaJN//ebcFOxn7D8quwBA8PLW5DMPEO+CLlZwLs8ZjyP8RP8h0eoot3+MJrIagLm2QQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798116368;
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
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=pDBvUPX2BC+1lruoqEx1pwu8G52WmQXK6h/MQKuTAgU=;
	b=e+JyZ8pbfAumaCqP6NBMnbGLoF7+5HAXkDs4BFw6f+mc+k79ia0jnXnXky7b9OthdYAB
	 Rl7RovOcTcGXKeNKL29MXHubBcPZjUdy20bS3q7GA88rn8iBUii1G7Z8ok5pC5ZnjNmbS
	 hnMYqeIolQujN2IrOfZJirEMSwSmX9stQRpXT7P68xivLJHwNAcg0RaSkTHzb7iv5+Ed6
	 HIocxEy3E2U3Fh1bd6HUnp7SIkLyE4A9PaN3MCrgdRBEa9T6c48qbn/lHqKCmxql8FWbA
	 5VMUVuZdRGzG2B78G4M0dF+e72INQq7vxyeH9oG5E1bE7joZ/iADgf3UFcxLfAY7mpg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=BYEBpaVC;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=oC26rB8j;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com [148.163.154.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05267606A31A;
	Thu, 24 Dec 2026 12:46:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05267606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=BYEBpaVC;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=oC26rB8j
Received: from pps.filterd (m0374955.ppops.net [127.0.0.1])
	by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO95cRM768530;
	Thu, 24 Dec 2026 06:45:55 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=pDBvUPX2BC+1lruoqEx1pwu8G52WmQXK6h/MQKuTA
	gU=; b=BYEBpaVCupYEpPtjR9oHoBNTUJOPKfmMDlyYrVeqSBWCSDOzWX2BhdVWo
	AQrEArs4Oc7V2JOaunf6n8hoggEUbtrIwiTeUA+jPWW1FHB8lcqiQB2vUqwpNDRk
	388nXR9qjKkE+eTb8W4HPoRPpiRnCts6h83Q+VLE78gKIxl0ns6WKsS4PBUANl9o
	TCJXRmCziZgb+lttPD6b6sKUBm/yH45gGkCaVJqfcBO6TmSn3ZaKOwWPV3i+2/wA
	O9IOrgSeFkwm0ufhzaki0U0tZRN5dlspw6u6cdnmxnBUUExQLsJX47QF8s1m2ppj
	FhSTO6p0tlPBRoNm+0DqsAk+YAC5g==
Received: from ch4pr04cu002.outbound.protection.outlook.com (mail-northcentralusazon11013044.outbound.protection.outlook.com [40.107.201.44])
	by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4jrat175rs-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 24 Dec 2026 06:45:54 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=TASjpf3qhBjOQX7MjwwowUtP/2+CBIzYzT1y31qiIjqDEWK77vWUGvehvitBB1qajucJsxDmnN1KtDwVPjGcxfdVI0uaD+91ROODrjDsMo2tlBzln+427D7i6iRNFQYA28b9Nq9UBcqifeTEh8LqpIwgFLOCJqUI55jzJ7BvbbTUx4gFvDv8oOwbQFOSYEcmWvH+Spa5IxJJKSd3I+/r6UbEejAoR+T19DBJUo3PNiNRvNefWZHeWdILjVa26hLvtfvprNmxX+JSl4vXZ+2IUGTjPtoPJmr9AdPhzUkI2OaaW/orNcGv/K/+yLPK15yP7eVZFHmwSXD9Nk+aPLpg3g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=pDBvUPX2BC+1lruoqEx1pwu8G52WmQXK6h/MQKuTAgU=;
 b=ZeRE9TBEJGSdOXCES1fvUZ0xDICyY/oMcAbo/ND74qkRRgsDpUKqP0xwRim1fgDdZSsSJ0+D74KK+0o7DO1pZG7DBp77N2gOniwHBNA2EosMQRooSV67ckSir1gv59S41TARZ+4tcsY1ForuHz/BGb5qPdRixQH1Pm5HuJ0QvTXLgR+ERyG4Xoyz9E5ovVttUS4C4VY3nfEgDm8w/CsabeMepDFmaB6ecaoRYxfrh6pCEWrDQntoT8GGHzLCQzspcU0ZSdiF+WUBm3t19iuA54dqoGl59zPddbwcT07wrFxoDmPeKxuzPY+9aM/OYv0OMtXIHkMgRh3ZHPLHjL8JUw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.21.194) smtp.rcpttodomain=linux.dev smtp.mailfrom=ti.com; dmarc=pass
 (p=quarantine sp=none pct=100) action=none header.from=ti.com; dkim=none
 (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=pDBvUPX2BC+1lruoqEx1pwu8G52WmQXK6h/MQKuTAgU=;
 b=oC26rB8jOv55fpN8qgcDQUuBPYvK0e+rBR7IlfCRcbc1gbvz87G+DCtO6v2l1FgKfqFHThi55Q8ahEm2qX8XWJw4K4DOyfEFohfFiD0KGOkiz6UnXII8+D92/TpZ3GoReWiEzBdaS6RBu/pkOxJgzztURMjrKQd9LT0a7Vi5hzc=
Received: from CH5PR05CA0017.namprd05.prod.outlook.com (2603:10b6:610:1f0::7)
 by DS6PR10MB997851.namprd10.prod.outlook.com (2603:10b6:8:461::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Thu, 24 Dec
 2026 12:45:52 +0000
Received: from CH1PEPF0005BD60.namprd02.prod.outlook.com
 (2603:10b6:610:1f0:cafe::a5) by CH5PR05CA0017.outlook.office365.com
 (2603:10b6:610:1f0::7) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.5 via Frontend Transport; Thu, 24
 Dec 2026 12:45:51 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.21.194) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.21.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.21.194; helo=flwvzet200.ext.ti.com; pr=C
Received: from flwvzet200.ext.ti.com (198.47.21.194) by
 CH1PEPF0005BD60.mail.protection.outlook.com (10.167.244.249) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.755.12 via Frontend Transport; Thu, 24 Dec 2026 12:45:50 +0000
Received: from DFLE211.ent.ti.com (10.64.6.69) by flwvzet200.ext.ti.com
 (10.248.192.31) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Thu, 24 Dec
 2026 06:45:11 -0600
Received: from DFLE202.ent.ti.com (10.64.6.60) by DFLE211.ent.ti.com
 (10.64.6.69) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Thu, 24 Dec
 2026 06:45:11 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DFLE202.ent.ti.com
 (10.64.6.60) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Thu, 24 Dec 2026 06:45:11 -0600
Received: from LTPW0EX92E.dhcp.ti.com (ltpw0ex92e.dhcp.ti.com [10.82.26.37])
	by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BOCii222977342;
	Thu, 24 Dec 2026 06:45:06 -0600
From: Niranjan H Y <niranjan.hy@ti.com>
To: <linux-sound@vger.kernel.org>
CC: <linux-kernel@vger.kernel.org>, <broonie@kernel.org>,
        <ckeepax@opensource.cirrus.com>, <lgirdwood@gmail.com>,
        <perex@perex.cz>, <tiwai@suse.com>, <cezary.rojewski@intel.com>,
        <peter.ujfalusi@linux.intel.com>, <yung-chuan.liao@linux.intel.com>,
        <kai.vehmanen@linux.intel.com>, <pierre-louis.bossart@linux.dev>,
        <baojun.xu@ti.com>, <shenghao-ding@ti.com>, <sandeepk@ti.com>,
        <v-hampiholi@ti.com>, Niranjan H Y <niranjan.hy@ti.com>
Subject: [PATCH v4 3/4] ASoC: tac5xx2-sdw: correct default volume registers
Date: Thu, 24 Dec 2026 18:14:32 +0530
Message-ID: <20261224124434.881-3-niranjan.hy@ti.com>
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
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH1PEPF0005BD60:EE_|DS6PR10MB997851:EE_
X-MS-Office365-Filtering-Correlation-Id: 47f8a872-bd32-4583-b32c-08df61bbd728
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|82310400026|261223233116899003|36860700016|23010399003|1800799024|56012099006|13003099007|18002099003|22082099003|261026121527099003|261102123227099003|261009223027099003|261021121427099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	ST9/ufGyMLavUhoYJePb0uebv0DuCA7YKkeEYe8GUKF36vTrOqV7BoS6Ax17ZrTWL5/sOh2Ks+ZiQ6fLPNcP0lRNgVJcQ38QaagZxxVXhuxlf7KFyFvNKuuhHTtkcv+n/MJHrqg3UC/SLNEhf8j5uypM5M3jGFJXmxF2AzqQM3CVSF213ImqQNfMvsX7nMMK20JkCIeAPEI6Z7d3Le09ryf2E4hF+rDwa127qq558MPbT64gA3AxNG5f/4N+d7tsGQBag5uhpUQds2uZcWZOzOiTczpJ8AzpcVJ/md4PpNOPIDMNw3EDtQQTlyHEyk+eEgnKSR7ERzPZ2NzLqd+oFAgS2KvhTapyxa74RVotRp3VIdlRPkNEovQuJgHAXTjYe3ltrB1cPgJ3J+fIK1j4vQfp+66q9r9NhOWUS66QYeOAhPs++oOHOGimeE9z6DJxUdcToPhuyTGDVV9KlljeMxjXg/nO/Y1DupZCgAgLpEr5LPyRN/NQaKIkkrOSS7Lx5yQj5YE5uxelsW8NKBX2IlCjv22TAhrzrCEuE+NcQjWRmhXUGUJhLVAQw3T1HyWstjRqIvifIMEpsvXscDwUqd3Hm2QvwvCUxAPW6bTyOxcL4Ap0FTWhPwFvGJ/0GEjTfPtNBWFXXQNGyYcFNRwCARCqMswGrOc9SKbIQDrw4O0=
X-Forefront-Antispam-Report:
	CIP:198.47.21.194;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:flwvzet200.ext.ti.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(376014)(7416014)(82310400026)(261223233116899003)(36860700016)(23010399003)(1800799024)(56012099006)(13003099007)(18002099003)(22082099003)(261026121527099003)(261102123227099003)(261009223027099003)(261021121427099003)(261021123027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	bdAtLA58g5LiiqAxfpf16BmXTWYRWcdfGN3i3IivAyGqyVB2rBMC34riFP/goq59HXqQKPpTyPJozsGcfabiufDa/J8cbT92nbqq0M9uetwt9h45Cd+sSOdvX9Z8QhlP0nySz8j4Ejf1b9rWK4D9oF19T+H48borDsOinqABf6jtM0m6zaMRIIllavXwuo3DnlVck/PsgDyE44KNuqhZSfjrlUA6ME97rVwdqM3E+gqMR4drZrRkQj3XXp7DQ3XSTqCfuZ/YP0DkGGiPFJ/Pog1RmBmMh0IBJCI+uS3egbpQgrYxlFLuyyD23oQQtNZLKEHPOafywqg4cPWK0vEupFIfZ4W7+T94UH0soY89VCmoEKwSWq2wP9lY5icWuiuf21sYsHMeBD353hjJ/XS9H9+/foQCa3mstmrzDDdWvx9H/+RZmUvJ1dlKUfo9JnTg
X-Exchange-RoutingPolicyChecked:
	pRGaHyw2oBSoUPAmHRFAdRbjnW8wtmYxO1VSP9yFrs+vpzemFXqu3sFBm3ZAV7YIZm88NEnTbuns15Vq43GCgg/ehGkubNirDTZvxrSaDfs93wmPWXgQbtZvRc2twZx15ugy7AmmIALeA1k4RBYm6ayyXk49ItZLplWYU5GBdPyWM95jogT6FRVlxVJLf+SJO5sMy/y10vWxs3Re7RcctPgiGxB8QDSnmZtG4hQRXiC64XMlq2YvTi5ykpr96+Fb55wku2IfBQjT2rXIBUR3N1Vl5bSQFoNbHPNL1opPgEQqcylc1Q/GPLjE+ODmyds4s0EM2yCXW8ReAnMfnOO4oA==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 24 Dec 2026 12:45:50.5441
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 47f8a872-bd32-4583-b32c-08df61bbd728
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.21.194];Helo=[flwvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CH1PEPF0005BD60.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS6PR10MB997851
X-Proofpoint-ORIG-GUID: fGUsvENitHVBExj6oI4BIPdX-mNWXons
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDA1MCBTYWx0ZWRfX2sl2huqEe/VN
 mbL4UFjJRE4ULsyek9PjxTh+i+OziX2v8RJyaB8QSCMf7Ej0ZhVbvckrzhno54oICp88UPbcdhS
 GCWn1lgSy0bs4S/U08Pe/9bGDAEuR/YxUV3+RoTTHfzGpgFt774Nk9828NjQmPyI1drZy1QDsf1
 K+Y0Ku0bAHDF496az57b3TsxEywKrH8yPVQt5SYcu0F5xvsKxQ3vKXAZKP7VortCY1d8FPjt+jP
 sqsiwXrh1utQgVnD2owq4Nj/9NT1V0PduIll42nnI4AA8xITfGX+aAihYB9pa7gQecc58+TsYp8
 uoNXRlO6k8tYAIr+Vski8ftUbbkK3Jk0iHTXoQWnzI5fJ/eMRDzs/Uv61XJCCNwNSe2l5akQZEy
 MyxRr4Fe/4EwAn8bGQ/ueoLhHQQdoSxSvCFi2b0aM97rQ8Z54lAA7Fesvtp/8xtfBzGiZ7UsLHR
 eRQMhOp19F+QSUm3Kvw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDA1MCBTYWx0ZWRfX7fRVjYEMDgMj
 W8Ot9DOQDII++J0OxkeFxuAP9oi5P+oBCfdag+uAon3FGH06uiNvRbuf7FGpVC0hmtGb+pNKc1O
 Upewkfz2NKUky2sLat66bgNPcDLu4ws=
X-Authority-Analysis: v=2.4 cv=BpUIUoX5 c=1 sm=1 tr=0 ts=6b2d1403 cx=c_pps
 a=skQXzUdJ1yZbsxdDph07EQ==:117 a=iwqwCZQqcuTv3JOpYdM7/Q==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=AlMIdn_sM9wA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22 a=fPAWb5peG099m5CrUpKH:22
 a=VwQbUJbxAAAA:8 a=sozttTNsAAAA:8 a=QyXUC8HyAAAA:8 a=6Q3ItSofMctvLpjyoIYA:9
X-Proofpoint-GUID: fGUsvENitHVBExj6oI4BIPdX-mNWXons
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 lowpriorityscore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 spamscore=0 clxscore=1015 malwarescore=0 phishscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612240050

The volume doesn't get correctly updated when the volume in the mixer
controls are updated to their default values as the regmap cache will
not do HW write leading to unexpected behaviour. So correct them with
the hardware defaults.

Signed-off-by: Niranjan H Y <niranjan.hy@ti.com>
Reviewed-by: Bard Liao <yung-chuan.liao@linux.intel.com>
---
Changes since v3:
- new to this series as part of bug fixes, dropped from the other series.
- old patch 3/5 of https://lore.kernel.org/linux-sound/20261126112023.29054-1-niranjan.hy@ti.com/
---
 sound/soc/codecs/tac5xx2-sdw.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/sound/soc/codecs/tac5xx2-sdw.c b/sound/soc/codecs/tac5xx2-sdw.c
index 859cdc5fd..625ee2dca 100644
--- a/sound/soc/codecs/tac5xx2-sdw.c
+++ b/sound/soc/codecs/tac5xx2-sdw.c
@@ -172,6 +172,8 @@ static const struct reg_default tac_reg_default[] = {
 	{TAC_USAGE_REG(SM, OT113), 0x0},
 	{TAC_MUTE_REG(SM, FU113, LEFT), 0x1},
 	{TAC_MUTE_REG(SM, FU113, RIGHT), 0x1},
+	{TAC_VOLUME_REG(SM, FU113, LEFT), 0x9c00},
+	{TAC_VOLUME_REG(SM, FU113, RIGHT), 0x9c00},
 	{TAC_MUTE_REG(SM, FU11,  LEFT), 0x1},
 	{TAC_MUTE_REG(SM, FU11,  RIGHT), 0x1},
 	{TAC_XU_BYPASS_REG(SM, XU12), 0x1},
@@ -184,11 +186,11 @@ static const struct reg_default tac_reg_default[] = {
 	{TAC_USAGE_REG(UAJ, OT45), 0x0},
 	{TAC_MUTE_REG(UAJ, FU41, LEFT), 0x1},
 	{TAC_MUTE_REG(UAJ, FU41, RIGHT), 0x1},
-	{TAC_VOLUME_REG(UAJ, FU41, LEFT), 0x0},
-	{TAC_VOLUME_REG(UAJ, FU41, RIGHT), 0x0},
+	{TAC_VOLUME_REG(UAJ, FU41, LEFT), 0x9c00},
+	{TAC_VOLUME_REG(UAJ, FU41, RIGHT), 0x9c00},
 	{TAC_MUTE_REG(UAJ, FU36, RIGHT), 0x1},
 	{SDW_SDCA_CTL(TAC_FUNCTION_ID_UAJ, TAC_SDCA_ENT_FU36,
-		      TAC_SDCA_CHANNEL_VOLUME, TAC_JACK_MONO_CS), 0x0},
+		      TAC_SDCA_CHANNEL_VOLUME, TAC_JACK_MONO_CS), 0x9c00},
 	{TAC_XU_BYPASS_REG(UAJ, XU42), 0x0},
 	{SDW_SDCA_CTL(TAC_FUNCTION_ID_UAJ, TAC_SDCA_ENT_CS36,
 		      TAC_SDCA_CTL_CS_SAMP_RATE_IDX, 0), 0x0},
-- 
2.34.1

