Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.152.168
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796737447;
	b=TsT4czkwyXBofBpnEymUHgFQj4sZEmStkZuMecvuPSsptcDe6UMLpsDEP50AldZALa9S
	 XLFJALVEQBTOI3GJmEU/z/0PhHxXTmW+xFszf12gByfNmk0l1bqKIWXruFDEWqI6hSrn2
	 /SFTQFiU6XjYL7xJTCvQlCFaxRew9mxXJLqm13hc5OQRbIM+ho+FxC2aJaVjGy94Q493e
	 HiZh3VKjuwT0QbWBFAAIWC4rro4VO/mMvcFK02DF1ldfzEdLKjbLRqXByneXnaGxEbfGD
	 NugsqJdm9mrX63HUQVWXFDzeV6Y6oCoJfMKn0DX202k2x5s7fa2gpBhZ+gmHDkqJD6g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796737447;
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
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Reason;
	bh=ZMPRIAL0b0UCiXkQtSWZHrawq1sdrly/AXfa8ftE+40=;
	b=emmC5CyEv6bMtni8tHYsyGe8WXl1wy+Coc5LanuoDx8FkeHLaC+ko6+mdKMDtm+2Wpb9
	 xmeD9XvSDgFybS8K85DnhcUc2+4+olSOQ0r+L8Vio13pR7nmsSM0QYGOvCAooyuKCi9te
	 Db17i9Ud1hDGPepncblVPvOH/5buw+jDc4v9h+1QqUono+gZ0ysCPl9y1OAadXQMUkpYW
	 b8moq7i0EEatr53jeNs0am1WbwNHp1KnCjB5aGgbwHMj4qsHO7nx2pKvoIcG5rc9EZSZj
	 /IpqGJkW9wVn67vsqRC2b413DV1vSPm1b00APeKlE969dLz7k9i4pEuO1qncLyPJ5MQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=opensource.cirrus.com;
	spf=pass smtp.mailfrom=opensource.cirrus.com;
	dkim=pass header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=qKt1FLu0;
	dkim=pass header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=BiY5bDUQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.152.168
Received: from mx0b-001ae601.pphosted.com (mx0b-001ae601.pphosted.com [67.231.152.168])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73FE4606A32D;
	Tue,  8 Dec 2026 13:44:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73FE4606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=qKt1FLu0;
	dkim=pass (1024-bit key) header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=BiY5bDUQ
Received: from pps.filterd (m0077474.ppops.net [127.0.0.1])
	by mx0b-001ae601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8CFcJX2693942;
	Tue, 8 Dec 2026 07:43:52 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cirrus.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=PODMain02222019; bh=ZMPRIAL0b0UCiXkQtS
	WZHrawq1sdrly/AXfa8ftE+40=; b=qKt1FLu02RSsNKOS+nZ1oHFbZXxm1f8z0y
	HOZUcrTpV/CMJ0MC0+l/gHOzeSVf7v0c/GPmwJXYGbSgsxYC/nJ9qn4414Djz4nc
	7J6p0648UwOdPpg/A8MJv9cb61oQ/PqTSXxEhzqxskjYD1TTV0EW2WF2Z7ReYgBa
	lkJoHkT56KtrEfiXa2X0HLyWWvPBuBM/KcvBObqaLeXEXxBHoVnEHkY7VKhPW9uo
	LDB3sNtVRWNdSksdenYzyimVe7DeFGXgFRo1JBaafNq0ZRmZtl7a8ldNiso184JR
	Nc8e/XMx9ZLiAH6p8YCV3EQiOfRnKoADrwW2H66/l2r/CrNulEbQ==
Received: from co1pr03cu002.outbound.protection.outlook.com (mail-westus2azon11020079.outbound.protection.outlook.com [52.101.46.79])
	by mx0b-001ae601.pphosted.com (PPS) with ESMTPS id 4jcfx1vd43-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 07:43:52 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=g1oEzpefVc4koqnlkeUEEunSmOKeWFEP1/BQQobMhR0t0uJHaQDabXFEG42g8F6g40VojjZL7OBV90kkJSa1vJKiUZKneDiiABVT+6+6aJzqNLo7pwdIaVu8rKKwXpJlMHf3ef34e4vYqWfjxFlq8m91j0/RJc7ycffGJOoMjoMbNO8QzFajsdzY5gXh3vwe0zI2je/ulxRzFaH2XUmRIQ/Bpr++cXU3OaSATugL61RVqLL9o6w5mbxOY+tl9WiEXFFevC9UvSFVT7O2s9XeONGMKRNBVtEIq9hsmNqnMJFEBTqiwfQAHEPgwWmNxMQIMtEr4qLC48pfYD2/wTz3gA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ZMPRIAL0b0UCiXkQtSWZHrawq1sdrly/AXfa8ftE+40=;
 b=MzciVVDCjZuUsR66YbXnhBsBdj7IOI41KbJWEysnGkvUpk4BnQ4lxphdfAEoKzHUD/BpNDAurD+Thfbv3Vd7Y/73AMe8sJTG/OF/Vy7WUXvJbstbCUZdVdY2J3fqUcw2IPHu8bMm8YGvtnkYpChBUaaVGtMsNpwAMTe5TZLAc2fDaNrv743g8FaqKnMoDRrijheIxwFyesMY6ChB0I1uncMDqwKqp/0VYIWORnxKNRjKU0ziWadRq51KzqrqTgslcqLgQpHRBPaByG1uvq8NsKSBX2vQQRTogFE9T3yArOAxMcjdhomcFd99VSRavuZC+oRZ7VEbjypmyGh1W73UCw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=softfail (sender ip
 is 84.19.233.75) smtp.rcpttodomain=cirrus.com
 smtp.mailfrom=opensource.cirrus.com; dmarc=fail (p=reject sp=reject pct=100)
 action=oreject header.from=opensource.cirrus.com; dkim=none (message not
 signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=cirrus4.onmicrosoft.com; s=selector2-cirrus4-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ZMPRIAL0b0UCiXkQtSWZHrawq1sdrly/AXfa8ftE+40=;
 b=BiY5bDUQ/YJBo9S1x0awfsusegl+g2920mm5lW7JDwZn8SVth2grXhZE1+SJWHTzamIUO/YMFQDFOuixdmvK1N4i3TVmyoZ22SKnJG/PNr1SQbDnpvrFE1V8dMf0XPXByKrF1AUsUGFssOB78wSxl4sqgTBwWEPuYHszx7KMV1c=
Received: from MW4PR04CA0143.namprd04.prod.outlook.com (2603:10b6:303:84::28)
 by SJ2PR19MB7415.namprd19.prod.outlook.com (2603:10b6:a03:4cb::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 13:43:45 +0000
Received: from BY1PEPF00026964.namprd05.prod.outlook.com
 (2603:10b6:303:84:cafe::99) by MW4PR04CA0143.outlook.office365.com
 (2603:10b6:303:84::28) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Tue, 8
 Dec 2026 13:43:45 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=softfail (sender
 IP is 84.19.233.75) smtp.mailfrom=opensource.cirrus.com; dkim=none (message
 not signed) header.d=none;dmarc=fail action=oreject
 header.from=opensource.cirrus.com;
Received-SPF: SoftFail (protection.outlook.com: domain of transitioning
 opensource.cirrus.com discourages use of 84.19.233.75 as permitted sender)
Received: from edirelay1.ad.cirrus.com (84.19.233.75) by
 BY1PEPF00026964.mail.protection.outlook.com (10.167.244.148) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6
 via Frontend Transport; Tue, 8 Dec 2026 13:43:44 +0000
Received: from ediswmail9.ad.cirrus.com (ediswmail9.ad.cirrus.com [198.61.86.93])
	by edirelay1.ad.cirrus.com (Postfix) with ESMTPS id A4C10406543;
	Tue,  8 Dec 2026 13:43:42 +0000 (UTC)
Received: from opensource.cirrus.com (ediswmail9.ad.cirrus.com [198.61.86.93])
	by ediswmail9.ad.cirrus.com (Postfix) with ESMTPSA id 8B72E820273;
	Tue,  8 Dec 2026 13:43:42 +0000 (UTC)
Date: Tue, 8 Dec 2026 13:43:41 +0000
From: Charles Keepax <ckeepax@opensource.cirrus.com>
To: Wong Steve <shyckless@gmail.com>
Cc: broonie@kernel.org, lgirdwood@gmail.com, hansg@kernel.org,
        patches@opensource.cirrus.com, perex@perex.cz, tiwai@suse.com,
        cezary.rojewski@intel.com, liam.r.girdwood@linux.intel.com,
        peter.ujfalusi@linux.intel.com, yung-chuan.liao@linux.intel.com,
        kai.vehmanen@linux.intel.com, pierre-louis.bossart@linux.dev,
        linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 3/5] ASoC: arizona-jack: Undo the rev A MICD
 workaround when disabling jack detection
Message-ID: <axgJjX47X1tmp0JJ@opensource.cirrus.com>
References: <20261208111622.1453-1-shyckless@gmail.com>
 <20261208111622.1453-4-shyckless@gmail.com>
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
In-Reply-To: <20261208111622.1453-4-shyckless@gmail.com>
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BY1PEPF00026964:EE_|SJ2PR19MB7415:EE_
X-MS-Office365-Filtering-Correlation-Id: f8362a01-e102-4360-1d17-08df55314760
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|61400799027|36860700016|23010399003|376014|7416014|82310400026|16102099003|22082099003|18002099003|10067099003|56012099006|261028144727099003|261021135927099003|261022075727099003|261026140227099003|261022105027099003|261009223027099003|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info:
	RPkkPS0g85WWFa1Gc+T1vAUJP8dQ8TP0hah0E59Lf0Uv02Wu9wtAInqHvKSw2R9IsacalGcYb6HFEmBnH9hyZDLXaqDXKnui8SQyYzVAPCs/KtOEzmwToOAsQgr5JAVFSknoBv1ubsjEnL0686dGyMPtvNnGRjg15Y3mhYHiVHY1LvUqUum3axhTzQWCq4n6Gs4sOs1owEFFKABo4U1cXSaQlD0XStwCZnoetefCvKaSXCdTfa5iU+09Jnnfxi+MyPMrybmCOae17RpLtcca0y74RwfeFe/RwXECIVZe2FUQV+I4OCjPwNlvCczCHpZgD0GFzho2Ox69DQtEXzqDdITOhqkaWZOFrB6AB6MEYCrnt3fjK0rIAwhRpQo2K9IcC7EH1ZRFdMetoXI76V0Zl9/du9a2kPteHyTZvW5/CtWKOz4fuy/YOayfK5g76iS4x5Yp7AgdOzUwdSlC75IkXgA5ECl4pZuN1gyWpEX+a62J0DYK+F+mqTe8D8e2dnvrKB3z3pYNeIhEJp9VdbzkSZ+zEPtjzWE6SICvhYkvEQSLRmZkazLlOuMSstXh6R4K56VWAjhlGwSnuDz3DL0ngr2PSvDiLxyIDBi4UO2rp/b0pj1JPw4IlEF8UYbzP5vMK31VT0kMEVXJQGO6+CVrfPVXohBvq6jyn6lMPuatcJdG6Brq+fSczf0dy/p6qZRClhWhdHooHetYU+aZfIyBwQ==
X-Forefront-Antispam-Report:
	CIP:84.19.233.75;CTRY:GB;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:edirelay1.ad.cirrus.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(61400799027)(36860700016)(23010399003)(376014)(7416014)(82310400026)(16102099003)(22082099003)(18002099003)(10067099003)(56012099006)(261028144727099003)(261021135927099003)(261022075727099003)(261026140227099003)(261022105027099003)(261009223027099003)(11063799006)(4143699003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	TztCRzOHsa3PW37T1F3FdoJER5CrSPJGzQnROxqNP/vDxbVO1M2+6go5DYmw6EkFo4DSDvxu9Y3utY5cPRx/OhLuEepELpEfSDz0mzkLDHjFMP1WTACM6zcJoeldgn2c3g35nsbSQEh95FxRIj5uPWYrHgufaIFLMc2WCxx5AHt5mRqVjOemFQ6nlHnUYF+tQvZPv7z2sJ1THyiY4X6zAizZ3rzb0xS0dn+XgC2FSL2Y/rqqitrOHCDFUrl4HfgjVGju1j4EMI0K5P4P2M3nJUDNoN+6m0txJlIfqvhsF53rTJZighcxEV6Nwh4boZpUt7/Pyoj4Et0WEIyXZqc1CFPrHtMLR7Y0jTJme0RVQoBv2sU4UMaQUbyZDodssglfuFAyI5LaQVituwHXDrKm/1vVRYr0aHDw2n+y4OhFb2uO45Y1hIp8kBRPKna9GBfI
X-Exchange-RoutingPolicyChecked:
	Y/45cX+WTMixzxQNKufE6pZF7V84rOXGBVvFISqZbNlS0guZf5ZJp2pVTpDZaZuI0wBEBdP7k3fbsJXfMtwsQuFWBjExAXHykATEqxjh6t9RMPSx0d0pns4PV4+aJSUVBu4lC8+CJPdOyrIdkC72WoQF/z0laLaC1CsCQp/74E1e1pe8D9OxhpMHcxvSlAyse9XJhd15+s5n4XXOYHKJ8KbdLymzbGxFp8WB4hZhvOzqRmgEPishFZlRsUezxGEQqDxPoOYYLheBi0SLKjAKx7J6E8yZzWS+c5YIaP2SwRzA/L60WPk2cmOkF8B6WvCwx/zqveggdwn3bNX2O5S7mw==
X-OriginatorOrg: opensource.cirrus.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 13:43:44.5930
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: f8362a01-e102-4360-1d17-08df55314760
X-MS-Exchange-CrossTenant-Id: bec09025-e5bc-40d1-a355-8e955c307de8
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=bec09025-e5bc-40d1-a355-8e955c307de8;Ip=[84.19.233.75];Helo=[edirelay1.ad.cirrus.com]
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TreatMessagesAsInternal-BY1PEPF00026964.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR19MB7415
X-Proofpoint-GUID: q1hmTfShSZjy31hXOyEphndNIyvMOZxs
X-Proofpoint-ORIG-GUID: q1hmTfShSZjy31hXOyEphndNIyvMOZxs
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA0NyBTYWx0ZWRfX0eGmsDfe+7Ht
 RXf/mdE+2MQBw8EwxCW6RyZo+PuQIXtsvtFaTCVdluDdpxwsDkDvW0yQDaxkIDaGySBTftQD0ji
 IlegL6U1GzaUnuhbm9/Xebc2Gv41+cc=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA0NyBTYWx0ZWRfX0JNg7dSmBsNd
 ryj+rpv47KZR7LYVLwfy55zNpY9d89mDkFejf2jKT9BlAZuW+Tg5YS/yFbtjgRJlRk2f6/eUZNF
 aY61CJxlQGlhJ0kigYQRmk7w2xLExEqi0CW9SI9Gtg8DcMwN9AcE16ZBupvI+9lruSRh+yePTsr
 vYNQMnMpFe+iqHlH4OLn+mEKrXl2LNvnjsiA80lO06TGDGhMAZA/r1AIyf/8jCECtUvSaG4g1Es
 IChYqf4uvXDKp/nlO4GLyI73kyQMi2uOm0YQkwdr2DrWjJed15LnYU3ATmIebsOoZdGWc+4SuKk
 JZXIoKN2whteRwfb3VdY3G6zDgBV0lD76e5ESHiTbEL0CGsjy6GIFsg6WV/8NqPe1zatxPNP7x0
 vKq/oxDDmRTTNWHgFYX4FhGP6UMkecDRAOi/z+0PfNfDvRe8E7oYCa4K5QX85xx/Cm5CnXb9G2F
 h+eHbuyfa0hzFbm7RJA==
X-Authority-Analysis: v=2.4 cv=CeCdd7rl c=1 sm=1 tr=0 ts=6b180998 cx=c_pps
 a=8R92SGvJzS8WgIKP7Y8NHg==:117 a=h1hSm8JtM9GN1ddwPAif2w==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10 a=RWc_ulEos4gA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=iX4cTi3TZMoOKdANLEfx:22 a=KfkQE9S9VqCBgivYGm0O:22
 a=8r0yTO5pHM02ktoppnQA:9 a=CjuIK1q_8ugA:10
X-Proofpoint-Spam-Reason: safe

On Tue, Dec 08, 2026 at 07:16:20PM +0800, Wong Steve wrote:
> diff --git a/sound/soc/codecs/arizona-jack.c b/sound/soc/codecs/arizona-jack.c
> index 5e888c40c6e4..72eb8b448194 100644
> --- a/sound/soc/codecs/arizona-jack.c
> +++ b/sound/soc/codecs/arizona-jack.c
> @@ -1444,6 +1444,17 @@ static int arizona_jack_disable_jack_detect(struct arizona_priv *info)
>  	if (ret < 0) {
>  		dev_err(arizona->dev, "Failed to disable micd on remove: %d\n", ret);
>  	} else if (change) {
> +		if (info->micd_reva) {
> +			const struct reg_sequence reva[] = {
> +				{ 0x80,  0x3 },
> +				{ 0x294, 0x2 },
> +				{ 0x80,  0x0 },
> +			};
> +
> +			regmap_multi_reg_write(arizona->regmap, reva,
> +					       ARRAY_SIZE(reva));

Probably nicer to factor out the sequence from
arizona_stop_mic() rather than duplicate it.

Thanks,
Charles
