Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.149.25
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796059045;
	b=F2PvX0C6acDWQVOgV83uayoh+edRwZi4xWPVZeGMWnkUG+8cY3LQJqmwJxXapysXcMp1
	 SwMOv3pYl2zGhi3wTTF3h34PgLPeUxvOOKpAJO2tVU1CiBVwhoOJTFrSU2FpdeyE9Ichz
	 7ynT/ODB0mNO3OacOeylwXm53HQPb7UD2H9hdWI5ZPATTUeXGjYFwE0o8/98N5FKR6KyH
	 VAKxacIxn2mpIYxTyEAtR5xXnsdnTz11GbTCp/nnHtCrrfISXo3qOGgdKZ68dCG16rC1n
	 k5W9l9rp5Tee2mn4aAKlg+B01yd399sFg22np8/eo0mMeOHquzEusU5sQbmRjg2yPhA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796059045;
	h=DMARC-Filter:Received:DKIM-Signature:Received:DKIM-Signature:
	 Received:Received:X-MS-Exchange-Authentication-Results:Received-SPF:
	 Received:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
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
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Reason;
	bh=sqWfcdD7NaSh0sIfJurkIc1ItycQxJkayLKAa2de5L0=;
	b=kwJP1AtlIN3L/g7SIqZTo0kFIKlBZRSHgsCLtcHm6qteyyLGYoXdiu9VqsTlr4CTzZXs
	 xIrT/8yTPwhwoN2zvzG6oshzizNuO1ifsdLX9iLz9/5PY77DGsnfNdCOe8aDrmnomXvs9
	 hmFsRgu/d+ytJnAft6fpA7jreaHWreFqUBSh3JXCEgSVkp8oTPfQswZTBGjE/jHUwtRE0
	 4JfIeHQxIn4FzbyRE9I4n3y1/z0QRzdS7g2CzDze6lFe5WbDPDRjeeEanmqJOuFTzzDo/
	 +XIo+F0iaa39d5mBfr7yooxd5uKA3m8/J4gBIxH3c17l4Ie5ccjxd7+FZVZxAj6xQQg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=opensource.cirrus.com;
	spf=pass smtp.mailfrom=opensource.cirrus.com;
	dkim=pass header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=L5Xkf6va;
	dkim=pass header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=sdGFt8DG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.149.25
Received: from mx0b-001ae601.pphosted.com (mx0a-001ae601.pphosted.com [67.231.149.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 649AF606A32A
	for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 17:17:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 649AF606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=L5Xkf6va;
	dkim=pass (1024-bit key) header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=sdGFt8DG
Received: from pps.filterd (m0077473.ppops.net [127.0.0.1])
	by mx0a-001ae601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUGGm1l1214729;
	Mon, 30 Nov 2026 11:16:47 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cirrus.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=PODMain02222019; bh=sqWfcdD7NaSh0sIfJu
	rkIc1ItycQxJkayLKAa2de5L0=; b=L5Xkf6vawY6OyRe+HOZLpiZKhlnfNNwCX7
	KSLuQ2FzWKOU70Y+M2cFU3Lt3UjcHByu6TOdiq/lcLvx8onRTzZ10/TS3TItFCpQ
	oFByxKX+Q/yeNIZ05P4kOKnY5HBuO9lLvcPN6LmGUg+MQJAlEHkdYf5fS3UOWvTo
	H727aocoJgdlTbmXqSGYleQKOEg9GYAkthlwFgwJV4tkxygU9cm+lQPkkLxHG1+c
	73zqG3cASE+1Tdawd+ZQnPrgqme9TQsBFRhgT6A/GiDyNVUNDO0N/3iC7lWRDRG4
	D1rq/L8+ELT9pLxwQOTvpVMRN3NU9REawwjdyYZrG4ZACjeCmdSA==
Received: from sn4pr0501cu005.outbound.protection.outlook.com (mail-southcentralusazon11021089.outbound.protection.outlook.com [40.93.194.89])
	by mx0a-001ae601.pphosted.com (PPS) with ESMTPS id 4j7w8ctjab-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 30 Nov 2026 11:16:46 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=dDlpA7VMg3aIdW2Rl3vtHKKE99GXGN6kcj7DxcOkMFg5n/3d2e0YMDesh6TTlaGI9CA/kKIDSy2wO3KGGfdHXSgF0f22Ink4eG42MRaSuuPHvXkf+QC6Hpc/xmuO5RhOCzu8Rvj7y69QkkZ6h7Wse3uUIIl6MKLUwZ4ykMGOyQHGVxYcoMBxMyyiQrvHSddjaJhmrkIqCpuet4H9/WC76IyQZW8MgJwgxgdNhfUjoC+DvUfZt4HHAketAOPfABEXzLkP7bbAgQv0FSSgQQJZUSz+Pq7qZED1vK2jBJrEY0e83oLWJZYp8FAvbuMWwZf34rNu0QTq/ut9rwoEz/zhEw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=sqWfcdD7NaSh0sIfJurkIc1ItycQxJkayLKAa2de5L0=;
 b=IKwKXZ3OyKm42e5tXP6RZPLIIJq/sbd6YlJPdmkNU/B+Rjc7kSSBGDIW3NIh5VIN2OJ6RLmOaQl5g1yVb3IZM7T7aQMkbzu7/qIeGpz0Eao2y1zgt9vX2PPyCsyQ5JnjFjj6ijKSD+gSWLW0osCUDrslOD5zzATI3yNxFIaVBarE6avR7HuoDQM514sJ2ZMEbi5eMI2/fyXpYDWDvD6RXZzCSq01r18NLi8fabE1sNLlIK7uAOa5k99z0kZXVmuDY+CsZlJDl8+OO2kGO/0nxrmjyKEnpQHbgMr5eEaZYj5spR3lcA9SoW6tMpxwDkGufUDJNBMExf99IWLDb9ijsQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=softfail (sender ip
 is 84.19.233.75) smtp.rcpttodomain=cirrus.com
 smtp.mailfrom=opensource.cirrus.com; dmarc=fail (p=reject sp=reject pct=100)
 action=oreject header.from=opensource.cirrus.com; dkim=none (message not
 signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=cirrus4.onmicrosoft.com; s=selector2-cirrus4-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=sqWfcdD7NaSh0sIfJurkIc1ItycQxJkayLKAa2de5L0=;
 b=sdGFt8DGyIpGx+DJoV20qlRJrj5yaTseg+lWzruSKM5lUvPS2Hh7pe21QzFZJKsNrIUcAa/Pj1cWu1lmSf2EHF9PEuHaYqyn76U4Pj0f8n/Tq2azOJOILlMc9fXNbxshMh9F0SHZ32Elp8dKK5apet0skaa2rhClow/BQrbmQ2w=
Received: from SJ0PR13CA0003.namprd13.prod.outlook.com (2603:10b6:a03:2c0::8)
 by DS7PR19MB5736.namprd19.prod.outlook.com (2603:10b6:8:77::9) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.662.11; Mon, 30 Nov 2026 17:14:39 +0000
Received: from SJ1PEPF000023CB.namprd02.prod.outlook.com
 (2603:10b6:a03:2c0:cafe::67) by SJ0PR13CA0003.outlook.office365.com
 (2603:10b6:a03:2c0::8) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Mon,
 30 Nov 2026 17:14:37 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=softfail (sender
 IP is 84.19.233.75) smtp.mailfrom=opensource.cirrus.com; dkim=none (message
 not signed) header.d=none;dmarc=fail action=oreject
 header.from=opensource.cirrus.com;
Received-SPF: SoftFail (protection.outlook.com: domain of transitioning
 opensource.cirrus.com discourages use of 84.19.233.75 as permitted sender)
Received: from edirelay1.ad.cirrus.com (84.19.233.75) by
 SJ1PEPF000023CB.mail.protection.outlook.com (10.167.244.5) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.5
 via Frontend Transport; Mon, 30 Nov 2026 17:14:35 +0000
Received: from ediswmail9.ad.cirrus.com (ediswmail9.ad.cirrus.com [198.61.86.93])
	by edirelay1.ad.cirrus.com (Postfix) with ESMTPS id 6E0F9406540;
	Mon, 30 Nov 2026 17:14:33 +0000 (UTC)
Received: from opensource.cirrus.com (ediswmail9.ad.cirrus.com [198.61.86.93])
	by ediswmail9.ad.cirrus.com (Postfix) with ESMTPSA id 56FC9822554;
	Mon, 30 Nov 2026 17:14:33 +0000 (UTC)
Date: Mon, 30 Nov 2026 17:14:32 +0000
From: Charles Keepax <ckeepax@opensource.cirrus.com>
To: Mark Brown <broonie@kernel.org>
Cc: Rafael Diniz <rafael@riseup.net>, Liam Girdwood <lgirdwood@gmail.com>,
        Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
        patches@opensource.cirrus.com, linux-sound@vger.kernel.org
Subject: Re: [PATCH v3 1/2] ASoC: wm8731: activate the interface after the
 converters, before the outputs
Message-ID: <aw2u+KhmKu9nAALH@opensource.cirrus.com>
References: <20261128092306.1566199-1-rafael@riseup.net>
 <20261128092306.1566199-2-rafael@riseup.net>
 <179605768224.253439.5326941105161680687.b4-review@b4>
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <179605768224.253439.5326941105161680687.b4-review@b4>
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ1PEPF000023CB:EE_|DS7PR19MB5736:EE_
X-MS-Office365-Filtering-Correlation-Id: f1a19cad-6a86-43a0-32b4-08df4f056875
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|61400799027|36860700016|23010399003|376014|82310400026|10067099003|56012099006|261102123227099003|261021121427099003|261026121527099003|261009223027099003|16102099003|18002099003|22082099003|4143699003|5023799004|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info:
	6is/rsHKlCRKNDiLgP+unxJN3N4VteQZkf2/M5lJ6UDFEpD98IF7HzuG4IFCsJDePWrvJGd0963go9CqigYlqO2arNgEhuvFqHt5aRTF4qx6rxc9Pxa/Yj231cpWVdWNRWiZEQJbz5wtn4qtgIB2a9ry5ybzZ/XbREeywr3dTHadRz44qIYzKOkhw6hzr/m0ZZRBGbajoM6d0sXc3VXKq4eB3XmE5DTNenaGwn3RShLspHrlOq0xp1Z92kBLAryzLk7jAuOaYRCO6486CUaSRCYgg8iA2JAwx76Zk1LFLUSvcN2I/gbg0ZAMtVng+qfTHSxejjvsJ0jRD1TvrFAzXySG8a7qnMAMEQ3km4CfW4uSdMEnIA0xhtr9+6q8xZrgn0CfG6uIoAn2xHlSkNW5jrawZLOKmBZyEIIZUWkTIxkFdIdeOjlUNMKkb/PKFTF5p6bjjc3rJ1oHg3t6vN1kQYeZpGbQH+VmrVvCyk5WZGA3DTAMC7cWbvFvULYBbLYYxUUUu5AH4y30ep6lagcExhpo8YKYNQNAHD6jsGX0DBB9wmF2qBUUSDcorOGG/mcaVjsZCY4AGx3wqN4F6NkdPYwCNuyj/lyBmTZD7VX0Cvmp/EmWcB9RWma4MoOx/xy8hhEsA+5gnDg7nlxkVIEy8iupg6f5jLADLn/LvQyYV2YZD17PbpcoZQrtHjm/A5nXjeMU6d29LFUNEnloLa/Jrg==
X-Forefront-Antispam-Report:
	CIP:84.19.233.75;CTRY:GB;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:edirelay1.ad.cirrus.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(61400799027)(36860700016)(23010399003)(376014)(82310400026)(10067099003)(56012099006)(261102123227099003)(261021121427099003)(261026121527099003)(261009223027099003)(16102099003)(18002099003)(22082099003)(4143699003)(5023799004)(11063799006)(3023799007);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	Hbl/QHJXas+XABwOp1fX2SRn/7u9zrsl5bQwMonpWIy88IDwF0xjJkBALn4ndwWlXMzARKOI5iwYqU2eUD/opBUKdz++ftF8ZC88+xp6pudS3/UE/5LjzsHNqx3AI9N3kqhpp6KUXWsbsJRyye5GGFBbFyUC+2l5gVuDHLv+SMYTvTTldTozRpb24ONt3TP/RBCPNUv7o6/aT8PGKiaPO1v97RSM2zlskiaGsZ/sHYNJR9/+1QaID0Q0LnpMmF2GAzfOlzMZ2hFpk9EWKgVpj3IKJH+1ZNwUJi6Suvuz9PO3+bb1v1xdIP7H2oxPjC5bFEj5XCSm/gyr3Hi92/yhesnVWuveZm9QqvJMuYDeXmGlI+Cl/UP8HGkjL6+wvONhlyUTyvbmvwGhlIlE6AbslvrL/bR3oMtUa6nVz/BTQSntbcoh82F7zEErUXvTnJG5
X-Exchange-RoutingPolicyChecked:
	REkN0vNGf4oP4xcn61yoIkz1ADrfwrriuaLFZhQbYXSOwAfWRZAjEHmS3OseSzn3tKSd8a2Rhd6NbyOeb1f5Op6cPim3hP8Cr5oG4dSsb1ZM1gHdP6jFN+8LOhV6yGn8juCNWpZGENIzHtsA6hFCariVcgvt25nRazyVZALBltPy3T4cNKtqgX+1XcFjc7jHsIxFwbTr6bbBIUNgD34QzV2V8DcisLNF+OzGXy2TYqUhgFCS60/vQGdzVSniwsArGVXFINpzE3f2zNk4HTU7htde73xP6WJxFZnLfMbX8U7Ywhg5+LCRrZx7Q3bOHTWG5hSTT70elf7LpGyfTvuAwQ==
X-OriginatorOrg: opensource.cirrus.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 17:14:35.2611
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: f1a19cad-6a86-43a0-32b4-08df4f056875
X-MS-Exchange-CrossTenant-Id: bec09025-e5bc-40d1-a355-8e955c307de8
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=bec09025-e5bc-40d1-a355-8e955c307de8;Ip=[84.19.233.75];Helo=[edirelay1.ad.cirrus.com]
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TreatMessagesAsInternal-SJ1PEPF000023CB.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR19MB5736
X-Proofpoint-ORIG-GUID: t71elIDPEFqLqGbi5L8Z9ni8rQ2KfzG9
X-Authority-Analysis: v=2.4 cv=HtvjiETS c=1 sm=1 tr=0 ts=6b0daf7e cx=c_pps
 a=/L+qah5tOETEvltlblSARw==:117 a=h1hSm8JtM9GN1ddwPAif2w==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=kj9zAlcOel0A:10 a=zJRp6_cAMcgA:10 a=RWc_ulEos4gA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=iX4cTi3TZMoOKdANLEfx:22 a=Dj2-6B8FqX4mGL0U3gbX:22
 a=RF1x7YB_dSkbuKKrcBAA:9 a=CjuIK1q_8ugA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA2OCBTYWx0ZWRfX9w2z3deOll8n
 6RXdWU8lRtO3tEomDkbv9Dhftk0+Fsp1FxEroM5QK3pPRSJNT3kkOVX2cHyNNRaWQZwyHiy4wPG
 DhPI7o9z2LSm4feODdG/nkOCMzyi8+o=
X-Proofpoint-GUID: t71elIDPEFqLqGbi5L8Z9ni8rQ2KfzG9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA2OCBTYWx0ZWRfX74dC4c6Bu9GE
 9CUdk8im8VULNoapFy/lkKJy8iY4taVL2HbJvdAMIGfapwSOZao/wvRy9ENjlPH5p6VhFNsNzSl
 d0IyZJ5AVXgJXatyx7jUo19/0pwfZOvl9aJqdHQa8OFkPo5rGxMuTxgvTykwPlB/XgOpIaaUuNY
 eF2cUm+youyVxGfVfb7FfhnQEULpxHEh0cl61YPexN2jd7U/xhmvgH3gTmUJML3veNTEtGmzQeE
 d2V86vPrkJoj2H2+def18y6V8t+UDV33Ahv9Kv0L+SJ50jxslXHxCZ/llkLSTIQq07Oz0/f8DSe
 JlDAAG3GszWVU6bNo6PHSSdkzfp2uMzIbT9Usk3jWv+UT1BSnICHkEcwLw9ro9wiXSerwg0voGV
 HTqTiKn5kySVzTW3sZcnFCFYRhiIxw870zaXc54nibIzEOT8grGZIm50uz6xJwkp3s/lSnSKboE
 xDx1ZCz19qZcbuoHDwQ==
X-Proofpoint-Spam-Reason: safe

On Mon, Nov 30, 2026 at 04:54:42PM +0000, Mark Brown wrote:
> > The datasheet's power-up sequence powers everything but the outputs,
> > sets the other registers, activates the digital audio interface and
> > clears OUTPD last.  The driver has ACTIVE as a supply widget of its own,
> > which DAPM powers ahead of the ADC and DAC, so every stream start powers
> > a converter up under an active interface.
> 
> > Power the ADC and DAC from one supply, with the interface inactive, and
> > set ACTIVE from the same supply's POST_PMU event once they are up; clear
> 
> 
> > +#define WM8731_PWR_CONVERTERS	(WM8731_PWR_ADCPD | WM8731_PWR_DACPD)
> 
> > +static int wm8731_converters_event(struct snd_soc_dapm_widget *w,
> > +				   struct snd_kcontrol *kcontrol, int event)
> > +{
> > +	struct snd_soc_component *component = snd_soc_dapm_to_component(w->dapm);
> > +
> > +	switch (event) {
> > +	case SND_SOC_DAPM_PRE_PMU:
> > +		snd_soc_component_update_bits(component, WM8731_PWR,
> > +					      WM8731_PWR_CONVERTERS, 0);
> > +		break;
> 
> ...
> 
> > +	case SND_SOC_DAPM_POST_PMD:
> > +		snd_soc_component_update_bits(component, WM8731_PWR,
> > +					      WM8731_PWR_CONVERTERS,
> > +					      WM8731_PWR_CONVERTERS);
> > +		break;
> > +	}
> > +	return 0;
> > +}
> 
> This means we'll always power both the ADC and DAC, even if only one is
> in use.  I'm not sure any of the users of this device are likely to be
> super power sensitive, but it's possible.

Can we do better than that though? From user-space they are
separate capture and playback files, so whatever one is opened
second will find the hardware in an already powered state.
Assuming the problem is as described the only other alternative
would be to glitch the already open stream whilst the other
powers up, which seems worse than increased power draw.

Thanks,
Charles
