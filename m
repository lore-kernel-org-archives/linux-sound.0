Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.152.168
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796307289;
	b=eGXQK4O0zP7obi0rKZqQl3jejhApUekB1rzcbotwG8ughCrgy0yRd6flgqvP3YpkUhvb
	 fAIlmRYuG6DUkeM0QjoDmrXlXGymTyx79x5uosc7uZHTr2UVBHRhUlpZ3I4tGqH9wUx75
	 YYYsiDD/Ik8BpD8R4ugFCJadvW3UMQ+0mGnOQEKmx0KhtgPlwgY5wq+PQw2E1vNno5Lq6
	 SnDaJLVszU8He0VvDbXOuObUED5VtHSbOgXUcIV3WDlM8Yp8CLmCrwEazpfh2TyYVX6n6
	 iYVZeVU8/bCI/W99vWf6napg6AbkbjsfAvJdqvyM/DQU0he2GeWPqdPqavE16a4iXNg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796307289;
	h=DMARC-Filter:Received:DKIM-Signature:Received:DKIM-Signature:
	 Received:Received:X-MS-Exchange-Authentication-Results:Received-SPF:
	 Received:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-EOPAttributedMessage:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:Content-Type:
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
	bh=PeyLnPYublG/0TqTtzgAgfGBW5ENa+28z1dMns/U44Y=;
	b=fHDbJCSodx+HE4SIJ+6F8RjDuu48K2vQlYE2FOVU2Vmvo4nEuEDLB5C5jNRnI+29N179
	 sQ1yT2gxcrlizhYqyH9MuXlq6j7xNqrcOSufb5L1o9LUKziSCEb1JPNIn0Ukxs9Z0m70L
	 Vt3/qSz/usf8ypo7oNdSFJsJplP6KHCYpLuVauyaN6omtaLh/84ZDxZ92RdlzsFfKTtoq
	 LBMPN384LhlPcNHlNz4Xt1PzI9hyTnaGkOKNysTK7yNzDHWcjUX/M+p7JsNFlCF8BPg8o
	 syuAc7EHz+gvC0Ux2pjqdaDELgtLCSWOgZhZJvFnqO354NaDSpyMondknf+ti+G20NQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=opensource.cirrus.com;
	spf=pass smtp.mailfrom=opensource.cirrus.com;
	dkim=pass header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=nBHtTOv1;
	dkim=pass header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b="M/8U0UKL";
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.152.168
Received: from mx0b-001ae601.pphosted.com (mx0b-001ae601.pphosted.com [67.231.152.168])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D240660A260D;
	Thu,  3 Dec 2026 14:14:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D240660A260D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=nBHtTOv1;
	dkim=pass (1024-bit key) header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=M/8U0UKL
Received: from pps.filterd (m0077474.ppops.net [127.0.0.1])
	by mx0b-001ae601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3Dbc4M3104830;
	Thu, 3 Dec 2026 08:14:27 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cirrus.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	PODMain02222019; bh=PeyLnPYublG/0TqTtzgAgfGBW5ENa+28z1dMns/U44Y=; b=
	nBHtTOv1SMi3FKjgTrAcsbEx/12Du1HWa1gRpSrU8MVnQNlVMj59TdCeIkZn7UnY
	nY9IzGrniZMCt1gqgMGAihHl3UpzDVJ7espnuLHS2Af1sBlKJxBcX9mDR72D63ED
	kpGBadvcUtoLpPcBmKiZSHje9lqtDv+o6KvzklBxe3wybf6/tYW1qkLQzInxeQIn
	Me58yV2Shl29461Fg3hWdi87Ooc2Vl47jNRfvnQjpvj9hvcuqLjSh/nTXZwVXboI
	7tfIdtKeUNM34XLApFsM2RYf7NUjA4lz0rSlGqCM8DizwBfoa3QzoQIbNjjGH2jF
	seeMzGpOWbZAjMBGNd3jJQ==
Received: from dm1pr04cu001.outbound.protection.outlook.com (mail-centralusazon11020087.outbound.protection.outlook.com [52.101.61.87])
	by mx0b-001ae601.pphosted.com (PPS) with ESMTPS id 4ja81fjrkf-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 08:14:27 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=cCVkk8mg58Rf1uUiz4ewilh1Z0ezT3sEhPu3X5KwJFrrgEw6dFWCctp+YXN16clWM1HEielLRiIJl7+B3hZ/EBgcHNbzF5/8h6/OPko3csMy6nrjkxqDLZANk4V5Kr1p7vJ5kVZIpx8ISsiTt3GilT1odtWg1nCkTgyMfF3UjwR61gzhLbdbv60YMCnTgi9GDO3lGiZIWyvhQ1QNEs/X0O2MD7dyvtdEYTOD2cf7rt06lEzx3/DAfTDj0M5EQxV49LTTRB3Fue+cgCcX7nVO/m0FHl38mz1bBe3vRtpCxBdRUIr6Sx05leuo7MBq9kpeZy28te6/feCWt8aXh+CAhg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=PeyLnPYublG/0TqTtzgAgfGBW5ENa+28z1dMns/U44Y=;
 b=JO45oLseCdMiz64+yD244H9jvHCzq/mGB9TRh+LkNAufZHm4fs6SkkKIZvMHUQoL4tmCPeaj20hS3tO1YVTnJ6SWy4xO/Srku2QeFL4aGZB6873n/Po0V+qgAmgGPEqy0cMwKvveJPp6SkKaW/ytQCfOnYgm9FRCjxz6PeSuOfGxYgFuTt8tRpc7mxbQFWCcMpE1Sml/+lR9JqqtPE200GoTU5UmRD+PJ8inrTQI/ptfQyHZ5T4MdoeQibc5nL3MBV9vRUwxEL9SQ65jvBpZHIZYiuT0RIWX9HunIP9HTRPUNil5kHGMZADr1brSxIpuAGpAxPkOLLJ0wMTzlXwRCg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=softfail (sender ip
 is 84.19.233.75) smtp.rcpttodomain=cirrus.com
 smtp.mailfrom=opensource.cirrus.com; dmarc=fail (p=reject sp=reject pct=100)
 action=oreject header.from=opensource.cirrus.com; dkim=none (message not
 signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=cirrus4.onmicrosoft.com; s=selector2-cirrus4-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=PeyLnPYublG/0TqTtzgAgfGBW5ENa+28z1dMns/U44Y=;
 b=M/8U0UKLViZwg4OKe2OXAcgbqk4Pa4J9yrqb1+XgQAKwM3mCTHtW5KCW+s94m3DJsAn9ViAJAhQXna+RRSaWvbL7TAKUDimcJFWeFWzc6pwG3V4U5+aJiyovQSkrRaim0m4dGVyhSeKirNyorwtZzQxF1NKS3G3ul6au4O4eHXU=
Received: from MW4PR03CA0244.namprd03.prod.outlook.com (2603:10b6:303:b4::9)
 by CH3PR19MB236671.namprd19.prod.outlook.com (2603:10b6:610:349::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 14:14:20 +0000
Received: from MWH0EPF000C6191.namprd02.prod.outlook.com
 (2603:10b6:303:b4:cafe::55) by MW4PR03CA0244.outlook.office365.com
 (2603:10b6:303:b4::9) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.11 via Frontend Transport; Thu, 3
 Dec 2026 14:14:20 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=softfail (sender
 IP is 84.19.233.75) smtp.mailfrom=opensource.cirrus.com; dkim=none (message
 not signed) header.d=none;dmarc=fail action=oreject
 header.from=opensource.cirrus.com;
Received-SPF: SoftFail (protection.outlook.com: domain of transitioning
 opensource.cirrus.com discourages use of 84.19.233.75 as permitted sender)
Received: from edirelay1.ad.cirrus.com (84.19.233.75) by
 MWH0EPF000C6191.mail.protection.outlook.com (10.167.249.106) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6
 via Frontend Transport; Thu, 3 Dec 2026 14:14:18 +0000
Received: from ediswmail9.ad.cirrus.com (ediswmail9.ad.cirrus.com [198.61.86.93])
	by edirelay1.ad.cirrus.com (Postfix) with ESMTPS id 17224406559;
	Thu,  3 Dec 2026 14:14:14 +0000 (UTC)
Received: from lonswws02.ad.cirrus.com (lonswws02.ad.cirrus.com [198.90.188.42])
	by ediswmail9.ad.cirrus.com (Postfix) with ESMTPSA id CCE3A822562;
	Thu,  3 Dec 2026 14:14:13 +0000 (UTC)
From: Stefan Binding <sbinding@opensource.cirrus.com>
To: Mark Brown <broonie@kernel.org>, Jaroslav Kysela <perex@perex.cz>,
        Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org,
        patches@opensource.cirrus.com,
        Stefan Binding <sbinding@opensource.cirrus.com>
Subject: [PATCH v3 7/8] ALSA: hda/cs35l41: rework how firmware requests are queued and flushed to prevent races
Date: Thu,  3 Dec 2026 14:13:09 +0000
Message-ID: <20261203141359.150688-8-sbinding@opensource.cirrus.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203141359.150688-1-sbinding@opensource.cirrus.com>
References: <20261203141359.150688-1-sbinding@opensource.cirrus.com>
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
X-MS-TrafficTypeDiagnostic: MWH0EPF000C6191:EE_|CH3PR19MB236671:EE_
Content-Type: text/plain
X-MS-Office365-Filtering-Correlation-Id: 13165556-28b8-4ad0-c56a-08df5147b863
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|61400799027|23010399003|36860700016|82310400026|376014|16102099003|22082099003|18002099003|10067099003|261021121427099003|56012099006|261026121527099003|261102123227099003|261022075727099003|261022105027099003|261021123027099003|261026140227099003|261028144727099003|261009223027099003|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info:
	sQkKXem6lMhkCgeGtOKBWNIQFYzSWzDVPbNDHjTkoB9/MLHQHMraVewK3EnWAB7YU1Gm/o5qxSpL91TU8eZc9Er6j0oqL/Zdoip7EB7V1PZlR1T5wIQsunw36PKAKrsW8vDfHV5B5uXiClMWUzSvSlVJrGSmApmDaz1P/sU3dAqFiOius6XvdUBtIyRHpiyOYXfyLTZDxDPwYiInUS+OytPhUQsiJjmqHwaiRPJhSMBtpwaHbqYHko+xMcPVMvz2fYKWv8cggICG73hkxAJt4bLjj7jpeRj267rvVm9heTxGH5PJnZ563obWAXDkkXscHFzq2ieMEY20yeZycVUtIxtKn1c4EMJLbLeGqxObOnoDgKTl9ysvA4aHjeIujjJ66vnbAVsHHa8fn/32lVckU6TP/XJ3VbdOuvA8hcJwRuEVAcJDfVxN2HlMQf/BId1cM001vigk08CX8rRFahLWvLaEl9DgcD77SQOlLyU6+E27Tuwcvk/Z7Ivgoazmn8YdlJz672rLrq+gAph8scsDRHbZiEwtBFE+jOTmoKU5Mb97bCUuOw0BvAaMtyM4tC0TAi1/r3IeSt6AVklu7qXK78XChel2y9qzif6fF4HEyzRdKpB8jqkkvsrSARlrO+htZULwApjJ/fZXN2lczDSx2B9lIK3+O02lBzNtPKu8PgkDlR0QaPIiVTH/cUY4xiozVqntNo/zZR7waixPEGkP3g==
X-Forefront-Antispam-Report:
	CIP:84.19.233.75;CTRY:GB;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:edirelay1.ad.cirrus.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(61400799027)(23010399003)(36860700016)(82310400026)(376014)(16102099003)(22082099003)(18002099003)(10067099003)(261021121427099003)(56012099006)(261026121527099003)(261102123227099003)(261022075727099003)(261022105027099003)(261021123027099003)(261026140227099003)(261028144727099003)(261009223027099003)(11063799006)(3023799007);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	ndF0oErrBz55oHlnmnQgekW2uLm1wEMDQDrq9MkUGnf2ru6vsv+FTfC/HkDIDTjhD4pcg/q4J4VvO97QqXdHVQeEoj50mX3sOSf+u3AnXfbjC52LWnYitMmDcvOj8RtqsXhC1R+qhTiW6XGRB3F5qWZRAmLrGRSLQ0sMqXV492zBkJbIhhPBoBa+J/B44/+LKRvFHv63pP9Uoe/MYPU+jIXY0X2eYkjlqznhi9tJP/cYREAxwx8W5H9uczo2BnesuqRl7OCEpovAAdXjFI1oCRHVDt5ChfiyziQbRSmi3o4wAad41QuC3QfRC7uKb37+OzL7JeMnDuCC6ZO9OkxWZ4mWe3HK3YgErmHiORq7GEMkRGZwyLHkSM5YUIjtpXjhtMIJX1ZYHBc7FIPD/t9Piz8MZzJEpQSzzpTrbl6l06ot8cbuBS5Ih+IYSIpmLZ7d
X-Exchange-RoutingPolicyChecked:
	aGLD6kFlt5htS5e7elaBy8YC/i4+KVud+p3RP0BBxCD3xniwMm9aTQbCJYAm/B1YAuaYvh4b8M7w7TM9PFMZ3G6TGc5KfShkVPPd9SWqW9K7nMyHByZi+RVP7NH2wW4eXEwyzySMOnkMVQrSasG2IxLhuX8wCtvIxOi0VCtBUEqV6pUTiqF6pA7OSYW00X5L/X0QzBFWjH5oGa555FZgzl4Mq9WYTCTLZ800Qi1wcLGgYQSAy3/bBenWrHJJYtRE3Cay6Myql0lSIJs+0968OppZjeKuvNX6c7F1jgCLYI+hHcQo7NzAdeuyViYGRehE2uF1KVyiW498oe2RAuLI0w==
X-OriginatorOrg: opensource.cirrus.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 14:14:18.4820
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 13165556-28b8-4ad0-c56a-08df5147b863
X-MS-Exchange-CrossTenant-Id: bec09025-e5bc-40d1-a355-8e955c307de8
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=bec09025-e5bc-40d1-a355-8e955c307de8;Ip=[84.19.233.75];Helo=[edirelay1.ad.cirrus.com]
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TreatMessagesAsInternal-MWH0EPF000C6191.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR19MB236671
X-Proofpoint-GUID: UEj0DnGRroxk084mZg9ARWcbFO-gK5SF
X-Proofpoint-ORIG-GUID: UEj0DnGRroxk084mZg9ARWcbFO-gK5SF
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA1NiBTYWx0ZWRfX9F/fSrkmx2Bz
 IOsvyFAhUj8DFTqX8XihJmlvvEATFIY8S5YAm5LT7EfZcId+tHUmcvb8dHat14zYgSP7ojxdmDi
 ucFS6PdGQ9S3tIwBqCG5nj1YLQrLg38=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA1NiBTYWx0ZWRfX60SLngX9pxO6
 Rig/9htKO1l1XRl+9oZJjogHIzsG4cIJ1zLeJ89CDZbhLJar1XacHMcdApub698NWIY+oVBKr+F
 mV5nQQAp6Y+PRmi53Mo3YMRZX4bxSYcFHLj9sFmejWLfUE6e9Z3RrZQWh8EJE9J5c19Qta/sTpd
 4FhVS6qWcJ2ii9Q7+qHrAv//wkT3lxwlnIeRr1IRT+UNbUMrXYh0Ro+jsDINKGbwllSK91OVF0y
 0fI/8oK/7YubYvN02VaEzzK/8u9Jw2dQN7X6jFwvrJc724RemWxl989PXnmB+moFSFepyOlpP4Z
 o0Njm7dPH25SGtcb49Oo5NMPb3x4C/K6jBDp37UjUnJmTp8WRlmIdRQRMJWlABVY+IJ5LvtYI1j
 0pJITST90KC7xwi17Ldfdt/hSwgIpSseDWeP4gjjLyL6Er2Ls9/TJ4NJWnYbYdWnWQZqCqVcvVe
 PRVMgwKuudyCLHr1VAA==
X-Authority-Analysis: v=2.4 cv=S7xMU4sP c=1 sm=1 tr=0 ts=6b117943 cx=c_pps
 a=uUOONCeAppmmVOxUvBiRog==:117 a=h1hSm8JtM9GN1ddwPAif2w==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=pUM-KoujPXoA:10 a=RWc_ulEos4gA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=iX4cTi3TZMoOKdANLEfx:22 a=KfkQE9S9VqCBgivYGm0O:22 a=w1d2syhTAAAA:8
 a=QZhCBxU6JqVPGuaT7xIA:9
X-Proofpoint-Spam-Reason: safe

Currently, in a small number of scenarios, the firmware on CS35L41 can
be reloaded:
- Using an ALSA control
- System Resume
- After Playback (after System Resume - if reload has not occurred)

In all these cases, the reload is done inside a work item and
scheduled on the default workqueue.

This should instead be queued on the system_freezable_wq, which ensures
that the work item is handled correctly during system suspend, where it
is not allowed to start whilst the workqueue is frozen.

There are 3 main scenarios where we need to ensure firmware load work
is flushed:
- Before System Suspend
- Before first playback after System Resume
- Error Paths

Register the driver for PM Notifications so that it can correctly flush
before suspending. Ensure any firmware work is either cancelled (if
pending) or flushed in the PM_*_PREPARE notification callbacks.
This ensures that the work item completes before any workqueues are
frozen. If the firmware load work item is still running when the
workqueue is frozen, then it would ordinarily be flushed, but may hang
on waiting for filesystem access in a call to request_firmware(), if
filesystem access requires work in a freezable workqueue itself.

Additionally, ensure that we flush the work before we start playback
after system resume. This ensures firmware is loaded before we restart
any playback after system suspend.

We also need to re-queue the firmware load in the PM_POST_* notifiers,
if the suspend was aborted before we finished suspending, but after
the PM_*_PREPARE notifier cancelled a pending firmware load.

Fixes: 88672826e2a4 ("ALSA: hda: cs35l41: Support System Suspend")

Signed-off-by: Stefan Binding <sbinding@opensource.cirrus.com>
---
 sound/hda/codecs/side-codecs/cs35l41_hda.c | 144 +++++++++++++++++----
 sound/hda/codecs/side-codecs/cs35l41_hda.h |   2 +
 2 files changed, 122 insertions(+), 24 deletions(-)

diff --git a/sound/hda/codecs/side-codecs/cs35l41_hda.c b/sound/hda/codecs/side-codecs/cs35l41_hda.c
index 51ac11270c88..e6ab53d5ba3a 100644
--- a/sound/hda/codecs/side-codecs/cs35l41_hda.c
+++ b/sound/hda/codecs/side-codecs/cs35l41_hda.c
@@ -12,6 +12,7 @@
 #include <sound/hda_codec.h>
 #include <sound/soc.h>
 #include <linux/pm_runtime.h>
+#include <linux/suspend.h>
 #include <linux/spi/spi.h>
 #include <linux/vmalloc.h>
 #include "hda_local.h"
@@ -603,13 +604,52 @@ static int cs35l41_init_dsp(struct cs35l41_hda *cs35l41)
 	return 0;
 }
 
+static void cs35l41_fw_load_request_unlocked(struct cs35l41_hda *cs35l41)
+{
+	/* firmware request is pending */
+	if (cs35l41->fw_request_ongoing)
+		return;
+
+	/* no need to request firmware load if DSP running state matches request */
+	if (cs35l41->cs_dsp.running == cs35l41->request_fw_load)
+		return;
+
+	/* block firmware load request if suspending */
+	if (cs35l41->suspending)
+		return;
+
+	cs35l41->fw_request_ongoing = queue_work(system_freezable_wq, &cs35l41->fw_load_work);
+}
+
+static void cs35l41_fw_load_request(struct cs35l41_hda *cs35l41)
+{
+	guard(mutex)(&cs35l41->fw_mutex);
+
+	cs35l41_fw_load_request_unlocked(cs35l41);
+}
+
+static void cs35l41_fw_load_cancel_sync(struct cs35l41_hda *cs35l41)
+{
+	cancel_work_sync(&cs35l41->fw_load_work);
+
+	guard(mutex)(&cs35l41->fw_mutex);
+	cs35l41->fw_request_ongoing = false;
+}
+
 static void cs35l41_shutdown_dsp(struct cs35l41_hda *cs35l41)
 {
 	struct cs_dsp *dsp = &cs35l41->cs_dsp;
 
+	if (!cs35l41->halo_initialized)
+		return;
+
 	cs35l41_set_default_tuning_params(cs35l41);
-	cs_dsp_stop(dsp);
+
+	if (cs35l41->cs_dsp.running)
+		cs_dsp_stop(dsp);
+
 	cs_dsp_power_down(dsp);
+
 	dev_dbg(cs35l41->dev, "Unloaded Firmware\n");
 }
 
@@ -617,7 +657,7 @@ static void cs35l41_remove_dsp(struct cs35l41_hda *cs35l41)
 {
 	struct cs_dsp *dsp = &cs35l41->cs_dsp;
 
-	cancel_work_sync(&cs35l41->fw_load_work);
+	cs35l41_fw_load_cancel_sync(cs35l41);
 
 	guard(mutex)(&cs35l41->fw_mutex);
 	cs35l41_shutdown_dsp(cs35l41);
@@ -811,6 +851,7 @@ static void cs35l41_hda_playback_hook(struct device *dev, int action)
 		pm_runtime_get_sync(dev);
 		break;
 	case HDA_GEN_PCM_ACT_PREPARE:
+		flush_work(&cs35l41->fw_load_work);
 		scoped_guard(mutex, &cs35l41->fw_mutex) {
 			cs35l41_hda_play_start(dev);
 		}
@@ -821,14 +862,7 @@ static void cs35l41_hda_playback_hook(struct device *dev, int action)
 		}
 		break;
 	case HDA_GEN_PCM_ACT_CLOSE:
-		scoped_guard(mutex, &cs35l41->fw_mutex) {
-			if (!cs35l41->cs_dsp.running && cs35l41->request_fw_load &&
-			    !cs35l41->fw_request_ongoing) {
-				dev_info(dev, "Requesting Firmware Load after HDA_GEN_PCM_ACT_CLOSE\n");
-				cs35l41->fw_request_ongoing = true;
-				schedule_work(&cs35l41->fw_load_work);
-			}
-		}
+		cs35l41_fw_load_request(cs35l41);
 
 		/*
 		 * Playback must be finished for all amps before we start runtime suspend.
@@ -925,6 +959,45 @@ static int cs35l41_ready_for_reset(struct cs35l41_hda *cs35l41)
 	return 0;
 }
 
+static void cs35l41_set_suspending(struct cs35l41_hda *cs35l41, bool suspending)
+{
+	guard(mutex)(&cs35l41->fw_mutex);
+
+	cs35l41->suspending = suspending;
+}
+
+static int cs35l41_hda_pm_notifier(struct notifier_block *nb, unsigned long action, void *data)
+{
+	struct cs35l41_hda *cs35l41 = container_of(nb, struct cs35l41_hda, pm_notifier);
+
+	dev_dbg(cs35l41->dev, "PM notifier action: %lu\n", action);
+
+	switch (action) {
+	case PM_HIBERNATION_PREPARE:
+	case PM_SUSPEND_PREPARE:
+	case PM_RESTORE_PREPARE:
+		cs35l41_set_suspending(cs35l41, true);
+		cs35l41_fw_load_cancel_sync(cs35l41);
+		break;
+	case PM_POST_HIBERNATION:
+	case PM_POST_SUSPEND:
+	case PM_POST_RESTORE:
+		/*
+		 * If suspending is still set, we are in the recovery path - reload firmware
+		 * after failed suspend
+		 */
+		if (cs35l41->suspending) {
+			cs35l41_set_suspending(cs35l41, false);
+			cs35l41_fw_load_request(cs35l41);
+		}
+		break;
+	default:
+		break;
+	}
+
+	return NOTIFY_DONE;
+}
+
 static int cs35l41_system_suspend_prep(struct device *dev)
 {
 	struct cs35l41_hda *cs35l41 = dev_get_drvdata(dev);
@@ -981,6 +1054,7 @@ static int cs35l41_system_suspend(struct device *dev)
 		dev_err(dev, "System Suspend Failed, not ready for Reset: %d\n", ret);
 
 	dev_dbg(cs35l41->dev, "System Suspended\n");
+	cs35l41_set_suspending(cs35l41, false);
 
 	return ret;
 }
@@ -1089,12 +1163,7 @@ static int cs35l41_system_resume(struct device *dev)
 		return ret;
 	}
 
-	guard(mutex)(&cs35l41->fw_mutex);
-
-	if (cs35l41->request_fw_load && !cs35l41->fw_request_ongoing) {
-		cs35l41->fw_request_ongoing = true;
-		schedule_work(&cs35l41->fw_load_work);
-	}
+	cs35l41_fw_load_request(cs35l41);
 
 	return 0;
 }
@@ -1331,9 +1400,11 @@ static int cs35l41_fw_load_ctl_put(struct snd_kcontrol *kcontrol,
 		return -EBUSY;
 	}
 
-	cs35l41->fw_request_ongoing = true;
+	guard(mutex)(&cs35l41->fw_mutex);
+
 	cs35l41->request_fw_load = ucontrol->value.integer.value[0];
-	schedule_work(&cs35l41->fw_load_work);
+
+	cs35l41_fw_load_request_unlocked(cs35l41);
 
 	return 1;
 }
@@ -1475,7 +1546,7 @@ static int cs35l41_hda_bind(struct device *dev, struct device *master, void *mas
 	struct cs35l41_hda *cs35l41 = dev_get_drvdata(dev);
 	struct hda_component_parent *parent = master_data;
 	struct hda_component *comp;
-	int ret = 0;
+	int ret;
 
 	comp = hda_component_from_index(parent, cs35l41->index);
 	if (!comp)
@@ -1505,8 +1576,6 @@ static int cs35l41_hda_bind(struct device *dev, struct device *master, void *mas
 		dev_dbg(cs35l41->dev, "Firmware Autostart is disabled.\n");
 	}
 
-	ret = cs35l41_create_controls(cs35l41);
-
 	comp->playback_hook = cs35l41_hda_playback_hook;
 	comp->pre_playback_hook = cs35l41_hda_pre_playback_hook;
 	comp->post_playback_hook = cs35l41_hda_post_playback_hook;
@@ -1521,9 +1590,18 @@ static int cs35l41_hda_bind(struct device *dev, struct device *master, void *mas
 
 	mutex_unlock(&cs35l41->fw_mutex);
 
+	/* Create the necessary controls, do not create them under fw_mutex */
+	ret = cs35l41_create_controls(cs35l41);
+	if (ret) {
+		dev_err(cs35l41->dev, "Failed to create controls: %d\n", ret);
+		goto err;
+	}
+
 	if (!device_link_add(&cs35l41->codec->core.dev, cs35l41->dev, DL_FLAG_STATELESS))
 		dev_warn(dev, "Unable to create device link\n");
 
+	register_pm_notifier(&cs35l41->pm_notifier);
+
 	dev_info(cs35l41->dev,
 		 "CS35L41 Bound - SSID: %s, BST: %d, VSPK: %d, CH: %c, FW EN: %d, SPKID: %d\n",
 		 cs35l41->acpi_subsystem_id, cs35l41->hw_cfg.bst_type,
@@ -1531,6 +1609,16 @@ static int cs35l41_hda_bind(struct device *dev, struct device *master, void *mas
 		 channel_name[cs35l41->hw_cfg.spk_pos],
 		 cs35l41->cs_dsp.running, cs35l41->speaker_id);
 
+	return 0;
+err:
+	memset(comp, 0, sizeof(*comp));
+	cs35l41_fw_load_cancel_sync(cs35l41);
+	scoped_guard(mutex, &cs35l41->fw_mutex) {
+		cs35l41->request_fw_load = false;
+		cs35l41_shutdown_dsp(cs35l41);
+	}
+	cs35l41->codec = NULL;
+
 	return ret;
 }
 
@@ -1545,11 +1633,18 @@ static void cs35l41_hda_unbind(struct device *dev, struct device *master, void *
 		return;
 
 	if (comp->dev == dev) {
+		guard(pm_runtime_active_auto)(dev);
+
 		device_link_remove(&cs35l41->codec->core.dev, cs35l41->dev);
 		memset(comp, 0, sizeof(*comp));
-
 		cs35l41_remove_controls(cs35l41);
-		cancel_work_sync(&cs35l41->fw_load_work);
+		unregister_pm_notifier(&cs35l41->pm_notifier);
+		cs35l41_fw_load_cancel_sync(cs35l41);
+		scoped_guard(mutex, &cs35l41->fw_mutex) {
+			cs35l41->request_fw_load = false;
+			cs35l41_shutdown_dsp(cs35l41);
+		}
+
 		cs35l41->codec = NULL;
 	}
 }
@@ -1981,6 +2076,7 @@ int cs35l41_hda_probe(struct device *dev, const char *device_name, int id, int i
 	cs35l41->irq = irq;
 	cs35l41->regmap = regmap;
 	cs35l41->control_bus = control_bus;
+	cs35l41->pm_notifier.notifier_call = cs35l41_hda_pm_notifier;
 	dev_set_drvdata(dev, cs35l41);
 
 	ret = cs35l41_hda_read_acpi(cs35l41, device_name, id);
@@ -2087,7 +2183,7 @@ void cs35l41_hda_remove(struct device *dev)
 	struct cs35l41_hda *cs35l41 = dev_get_drvdata(dev);
 
 	component_del(cs35l41->dev, &cs35l41_hda_comp_ops);
-	cancel_work_sync(&cs35l41->fw_load_work);
+	cs35l41_fw_load_cancel_sync(cs35l41);
 
 	pm_runtime_get_sync(cs35l41->dev);
 	pm_runtime_dont_use_autosuspend(cs35l41->dev);
diff --git a/sound/hda/codecs/side-codecs/cs35l41_hda.h b/sound/hda/codecs/side-codecs/cs35l41_hda.h
index 64ee70c31a43..b374836e8537 100644
--- a/sound/hda/codecs/side-codecs/cs35l41_hda.h
+++ b/sound/hda/codecs/side-codecs/cs35l41_hda.h
@@ -78,6 +78,8 @@ struct cs35l41_hda {
 	struct work_struct fw_load_work;
 	struct snd_kcontrol *fw_load_ctl;
 	struct snd_kcontrol *mute_override_ctl;
+	struct notifier_block pm_notifier;
+	bool suspending;
 
 	struct regmap_irq_chip_data *irq_data;
 	bool firmware_running;
-- 
2.43.0

