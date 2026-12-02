Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.152.168
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796233562;
	b=Cq8VZ5zxnJje8ZyclFUCce3r2LvBauwBksGMZrNksz50KHsVyMUeg24zxG3h4c/YZwiN
	 J2TtAipWmv7MZGoE4eI6Vy0yLOKtMjRZBrmoTwUcbm4bHFskOF+5WTCUtVkA36b60ON96
	 kK/k2ldYzpT+j6jxoIhvZvgNVNlJ9MNswpG3QZoy7nXTgAqESU+V9OGe0JzcBjqUUGbEW
	 S8wm2nZewJC1UGPCn+n1uxmHnrqjfLJw2odNdtyvMe0ky+lYqUCVEc2h+bX3R2/Ba9PEi
	 t2wOigBYgTYZautwpWNejRep4udoGqXbslxlQAHuHtHBuakqqqYULfmvJMUktYQKOqQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796233562;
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
	bh=FeHlLH9FTyTc82VPzZSFwqP4oOiVnkLqr7cZuDhAGfU=;
	b=gyBznHOjXrqPL6b+oj3iIe7gtnBPmsI/T5YXZkKokl4QgrCsXL8Ifb/ZYqO5rXYbHIv8
	 DvLma5Mr58+bJdyJg8oE2+nikPwj4B7vUpuGKEO+0pxODd15CRNA7EG2pT66pZ9SPGP1t
	 wLxZHZagP1TQ1fW6ok/v0v960Q66cB+LhGiPUTtHwNQN0ju42jhZpcfmRZIamuSFqjs99
	 2ViCFAsBn+GE3LGDgf/GpnRxraixLE9jwnatCtSkszTCmOFSJB/5XKTkBcuslkhGkKoiP
	 yGYyM7SkpRzxWEKYz6PJoPcxG2AWJNS2of2ZTp/GGzjzqQaD6IT4Cpo/gufL8b0rZmQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=opensource.cirrus.com;
	spf=pass smtp.mailfrom=opensource.cirrus.com;
	dkim=pass header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=QVn2fCcU;
	dkim=pass header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=E+5L5k04;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.152.168
Received: from mx0b-001ae601.pphosted.com (mx0b-001ae601.pphosted.com [67.231.152.168])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 858D0606A322
	for <linux-sound@vger.kernel.org>; Wed,  2 Dec 2026 17:46:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 858D0606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=QVn2fCcU;
	dkim=pass (1024-bit key) header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=E+5L5k04
Received: from pps.filterd (m0077474.ppops.net [127.0.0.1])
	by mx0b-001ae601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2FdTv1824426;
	Wed, 2 Dec 2026 11:45:38 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cirrus.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=PODMain02222019; bh=FeHlLH9FTyTc82VPzZ
	SFwqP4oOiVnkLqr7cZuDhAGfU=; b=QVn2fCcUn1uCwfWEE978fc6jgQvmpZVyaU
	erM9+8rqWNNBAC8xVDIE9qRAK/g49j9K/KyVkA/p1vqkV3Wn0R1N1nKIIC0W+rbs
	JwfYa1nc8X2GPILtYf0zDAp/8v2jKZVTi4xRzSPq+dw/r/DqT6wP9feVCR76OnHW
	p28h7lT5laj8RBZ69JUo3e66JcDpU+QHaYxkbO99u9hp7+4L4QXqLnl4/cyWpY61
	59lE1yPZiME8zyPrcB5b+YnZST+ou5gXCwk7bKKyptP2zUDNwSw8rJ17Uit+QE1S
	85BLo1qk3/iSnEJnBmBWXT4dWMt59xirdrhnbndzSOT/Z8Q8ASYw==
Received: from co1pr03cu002.outbound.protection.outlook.com (mail-westus2azon11020132.outbound.protection.outlook.com [52.101.46.132])
	by mx0b-001ae601.pphosted.com (PPS) with ESMTPS id 4ja81fha7h-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 02 Dec 2026 11:45:37 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=EGJuUTRsAVpW1apsh4PD07TnvjUTW3ciLFpT6BN+pLRUMupzt8Gk1rFjXr0qLSZf6564q3+nZgUwxF440XoxbBQpXF5QSJfRmCUzaRRMBoYoaavV6I/R1tFrwsKFzzxmZXvtPLWBwAqnaZnlbcBcPGN4u94be8ZeskxaTyjDzrd5pzdYavKt3DKdUJmqYEfdB6RnHT4BjTc7ulodnEMroo7XC3FE5HYq8iUydeAU5T8EoT66ffpNEwulc1C9Fs8Ffm3PSUqk1S/SH6g0WZKyoAaAqhYmj//KFcOCI2daIZ2jntWyWIjrf7sWOzoB/k6n7Y10q2PpM7f+umQVLWRq9A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=FeHlLH9FTyTc82VPzZSFwqP4oOiVnkLqr7cZuDhAGfU=;
 b=jY3zWxbvBKWC3leD2f654ZeilnRcbrQ59rMuey87wCAGZCp/q+hVemLkZk7lNkIiaIq6FzuUrJB1e4q9xHylT/IAzLspM81aYBBgyRcptVf2AmtX3hCOnSIM33YJNRFQWrK31AO5xB4Bb3vMbyteXJ/1VrgcWYKnwBUmLQ+hff9oIDGwOtifGe7vGdE6msITuE1zwPFbs3RLmRuYlLAN2eWODrrfLX4HSs9Bj/ctB/QYNDY6NZVIkh5O8VGOnj8IWtWX/fdncg2CVrZ7Iaa0dCGX8qCNywU7XenxT2ddyn/2QQ6F0aW5zhtSzQcXo6W4wtvzhZGvUe2EXjRQuAXExw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=softfail (sender ip
 is 84.19.233.75) smtp.rcpttodomain=cirrus.com
 smtp.mailfrom=opensource.cirrus.com; dmarc=fail (p=reject sp=reject pct=100)
 action=oreject header.from=opensource.cirrus.com; dkim=none (message not
 signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=cirrus4.onmicrosoft.com; s=selector2-cirrus4-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=FeHlLH9FTyTc82VPzZSFwqP4oOiVnkLqr7cZuDhAGfU=;
 b=E+5L5k04O7hj5w7ifJjXGWIJ7PUnxiFELggtU6cGXy078X5Sb8YVcpe2SOoAg0vhVmagwNeOekoGl38aP6rXD7E9dBddY2D93j/N09kIQwww5TCEcL2Jo3tCEE8t568BSsXdBDMSKXJ4v3ZdlapzBkGbF2XXgIdce9JOUMQM2Bw=
Received: from BN9PR03CA0420.namprd03.prod.outlook.com (2603:10b6:408:111::35)
 by CH9PR19MB9420.namprd19.prod.outlook.com (2603:10b6:610:2de::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Wed, 2 Dec
 2026 17:45:30 +0000
Received: from MN7PEPF0000014C.namprd04.prod.outlook.com
 (2603:10b6:408:111:cafe::1d) by BN9PR03CA0420.outlook.office365.com
 (2603:10b6:408:111::35) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.13 via Frontend Transport; Wed, 2
 Dec 2026 17:45:30 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=softfail (sender
 IP is 84.19.233.75) smtp.mailfrom=opensource.cirrus.com; dkim=none (message
 not signed) header.d=none;dmarc=fail action=oreject
 header.from=opensource.cirrus.com;
Received-SPF: SoftFail (protection.outlook.com: domain of transitioning
 opensource.cirrus.com discourages use of 84.19.233.75 as permitted sender)
Received: from edirelay1.ad.cirrus.com (84.19.233.75) by
 MN7PEPF0000014C.mail.protection.outlook.com (10.167.254.38) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.5
 via Frontend Transport; Wed, 2 Dec 2026 17:45:30 +0000
Received: from ediswmail9.ad.cirrus.com (ediswmail9.ad.cirrus.com [198.61.86.93])
	by edirelay1.ad.cirrus.com (Postfix) with ESMTPS id 3A345406540;
	Wed,  2 Dec 2026 17:45:29 +0000 (UTC)
Received: from opensource.cirrus.com (ediswmail9.ad.cirrus.com [198.61.86.93])
	by ediswmail9.ad.cirrus.com (Postfix) with ESMTPSA id 28552822552;
	Wed,  2 Dec 2026 17:45:29 +0000 (UTC)
Date: Wed, 2 Dec 2026 17:45:28 +0000
From: Charles Keepax <ckeepax@opensource.cirrus.com>
To: arina.kharlamova@mbzuai.ac.ae
Cc: Kevin Lu <kevin-lu@ti.com>, Baojun Xu <baojun.xu@ti.com>,
        Sen Wang <sen@ti.com>, Liam Girdwood <lgirdwood@gmail.com>,
        Mark Brown <broonie@kernel.org>, Jaroslav Kysela <perex@perex.cz>,
        Takashi Iwai <tiwai@suse.com>, Peter Rosin <peda@lysator.liu.se>,
        Krzysztof Kozlowski <krzk@kernel.org>,
        Sylwester Nawrocki <s.nawrocki@samsung.com>,
        Shenghao Ding <shenghao-ding@ti.com>, linux-sound@vger.kernel.org,
        patches@opensource.cirrus.com
Subject: Re: [PATCH 2/2] ASoC: wm8994: Put the MCLK clocks when the codec is
 unbound
Message-ID: <axBZOL3zXF3iIQLc@opensource.cirrus.com>
References: <20261201-s2p-lpr-asoc-v1-0-bd21e3a7a9ae@mbzuai.ac.ae>
 <20261201-s2p-lpr-asoc-v1-2-bd21e3a7a9ae@mbzuai.ac.ae>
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
In-Reply-To: <20261201-s2p-lpr-asoc-v1-2-bd21e3a7a9ae@mbzuai.ac.ae>
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MN7PEPF0000014C:EE_|CH9PR19MB9420:EE_
X-MS-Office365-Filtering-Correlation-Id: b54899dd-104d-4246-23dd-08df509c0ec3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|82310400026|36860700016|61400799027|23010399003|11063799006|4143699003|6133799003|261009223027099003|16102099003|22082099003|18002099003|56012099006|10067099003|261102123227099003|261021121427099003|261022105027099003|261028144727099003|261026140227099003;
X-Microsoft-Antispam-Message-Info:
	Pvyf0qZriFLmQ6UEeoqmsV7HW/EXIsUaY5fhgp0l4F812u0+Vkyh/QlR0O18frZyJ6r/elcfVGnwOp3aGmo9tCwKuINT9OV72PCcrJJT4CfX2WFbDoxmEXY8NCcjVXOf2h+X8OjHGlwclAyrBRcrbdJE8QlemowRoAghfQ37QWagBRKJRL4FbBpu+Du3yxm/Bq7GcBfAGJqhIgDzIjc4wm1415vgmGp5kUpIb6wgN9FN5t9bVNk5Q58wk50q+JLtq8gyO8OBQgBw9PI9k9blOlrtmGK3fp4B9yvBpgwvgRBEahuhDFlPnfnPcf+us1ipa6SzECL6zqHTx7J7v5/Fl3id9RKQU31ODLbUHMBOG8juI3DvAI8aqtBmKKxHdy/vf1IexG2LLd4hFhCPMK+PKIFTDSGEJ790qjXgHL19rjbmohs0o4jmaFB+EhB6bw9982aeOIa3bLDxxTyPaGJhvSYCS9FUnrPlbBDUjqN1WGC/bkxvuZdPmAcK40zk8kj629Ro+eJpaz42IGFckJlao3m3rtFfGOqAKJYsf2SUlHld60O2YTXUvcEft7O+SBxFZtm7wN7KEH/Sz1TQvcowQHONJEgksqP4bDJhNRIf9W28SWnMaczZtVFWChvWCAquz/8t+aGnZ8ZDtJlzx9t1Shs5v2XRJDf/MDbHhkiNzJxbk9HHu4OoXdMX74VEvWAKJW0pGi54Gs8XVPDBPtuHpQ==
X-Forefront-Antispam-Report:
	CIP:84.19.233.75;CTRY:GB;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:edirelay1.ad.cirrus.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(7416014)(82310400026)(36860700016)(61400799027)(23010399003)(11063799006)(4143699003)(6133799003)(261009223027099003)(16102099003)(22082099003)(18002099003)(56012099006)(10067099003)(261102123227099003)(261021121427099003)(261022105027099003)(261028144727099003)(261026140227099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	F5sojJMJ4vhamHr1OfY8QcDmWrmr320Bny/qfptl4o3NyTCZJp73Hh4EKEsLgpS9aslDfg3GmZQdYxZmbrSGGDM0Yph+U5o/GiwzC59PuvPTVbe4IkIVr9fp+RWSG9OiKeHekMnU1gFC/Pa/M/X1pSeCDqPMptpZz7aqI8oziVOETWMbIwrdLAtIj+xkZEbRw5m227GQfUBB3HheYWaM7KXvpeKFiWKDHeklYTNDWjRfssoYhJAE+T3bwk+e+8gBAePw/xyT0OY0K+kJVZtlyCTS+F+0X6NclhAmukoch2xiKlJoEMtWT58O77wU/UMmIY1Gpx9anFScdfoxLpR538whKX7npT1EEi1rq4+bYuuV9/71+BvOh4rBXxSHH7U9hJI28AHwz2BDU4+C0RT+fHoS6wtPJAuzTdYBmpDaocAc36fRl0TRoF7HPa/Zd5Vk
X-Exchange-RoutingPolicyChecked:
	d3ii9Lu4AjaGpX6zhsrubzOKWQAlPu+cU1SVTFhsiNRlT2/dEyYOW5Yn29ETdY1Eio1FDc/kLn4Ha+vUxz+PnilcFdjt6FQq2AfhWcagswbTt6uJh96M0nTqrgC72rvN89dmIAATDBifZzmBeHT9M1iHGVPTsYyBMWBYX7ynE2AGqcAEPoT7UPNoQ7pnqgfkJsMuTKE/jI2g3/8PhZdhJbdEaiSzcyZ3dAG8SpmN0JVR0zSpruSHfzaPoMMCQCIDa4e1nsV27JtIj8J62RL2fdbYtSE/dYoZjAgvzc6ZSm1pyfetLFhHxjyoUB2tEIWBbAeErHb2pGFdlIe+gMZenw==
X-OriginatorOrg: opensource.cirrus.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 17:45:30.0625
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: b54899dd-104d-4246-23dd-08df509c0ec3
X-MS-Exchange-CrossTenant-Id: bec09025-e5bc-40d1-a355-8e955c307de8
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=bec09025-e5bc-40d1-a355-8e955c307de8;Ip=[84.19.233.75];Helo=[edirelay1.ad.cirrus.com]
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TreatMessagesAsInternal-MN7PEPF0000014C.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH9PR19MB9420
X-Proofpoint-GUID: v4jTHcmN2bAUiwU4FDa27AdF3UnOvr0f
X-Proofpoint-ORIG-GUID: v4jTHcmN2bAUiwU4FDa27AdF3UnOvr0f
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA3MCBTYWx0ZWRfXxAoheFGeIrmC
 PUlwY+96RJib/PJTydVarSoIkzWu4X539X17eiUDeX0cHgMZSYoqQzrl3M4qC1gxBpqG4jsgAWK
 bDqBXQaEBLlTOdiLnWCcMZguUhAIDTk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA3MCBTYWx0ZWRfX9ZahZOLNasgl
 n1E3/vT/Kmyhqz5yQiMd8o0kMFhF3pAy7DReKsAbZADy9z8iDhTYKYHse7TG2MUMCCbQ4a/aJzj
 fm5Pwizclxk4zqzkuMN+zhpbE/HtZu0QGDBlHPt8VQAGhJ8YIwfkl6Cz0twSrWnE5pBZgFXMA0G
 mB4evOvvNUdoskZBR5UaVBCVzbV06AdDAuITe6FaRltfZC2KhCthNiMdwa5CdpwnI4CTkYi4Jiv
 vRzhyN3qrNEwo1TZ3NCcCaLwtQrbPPR145gemJDZsRzZGNJLyW69Jc9qdgorLfY4qk3kxYeeClT
 ma2leSn5Ke5IfZlmQKFfNl5mE41SQvBwS+65OZ6F3qnnaxilqvPllqLWRa9VQdVOXzIzVuYqKcK
 Kj+xnsesVqBcu1r2B4EuJ6DedqmWFVqoqgXKAAuDr6Qkj1b5axFKviMZYqoL3YIRiLQZUZNBMXc
 +ykwjNBeWl7knp03aIA==
X-Authority-Analysis: v=2.4 cv=S7xMU4sP c=1 sm=1 tr=0 ts=6b105941 cx=c_pps
 a=dY+PuJQ0BAghtQSrQMzyog==:117 a=h1hSm8JtM9GN1ddwPAif2w==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10 a=RWc_ulEos4gA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=iX4cTi3TZMoOKdANLEfx:22 a=KfkQE9S9VqCBgivYGm0O:22
 a=w1d2syhTAAAA:8 a=NZ_DZgeDOOvKG7Zvo5cA:9 a=CjuIK1q_8ugA:10
X-Proofpoint-Spam-Reason: safe

On Tue, Dec 01, 2026 at 11:25:50PM +0400, Arina Kharlamova via B4 Relay wrote:
> From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
> 
> wm8994_probe() gets MCLK1 and MCLK2 with devm_clk_bulk_get_optional()
> on the parent MFD device, but the clk_bulk_data array is in the codec
> private data. When the codec is unbound the array is freed while the
> devres entry of the parent still points to it, and clk_bulk_put() then
> uses the freed array when the parent goes away. Each new codec probe
> also adds another entry to the parent.
> 
> Get the clocks with clk_bulk_get_optional() and put them from a devm
> action of the codec device.
> 
> Fixes: 419e2f508336 ("ASoC: wm8994: Add support for setting MCLK clock rate")
> Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
> ---

Reviewed-by: Charles Keepax <ckeepax@opensource.cirrus.com>

Thanks,
Charles
