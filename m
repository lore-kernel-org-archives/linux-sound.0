Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.1
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796724801;
	b=Qch7D8jyqXfqO/XAKtPCJsju2ii5QE1Y6IZ8QRgrpWjU0ETwVpHyD3Eq1k9RVgZdAJFU
	 FGkDvZnDyQuENx0QMJ2oYOv+uMI3o+aQgJp65SPAK9IlW+oO2hONKWjlwXAzauslFqiJd
	 O4BHTkdb1Z7nTJN8HNKYQI13gDMNRDLBYOF/hqmsbWimIfPJN9gf6a+N8fMXKJuTrYGNR
	 ldfgrqB/EhTfS15vgqgylvy3wJ5okFaFzgwZXmykOIkPPLZfh0/j8GqHbss9gMD1sM/SZ
	 vFCgI+BwVzgXc2+iCBuW8kWi44Tf434FGldIZu+XBJOMCif2YHVEoFqjT/z8oYeofvg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796724801;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:From:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:CC:X-Mailer:
	 X-Originating-IP:X-ClientProxiedBy:X-EOPAttributedMessage:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=BKJ8z1zUfThRblK3waSeKvMnL0TKP9WRLlBLH8/B6xE=;
	b=vwtiYsMe3Eqao5D831gUQ+vFb5kP8QRPS66tNebHVahnPNlRZYQqCxfrRkiD4/5yGn4/
	 I469gUYx8BWbff0elWln/lX9TqeaOUlITlhei5fnd3/Uty+FQW5W//Wo04fSBXdre4EY1
	 INGyEKyW0/yHxWqEW7COPfZ0lUyvIcE1d5QH3mOoYxU1JZ+cREkv5C8mLQ0UoeRRRYPrB
	 VyiKs1HBPf+zS/X1Jbf01iQzyTl4QbClDSbrXR6+vJTiWZLBwP3Q8F+oA4JT8ErvEBkIh
	 XMhKPAoG2H5+YLT8WGLVX9SIlE0IdweAppkQifVjyGxxj8s8Cr/15VYYnluIRxWNdPQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foss.st.com;
	spf=pass smtp.mailfrom=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=aXmBYinE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.1
Received: from MRWPR03CU001.outbound.protection.outlook.com (mail-francesouthazon11011001.outbound.protection.outlook.com [40.107.130.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58962606A333
	for <linux-sound@vger.kernel.org>; Tue,  8 Dec 2026 10:13:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58962606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foss.st.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=aXmBYinE
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=g2w3uRZUew5MTGCt/mKa8YfVGdS8yh//1Z11SZDiJfns3kck4F8iWA48cBpqgESBKm5hMhjAPrkR/0VQRlggWs8VnGijNmnM5TGjj2NTfZZ2pjRiICEYxIwM3VO3kvjPkRSmigEAOz9/mIB1Q3234gFpobxtMkPh8lDbx6dlsV/SiIpd8S8qeIS1o2/IeB5iyIzXWkUQ6RySGNrqkXCaL98N1nz+PxWjMte2h7/S14tjNFh8m0FEJcaoQ+yrq3Vnbq2dtnT8JCI9ABRaPvG736/ey4RvifulfVJ2Q5V+by+cXRU1ZpUjQ0Sr6NcTJ1RwnVyJreqgpTSJMPJrtg6iVQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=BKJ8z1zUfThRblK3waSeKvMnL0TKP9WRLlBLH8/B6xE=;
 b=B4Zk0TaKRB+QONqd5h/ZftKbtP8ZA+LUWZvWexqEvF3AmXhX2ETAHSmNFYjG2QYG7DbgxzSOBT6tekF1c2n1Oys5YIXpuPVxU7jHtDC1UxW7O5oST6pLdaoQMmQcJKMVTa4/pwv0kCPSKN1rFPaKe0aRgYJ8qDS9Dd+bDjcDmrjXcUUdQGnzhYujJ1jqmZUpcQaP52jOsKummKV00kxyybQndVUq/AizECpNwIS5oOm+RzVXcx/g1qzCmb0mnTavz+nma5BVpX2Gt/zIgcamYEUkC9HtJrBH+N4RiKcoYqfsmGsRYsjjueM8NEmFtdOtDtdlmuExpf2FbUEHU6HhPw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.60) smtp.rcpttodomain=gmail.com smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=BKJ8z1zUfThRblK3waSeKvMnL0TKP9WRLlBLH8/B6xE=;
 b=aXmBYinE/zq+Mp4OeHDYjrnIVFvN/CdZhczm9GIPBYWvHGnauB8qdGREbJ9KP7eh5WJKGxA8ZF5b4DMy1Bn2cFStFsDGe4D1tdUNT2KMgTld6N92pSnC/pWrEn93+yLPZ01x6aw87IshGz1f/GattvaB3FtJB6n3Yka70gZZ5XtObg92NbqD+WT7HnhutCGe3GOnY7YUUHfiRzURvpOqzlNsnTCKi7uXAo06RO23t+gX38vJZzIsv+2ZljaT5ZBk05K38nIScqxjbcTgDWeiakE4k8w8vjbD6rL5Fv7WGUOmD2XQ3h9gSsNqxI58DIo6WND8WGdDFra9vFkkWxSUNg==
Received: from AS4P190CA0047.EURP190.PROD.OUTLOOK.COM (2603:10a6:20b:656::11)
 by DU0PR10MB5386.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:10:328::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Tue, 8 Dec 2026
 10:13:16 +0000
Received: from DB3PEPF0000885B.eurprd02.prod.outlook.com
 (2603:10a6:20b:656:cafe::9b) by AS4P190CA0047.outlook.office365.com
 (2603:10a6:20b:656::11) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Tue, 8
 Dec 2026 10:13:16 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 DB3PEPF0000885B.mail.protection.outlook.com (10.167.242.6) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Tue, 8 Dec 2026 10:13:15 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 8 Dec
 2026 11:14:37 +0100
Received: from localhost (10.252.23.33) by STKDAG1NODE2.st.com (10.75.128.133)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 8 Dec
 2026 11:13:14 +0100
From: Olivier Moysan <olivier.moysan@foss.st.com>
Subject: [PATCH 0/2] ASoC: stm32: spdifrx: Fix control capture error
 handling
Date: Tue, 8 Dec 2026 11:13:03 +0100
Message-ID: <20261208-upstream_spdifrx_patches-v1-0-0bcf1d1b1e8b@foss.st.com>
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
X-B4-Tracking: v=1; b=H4sIADDYF2sC/yXMQQqDMBBA0avIrBvQgNr2KqWEOJnUKdSGmSiCe
 Hdju3yL/zdQEiaFe7WB0MLK36mguVSAo59eZDgUg61t19j6auakWch/nKbAUVaXfMaR1Nzi0Pf
 YYhdshJInocjrb/14/q3z8CbM5w/2/QA3bneHfAAAAA==
X-Change-ID: 20261208-upstream_spdifrx_patches-9fb77c5c6d2f
To: Arnaud Pouliquen <arnaud.pouliquen@foss.st.com>, Liam Girdwood
	<lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, Jaroslav Kysela
	<perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, Maxime Coquelin
	<mcoquelin.stm32@gmail.com>, Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Amelie Delaunay <amelie.delaunay@foss.st.com>, <phucduc.bui@gmail.com>
CC: olivier moysan <olivier.moysan@st.com>, <linux-sound@vger.kernel.org>,
	<linux-stm32@st-md-mailman.stormreply.com>,
	<linux-arm-kernel@lists.infradead.org>, Olivier Moysan
	<olivier.moysan@foss.st.com>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: STKCAS1NODE1.st.com (10.75.128.134) To STKDAG1NODE2.st.com
 (10.75.128.133)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DB3PEPF0000885B:EE_|DU0PR10MB5386:EE_
X-MS-Office365-Filtering-Correlation-Id: 9c0c06fa-c119-485e-c9f6-08df5513dfaf
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|376014|36860700016|23010399003|82310400026|261028144727099003|10067099003|56012099006|261022105027099003|261009223027099003|261021123027099003|261102123227099003|261026140227099003|261021121427099003|18002099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	aPVdSTkPasvK6ax9JNxmkA+/RpGeRNsrJ7wYxzduZwXEUwrUNq2IV1WjQ3TTo2AaE5WzpSl/zgdMjJ26zgvzgsWaTsdj8VEknTsmIyb3/KMDZqJKw378toQ7w6TgrHxyJSabeAW/65x9NmwdEi0LweWWFz36AMQ2A9V8hXTqy4mhnNaquI3BEbehJ+TvODuVSpcLBvCLvWZBY0B4vSPnNPhyigKgW2LeyockifxA9W2OBEEZGnwBMIUoo/06IaJgc0DKNmeb7l/X/e7UNajfx2cr/gFNAndjrQUi1pwhD22IhO+9/kO8azwdMX7Y9cDMXtOd+XnDU2Cw3gkEu+dbX+mgpGJhaghqxD+41PLm7F0t+jTGm1cF5bty/U2slLnH/6dUJe3Cb4njHJNrPN2k+qK11dWHJpvLy8ZMtMalE8F2uSlfDqt9M8BMVEtL2ESH9sJQIQyvOmXO7mgnWZ/FL0AsswozHlsisIHO+Ve5W1oe5Y+7mVHE+WlF/vfLqTiJ/qrDFcikA2egalQwWfRbPaUYTTT3M7gVQj7x05H1MV86Yb2aOVuawDTZuIaAmu8vjsag8eSwdP5Lklou79QKk1bCTsXgZTHhFywagaAzybXsQkhD9qa/2n7CxQQr2mh83XxXbVrJot65+au4dQSspAGtesjtuNEMZM/4e6wD1w70Ssh3iekA54x93iLMFjaORzo2aIKd99H3dGyqxSV0rg==
X-Forefront-Antispam-Report:
	CIP:164.130.1.60;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(1800799024)(376014)(36860700016)(23010399003)(82310400026)(261028144727099003)(10067099003)(56012099006)(261022105027099003)(261009223027099003)(261021123027099003)(261102123227099003)(261026140227099003)(261021121427099003)(18002099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	2y/3r55v45cmZtgBsPxIPCtn9ttQeDEhQqjn3V00yeyB4gw+YjT4hDX2mHBPpXxZBiYN+RUi3rN+UmCwbTMBebl56kHZcdkOBqJAJFNClt9FbUq89Z9JjSlkrp09lIgjoclhxlXrQMo5K5dR2kfq9UgU8LOZClexZWbpzWZjEEmyW5UGZmTl8J+3gX86e2gQOCCJl0l2NMb04pKEMoSBV1IEnLQsfcluGZC3pqwDDuxDcpKNpy5XTC/roTeHOcM8Hp8Acb6V2MwktdzxvhEaMQYkE24AiLebRcHP4Jh1rxn1fJXLOzC9TWRhyJi9f3mfwfEMfkFtwjUXtqv/7wTx9eOOkPfqD0i9BnzXUpoM5DBodB3+Ir6SWCsKqGlA3DiZc3V6tTRyiE7cRTEzNAMak9RcG/gg7p5Qv2EGbaF4hJcsw7Rf43iAb9782ASEVb1O
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 10:13:15.4349
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 9c0c06fa-c119-485e-c9f6-08df5513dfaf
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.60];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DB3PEPF0000885B.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU0PR10MB5386

This series fixes two error paths in STM32 SPDIFRX control capture.

The first patch stops the control DMA transfer when setup fails after
it has been started.

The second balances the synchronization refcount when enabling sync
interrupts fails: take the reference before enabling interrupts and
release it through stm32_spdifrx_stop() on the error path.

Signed-off-by: Olivier Moysan <olivier.moysan@foss.st.com>
---
Olivier Moysan (2):
      ASoC: stm32: spdifrx: Stop control DMA on setup errors
      ASoC: stm32: spdifrx: Balance refcount on control sync failure

 sound/soc/stm/stm32_spdifrx.c | 18 ++++++++++--------
 1 file changed, 10 insertions(+), 8 deletions(-)
---
base-commit: 55e3cceb79dd408d2ea5966541038485c0bd0137
change-id: 20261208-upstream_spdifrx_patches-9fb77c5c6d2f

Best regards,
--  
Olivier Moysan <olivier.moysan@foss.st.com>

