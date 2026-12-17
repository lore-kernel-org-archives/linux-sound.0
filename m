Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797505412;
	b=dKK064n19mM5XTGAy8Y69v/MdvwtRS2zUy+L9MYcZ84VXgUVnZVhyI2ADsCbvP5BY81N
	 iFWa8/Hsq/W+WQYj4IfeER8toAyn86PhCseoZa9/9LEsoeWLMcRx7fduTAyAJHyHLQpIe
	 HDgCI4avezjLTOR0Y7OFhXEiRlfs0jk5WNIzek/qly5bqO+Txsf5z7wngu0JBFqRAfc3+
	 iIlTKWnmdZqSLQ26vpWQ/0W/FemKh9torDtPdUi/eeW7qlgEsXe55bsxwRVpMOSJ8cOUg
	 OlRAm0atlegp1zAJSnsWLSAlESBtWmDeVukZSqDxXueWGpAmnJZ3dUfBrAOUlj9UOXw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797505412;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=GyX+f22yhnqBmSLWWCMfDngBKecsdPgA5J6RR6EETwQ=;
	b=1hmFTtCaZtfDjT1HgYDcrQDrCQh5kozAS9LATpHwU3wsySKeNMhmNgfeAGKrldnBj9jW
	 qR8OQlJ5Bk6+mRie4uRfqB96ChuR5caxsMrz1WBzsVkm8Os+m0H1SP267u0CbpqMQUP7o
	 Ylsf8Z65zltsGoIh64IvXUad3PK+8etXwxV36bptwJyZ+52meXhzetVzninpsw6DQyMAJ
	 zL23EsS1q3Ixle0vukytGVUUFY9s2YEAZ5xyr2e+F78+vJe7CY8HnPJODk+AV0q22/bCu
	 NFzqc2B0V+YMVWoVeTBhzT6wCEd2ayiRqLLkj5gPBiZJeFtu8YkXyeUFhZ+/44BgKtA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=QUXcw+n5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.11
Received: from CH4PR04CU002.outbound.protection.outlook.com (mail-northcentralusazon11013011.outbound.protection.outlook.com [40.107.201.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BD5F606A332;
	Thu, 17 Dec 2026 11:03:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BD5F606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=QUXcw+n5
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=lLd7gISPtLI0R5PssZHbc2pxbSX33feWhWLLjA0Tn9CDiakHajZofbSE+GoWmX5u4i/8g8NcD3ezALpz5P3QfdIIHeqatv//mm7am+QxCAJjzVYw+ueHvr8DfLDrnUtu2C3LIZEpXO1pRmoUV28bYtA34K2kCZ97p1HHFpFTDe6WvBFVEkZjhhHfu9Inpq/4/T9ygcyd4h39m+QKDKOvc4KKypMgVjZgSxqiJomjeMXvVUpUEb4M0DZgYADxs37qVAIWDRIR8s3ztb/Y8tRK5+AieiHqJnC2iQTYDmopqjXhy9J0AZffpokQnfIJME1UIfnnDW0GNb5ASMW6KmCplA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=GyX+f22yhnqBmSLWWCMfDngBKecsdPgA5J6RR6EETwQ=;
 b=msyY4sbcPF2Ar32qLfs20bkHHIRK5aV/jZdKK8P9Sm1eNA1gFv6wr0avOeYs+JUKJVgYHtYrCNamY9uPiZ/8ORg4/1Ef8aZutXfB9lNu0iwuLsshSuqMRjLz88VUyDkgYWEV8v1fSN8YC4IQ92XZRhL7VoEOVO3q/vbLM3CJyM9c+nTH0c+6K8qaei9yqXs38Sgw8si9v4n/6HlS+RFjakC4bk3wV/Zf5F1MEhyFXMozBT5DoZQW0LAbu3MGbpFh+Q7AhKqrDFkV/IBxTEk8LBJsujbPGI8429kESGpzc04Q8rKGDeNWb2LUpLj24/E8gM46ffgDQ1ccTxJBf0n+Gg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=GyX+f22yhnqBmSLWWCMfDngBKecsdPgA5J6RR6EETwQ=;
 b=QUXcw+n56rbq3u4oX74dPEslx9JHAWfGgQqCHVAGJSp/0L3EByHyVeGiRMuujMG1XMAq2ORDawLamPn0TGhs5TPw2/44uKqjVKPN4jc9zZ7H/Ahpd5qXvqRMYP96DTb5sYdDafO4lnjSPg8SRbKWpYlxtnELo1tGksCqDXsqXQE=
Received: from CH2PR18CA0052.namprd18.prod.outlook.com (2603:10b6:610:55::32)
 by DS5PPF51C2922E3.namprd12.prod.outlook.com (2603:10b6:f:fc02::986) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.18; Thu, 17 Dec
 2026 11:03:27 +0000
Received: from CH1PEPF0005BD5D.namprd02.prod.outlook.com
 (2603:10b6:610:55:cafe::15) by CH2PR18CA0052.outlook.office365.com
 (2603:10b6:610:55::32) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 17 Dec 2026 11:03:27 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 CH1PEPF0005BD5D.mail.protection.outlook.com (10.167.244.246) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Thu, 17 Dec 2026 11:03:27 +0000
Received: from SATLEXMB11.amd.com (10.181.35.170) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 17 Dec
 2026 05:03:23 -0600
Received: from Satlexmb09.amd.com (10.181.42.218) by SATLEXMB11.amd.com
 (10.181.35.170) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.17; Thu, 17 Dec
 2026 03:03:22 -0800
Received: from amd-System-Product-Name.amd.com (10.180.168.240) by
 Satlexmb09.amd.com (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57
 via Frontend Transport; Thu, 17 Dec 2026 05:03:19 -0600
From: Vijendar Mukunda <Vijendar.Mukunda@amd.com>
To: <vkoul@kernel.org>
CC: <yung-chuan.liao@linux.intel.com>, <pierre-louis.bossart@linux.dev>,
	<Sunil-kumar.Dommati@amd.com>, <venkataprasad.potturu@amd.com>,
	<Syed.SabaKareem@amd.com>, <Mario.Limonciello@amd.com>, <Poojitha.N@amd.com>,
	<deep.harsora@dell.com>, <lee@kernel.org>, <Richard.Gong@amd.com>,
	<linux-sound@vger.kernel.org>, <linux-kernel@vger.kernel.org>, "Vijendar
 Mukunda" <Vijendar.Mukunda@amd.com>
Subject: [PATCH v10 11/23] soundwire: amd: assert msg_lock is held in amd_sdw_read_ping_status()
Date: Thu, 17 Dec 2026 16:25:53 +0530
Message-ID: <20261217110108.3531886-12-Vijendar.Mukunda@amd.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217110108.3531886-1-Vijendar.Mukunda@amd.com>
References: <20261217110108.3531886-1-Vijendar.Mukunda@amd.com>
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
X-MS-TrafficTypeDiagnostic: CH1PEPF0005BD5D:EE_|DS5PPF51C2922E3:EE_
X-MS-Office365-Filtering-Correlation-Id: cfff2d40-8ae3-4659-7cec-08df5c2d60ac
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|82310400026|36860700016|1800799024|23010399003|11063799006|56012099006|22082099003|18002099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	qGJNylARtSCiy+anL0wa3QOaAbzvfExwXEtNm+l7OHsCBbyxTj9jTx9++oox6AZSXHkpUZnB2eI7u1ofSW36abyt2BgUp/VNBrIyqGJ0XpaNRvXpD9/AyynBo3URq2R1nPVIlmoSkPGMUR2ZKS1fqS49tEKfHPglFfIeXK2BrBylp7Xl1LWg5Pq5JTFhxQS2ht709mjoCkP1fcGxBiK7jrhn8wKIg4WaEvhr8cPu+LB0FG203Ltt0o7Hru3z8ouIN1ru57IfLrYMlcLFRbIAwCxK2nDPAs2QdIhJs6OV2/d3Wn8L7Mvxs+u27TIIhtZxfqfE5TAjIxfXqfL+oYSWyoVQJ78z9f6ei0GxFBQ7gRkAIh6hoqWX67ctzGYc8+zVdKTpJVy15YPH4K6RnBt5oqeEyY9ozLqyp73thp+TU71/fUaq5to8mrdmDqjouN6c2gEGKS0dI9mKg2AXPdwZ5LWLitAJ7GqwDM3MUv2AJBtW5GCUcR/Hw4HoMq94sFfDGivrCUyndx67BDMAu+T5mjT5vM1iHxk2HFc753E+FEbF6cDrN3T3BtBMAGxj+u8MXkMfvKSeNUW1KFJIfA5ICfnKvYZpjEppZ6arPdfHxK8iZg209W/z81wnB1PDtLU8QSV6J8+kF6Xa8OqnXlnfU20qC0bVd1L/xTHiZAoJmRXmtm5s3C0BPv3otusaQPbwi3hqiI+SjAfL1BM4m8FUdQ==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb10.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(82310400026)(36860700016)(1800799024)(23010399003)(11063799006)(56012099006)(22082099003)(18002099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	QOKOWiHJSg8/sblpjrOkFkTVZprxSJ7SnwvRzcUnQS62FDB5Ke5Ki86kyWSlS3Q9f7gWHW0e5MOdTGNXBHEUXdNR572SrTjMSp29aniS40VnxzBXMVxUe44EGBzRSBeu4Jdz0Ih4uhogKhN7F4HiPmLs2Cu43IJ0tbmcgakBOirbY/AV8jFfGMiKtWRgkZRSXetayr+NUlQ82vJVXT0EmZ5SAMkmQiq+Rql1RKyzCARqfVKiKiCTR0G8lkoHPPwzjywgFSaRLOwygNmOmi8PZDzYjqc74Fy2cILrcYl7RY/kU9rmyjIqz0Fpr8OuSU+CkvIvzDx3rC3+6llYIXotTbeBoToOZH8JWChAdtx+3Z5qElx8EKOtywVUsGhl+zjhmzKm2hGFOKaMUIJONkaGK7DcjAq6nBg1JnBmVlS8n5LNXUoM7w+x0akGVRb5NXdO
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 11:03:27.4785
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: cfff2d40-8ae3-4659-7cec-08df5c2d60ac
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CH1PEPF0005BD5D.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS5PPF51C2922E3

amd_sdw_read_ping_status() is always called from sdw_show_ping_status()
which holds bus->msg_lock. Add lockdep_assert_held() to document this
locking requirement and catch any future callers that omit the lock.

Tested-by: Deep Harsora <deep.harsora@dell.com>
Signed-off-by: Vijendar Mukunda <Vijendar.Mukunda@amd.com>
---
 drivers/soundwire/amd_manager.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/soundwire/amd_manager.c b/drivers/soundwire/amd_manager.c
index 17f10724c2aa..5efa8f77877b 100644
--- a/drivers/soundwire/amd_manager.c
+++ b/drivers/soundwire/amd_manager.c
@@ -562,6 +562,7 @@ static u32 amd_sdw_read_ping_status(struct sdw_bus *bus)
 	u64 response;
 	u32 slave_stat;
 
+	lockdep_assert_held(&bus->msg_lock);
 	if (amd_sdw_send_cmd_get_resp(amd_manager, 0, 0, &response))
 		return amd_manager->ping_slave_stat == U32_MAX ? 0 : amd_manager->ping_slave_stat;
 	/* slave status from ping response */
-- 
2.53.0

