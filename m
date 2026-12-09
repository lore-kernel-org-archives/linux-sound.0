Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.152.168
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796853090;
	b=gU4Wd9vuC8A8tLpA32yJBtL5+Fcsmm1NdoDzujiBrYaYx0xYJLN4MhZFNGD3vtBa4TGN
	 FUXhts0yMRwT53XcZufnOzCciXrMahfbavU3tfFn05lYkPTsCcBzztAf+Talw5XDV0+IT
	 zN0bXGRsjHD4DEcIr/f33fwx94YvyzlDKcn6mOayvrhqZ4tZa7Mb6jZ099wITPasJ91YX
	 ifi6MQ/J7GjhtLoVAUd0kg7mZJU8ylHBtBOpjIhFAy0yfpoDXCKJU0xXtORBSYH7iMIMt
	 qYIkseJdv7+Qj/jvfRi3IarzVAPRBO5Tw+GefwQFuorZx4CiiQ2GX1ct8r4QAxppe2w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796853090;
	h=DMARC-Filter:Received:DKIM-Signature:Received:DKIM-Signature:
	 Received:Received:X-MS-Exchange-Authentication-Results:Received-SPF:
	 Received:Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-EOPAttributedMessage:X-MS-PublicTrafficType:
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
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Reason;
	bh=ZnVo7lmaq4zr82/Wz+0Ll7hvpt3VA7UK94ZxVRZ0j4k=;
	b=Tq/lL4BweE2DxPNCbKbwIHquM+WF6J7TezSRLWgVWaoGnp13TTr7HgJdd9nY2fZdVvEa
	 nLDVHmvyWwCmmf7MW3BUbwWus+svPWLXYPJi/wJ3TGk7uytbK27XFSS5t2IcdoDwJiggr
	 GEHe7Px8i2cjrqXc3XJZhT/NPJ9HMzmSMdXKZkRVaO3RJgIUaW3h+S4WbZFULdcrI9Brp
	 RVMadUG1V35+ZbgIBs/kNlhNKvIKX12l34Y+YLUlHf9h/V+G3xijSNGs5EtRQnxcKtQoq
	 c535KLlN9LPWRiIOAIwSaw1ye11Bu4AIJOu14ga5SXM5Q3t/W7HXxQ5gRAGM9R3LYxQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=opensource.cirrus.com;
	spf=pass smtp.mailfrom=opensource.cirrus.com;
	dkim=pass header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=AvKZ6U+J;
	dkim=pass header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=Cq7yHPdG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.152.168
Received: from mx0b-001ae601.pphosted.com (mx0b-001ae601.pphosted.com [67.231.152.168])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EEB2606A31D;
	Wed,  9 Dec 2026 21:51:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0EEB2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=AvKZ6U+J;
	dkim=pass (1024-bit key) header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=Cq7yHPdG
Received: from pps.filterd (m0077474.ppops.net [127.0.0.1])
	by mx0b-001ae601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9GHCdn1398521;
	Wed, 9 Dec 2026 15:51:17 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cirrus.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	PODMain02222019; bh=ZnVo7lmaq4zr82/Wz+0Ll7hvpt3VA7UK94ZxVRZ0j4k=; b=
	AvKZ6U+JDsEZMJX4Gqv/oYDQLNCWzq44eSFOpRV9QPR/sU9ATYksWo8jSieP8JOH
	SIjZ+UpYVQdTyQyhXYfPQyQM+10EhaxH+FNYKyqebNrtI129nNOVo26ZbGDfIsMV
	b2+UK7In/f6dulpVZMKegGreZwgWNraac6fPjrnaDwKD1cME54keX7gQVlxgPw82
	qaQfYek7ZKHI8BXZfKvhKk3ktmVNY6Kwou17ehy6FOONsgMLTTBXluS6lW5nvf6t
	PXaaiY1+QaC0bT4+OvL+Ey/nrNxvOC0I7GosmLyRf+cMWAIHvLhXwfJAv1eLs+fC
	mAJR4C4UfBwzbTm+hFh9Sg==
Received: from bl0pr03cu003.outbound.protection.outlook.com (mail-eastusazon11022140.outbound.protection.outlook.com [52.101.53.140])
	by mx0b-001ae601.pphosted.com (PPS) with ESMTPS id 4jf9u70s5h-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 09 Dec 2026 15:51:17 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vrH+XT3HmgEW2FxvYRo5LeTalQHYMFXBZ5tZ2jT806zY7ujdFZ5ovtrtWH+HjPBOJ/XQHQmXda4sJCCb6AyIfUMedcXjRGfJBuHK6GAscSyY7UoTwzhOrtRcm2PvYM1kOglgR2yGdWZtWQO5dMLsPcTM9zbgr9/jFxLycXhHptLRvpW9tulA9yCSa3NOjEae25GJVlKRhRTqX+VcP6T1tMBJdPutNaZhYpDouSqh32rtlkKmXymmqAKVt8liXH9gk1PdegrqeQHYisab9lzDdP2r1LRIWVa0bcFLBeS3liG0RRIqTqYVd02yrZqyWZ7mITvCTvZTIMJ3ZFBYqpCYgw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ZnVo7lmaq4zr82/Wz+0Ll7hvpt3VA7UK94ZxVRZ0j4k=;
 b=SiKnIxmin0rV5UoO/YqGQuAizcYRZIY5KlmBR2LB8UyVrfnoQVO1IZZV5WYiqOSFXZd2Q9POmxKATdmrifp7ZzGjb1PVeMeKWjOsOl7X8UOhw0D5+VyA0+pYzwBRDsduUc+SgP5s+gcusUsLkwNq9ifgyDBTQocfRH5NJRxgHoBwF663QDDnkMSiOfIOsiZIITLgMDbv/uXB8sf6Ts6QaM3DT3HSYXbWkEpdfV4gDVAqAGof548JW8zdUHvH3F67skdDDfG6kKzUnQ0H+xUVeaN26vrXZNi0bh+una1hQMDcbA0gIkEVzzMCJm+k7DvZVms6OObWCi4DJ90V8MdwEQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=softfail (sender ip
 is 84.19.233.75) smtp.rcpttodomain=cirrus.com
 smtp.mailfrom=opensource.cirrus.com; dmarc=fail (p=reject sp=reject pct=100)
 action=oreject header.from=opensource.cirrus.com; dkim=none (message not
 signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=cirrus4.onmicrosoft.com; s=selector2-cirrus4-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ZnVo7lmaq4zr82/Wz+0Ll7hvpt3VA7UK94ZxVRZ0j4k=;
 b=Cq7yHPdGr/CxPiiMspduDKh772ILQN39BTxqek5bL6Lbrnk2SkC4S1sI0xmROKsRuijAkaxLxK0vLE/DwboXW2+O/Mi1YQoOlWR3Ec69HHlq3IiI3LZA29XZtXUTgKLD/kqapW/RQ4ZMvSRejprGONiH65poDAllyPMmE4FsdOk=
Received: from CH2PR14CA0046.namprd14.prod.outlook.com (2603:10b6:610:56::26)
 by LV0PR19MB9615.namprd19.prod.outlook.com (2603:10b6:408:31f::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 9 Dec 2026
 21:51:13 +0000
Received: from CH1PEPF0005BD5E.namprd02.prod.outlook.com
 (2603:10b6:610:56:cafe::2c) by CH2PR14CA0046.outlook.office365.com
 (2603:10b6:610:56::26) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Wed, 9
 Dec 2026 21:51:13 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=softfail (sender
 IP is 84.19.233.75) smtp.mailfrom=opensource.cirrus.com; dkim=none (message
 not signed) header.d=none;dmarc=fail action=oreject
 header.from=opensource.cirrus.com;
Received-SPF: SoftFail (protection.outlook.com: domain of transitioning
 opensource.cirrus.com discourages use of 84.19.233.75 as permitted sender)
Received: from edirelay1.ad.cirrus.com (84.19.233.75) by
 CH1PEPF0005BD5E.mail.protection.outlook.com (10.167.244.247) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6
 via Frontend Transport; Wed, 9 Dec 2026 21:51:11 +0000
Received: from ediswmail9.ad.cirrus.com (ediswmail9.ad.cirrus.com [198.61.86.93])
	by edirelay1.ad.cirrus.com (Postfix) with ESMTPS id EE151406547;
	Wed,  9 Dec 2026 21:51:10 +0000 (UTC)
Received: from [172.17.0.2] (unknown [141.131.157.10])
	by ediswmail9.ad.cirrus.com (Postfix) with ESMTPSA id 0958082026C;
	Wed,  9 Dec 2026 21:51:08 +0000 (UTC)
From: Ricardo Rivera-Matos <rriveram@opensource.cirrus.com>
Date: Wed, 09 Dec 2026 15:50:59 -0600
Subject: [PATCH 1/2] ASoC: dt-bindings: cs35l45: Adds Aux noise gate
 properties
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-aux-ngate-v1-1-ac1447f70f7e@opensource.cirrus.com>
References: <20261209-aux-ngate-v1-0-ac1447f70f7e@opensource.cirrus.com>
In-Reply-To: <20261209-aux-ngate-v1-0-ac1447f70f7e@opensource.cirrus.com>
To: David Rhodes <david.rhodes@cirrus.com>,
        Richard Fitzgerald <rf@opensource.cirrus.com>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Jaroslav Kysela <perex@perex.cz>,
        Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org, patches@opensource.cirrus.com,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Ricardo Rivera-Matos <rriveram@opensource.cirrus.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796853066; l=2300;
 i=rriveram@opensource.cirrus.com; s=20261106; h=from:subject:message-id;
 bh=rbeB3MqjkwhdDBGl5LkT0nR/syC1tBGwcYNzOUO3d8U=;
 b=Cj2NKxumEnmatuwIKwO+BrLHCunQyoBahwdqOTb9R60RkTloh92dRjxY25143ZwHrGQIkGwYn
 u3nx8UEOwhYAJBELjssi5+bPACuqslw/ssZVAHrMQh1s3SOKAR3d5lo
X-Developer-Key: i=rriveram@opensource.cirrus.com; a=ed25519;
 pk=k/iAEAtSPXvaWRDFupudzm6His7B7iJP1uiZ578a7Y8=
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH1PEPF0005BD5E:EE_|LV0PR19MB9615:EE_
X-MS-Office365-Filtering-Correlation-Id: 93f93c4f-9989-45ea-4f59-08df563e8a74
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|376014|7416014|61400799027|23010399003|82310400026|16102099003|22082099003|18002099003|10067099003|56012099006|261022075727099003|261102123227099003|261026121527099003|261021121427099003|261009221727099003|261009220027099003|261009223327099003|261009223027099003|261009221227099003|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info:
	tf609O1qobKMrTG7MCqrohrTPTMHcKPKVxgEMRHj5rxyly/R27zQo6W9x0Iw09WR4tpmpZ5/ywE9NGzCojMzuQVbx4geH8q21EHAS8AX1tZBYL0wF1j4kwApgUKbAFZNx0Ysw+sSrblbaoKmmt8jcfUsNfTqFPLaE+klcXIor9h+pqMz6EZGSuw1uTehgxWAIBYt2u94g4o2C5HeI24Icc7mp6I2UxfEIz3Wi2rGf/E3ezccxrY0lQNIg026dhVEm4Rub/DTLWEky1X9U8jhIPbZho7J8KmTL6DohCgsjduET0CdZ3G8h6SdAGi8o+aoXc6eVCmZ+8mJTyzGkBh8RqvNG2wAejDgSkKorqSjPtMWKY++1i9lcbjXXZVWsSUi5sDSM+MyxmPc0D3P1Ij3wVNKnhmxO02XmjSU4SZFwmLPjHOHTlGEskWeDK+2fxFb7ULF/uDKuTKDhgaNqgBG4kt9u7zdnTD6CkCjPdq5LTYhLVQvMTK7Vb6N7WqwVr3E9109y1EX9WzralnSsEtR19TA5idH0nKRtGuOLcnHUEZY4EeJP47oL5eZnpU7VTFxkhsE5uQsLKInO5C4vWlNIxS6JDljmICYgfoNTPUYZacXmcjzN9dhL8Dw4IlvtgJKRaeQIIDDfylv9R/b+nNQl6JvJrPX3O7jPbjD6ypmpXCkNGCYjKmGoSzTSGBqcTMpkXHih9HXptnSGwfdJiGiYg==
X-Forefront-Antispam-Report:
	CIP:84.19.233.75;CTRY:GB;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:edirelay1.ad.cirrus.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(376014)(7416014)(61400799027)(23010399003)(82310400026)(16102099003)(22082099003)(18002099003)(10067099003)(56012099006)(261022075727099003)(261102123227099003)(261026121527099003)(261021121427099003)(261009221727099003)(261009220027099003)(261009223327099003)(261009223027099003)(261009221227099003)(11063799006)(3023799007);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	q+Mz1TZmjCo/Yi+h2hSipkoO9+ikzwNbT6m5bLf4/90cCqreFCIo7f6wnsTjixJM+X4JTb7jFay9yRt+9UK6LH9GVdwoYPsUfTA96+HUMhlHcjWZcpFkdeKWKhVn3E6vxkr5UwQq98qTiV9A80YCr/sl3AhX9kc1QrPp03HuoFA+KjgvMjR7Ve/vTmuvC84W7iCI9z328EfzODJUHWoIlSeX7fi0sXKWYzEZ1JgQbYQv5fNxzZPQPtrNpIY/RR2ma5P3ZtQu5TEiX+H6wm0LitOnh+HwluqklOkp17YQEuxN4HZkB/uimGJ2//CBglFpYQ5RwxtzFNq2XFzzseQq3mIlE2gxHrcX0GUhkzLXDMrqPt0X6Ovfk+ZyK/eCFssHpOgExd1biklijgnPr9fFzjgSIWWq9UoovnYiv/Rf6qLS8cg0ni99Grg5iwiyQo9c
X-Exchange-RoutingPolicyChecked:
	Ew6XVNRfFzYSRoVCbixbPQLVvnhe1TimVspLu0/LqL95dJ8cICm3Itj+eCF37+3tu32jGTsEiOqC6MGmBk+MYd/k3qEccLo/a3e/ml3OKcfmdAeJ2nX52jNUsGX9fCnEaSHQkPL9+7RBr3oSup6bu0eC3Obo7xWViY4V0bDKXlj/MCPJqLQAt1qF054BYiZGV9UoJX4shSe9Buia4vqAgR7nlwYQEXO0+wl8Lkcytm3gRtAhLc2kRlwvkWB7hcXJVkBRa+gvlS5CJy3AKaYTrlToGckjHoUVTvSoWGszWozgF4T90M1drEYq7iHhuxfnq/G8cOFdF0nZv1FJ0IQE2g==
X-OriginatorOrg: opensource.cirrus.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 21:51:11.8448
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 93f93c4f-9989-45ea-4f59-08df563e8a74
X-MS-Exchange-CrossTenant-Id: bec09025-e5bc-40d1-a355-8e955c307de8
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=bec09025-e5bc-40d1-a355-8e955c307de8;Ip=[84.19.233.75];Helo=[edirelay1.ad.cirrus.com]
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TreatMessagesAsInternal-CH1PEPF0005BD5E.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV0PR19MB9615
X-Proofpoint-GUID: JHdb0Iunlh2w0CEXBf58eBshwP0IJDIR
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA4MiBTYWx0ZWRfXw5T/xUED7cUq
 I0Hr995ImOo2TAvC7K8bfFbA9kFZ4oQuoCV/+eeoQ8yEpgW3OmnhG2DN8T407Urox2xE+dCPmuB
 jpivl0wrBMxfnrVTLpJTp1xLvVrQKCg=
X-Authority-Analysis: v=2.4 cv=Q89HcI2a c=1 sm=1 tr=0 ts=6b19cd55 cx=c_pps
 a=+JdfgjdjdkA1bIRLmkjrZA==:117 a=h1hSm8JtM9GN1ddwPAif2w==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10 a=RWc_ulEos4gA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=iX4cTi3TZMoOKdANLEfx:22 a=KfkQE9S9VqCBgivYGm0O:22
 a=w1d2syhTAAAA:8 a=bRJnU0TyEfIilxhq6ToA:9 a=QEXdDO2ut3YA:10
 a=t30qsMHlJzOsgWiHt2r7:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA4MiBTYWx0ZWRfX2iKwV+TqXAOZ
 L/yCCObKbseKFZ17Z2H13qwgJR7ZFer5tKdjJH+x+4OsDS9e784wuiRqqA42Xp5Eja/onEO7r3i
 DoC9Bw/1pbRggEULuVpvRDjIFUV4mc3ciKz21rRlStJgKkNhtv/t8tv0UptXCS8tLxIwanAmk21
 ixCcDaAw1+11O5oNtXEDmJ+xuNTM42TeHh+pSgKxMTgRFIAJSbRx01LvoMPJovHCRj9v2ZsXebT
 g6RDohL1rFP9z9vR1JX0679Ya8EoecRVtX/vly5M93Yl7RXYdDlAqDRXYHKPXXRQWYbGHe0+X91
 TLjrtmHFmFNIsxRn04eg8/eofPLybqgMIj9wXkYw+wW7bZrPIOSCSuOu6pig/wFlRSnpwH7uX02
 PyScWbCiVnldtt3A33Q8o/PQ+NBKr9u9aQ2TG++qgu7XXmRsWJi9bxpHw/KHBmDVSg8v6AU8lIt
 br0daSkK07QrrQ6/WJg==
X-Proofpoint-ORIG-GUID: JHdb0Iunlh2w0CEXBf58eBshwP0IJDIR
X-Proofpoint-Spam-Reason: safe

Adds devicetree properties to configure auxiliary noise gate channels
1 and 2.

Signed-off-by: Ricardo Rivera-Matos <rriveram@opensource.cirrus.com>
---
 .../devicetree/bindings/sound/cirrus,cs35l45.yaml  | 29 ++++++++++++++++++++++
 1 file changed, 29 insertions(+)

diff --git a/Documentation/devicetree/bindings/sound/cirrus,cs35l45.yaml b/Documentation/devicetree/bindings/sound/cirrus,cs35l45.yaml
index b85fd1bfeac7..9debe9331d9d 100644
--- a/Documentation/devicetree/bindings/sound/cirrus,cs35l45.yaml
+++ b/Documentation/devicetree/bindings/sound/cirrus,cs35l45.yaml
@@ -469,6 +469,31 @@ patternProperties:
     items:
       enum: [5, 10, 25, 50, 100, 250, 500, 1000]
 
+  "^cirrus,aux-ngate-ch[1-2]-hold-ms$":
+    description:
+      Auxiliary noise gate hold time per channel. This is the amount of time
+      the noise gate source must be below its respective channel threshold
+      before the noise gate engages and the DSP is requested to enter a low
+      power state.
+    $ref: /schemas/types.yaml#/definitions/uint32-array
+    minItems: 1
+    maxItems: 1
+    items:
+      enum: [5, 10, 25, 50, 100, 250, 500, 1000, 5000, 10000,
+             20000, 30000, 40000, 50000, 60000, 120000]
+
+  "^cirrus,aux-ngate-ch[1-2]-threshold-db$":
+    description:
+      Auxiliary noise gate entry threshold per channel. This is the threshold
+      the noise gate source must be below for it respective channel hold time
+      before the noise gate engages and the DSP is requested to enter a low
+      power state.
+    $ref: /schemas/types.yaml#/definitions/int32-array
+    minItems: 1
+    maxItems: 1
+    items:
+      enum: [-66, -72, -78, -84, -90, -96, -102, -108]
+
 required:
   - compatible
   - reg
@@ -666,6 +691,10 @@ examples:
             cirrus,boost-bpe-inductor-release-rates =
               <CS35L45_BST_BPE_RELEASE_RATE_INSTANT
               CS35L45_BST_BPE_RELEASE_RATE_62P5MA_PER_US>;
+            cirrus,aux-ngate-ch1-hold-ms = <5>;
+            cirrus,aux-ngate-ch1-threshold-db = <(-66)>;
+            cirrus,aux-ngate-ch2-hold-ms = <1000>;
+            cirrus,aux-ngate-ch2-threshold-db = <(-96)>;
             cirrus,gpio-ctrl1 {
                 gpio-ctrl = <0x2>;
             };

-- 
2.43.0

