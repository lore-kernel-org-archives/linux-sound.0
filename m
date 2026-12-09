Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.152.168
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796853090;
	b=xRdR6/1i6C8UcS8KvjVd0ymzS9zo401F9n7IC3ZuvZz4eMQsBbCIXDTGwrtF79wfDUeN
	 OkZtbCS6RCPJ/TeF4U1i0VZJQyIYQ94PAJgjNuVA+LLUJU+L3avIUS6SpaX22b/z2wg3V
	 fqbwY99DjRzrwfEsbP8Zyh3mP7MUspfFC6Dq3sU5UNX5qrmA0aIgU+MJOYwRTpHhS8M0D
	 NY5Fqq5d4MIQonkP6ugTTA+BiobfcllRAhuoVMWlaXjUbhSBuHWneRqhjqrJyj+EU6MZf
	 WtjsWk/+Y2ThH8KBXarZwKXywylhl0x9dVFYUqod0qhp4PfO7ET+WnEF7IHKH7oWbNw==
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
	bh=gCdIWJzrp1H56JD07lQnbPXQEgkgfSbUT8NnvUSI5Mo=;
	b=jscrtygw4U7F/IpjNJZOOQFKfY8Af1k9pmlBmSNSnUcob/XWQzDFUlbwZBdIm7ai41kO
	 GvGB7sZW+ttzRkcd8GrSfdsIQPKfgSuxRaQWySC74V/KxHT7QsdZ2XtPvMOB2PowAS3Ov
	 2GBu7A+c2ew9b3za7I+OYtQyjZf9Otu6p6WuOBBBIAFtqERCpl86pU0xx6K5jkbmpKUuF
	 8b5pZW+rYUW6rkiKuSfvAxu4OJOVPkC/vFWiZQo1/R571rSuTiJwFJMNGqwC1BY4v/jy6
	 ektAiWw8Q9PzgbMT52UwdCMi6B8OGMgypnd88LcsT5q+C6JN++Zy55gDUt9mHzAaBGA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=opensource.cirrus.com;
	spf=pass smtp.mailfrom=opensource.cirrus.com;
	dkim=pass header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=eWGGsW9E;
	dkim=pass header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=uDtlgTwG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.152.168
Received: from mx0b-001ae601.pphosted.com (mx0b-001ae601.pphosted.com [67.231.152.168])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E8E1606A325;
	Wed,  9 Dec 2026 21:51:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E8E1606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=eWGGsW9E;
	dkim=pass (1024-bit key) header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=uDtlgTwG
Received: from pps.filterd (m0077474.ppops.net [127.0.0.1])
	by mx0b-001ae601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9LcTf01956493;
	Wed, 9 Dec 2026 15:51:21 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cirrus.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	PODMain02222019; bh=gCdIWJzrp1H56JD07lQnbPXQEgkgfSbUT8NnvUSI5Mo=; b=
	eWGGsW9EVxL9dk0mexFxtlqOWuDNvuLAkukqxrCe+gxQqUlmwmrWxl94N/Hj/lap
	p7SXEMJSAPRQM5k5UWOlnjs1o1h5QjMZeVVG4JK1TPwRLWhj3skYWnIMGoQ4bl3k
	J212qaX84ZhP85V0DEZOK2VIzNLM+uEA/fj57x98pFA4c6a/GBp+Cq0VfXv3zeE1
	WLlkjK1aqzD/vH7NsSNJU2YcYiy8L/HFzrDRkDm0bBGS0+tukjcSOjtg71yUbc7d
	alWqzXwiiAmE1N+x36z5lpA+oGcbiMa36Pf5R2u9Y04zDnwH5IaNor34Hj4M7ELo
	MollLIPZrM4T1VKcMCjpbw==
Received: from co1pr03cu002.outbound.protection.outlook.com (mail-westus2azon11020117.outbound.protection.outlook.com [52.101.46.117])
	by mx0b-001ae601.pphosted.com (PPS) with ESMTPS id 4jf9u70s5k-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 09 Dec 2026 15:51:21 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=MOVXj1EMSTDcVXmA2GlLjQViwQCSq/5HdEXVNLehdPS0EExqWqsNCGJEzC9Yd9p0lvdonCRIuCdX6jhPT7T86GJhND2A0NGWWkBJQMbRkhOtivjVo8IxN9JsiVHrcl3mRROZcyy3xHw315smrhEOs3XKDZJwdFDOeZILxeVX+jltubiRRzKSzEVfTgwccQdSC33Hke6ZFIUEip1GGTuzH9qRLOTiDht9ZQmdMDUQXRdcDMRFySB/o/j6omQHpuKjgs9GjB4XkHQ/0d1tuwluUqHz6KAIJ6KRXphp+TVuupiyKf4NtiCBez9dFM7KnN75ZDcGp7v4tT4CVoWBTpimHg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=gCdIWJzrp1H56JD07lQnbPXQEgkgfSbUT8NnvUSI5Mo=;
 b=aIlobVCh3ezAK/g2gdEIbEgRsXKPlWmMK2Xpz9qm0o0eV6YzzLGXM6wvu24VfW+x6wOZNHv85GcBqJhtHCP44d8m0k/YQruyIptNuFsUTMe0gqobwg59sVe1s2zUP3vCg6u7KBE9UKRgLCwWwnh/ZIWDGHxjxFBhymKKSL4sOmntXhm3GkxCruDVoU8GLoNMs0YPEZmVJ+IZgHE2y+4Pf5PTsM/hV7hhgYPvxuDRUxzlus/guCw6ceza0vzVdueV71hPmgBYVYS5FsdkkLp3M4VOV480/3nxJekUSvjGLFS+s6t0pIIY8YGfu1qfFDb4iVgL1SrDDGDLvStJkalDMQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=softfail (sender ip
 is 84.19.233.75) smtp.rcpttodomain=cirrus.com
 smtp.mailfrom=opensource.cirrus.com; dmarc=fail (p=reject sp=reject pct=100)
 action=oreject header.from=opensource.cirrus.com; dkim=none (message not
 signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=cirrus4.onmicrosoft.com; s=selector2-cirrus4-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=gCdIWJzrp1H56JD07lQnbPXQEgkgfSbUT8NnvUSI5Mo=;
 b=uDtlgTwGF/3385PZgmgO7OtmccdXC7O09o79MB4wTk7EYQC+M+gGviHU1Bfxal5bqVjwBzpvv6r3bjm4WZl52aegD6i4SRzokhtFiZFxefI8T1Nf7CCFA0XTN1wNfAzY38BcR1pAmDXZfbVoeQ9TMZab+ynAls7AK0DJqW5bDV0=
Received: from BN0PR08CA0004.namprd08.prod.outlook.com (2603:10b6:408:142::22)
 by SA0PR19MB4410.namprd19.prod.outlook.com (2603:10b6:806:c1::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 9 Dec 2026
 21:51:16 +0000
Received: from BN6PEPF00000071.namprd03.prod.outlook.com
 (2603:10b6:408:142:cafe::8) by BN0PR08CA0004.outlook.office365.com
 (2603:10b6:408:142::22) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Wed, 9
 Dec 2026 21:51:15 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=softfail (sender
 IP is 84.19.233.75) smtp.mailfrom=opensource.cirrus.com; dkim=none (message
 not signed) header.d=none;dmarc=fail action=oreject
 header.from=opensource.cirrus.com;
Received-SPF: SoftFail (protection.outlook.com: domain of transitioning
 opensource.cirrus.com discourages use of 84.19.233.75 as permitted sender)
Received: from edirelay1.ad.cirrus.com (84.19.233.75) by
 BN6PEPF00000071.mail.protection.outlook.com (10.167.248.198) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6
 via Frontend Transport; Wed, 9 Dec 2026 21:51:13 +0000
Received: from ediswmail9.ad.cirrus.com (ediswmail9.ad.cirrus.com [198.61.86.93])
	by edirelay1.ad.cirrus.com (Postfix) with ESMTPS id 22FA6406543;
	Wed,  9 Dec 2026 21:51:13 +0000 (UTC)
Received: from [172.17.0.2] (unknown [141.131.157.10])
	by ediswmail9.ad.cirrus.com (Postfix) with ESMTPSA id 33A0582026C;
	Wed,  9 Dec 2026 21:51:11 +0000 (UTC)
From: Ricardo Rivera-Matos <rriveram@opensource.cirrus.com>
Date: Wed, 09 Dec 2026 15:51:00 -0600
Subject: [PATCH 2/2] ASoC: cs35l45: Adds support for Aux NGATE feature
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
Message-Id: <20261209-aux-ngate-v1-2-ac1447f70f7e@opensource.cirrus.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796853066; l=12461;
 i=rriveram@opensource.cirrus.com; s=20261106; h=from:subject:message-id;
 bh=7anVR86stEpDU70bm4VqhuVnZnHP2o/Tri5UQUG2xdY=;
 b=dnfGFHc8eKI4Pm7jkK8+pH1fXLeigyP9tJmPo/jloCC+PdX3l4fZIHVDsxMnEdRA8s3xZ7rGJ
 25cA+gJt1OKBWOzEuAMzL2/hqQ+oj57hQyDKh0sCzHD29aYyDKMXejT
X-Developer-Key: i=rriveram@opensource.cirrus.com; a=ed25519;
 pk=k/iAEAtSPXvaWRDFupudzm6His7B7iJP1uiZ578a7Y8=
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN6PEPF00000071:EE_|SA0PR19MB4410:EE_
X-MS-Office365-Filtering-Correlation-Id: a7052deb-fb39-4fb6-7030-08df563e8bb2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|61400799027|7416014|376014|36860700016|23010399003|11063799006|6133799003|16102099003|22082099003|18002099003|10067099003|261102130727099003|56012099006|261022075727099003|261021121427099003|261026140227099003|261028144727099003|261021123027099003|261102123227099003|261022105027099003|261009223027099003|261026121527099003;
X-Microsoft-Antispam-Message-Info:
	aY3G0teLR14MJ+bPUFgqKM/gMjmlvJsf6qAaVhi1rytEg8tkzXnK7ZdI+jy/foRg8HaVv+gCuXkuCTGndEEOmONaFvbIpY6PrKO0I/Fun4b7ZPfE4/Y2UgPcHvOwqc1Ovguty3eL/SAHV3/HfKAFId8Hv7NBkHwXxkeXph0MpGgBTzwysF5AqzY1HRpAdYtnfnVK9gpukjpLKLhg7A/AXABcQiZrrdHSLq4mly+rxFHAw4xbHOMfCnWxLo42F6BD4I8FVdF0BITswCQiSu/cGcEecyhSbGEPGQJJe3jRQQIpCJI0V+VOMED+ygie9fmjnxEpaWa31GHvbI1hqg6oiL105cl40SiOU8mcEUbrp3IkEp1hGNlgahUQIPnVVGWLnhg+Ts8h0JSQrNMEV2auQxdFJuqEQBu+52XxO5hJZHCj++4/oy6D+ynafaLOR/cADCvOJMXMRwaVO9pJZuV66lfyabSQCfIMQDee79pJdBcR4HKyWO3E9Bg1rP1fAtUzD6EGtKAdzsQpqi1yWQeyPCw+EwhlYfIVy9ApUYEgmng8ptfbQkh1S/dsFE4zf88Q+NX6LcTeZuZJJwDweyLuXUUN8jhMPjUNnflml7InEBQHsIhxTENrTUk3XUHqTxqxN6daTJoFtc0O6ArsTyh8o6LmwrL6MLEF+zDOaUqjt6/MWqKOLTkYTFPNtvSkpErjYCl/4fgaOovOc6Ism93C7w==
X-Forefront-Antispam-Report:
	CIP:84.19.233.75;CTRY:GB;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:edirelay1.ad.cirrus.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(82310400026)(61400799027)(7416014)(376014)(36860700016)(23010399003)(11063799006)(6133799003)(16102099003)(22082099003)(18002099003)(10067099003)(261102130727099003)(56012099006)(261022075727099003)(261021121427099003)(261026140227099003)(261028144727099003)(261021123027099003)(261102123227099003)(261022105027099003)(261009223027099003)(261026121527099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	p0VO5PkxfPLu2wdZc/xHdgh06QuOPMQhduTaZlCE/HqwiYy/6JOjvv/v0qmeZQuWHAewysS5wM8UGW46YCPWrsJTOP70GuEdJvlw9oVC0r7BsvSXJL1PNrzVE/cCIAzkzLGlxEHNJKhY2b4Ofu7h4DLW10lhMCGxgcsicfCz4xNYecHHH0mDfn+JwOPBSknm8nWxLX4OFD/DqwmsmzoRgxgXC/Qs6sLqu0hjhnQ/MtJjDA5MgTqUjWPPprrZgXH+zC6V36AVKU4tQtA8jc1v1YfILvbzCBpKyOGfSLyzY/uYaAT6weKRmMfrlyeOtkOdiUREUyhuWKuUuKUapyZ4CCHqyUyM3iiZ/Pa117C0sKYE6BCN800+R4mZNJnoS3vKgxf7Ikpdt7OiYtm+LDOC2c29PdItpc4/kSEA0r9j241G6XbEIOiC+s0XNjHtiBt9
X-Exchange-RoutingPolicyChecked:
	IzPZ0YwEezFixIcUSOpssOG4FAzoZ6jkdZmgtJi+hiouq0xnU/x9Pve/8yjwhfUaGhnSPJmQ3L96UesY+t88HIzwnS5j2cg6aBvRJHQ6Z+VMDx2fwTJTFnWsM7n7rnUH+iWGjUBGEkZ4i8DJ65hxEIfYdTwPksZJ6k7K8agct6hZbMoWHEW4kGe8V9kKaE7b2SSh49AJdNP8neZDUECMWI7BSDNNlEMAnNflnT499ZK7AOhZdTxLmIQ5yRVl09S+4+/a2nFlpksIgNuxkfhN8MyCnGDjVfFFHlgn4hB54XFfN5OgP6e7muTR4dSYWBzTr5SPgnnAc4WU+sITpFLsqg==
X-OriginatorOrg: opensource.cirrus.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 21:51:13.9389
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: a7052deb-fb39-4fb6-7030-08df563e8bb2
X-MS-Exchange-CrossTenant-Id: bec09025-e5bc-40d1-a355-8e955c307de8
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=bec09025-e5bc-40d1-a355-8e955c307de8;Ip=[84.19.233.75];Helo=[edirelay1.ad.cirrus.com]
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TreatMessagesAsInternal-BN6PEPF00000071.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA0PR19MB4410
X-Proofpoint-GUID: 9yVeFuaTyclxLsq1mCUMfk7co4ElinO1
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA4MiBTYWx0ZWRfX/fpxpsCEc/qf
 v4cRdCqg5bFD847pYDzTVk/4WKBbluS4mymUx98RzmwYvRnDJUsQd3PHJbSI5BsrPs7gzUOwPUA
 7uVbFgnigJvG6PBW/I4qWth5P2PA8N8=
X-Authority-Analysis: v=2.4 cv=Q89HcI2a c=1 sm=1 tr=0 ts=6b19cd59 cx=c_pps
 a=RrdOQlmmxp+bQeXV/0G7LQ==:117 a=h1hSm8JtM9GN1ddwPAif2w==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=RWc_ulEos4gA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=iX4cTi3TZMoOKdANLEfx:22 a=KfkQE9S9VqCBgivYGm0O:22
 a=w1d2syhTAAAA:8 a=re4uJUUeUs0DPIj2swcA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA4MiBTYWx0ZWRfXxLksOJXq/R9w
 l452H2fzeB7intGqSmptozMwxdFd7opRg+52wvCnBY/nacxcxZMZlkSFuZNqTOced4sSztzYRXY
 cJwnccOV2gzJcsBTmiuTqrnfb3qhdTWtELCW7lHaJnvkFUX/yM+GYGgcJpKxYLhYZKwSuhxipWc
 lQlLnqL0BI62Hf+wt/t8sLzdK6/eYNWI10Gg2BxKD+NXTDSdDH/8QAs9DdGiCiW7XNWXuBOIn9/
 FI7Dp462V1R5QtEfWAO37gqj7l92kb/128fZYysiR0xA/RZS4ibgjK/cH8SAg8dHoxl1eXKV/Is
 qnLSN441rSkKMkDPSTYm3tiWGlxTzLjphseX/6GPw1Y3W71Tz9bp4R9nXq8x4E56VWx5J6V7L16
 5QOJJ/3pqs6qVW4yXQ0QgholFHZmBQ3Mw0/DAAgFDb7NgO/igFb4BB6NTRVoejqUHxuglEKp3LX
 uQKkO238fl5M2NFXmKw==
X-Proofpoint-ORIG-GUID: 9yVeFuaTyclxLsq1mCUMfk7co4ElinO1
X-Proofpoint-Spam-Reason: safe

Adds support for configuration of the auxiliary noise gate
(AUX NGATE) feature. This circuit monitors two independent runtime
selectable sources against their respective boot time configured entry
thresholds and hold times.

If the noise gate engages, the DSP is notified to enter a low power
state. When the noise gate disengages, the DSP exits from the low
power state with minimal latency and no context loss.

Signed-off-by: Ricardo Rivera-Matos <rriveram@opensource.cirrus.com>
---
 sound/soc/codecs/cs35l45-tables.c |  70 ++++++++++++++++++++++++++
 sound/soc/codecs/cs35l45.c        | 103 ++++++++++++++++++++++++++++++++++++++
 sound/soc/codecs/cs35l45.h        |  22 ++++++++
 3 files changed, 195 insertions(+)

diff --git a/sound/soc/codecs/cs35l45-tables.c b/sound/soc/codecs/cs35l45-tables.c
index 599415812bf5..6a42b52ac746 100644
--- a/sound/soc/codecs/cs35l45-tables.c
+++ b/sound/soc/codecs/cs35l45-tables.c
@@ -89,6 +89,8 @@ static const struct reg_default cs35l45_defaults[] = {
 	{ CS35L45_DSP1RX6_INPUT,		0x00000028 },
 	{ CS35L45_DSP1RX7_INPUT,		0x0000003A },
 	{ CS35L45_DSP1RX8_INPUT,		0x00000028 },
+	{ CS35L45_NGATE1_INPUT,			0x00000008 },
+	{ CS35L45_NGATE2_INPUT,			0x00000008 },
 	{ CS35L45_BPE_INST_THLD,		0x5A46321E },
 	{ CS35L45_BPE_INST_ATTN,		0x060C1218 },
 	{ CS35L45_BPE_INST_ATK_RATE,		0x06060606 },
@@ -120,6 +122,8 @@ static const struct reg_default cs35l45_defaults[] = {
 	{ CS35L45_GPIO1_CTRL1,			0x81000001 },
 	{ CS35L45_GPIO2_CTRL1,			0x81000001 },
 	{ CS35L45_GPIO3_CTRL1,			0x81000001 },
+	{ CS35L45_MIXER_NGATE_CH1_CFG,		0x00000303 },
+	{ CS35L45_MIXER_NGATE_CH2_CFG,		0x00000303 },
 	{ CS35L45_DSP1_RX1_RATE,		0x00000001 },
 	{ CS35L45_DSP1_RX2_RATE,		0x00000001 },
 	{ CS35L45_DSP1_RX3_RATE,		0x00000001 },
@@ -194,6 +198,8 @@ static bool cs35l45_readable_reg(struct device *dev, unsigned int reg)
 	case CS35L45_DSP1RX6_INPUT:
 	case CS35L45_DSP1RX7_INPUT:
 	case CS35L45_DSP1RX8_INPUT:
+	case CS35L45_NGATE1_INPUT:
+	case CS35L45_NGATE2_INPUT:
 	case CS35L45_BPE_INST_THLD:
 	case CS35L45_BPE_INST_ATTN:
 	case CS35L45_BPE_INST_ATK_RATE:
@@ -214,6 +220,8 @@ static bool cs35l45_readable_reg(struct device *dev, unsigned int reg)
 	case CS35L45_GPIO1_CTRL1:
 	case CS35L45_GPIO2_CTRL1:
 	case CS35L45_GPIO3_CTRL1:
+	case CS35L45_MIXER_NGATE_CH1_CFG:
+	case CS35L45_MIXER_NGATE_CH2_CFG:
 	case CS35L45_DSP_MBOX_1:
 	case CS35L45_DSP_MBOX_2:
 	case CS35L45_DSP_VIRT1_MBOX_1 ... CS35L45_DSP_VIRT1_MBOX_4:
@@ -487,3 +495,65 @@ int cs35l45_bst_bpe_pack_hold_times(const u32 *hold_times, u32 *packed_code)
 	return 0;
 }
 EXPORT_SYMBOL_NS_GPL(cs35l45_bst_bpe_pack_hold_times, "SND_SOC_CS35L45");
+
+static const struct {
+	u8 cfg_id;
+	u32 hold_ms;
+} cs35l45_aux_ngate_hold[] = {
+	{ 0x0,      5 },
+	{ 0x1,     10 },
+	{ 0x2,     25 },
+	{ 0x3,     50 },
+	{ 0x4,    100 },
+	{ 0x5,    250 },
+	{ 0x6,    500 },
+	{ 0x7,   1000 },
+	{ 0x8,   5000 },
+	{ 0x9,  10000 },
+	{ 0xA,  20000 },
+	{ 0xB,  30000 },
+	{ 0xC,  40000 },
+	{ 0xD,  50000 },
+	{ 0xE,  60000 },
+	{ 0xF, 120000 },
+};
+
+int cs35l45_get_aux_ngate_hold(u32 hold_ms)
+{
+	int i;
+
+	for (i = 0; i < ARRAY_SIZE(cs35l45_aux_ngate_hold); i++) {
+		if (cs35l45_aux_ngate_hold[i].hold_ms == hold_ms)
+			return cs35l45_aux_ngate_hold[i].cfg_id;
+	}
+
+	return -EINVAL;
+}
+EXPORT_SYMBOL_NS_GPL(cs35l45_get_aux_ngate_hold, "SND_SOC_CS35L45");
+
+static const struct {
+	u8 cfg_id;
+	s32 thr_db;
+} cs35l45_aux_ngate_thr[] = {
+	{ 0x0,  -66 },
+	{ 0x1,  -72 },
+	{ 0x2,  -78 },
+	{ 0x3,  -84 },
+	{ 0x4,  -90 },
+	{ 0x5,  -96 },
+	{ 0x6, -102 },
+	{ 0x7, -108 },
+};
+
+int cs35l45_get_aux_ngate_thr(s32 thr_db)
+{
+	int i;
+
+	for (i = 0; i < ARRAY_SIZE(cs35l45_aux_ngate_thr); i++) {
+		if (cs35l45_aux_ngate_thr[i].thr_db == thr_db)
+			return cs35l45_aux_ngate_thr[i].cfg_id;
+	}
+
+	return -EINVAL;
+}
+EXPORT_SYMBOL_NS_GPL(cs35l45_get_aux_ngate_thr, "SND_SOC_CS35L45");
diff --git a/sound/soc/codecs/cs35l45.c b/sound/soc/codecs/cs35l45.c
index 602d9828eb6b..95763e12dd85 100644
--- a/sound/soc/codecs/cs35l45.c
+++ b/sound/soc/codecs/cs35l45.c
@@ -425,6 +425,23 @@ static const struct soc_enum cs35l45_dacpcm_enums[] = {
 			      cs35l45_dac_val),
 };
 
+static const char * const cs35l45_ngate_txt[] = {
+	"Zero", "ASP_RX1", "ASP_RX2",
+};
+
+static const unsigned int cs35l45_ngate_val[] = {
+	CS35L45_PCM_SRC_ZERO, CS35L45_PCM_SRC_ASP_RX1, CS35L45_PCM_SRC_ASP_RX2
+};
+
+static const struct soc_enum cs35l45_ngate_enums[] = {
+	SOC_VALUE_ENUM_SINGLE(CS35L45_NGATE1_INPUT, 0, CS35L45_PCM_SRC_MASK,
+			      ARRAY_SIZE(cs35l45_ngate_txt), cs35l45_ngate_txt,
+			      cs35l45_ngate_val),
+	SOC_VALUE_ENUM_SINGLE(CS35L45_NGATE2_INPUT, 0, CS35L45_PCM_SRC_MASK,
+			      ARRAY_SIZE(cs35l45_ngate_txt), cs35l45_ngate_txt,
+			      cs35l45_ngate_val),
+};
+
 static const struct snd_kcontrol_new cs35l45_asp_muxes[] = {
 	SOC_DAPM_ENUM("ASP_TX1 Source", cs35l45_asp_tx_enums[0]),
 	SOC_DAPM_ENUM("ASP_TX2 Source", cs35l45_asp_tx_enums[1]),
@@ -447,9 +464,18 @@ static const struct snd_kcontrol_new cs35l45_dsp_muxes[] = {
 static const struct snd_kcontrol_new cs35l45_dac_muxes[] = {
 	SOC_DAPM_ENUM("DACPCM Source", cs35l45_dacpcm_enums[0]),
 };
+
+static const struct snd_kcontrol_new cs35l45_ngate_muxes[] = {
+	SOC_DAPM_ENUM("NGATE1 Source", cs35l45_ngate_enums[0]),
+	SOC_DAPM_ENUM("NGATE2 Source", cs35l45_ngate_enums[1]),
+};
+
 static const struct snd_kcontrol_new amp_en_ctl =
 	SOC_DAPM_SINGLE("Switch", SND_SOC_NOPM, 0, 1, 0);
 
+static const struct snd_kcontrol_new ngate_en_ctl =
+	SOC_DAPM_SINGLE("Switch", SND_SOC_NOPM, 0, 1, 0);
+
 static const struct snd_soc_dapm_widget cs35l45_dapm_widgets[] = {
 	SND_SOC_DAPM_SPK("DSP1 Preload", NULL),
 	SND_SOC_DAPM_SUPPLY_S("DSP1 Preloader", 100, SND_SOC_NOPM, 0, 0,
@@ -488,6 +514,9 @@ static const struct snd_soc_dapm_widget cs35l45_dapm_widgets[] = {
 	SND_SOC_DAPM_AIF_IN("ASP_RX1", NULL, 0, CS35L45_ASP_ENABLES1, CS35L45_ASP_RX1_EN_SHIFT, 0),
 	SND_SOC_DAPM_AIF_IN("ASP_RX2", NULL, 1, CS35L45_ASP_ENABLES1, CS35L45_ASP_RX2_EN_SHIFT, 0),
 
+	SND_SOC_DAPM_AIF_IN("NGATE_CH1", NULL, 0, CS35L45_MIXER_NGATE_CH1_CFG, CS35L45_AUX_NGATE_EN_SHIFT, 0),
+	SND_SOC_DAPM_AIF_IN("NGATE_CH2", NULL, 1, CS35L45_MIXER_NGATE_CH2_CFG, CS35L45_AUX_NGATE_EN_SHIFT, 0),
+
 	SND_SOC_DAPM_AIF_OUT("ASP_TX1", NULL, 0, CS35L45_ASP_ENABLES1, CS35L45_ASP_TX1_EN_SHIFT, 0),
 	SND_SOC_DAPM_AIF_OUT("ASP_TX2", NULL, 1, CS35L45_ASP_ENABLES1, CS35L45_ASP_TX2_EN_SHIFT, 0),
 	SND_SOC_DAPM_AIF_OUT("ASP_TX3", NULL, 2, CS35L45_ASP_ENABLES1, CS35L45_ASP_TX3_EN_SHIFT, 0),
@@ -511,7 +540,11 @@ static const struct snd_soc_dapm_widget cs35l45_dapm_widgets[] = {
 
 	SND_SOC_DAPM_MUX("DACPCM Source", SND_SOC_NOPM, 0, 0, &cs35l45_dac_muxes[0]),
 
+	SND_SOC_DAPM_MUX("NGATE1 Source", SND_SOC_NOPM, 0, 0, &cs35l45_ngate_muxes[0]),
+	SND_SOC_DAPM_MUX("NGATE2 Source", SND_SOC_NOPM, 0, 0, &cs35l45_ngate_muxes[1]),
+
 	SND_SOC_DAPM_SWITCH("AMP Enable", SND_SOC_NOPM, 0, 0, &amp_en_ctl),
+	SND_SOC_DAPM_SWITCH("NGATE Enable", SND_SOC_NOPM, 0, 0, &ngate_en_ctl),
 
 	SND_SOC_DAPM_OUT_DRV("AMP", SND_SOC_NOPM, 0, 0, NULL, 0),
 
@@ -535,6 +568,10 @@ static const struct snd_soc_dapm_widget cs35l45_dapm_widgets[] = {
 	{ name" Source", "ASP_RX1",	"ASP_RX1" }, \
 	{ name" Source", "ASP_RX2",	"ASP_RX2" }
 
+#define CS35L45_NGATE_MUX_ROUTE(name) \
+	{ name" Source", "ASP_RX1",	"ASP_RX1" }, \
+	{ name" Source", "ASP_RX2",	"ASP_RX2" }
+
 #define CS35L45_DAC_MUX_ROUTE(name) \
 	{ name" Source", "ASP_RX1",	"ASP_RX1" }, \
 	{ name" Source", "ASP_RX2",	"ASP_RX2" }, \
@@ -620,6 +657,17 @@ static const struct snd_soc_dapm_route cs35l45_dapm_routes[] = {
 
 	CS35L45_DAC_MUX_ROUTE("DACPCM"),
 
+	CS35L45_NGATE_MUX_ROUTE("NGATE1"),
+	CS35L45_NGATE_MUX_ROUTE("NGATE2"),
+
+	{ "NGATE_CH1", NULL, "NGATE1 Source" },
+	{ "NGATE_CH2", NULL, "NGATE2 Source" },
+
+	{ "NGATE Enable", "Switch", "NGATE_CH1" },
+	{ "NGATE Enable", "Switch", "NGATE_CH2" },
+
+	{ "DSP1", NULL, "NGATE Enable" },
+
 	{ "AMP Enable", "Switch", "AMP" },
 	{ "SPK", NULL, "AMP Enable"},
 };
@@ -1817,6 +1865,57 @@ static int cs35l45_apply_ldpm_config(struct cs35l45_private *cs35l45)
 	return 0;
 }
 
+static int cs35l45_apply_aux_ngate_config(struct cs35l45_private *cs35l45)
+{
+	char prop_name[48];
+	u32 reg_val, val;
+	int i, ret;
+
+	for (i = AUX_NGATE_CH1; i < NUM_AUX_NGATE_CH; i++) {
+		sprintf(prop_name, "cirrus,aux-ngate-ch%d-hold-ms", i);
+		if (device_property_read_u32(cs35l45->dev, prop_name, &val) == 0) {
+			ret = cs35l45_get_aux_ngate_hold(val);
+			if (ret < 0) {
+				dev_err(cs35l45->dev, "Invalid aux ngate ch%d hold:%u\n", i, val);
+				return ret;
+			}
+		} else {
+			ret = CS35L45_AUX_NGATE_HOLD_DFLT;
+		}
+
+		reg_val = FIELD_PREP(CS35L45_AUX_NGATE_HOLD_MASK, ret);
+
+		sprintf(prop_name, "cirrus,aux-ngate-ch%d-threshold-db", i);
+		if (device_property_read_u32(cs35l45->dev, prop_name, &val) == 0) {
+			ret = cs35l45_get_aux_ngate_thr((s32)val);
+			if (ret < 0) {
+				dev_err(cs35l45->dev, "Invalid aux ngate ch%d threshold:%d\n", i,
+					(s32)val);
+				return ret;
+			}
+		} else {
+			ret = CS35L45_AUX_NGATE_THR_DFLT;
+		}
+
+		reg_val |= FIELD_PREP(CS35L45_AUX_NGATE_THR_MASK, ret);
+
+		switch (i) {
+		case AUX_NGATE_CH1:
+			ret = regmap_write(cs35l45->regmap, CS35L45_MIXER_NGATE_CH1_CFG, reg_val);
+			break;
+		case AUX_NGATE_CH2:
+			ret = regmap_write(cs35l45->regmap, CS35L45_MIXER_NGATE_CH2_CFG, reg_val);
+			break;
+		default:
+			return -EINVAL;
+		}
+		if (ret < 0)
+			return ret;
+	}
+
+	return 0;
+}
+
 static int cs35l45_apply_property_config(struct cs35l45_private *cs35l45)
 {
 	struct device_node *node = cs35l45->dev->of_node;
@@ -1904,6 +2003,10 @@ static int cs35l45_apply_property_config(struct cs35l45_private *cs35l45)
 	if (ret < 0)
 		return ret;
 
+	ret = cs35l45_apply_aux_ngate_config(cs35l45);
+	if (ret < 0)
+		return ret;
+
 	return 0;
 }
 
diff --git a/sound/soc/codecs/cs35l45.h b/sound/soc/codecs/cs35l45.h
index 8c94a7f42c65..52e87ad2fb40 100644
--- a/sound/soc/codecs/cs35l45.h
+++ b/sound/soc/codecs/cs35l45.h
@@ -76,6 +76,8 @@
 #define CS35L45_DSP1RX6_INPUT			0x00004C54
 #define CS35L45_DSP1RX7_INPUT			0x00004C58
 #define CS35L45_DSP1RX8_INPUT			0x00004C5C
+#define CS35L45_NGATE1_INPUT			0x00004C60
+#define CS35L45_NGATE2_INPUT			0x00004C64
 #define CS35L45_BPE_INST_THLD			0x00006064
 #define CS35L45_BPE_INST_ATTN			0x00006068
 #define CS35L45_BPE_INST_ATK_RATE		0x00006074
@@ -127,6 +129,8 @@
 #define CS35L45_GPIO1_CTRL1			0x0000F008
 #define CS35L45_GPIO2_CTRL1			0x0000F00C
 #define CS35L45_GPIO3_CTRL1			0x0000F010
+#define CS35L45_MIXER_NGATE_CH1_CFG		0x00010004
+#define CS35L45_MIXER_NGATE_CH2_CFG		0x00010008
 #define CS35L45_DSP_MBOX_1			0x00011000
 #define CS35L45_DSP_MBOX_2			0x00011004
 #define CS35L45_DSP_VIRT1_MBOX_1		0x00011020
@@ -525,6 +529,16 @@
 #define CS35L45_GPIO_POL_SHIFT			12
 #define CS35L45_GPIO_POL_MASK			BIT(12)
 
+/* MIXER_NGATE_CHX_CFG */
+#define CS35L45_AUX_NGATE_EN_MASK		BIT(16)
+#define CS35L45_AUX_NGATE_EN_SHIFT		16
+#define CS35L45_AUX_NGATE_HOLD_MASK		GENMASK(11, 8)
+#define CS35L45_AUX_NGATE_HOLD_SHIFT		8
+#define CS35L45_AUX_NGATE_HOLD_DFLT		0x3
+#define CS35L45_AUX_NGATE_THR_MASK		GENMASK(2, 0)
+#define CS35L45_AUX_NGATE_THR_SHIFT		0
+#define CS35L45_AUX_NGATE_THR_DFLT		0x3
+
 /* SYNC_GPIO1, INTB_GPIO2_MCLK_REF, GPIO3 */
 #define CS35L45_GPIO_CTRL_SHIFT		20
 #define CS35L45_GPIO_CTRL_MASK			GENMASK(22, 20)
@@ -651,6 +665,12 @@ enum bpe_modes {
 	NUM_BPE_MODE,
 };
 
+enum aux_ngate_channels {
+	AUX_NGATE_CH1 = 1,
+	AUX_NGATE_CH2 = 2,
+	NUM_AUX_NGATE_CH,
+};
+
 #define CS35L45_FORMATS (SNDRV_PCM_FMTBIT_S16_LE | \
 			 SNDRV_PCM_FMTBIT_S24_3LE| \
 			 SNDRV_PCM_FMTBIT_S24_LE)
@@ -754,6 +774,8 @@ int cs35l45_get_ldpm_delay(u32 delay_ms);
 int cs35l45_bpe_pack_hold_times(u32 *hold_times, u32 *packed_code);
 int cs35l45_bst_bpe_pack_hold_times(const u32 *hold_times, u32 *packed_code);
 const char *cs35l45_bpe_get_attn_prop(const enum bpe_modes mode);
+int cs35l45_get_aux_ngate_thr(s32 thr_db);
+int cs35l45_get_aux_ngate_hold(u32 hold_ms);
 int cs35l45_probe(struct cs35l45_private *cs35l45);
 void cs35l45_remove(struct cs35l45_private *cs35l45);
 

-- 
2.43.0

