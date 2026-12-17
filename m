Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797510829;
	b=A+GgH7fjjRSuxESsnYftMQtWWSnJtq02DudJMuV/oVRtwdrqrcTlOc8Edgaz4Hog2Qil
	 W1qof8PyTLWin+JB5xMEFwMwqIvGrvKZOST/VRNVbljaLp7sZkWkWB3J0p/tCXbnSgvfA
	 n4khO6uLoLuCkMddh+Ap9K0jEFsgzJxV9FTQTj7ctZr3Y+LKxMYJ/jorqNyXRDqoSRH/b
	 ZrBvELUMcnuZ92GXRbJYk2Cpet3GzUIWM0cB4bE/g+gKYlO5/rMdUm3WTDqPITlfBkPva
	 K9mJXLG5zYZar1sFB2L/iW1QyA76ti1AzivrH91skrC6fvlTLowYG//SKVLVq+1keBA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797510829;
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
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=FTr87M5gkyrnKgOrb7qss3Z2dfDwkn1pzAIhoSdAIFs=;
	b=pWKIgYvCmm32IkDLn2Tn2x75lFJel6YUnZp93B1mTZMqQQeW2OYELRSgxyj7o7MzQkp8
	 lZQys06fO1Av9XEI6+U+qoIHMJvGrGX6zSeaX8NQcPeYTR6b3iMj6TS/9p7vIZEY7Ni0u
	 l0lt3Oi+F0g7/i7KHUwX6neVxCC/lca4Bb3gdcEIeiGhD9uC0X7/1RbmLUMwE2FJoe7q2
	 xeSxQbZsrIPidhKLHXW8nEtaGbZE+ipFCrEJx+CmuJtrevdSXrGMCkogOgvMtbPZnO/zF
	 O5ac2dbEZRbd3XDttjYjHLdnCwzRb6V5Rktbx6RrZlWZ66oG6xJQ4Kg2Cg+m3xtKemw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=D6+wgI2o;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=MjP6gyE+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com [148.163.154.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5848606A33C
	for <linux-sound@vger.kernel.org>; Thu, 17 Dec 2026 12:33:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5848606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=D6+wgI2o;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=MjP6gyE+
Received: from pps.filterd (m0374956.ppops.net [127.0.0.1])
	by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHCAKaA2108018;
	Thu, 17 Dec 2026 06:33:35 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=proofpoint-05-2026; bh=FTr87M5gkyrnK
	gOrb7qss3Z2dfDwkn1pzAIhoSdAIFs=; b=D6+wgI2oS1W+YymetoEfRcRxKxSDC
	Y4uJX6eV41pe8R7sai2B28rnCbhP/6W117h8joqzgFaUUi/6n8XKxd4N4tt44vBH
	qv6BoEslksu4O238ZWxwTqAmzKttgc+JvWM58iRAfEhuZMF7Upd0mQO8vhn/wPCO
	71trgjE08ZNMv71Iy9Hg4ZYvmoNfTPC3nRfB6ult0OonFN01y2AiX50Qqr0A5BTw
	wcSMfXUTxT5TzYrPYAYnBV3AP20d4DIuUUUjtZcV5fpxD5z6U4tPJF7f6QW92tX6
	wbok94yGPBKwkik5f02UZyS1M9Rl1GL3QT+MugIPjK0iskum7szHAOz4Q==
Received: from bn8pr05cu002.outbound.protection.outlook.com (mail-eastus2azon11011040.outbound.protection.outlook.com [52.101.57.40])
	by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4jmfgtr2ke-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 17 Dec 2026 06:33:34 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=sc4IVr4cZzbs3EI/gbq9gA8FcXLcFgXS+QsTruEcg7fj9uIOt8Ax9r2c6c1lfCpY1m+W/+ry/Ft1pQXMHJ44Y4YDRO1ysSy1EmD+4IUTrl0SqYNYUtMMrQaW18Jo5WpZfQBZAyGBoWZSUdnfLZZkckuk0/1Y5WBo13a/b25McF9OVxs9J7vUeqgKhD7Go1wDK9xJywPeivd24bM1e/qqSGL1LlbVcxIzlxDUtlnAWDJI3QvVVwTfoQtUczI1DwQZyaRkz/LGq7orcfOkKL8YM2olrcw0Qa1kSYCLbYqilNTzHSxu2tDqSGFBRmEmC8LBQfd3cpAxq1Sk0B4rkrvNMA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=FTr87M5gkyrnKgOrb7qss3Z2dfDwkn1pzAIhoSdAIFs=;
 b=jcYKYyLWGCAQTT5Zr7sCgkxPkSCjGiIiSGPoxIdGTa4JyM2RIh+39OES5rJX9r8+RwQrmsj32iey6379UiPWrOpOqCMBGkyfvP9pfbZ+IQ+OLrN7Hzq5Cv1ov5jCYh++UqHD+XXxLQoh7/pwvUzNSBjcaVM0PslS4+CFbTc2ZfRJnIhUdzf8Pv0Tyr441gDtG+aaLCYzyA3d1grNmYOdNbzptilK8GB1h5MqGhwpd6CyFMQIciXJe+th3EodGK75Tej8GLS+rOBQ90N7HDbwWEyBEbVy60oK3lWniIc1T3cpClTQXGnGbYtZC3DPdzTXvOs0uQq7JomUnAMBC7VQ/A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.21.195) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=ti.com;
 dmarc=pass (p=quarantine sp=none pct=100) action=none header.from=ti.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=FTr87M5gkyrnKgOrb7qss3Z2dfDwkn1pzAIhoSdAIFs=;
 b=MjP6gyE+kIuF9mRwsNPx5xUxpSHpAdF9aUzTDRoJUCpH4ByuycOEP1XOpDLp417m5GJLdX33F6b+QY1B0JP60U5ZrKg0mWTI1JcQUVfP1IGlM7x24ss6MbQJnH4rtqS0nd1p6iU4JRgNOlKZifbzStIvp22P5Xa4xtmbR2GCnlY=
Received: from MW4PR04CA0172.namprd04.prod.outlook.com (2603:10b6:303:85::27)
 by CH3PR10MB7234.namprd10.prod.outlook.com (2603:10b6:610:128::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Thu, 17 Dec
 2026 12:33:31 +0000
Received: from EA8PEPF0000000B.namprd05.prod.outlook.com
 (2603:10b6:303:85:cafe::7) by MW4PR04CA0172.outlook.office365.com
 (2603:10b6:303:85::27) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 17 Dec 2026 12:33:31 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.21.195) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.21.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.21.195; helo=flwvzet201.ext.ti.com; pr=C
Received: from flwvzet201.ext.ti.com (198.47.21.195) by
 EA8PEPF0000000B.mail.protection.outlook.com (10.167.249.234) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Thu, 17 Dec 2026 12:33:30 +0000
Received: from DFLE215.ent.ti.com (10.64.6.73) by flwvzet201.ext.ti.com
 (10.248.192.32) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Thu, 17 Dec
 2026 06:32:40 -0600
Received: from DFLE200.ent.ti.com (10.64.6.58) by DFLE215.ent.ti.com
 (10.64.6.73) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Thu, 17 Dec
 2026 06:32:40 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DFLE200.ent.ti.com
 (10.64.6.58) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Thu, 17 Dec 2026 06:32:40 -0600
Received: from LT5CG31242FY.dhcp.ti.com (lt5cg31242fy.dhcp.ti.com [10.85.14.193])
	by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BHCWaIZ1480588;
	Thu, 17 Dec 2026 06:32:37 -0600
From: Shenghao Ding <shenghao-ding@ti.com>
To: <broonie@kernel.org>, <krzk+dt@kernel.org>, <conor+dt@kernel.org>
CC: <tiwai@suse.de>, <13916275206@139.com>, <perex@perex.cz>,
        <lgirdwood@gmail.com>, <linux-sound@vger.kernel.org>,
        <baojun.xu@ti.com>, <k-lu@ti.com>,
        Shenghao Ding <shenghao-ding@ti.com>
Subject: [PATCH v1 1/2] ASoC: dt-bindings: ti,tas2781: Add TAS8501 compatible
Date: Thu, 17 Dec 2026 20:32:32 +0800
Message-ID: <20261217123233.2036-1-shenghao-ding@ti.com>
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
X-MS-TrafficTypeDiagnostic: EA8PEPF0000000B:EE_|CH3PR10MB7234:EE_
X-MS-Office365-Filtering-Correlation-Id: 24166685-475a-488a-a019-08df5c39f4f4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|23010399003|82310400026|1800799024|376014|56012099006|3023799007|18002099003|261026140227099003|261022105027099003|261028144727099003|261026121527099003|261021123027099003|261102123227099003|261021121427099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	qPETj0IKDzQxsR12agYbcqmXQZ6t5yqPTJR8rSMJNVqapU2kqx1g/Jj0FreYtK3d4/sIvGEWJFaPD0WNyK/z14v5ei1Du7F7LaY+5YPXzv4DwryDPeBvkaxr3M+eqVc+JXfE3uuhdPKlK5673FlyNMdpsNqOcbM/0Phy7DGVo6TqYA4t97imrPPiGlICBbvghX6Q+ZsEmDRJHDtwQNk3S8BoU7Nr6I515oL7IIK7xy6cnwAGkD+wbiUXDY1JlxcWUDbKz2mq20qppaN+eNiaBk9hpntjdrFmJxZIqIQVYF/suFNlw11DXCM+7jMw5VonqpDpu/gdOmTCQgOktGLibze6W7PqL00u5wXnh1Tt+/vF8E4rb25zNS8YIAXOGah4pHm7rm17c7T+jm5Mocpysy7EF8Kzb0OmzZeJSN3Ipa7tyn4GkR+XInSpNiyGZm2WBn6wZwXt7nZv4AsBfI3G44dj4I+uk00Gr5nWcEXsBVqJiCkFO4gKwKCfSz072M8qMYNJK8b5eJsRF7lzgsqv+YZWuQpgeo/q8NVpwiJ08wF2KIj4u4kRn4hKtgxfN88bNRYlTzJTXqovxOjyzkFuNPMRFZAonveSl5IQVWPn8CUxLMtl6z5YofGkag85PuU0QbaeSVGHH4yvGp0PkhjOrnYdrAgU13ALbpX2StJL9AutePkkNv+siD96DFKVgTnuZXCsYKVmVyIfVwpU5YZxmA==
X-Forefront-Antispam-Report:
	CIP:198.47.21.195;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:flwvzet201.ext.ti.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(82310400026)(1800799024)(376014)(56012099006)(3023799007)(18002099003)(261026140227099003)(261022105027099003)(261028144727099003)(261026121527099003)(261021123027099003)(261102123227099003)(261021121427099003)(261009223027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	LzKsxgz9yn4Z/PsojZkvvcr5ESqQBu5LexyRTpa/Gxqmxb9PFCu/KClPKSw2jqE5t3F8+VsVre2r8M5WnAacIfSMKZTAFZezQHdt+gOO26ODM/Tz9mOL8g6QcghXhJ/KZOm97G1fAsRZ/UD2lij3yxD4Td63V1ss1+MTHLkm5ckRBYRCxjj1whqIVFt2RuG53CHYEezbxK5issQjcDvpOAFbgsm2yjCcUr/82FH+gle2OpUqnoYLfw37stUpVHW3GzCKe3MXB2C2e2sITvJVGqHC+TzkRdjoDlqpy7UgmbuZ0sPZFQQUFu7R2CWHnjXx2Ks7AcZ/4qfmAmj1CBlQUepddvsOI75KADFIDPllRKP65sILoCG5suNwm/ctpHUQTWNim6dZlU+0jzDwt86iDWuNPt/S4IpOOqtKA87ub+zpp56kj3aeiJ/22g8vL66U
X-Exchange-RoutingPolicyChecked:
	NHwlokW4rBQwWDV45wfk+D+KXzjKNpR6iBQMyec4LK6VopZBuiO5Vc5UfKctzZciE0Z6wiMtiICtKBeyoGA32S2U1D6/VZJA5OmXLC2abybEj54FPxA+0XL2omgzc99u96VsAW73KU7To2saSfup0R1olXw7BRQznIt5NXg2JL5lhIgUumbO/3IVRPYA2GiFx5fdqd45UYwDiK/Q8Q6y5YEQy/hR+OIwp39FQLokbWx9U90+VQ/EoR1bvmW9+nYjr5gJxEDCDVeJtbYWo0mEaoOifHuSqy1MZuCVL6fpKtLYwryh+1jQ3NssqqISkNSCCHMY3QRwbFsmtfBOhhqSVg==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 12:33:30.1046
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 24166685-475a-488a-a019-08df5c39f4f4
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.21.195];Helo=[flwvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	EA8PEPF0000000B.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR10MB7234
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0OSBTYWx0ZWRfXyawatBEh68PU
 efuv8o6UiO/19qTJkXOHJoylGEUZ4HN1aqzabg8hcK7yuXqZCRmifOqWMO4X+b16S5T8Ss/BUN9
 sn9MiLMgITKCa6Rl+YsKlQPLGYirDBLIQh7Bwnwi77sxdk49Qc5VVeLt612MXcbeujC5dQpdWCT
 dywkh4sFqWF4UKQQj+Lb7wMoM2UOEXRkw2nzaB+YWNIrAu8XDTKdVK19Ya75ezedhJZo9Stsdye
 PpzflOsQlsei0gErxYdvAE8yAIp9RG5UGxqoX2CUoTTwJ88reK7Dr+mB8Vf8Go6UBKyudxmkmrt
 wQezTvHIT53VVzCGfXnljAU93FvgBeegRJKRwK3/mCvMnSsw6W9o8EI/YW4/xG/bMDx3EhahkjM
 KaiP2e2iWzfV6I/ybTus3WZjjfIWDRTKeLegJJhsqu6RJfLF7UrHrfk/DsgAphNgBva7VtK+Y+r
 hqDEIvJToGvi1+2POUA==
X-Authority-Analysis: v=2.4 cv=H9VOUOYi c=1 sm=1 tr=0 ts=6b23d69e cx=c_pps
 a=MmUQU4Mtsiu6HzSWf2FVsg==:117 a=tJyPKKxUohctrY4NYmUjkA==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=AlMIdn_sM9wA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22 a=jwouBfj2j3NM8CExmVVE:22
 a=sozttTNsAAAA:8 a=dlQZmZbJEGTmK6n1eF8A:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0OSBTYWx0ZWRfXwGpyJr32LL1D
 2+mwGnsSqOcI3RljylvWznzvFkWqeVmvdU9BNAv0+9hI29yZV4iAVYRRQdLiltirGpWwOnrnxEo
 N9VxoT0DRDkPY97CAgMCqRAe1O7olwQ=
X-Proofpoint-GUID: 92vBqnPzPRNeI8z8PS3Gwcnn26tFaEtw
X-Proofpoint-ORIG-GUID: 92vBqnPzPRNeI8z8PS3Gwcnn26tFaEtw
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 bulkscore=0 malwarescore=0 phishscore=0 suspectscore=0
 priorityscore=1501 adultscore=0 impostorscore=0 clxscore=1011 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170049

Add ti,tas8501 to the compatible list and update the conditional
schema to use contains/enum so the reg constraint also covers
TAS8501.

Signed-off-by: Shenghao Ding <shenghao-ding@ti.com>
---
 Documentation/devicetree/bindings/sound/ti,tas2781.yaml | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/sound/ti,tas2781.yaml b/Documentation/devicetree/bindings/sound/ti,tas2781.yaml
index 50c7792b24f8..00282d7c493b 100644
--- a/Documentation/devicetree/bindings/sound/ti,tas2781.yaml
+++ b/Documentation/devicetree/bindings/sound/ti,tas2781.yaml
@@ -113,6 +113,9 @@ properties:
 
       ti,tas5832: 81-W Stereo, Digital Input, High Efficiency Closed-Loop
       Class-D Amplifier with Class-H Algorithm
+
+      ti,tas8501: 25W Digital Input Class-D Amplifier with Real Time Integrated
+      Speaker Protection and Audio Processing
     oneOf:
       - items:
           - enum:
@@ -136,6 +139,7 @@ properties:
               - ti,tas5828
               - ti,tas5830
               - ti,tas5832
+              - ti,tas8501
           - const: ti,tas2781
       - enum:
           - ti,tas2781
@@ -219,7 +223,10 @@ allOf:
   - if:
       properties:
         compatible:
-          const: ti,tas2781
+          contains:
+            enum:
+              - ti,tas2781
+              - ti,tas8501
     then:
       properties:
         reg:
-- 
2.55.0

