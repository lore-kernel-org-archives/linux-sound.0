Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.152.168
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796307276;
	b=H1ivhsPCJAiaIPMKGdkg8Rw/MiyTSeHkvT7EXIwqWjBuHpJn51UJlR4sNf9DWqh3FR73
	 AwmVlENfqDAnAoijCYz8LkOs1937ZzrXzsgfM02WJYlyVtPwovmIcSKgHogTIuzjiF5h6
	 Qk5tiHhQCt0BcJnKRZi99RfvzC4/gVZ1CPxlgQ+829ffQQkH5GCYT4+QGza7V131nIlFL
	 RK0lbbBpZ0lTtnv9sVabgQp/31p40P367tMrDAb9SO7U4cnuwJf0h7m2hRo++A6Nc2yK+
	 cj60DnUt43ewD6APflj2KrU9a9YQBbcJUSiiT9CXQhdHQTK1nNTURSEgV4zzXdyhMLQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796307276;
	h=DMARC-Filter:Received:DKIM-Signature:Received:DKIM-Signature:
	 Received:Received:X-MS-Exchange-Authentication-Results:Received-SPF:
	 Received:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:Content-Type:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-OriginatorOrg:X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Reason;
	bh=97vaxRQmmjX2zgsfftOoGhJv6ZRFy/Tf93f3eWnVEXQ=;
	b=1+LK1/qr5QVz/lW+PqCR6rWQf91jnUtvK3tsglGc9AgEMF442QvxNMOZMwRRtvUQKIu5
	 SGtFpTeqFg8vsLlRlMAfpx7rJ5l8birzydXnilmVgJiZ05HYu4TY/JLCKhkOEZcIIwip4
	 J/ozAcNpnFbEFZB2FQKD+hywSD/KAYUFfYCP+6OS5A/QqfpTYBfo73wM1myhcKhkbyOy8
	 gBfqyw9Xds+7S+gTjer/DajWUn8rfyb5meJmtfax7PYYaiC4FOC1Zgq0oxEGZXazTL9JP
	 smAncSLUaK7U7fpYbftAoCiQPZFFg7ebDApQQkSv4yu0tfYdsKCKVZmKib/oc+odWnQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=opensource.cirrus.com;
	spf=pass smtp.mailfrom=opensource.cirrus.com;
	dkim=pass header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=TUys94C8;
	dkim=pass header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=bRkZgJE4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.152.168
Received: from mx0b-001ae601.pphosted.com (mx0b-001ae601.pphosted.com [67.231.152.168])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51AE6606A330;
	Thu,  3 Dec 2026 14:14:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51AE6606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=TUys94C8;
	dkim=pass (1024-bit key) header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=bRkZgJE4
Received: from pps.filterd (m0077474.ppops.net [127.0.0.1])
	by mx0b-001ae601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3Dbc4J3104830;
	Thu, 3 Dec 2026 08:14:19 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cirrus.com; h=cc
	:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=PODMain02222019; bh=97vaxRQmmjX2zgsf
	ftOoGhJv6ZRFy/Tf93f3eWnVEXQ=; b=TUys94C8PkRZnn8RdZo3uDhCWXuAFmvj
	dy9GhEt7HgULrBW8B2kaDLeKr54p8fB8lROtvNWsTeb1BxXO/eGZ1VQ1LowdC1+d
	8/pGwaD/al1bsr6UmUwuJJNYFkx6tXp1pUxajzaDxbWpoVAqJ/2bB5pxHbYXaYQ7
	fj8Ppbjw5gbM1EeqpWjXwPzN0hM9pr7o/GTSFDO2nK1o9YzWne7vTxoN9Jw3SzVa
	TBk9WpXda5/e4zMzd1MCHiXDxzTD6K3wxstTJUUoHHQ4xumio7LXW7ugUxDEkI+U
	wYqiBCRBZ1DCeCrduDIIn8JlvD2japcI8qFNjL1Q+8ugbjx14JOXeg==
Received: from ph8pr06cu001.outbound.protection.outlook.com (mail-westus3azon11022133.outbound.protection.outlook.com [40.107.209.133])
	by mx0b-001ae601.pphosted.com (PPS) with ESMTPS id 4ja81fjrk2-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 08:14:18 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=eHZClsuwO6HoqPaN0T+BTiG5coJd65VB/ZIJa1cyWJQhQHOe5uFShN/+8gKodVzPaCoXdyQLH/L+yRwLbSTLrpQiWh2PaL60bZxYa0wUTxRQWjdIlbGm5w8/YOew+dj3tQECE1Wa5NHQWeNFTNwl4HiwdrdxmAMPM9+OEjpWLJBvsGR3Whw5vFEuDz6VG3bhFg/lDSeU8Z0ChF0f7Kc7a5zpSJAz2abze39p89/hym5g1ZvOZ3n/bjlnHi/QLkdUVcwSHzhfM1zs19m4aF/daaxu4W4EICyGriBGNfGcbfqnfO72Lww85vDTP4u56ulHYfaSXePR0sNdwQScAjpYOQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=97vaxRQmmjX2zgsfftOoGhJv6ZRFy/Tf93f3eWnVEXQ=;
 b=Ku2O1a+4LastTJTN0swEe/t2DoAirNwrXkF58Q/6jSo/9VTvy+JUo3z/l+Kg9uFAX2kMo9rjb8lBIYApcequREN/+nM5KKHIvMUVl2iUuaSPpBr3IU2erlRBQKJUHMqL205L2wZMux3HhP93WWn04cmDWD629p7/QvQCLiZzsFpbNGi7dyJpmHdPK9R2zysB6nz/foR502LmINSHviIoRBYZYkESD9hmNOojvT7ljOksD/H+3DnnU00vM/+THKeETCG1EI3GL4d92IzNuS6+uCeM1uAk0g8lByyCSFUJgsecY5+LKOv/LL5D4jsTl1DeDdcraKqV2xmlzXShYse+zA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=softfail (sender ip
 is 84.19.233.75) smtp.rcpttodomain=cirrus.com
 smtp.mailfrom=opensource.cirrus.com; dmarc=fail (p=reject sp=reject pct=100)
 action=oreject header.from=opensource.cirrus.com; dkim=none (message not
 signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=cirrus4.onmicrosoft.com; s=selector2-cirrus4-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=97vaxRQmmjX2zgsfftOoGhJv6ZRFy/Tf93f3eWnVEXQ=;
 b=bRkZgJE4dcy2VlCvoQu9piuOie32NI7MpwH6DZSjMpncWBs3gjbXjNVOrDci44vx2sRMGi8rT366AmvEoedHXau6Qd7TtIYpai75uF59lQ9o0vzBXg0OeApnRdjOU30+uElbuyPiI1fS4coaMAYnmc4eXoegO9alnXE2azHW+X4=
Received: from CY8PR10CA0021.namprd10.prod.outlook.com (2603:10b6:930:4f::9)
 by SA3PR19MB9405.namprd19.prod.outlook.com (2603:10b6:806:492::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Thu, 3 Dec
 2026 14:14:16 +0000
Received: from CY5PEPF00000E79.namprd02.prod.outlook.com
 (2603:10b6:930:4f:cafe::62) by CY8PR10CA0021.outlook.office365.com
 (2603:10b6:930:4f::9) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.12 via Frontend Transport; Thu, 3
 Dec 2026 14:14:15 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=softfail (sender
 IP is 84.19.233.75) smtp.mailfrom=opensource.cirrus.com; dkim=none (message
 not signed) header.d=none;dmarc=fail action=oreject
 header.from=opensource.cirrus.com;
Received-SPF: SoftFail (protection.outlook.com: domain of transitioning
 opensource.cirrus.com discourages use of 84.19.233.75 as permitted sender)
Received: from edirelay1.ad.cirrus.com (84.19.233.75) by
 CY5PEPF00000E79.mail.protection.outlook.com (10.167.247.41) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6
 via Frontend Transport; Thu, 3 Dec 2026 14:14:14 +0000
Received: from ediswmail9.ad.cirrus.com (ediswmail9.ad.cirrus.com [198.61.86.93])
	by edirelay1.ad.cirrus.com (Postfix) with ESMTPS id 832A0406540;
	Thu,  3 Dec 2026 14:14:12 +0000 (UTC)
Received: from lonswws02.ad.cirrus.com (lonswws02.ad.cirrus.com [198.90.188.42])
	by ediswmail9.ad.cirrus.com (Postfix) with ESMTPSA id 4929A82026C;
	Thu,  3 Dec 2026 14:14:12 +0000 (UTC)
From: Stefan Binding <sbinding@opensource.cirrus.com>
To: Mark Brown <broonie@kernel.org>, Jaroslav Kysela <perex@perex.cz>,
        Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org,
        patches@opensource.cirrus.com,
        Stefan Binding <sbinding@opensource.cirrus.com>
Subject: [PATCH v3 0/8] Fixes and improvements in CS35L41 HDA driver for System Suspend/Resume
Date: Thu,  3 Dec 2026 14:13:02 +0000
Message-ID: <20261203141359.150688-1-sbinding@opensource.cirrus.com>
X-Mailer: git-send-email 2.43.0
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
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY5PEPF00000E79:EE_|SA3PR19MB9405:EE_
Content-Type: text/plain
X-MS-Office365-Filtering-Correlation-Id: 90174344-fd9d-48f4-1da0-08df5147b5bc
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|82310400026|376014|36860700016|61400799027|16102099003|18002099003|10067099003|11063799006|56012099006|261028144727099003|261026140227099003|261022075727099003|261021121427099003|261021123027099003|261022105027099003|261102123227099003|261009223027099003|261026121527099003;
X-Microsoft-Antispam-Message-Info:
	o1eky08HorvSPdxA/YUix+TG2E4vIbPvEAEzRK2hcGEA/1SsV/ihr5om66TD4oD+qf+WD4ys4bNs8dhVZtT5N9R2VZPuOGZWHk1B6gjdUoXy8AjAm8mG0BEmx276YQeZp7l82o2+pFW4CBciHAecYyqH0rEyTfJpXvBADJdgXjTS5A2lzJx8Qy5lGeXQeIkHcSZ5eA4LVkSdDT6LjOP3EH/5Akf/mL+aLwTivS7fsYvtGB4Fp2E9jQXYcEF9QbG2Pk6ZCxyIVqn7yqXWCVLHDsj+CT0Bq/H9CSmldDZpUPZJhwwz2OIFiZ/ve8eSBqZGFtdVWjqxjRAtfO2ndDl16CSYkNKetXuLTqtv7eVxCo9H9VZbPl5nsDTgpPU6bTxEmliB5P35NUEzeKBdcWXmYXb60Kt0Gn71XGXBMn7bFTeQiIzYpxnxU3ECrPLkpp7BIBMPoePpCctfXCPJVYqWYFBK5wQnR+Cl0I0rXBzDaf3AfpyQ95UNqTJJKTy9Go82M4BtLotYFcsaChwZoljze16BjnFZTHzxhMC5Xj9XoUDWlxUXoesYu6nOuC3x3U1fIkEK774dTx3EBZSf7bPdqVz3TN/QbfUwyscMUMQKQshXm7gUiUic4QOiJ2oeEfvlmg1x+csH6ZGELDqbKrBM4pdhFOsZ3loFUI1+/aYkt+n8QJnXodkn3GYuMxj5gHGsOkQdqc5pcV9v+WUJnIMEkw==
X-Forefront-Antispam-Report:
	CIP:84.19.233.75;CTRY:GB;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:edirelay1.ad.cirrus.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(23010399003)(82310400026)(376014)(36860700016)(61400799027)(16102099003)(18002099003)(10067099003)(11063799006)(56012099006)(261028144727099003)(261026140227099003)(261022075727099003)(261021121427099003)(261021123027099003)(261022105027099003)(261102123227099003)(261009223027099003)(261026121527099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	YM4Pars57hPG2SR844XXAOROm0xc6tV7tE5G36IfxbvU3ss8QvifSd2mz12X17433d62eD/AfLIaRg9uoJF5dZN4Wc9zac7vRR5TlVMSTzRgaovt2cvdjtdMDcf5ZJvsj6+ADZtPL9eYLQyL2Wri37I2JID0JZJIcs0RsDSdbsQUQBCUumC10ozPuF2qk7t0bWUgxG4XeHaXW7kc3S+G9+ugdpw1dfHYX6A8y1yEEftTJH7uUNBsgzThOhk8p6KNR/hnSB9ar0ewd4h4qjFP/G5a1Zvmmmdz4VneXoVOU9JJSN0DZGVIOT8GLuM33DRKJloy8/NeeST7bwzcRy+786tcR+H1oKUwBfc5goj5M+cOCTVInptrBrfytW+TVySQ+7Dh2viQZYkH+ifuxfFdQoQXybIgSBv8zkZ63n58DZl0mpTFCpimndJ67S85iDFV
X-Exchange-RoutingPolicyChecked:
	KlPzzUpSfYI+Z42S1wt1qR239HgKSoUzu5CGC1r+1CjeERDXA9xFizpA3QdsVM/w1F8uRjMzNnH+pJDIj65YDQnC/ZmoTB118HJjPPAoBhQPzS2HD400/ipcmaqbr4I7ABT+RvHjNhYsu0seNlqm+2xM9vx8zWJYSVeR2l+Dcsz3U6Py7RrxQHm2VcA3KkzG+r8guE/qBNWD44bELhSelRUb6tIwkp9yxkowANAZTZsIqmZht9Hz8M/P953zz68b8rMkVOSkYmF1xPvbjGJ2MXJ/qCn4b6x7OFfd4t3oAcpiTOorZ9m5YQWm8oZIvSTRYAQBDEyBG7AH3gT/1ClbEA==
X-OriginatorOrg: opensource.cirrus.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 14:14:14.0605
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 90174344-fd9d-48f4-1da0-08df5147b5bc
X-MS-Exchange-CrossTenant-Id: bec09025-e5bc-40d1-a355-8e955c307de8
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=bec09025-e5bc-40d1-a355-8e955c307de8;Ip=[84.19.233.75];Helo=[edirelay1.ad.cirrus.com]
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TreatMessagesAsInternal-CY5PEPF00000E79.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR19MB9405
X-Proofpoint-GUID: uLNXOWeLmcsHdxdCuwfRmtWvisDBOdVo
X-Proofpoint-ORIG-GUID: uLNXOWeLmcsHdxdCuwfRmtWvisDBOdVo
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA1NiBTYWx0ZWRfX6oGZ5LDAybMy
 6f3O7L+akPw6ZD5dZ31hBNOLjiRcU3XF3J9LbbXWDfiozGyyaz6z8MoE6fWGgPaYJ7hOTo1qZ8C
 2DkEAH86niHt0pwDgYiUygTE0KpMDv4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA1NiBTYWx0ZWRfX1UILMgksBjJA
 wlpA6XPi9T445nFtrtnPFAS0hw39hpdwqJ/QYrbQ34GQtD7RklxCArMRQ6eA7x1ORX+z/GIIsLZ
 QELejNVf557XUeboP8bfOhvqRL4XAk6g6yr4mnwN9rjRyMsaqu7v3j3oy1xViIoZ1VnV/88g/oC
 Ydqtg6CrYFQn9yzfu0DdFRwFvA+5uZdtLbpCUZWEhrX7epL0zyMshYRmsietmcoLTjXJ0cppA2J
 xrUnmOvwVEu+pDr2uBgubuAFU+GSZidTyBBGIIZEOJnuAN/cpc3X+VQyTrf0KEv61/QXoNt4Nvi
 PRHPgGyik80CJoUmQyw5OJ+NotHvl8abvCbCEo8mAJKD72RG+nt+dwLiwZJj56dh7DEmH5qFCGd
 swbJze/P3b/W09HkkUXkn/guCyg9HCB9rWd9PKIfIvhJOrO3XW5mtLvfbUJeZVuZnRU95hARcWA
 1PGOU5g4448tqlxYjow==
X-Authority-Analysis: v=2.4 cv=S7xMU4sP c=1 sm=1 tr=0 ts=6b11793a cx=c_pps
 a=o+9IzLN2JPavfcgUIASn6g==:117 a=h1hSm8JtM9GN1ddwPAif2w==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=pUM-KoujPXoA:10 a=RWc_ulEos4gA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=iX4cTi3TZMoOKdANLEfx:22 a=KfkQE9S9VqCBgivYGm0O:22 a=Ag26XSMlsF4RbzoVVwUA:9
X-Proofpoint-Spam-Reason: safe

A number of issues in system suspend and system resume have been reported
on the CS35L41 HDA driver. These patches fix some of the issues, as well
as improve the suspend/resume code in the driver.

The main issues resolved are:
- CS35L41 boot issues after system resume (on SPI systems using S4 hibernation)
- a deadlock during system suspend due to a race condition with the filesystem

Also included is a patch to prevent issues with IRQs during suspend/resume.

In addition, there are 3 patches which prepare the driver for these
improvements and fixes:
- ALSA: hda: cs35l41: Remove redundant lock_system_sleep() calls
- ALSA: hda: cs35l41: Unset irq if not used or configured
- ALSA: hda/cs35l41: Remove support for alternative firmware types

Changes since v2:
- Patch 7: Ensure dsp is shutdown in unbind path, requested by Sashiko
- Patch 8: Added patch to ensure reset on SPI device during suspend abort

Changes since v1:
- Patch 2: Added Fixes tag requested by Sashiko
- Patch 4: Moved disable_irq call before suspend, and moved reset GPIO
  toggle into resume_early, as requested by Sashiko
- Patch 7: ensure DSP is shutdown on bind failure, as requested by Sashiko

Stefan Binding (8):
  ALSA: hda: cs35l41: Remove redundant lock_system_sleep() calls
  ASoC: cs35l41: Prevent software reset when using SPI
  ALSA: hda: cs35l41: Unset irq if not used or configured
  ALSA: hda/cs35l41: Split System Suspend/Resume callbacks
  ALSA: hda/cs35l41: Remove support for alternative firmware types
  ALSA: hda/cs35l41: Store filenames of successfully loaded firmware and
    tunings
  ALSA: hda/cs35l41: rework how firmware requests are queued and flushed
    to prevent races
  ALSA: hda/cs35l41: Ensure SPI devices are always reset during system
    suspend

 sound/hda/codecs/side-codecs/cs35l41_hda.c | 521 +++++++++++++++------
 sound/hda/codecs/side-codecs/cs35l41_hda.h |  14 +-
 sound/soc/codecs/cs35l41-lib.c             |  50 +-
 3 files changed, 434 insertions(+), 151 deletions(-)

-- 
2.43.0

