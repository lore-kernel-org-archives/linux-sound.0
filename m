Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.149.25
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797501711;
	b=hkF/7o2SHM1DhXorka0w+gB2I+luhx3SJiTzXyYhSqoBdaec8P5IlQPbcJDQx5Sc5iiO
	 OhRc7zzHFZABQvdpA5l1gx3MSagHtFYcexk2vZRRDyttj0CdRFdOpMuXVmHxlySmrfqgn
	 LCK03pV4pTStzO4scKuJWvWvzlLZiIy8ZXUH+9g27RL1woo3DhFw28Rad8GmDNXRPGoRb
	 vecTpVg7gdG38M8DfzvN03ZW7y6Ifkl9uEYU3/fQB+fVEXtzc/hWjWQ3xaN/GbixYBhjv
	 OUNYoaTu0T0LmiiomGx6EngcL8ozFsvpMK74qhskatRjXYuUYJPJHSw/oFptJfgVsOw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797501711;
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
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Reason;
	bh=7Hfg5leaTA5ADfYbMe5TB2TJZm6TNCW1G0aNHg8L+2s=;
	b=ZrmtYP/FzRi4Cx+FFhSpqfP2tCVmWzDb/jx0/WYdzJ81xR1fyLHwHrcMhYMJeu6pv11v
	 DQIt7jxgb60wS9N9g9AFLup9JYKmBSxw+2Vc/ZrPzQDcW1hIsQcvvbjMk14kll3mzXPEw
	 W6wTG9PJa4YBjmoF535iNMhEXx3JceKjD5NGgpKqc9LFKHvRx8PjFJjwyJBX7eaTQUetC
	 hOEw1V+myfm4O8vCKJOd03BeGVvZrzl1QpjOQZrzS9semtkoZSI5hf69aBe6LXoPnLop4
	 eld9X8jMZ3JKP+S005XSwsobU2FfSvlTB5SU+SJkFdm7fej0lZ7hzci55k92YoPKKag==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=opensource.cirrus.com;
	spf=pass smtp.mailfrom=opensource.cirrus.com;
	dkim=pass header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=AdCpmAll;
	dkim=pass header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=L1InK8Vj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.149.25
Received: from mx0b-001ae601.pphosted.com (mx0a-001ae601.pphosted.com [67.231.149.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D7C4606A329;
	Thu, 17 Dec 2026 10:01:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D7C4606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=AdCpmAll;
	dkim=pass (1024-bit key) header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=L1InK8Vj
Received: from pps.filterd (m0077473.ppops.net [127.0.0.1])
	by mx0a-001ae601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH9Io3f2305123;
	Thu, 17 Dec 2026 04:01:36 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cirrus.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=PODMain02222019; bh=7Hfg5leaTA5ADfYbMe
	5TB2TJZm6TNCW1G0aNHg8L+2s=; b=AdCpmAllF6H+1pc5S78urkIGTSLy1snHW3
	WEUDj23hV0XgR8XUgZkFIppsjotYU7kZQ1wYxf2LHNLQgrZUOhME2k6UBkVewmfl
	vL6S5fGaSaV3DLo5PrdqzE7fMdPmLrb+QaPndddh1MjCc31Pa4MZu+K2PimbyDSL
	CCYxKH/Zta6nUCCVXSug7E7grSj7J2y3VSsbFoy8P12g46li9sIDGdWKRuQ9VSND
	MEtLdHNkn3EuNWoFYAY+oYjDgzTcOdvk2xScyhqmBCvHn39oJPJFlvFzpJRyz+JI
	I9LYt4nDqE5CYewsuM/DNiF2q08zNeoYc9TytWTBx+vVf5ZO6uGA==
Received: from ph8pr06cu001.outbound.protection.outlook.com (mail-westus3azon11022077.outbound.protection.outlook.com [40.107.209.77])
	by mx0a-001ae601.pphosted.com (PPS) with ESMTPS id 4jkrh8t2tg-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 17 Dec 2026 04:01:35 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DqxlcGcZvQsBdh/Woc5KBxleaJ3d3X51athpOmQaqbW6NTeSTC1ijg3ZSUoBoV1Ccvi4MZ3ANP80id2+oVNDcKkX1OJ76c1Sy1tDCIy59Hp4X33E7Lew60oZ98fpaTpchINgMiKltkIrBanKibQKbYMWoybM2IKuaCJ2TiP24wDS+Ud6Yrru1bGPc1/GbMKI6E5uouPlDG0iRsfzHMtFVEER+0Wbv/CZtQErR+R4CVnedGoRdo+LFjaL1iChs9aBR2vlOAufaOq8Qht0NPVAukYmO7c8xlq1HK83YH0xU5YV/OVvNyN9oXzYFAThUKLXPdzZKy2DvfOjOBKgrWmsGA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7Hfg5leaTA5ADfYbMe5TB2TJZm6TNCW1G0aNHg8L+2s=;
 b=auuBxJRrsRWXfMFYvTaFI1YayC1SuLlx3iL0hU2J5JvKkPs1+5vX9ghVJnKXejIUSNOqRRdPzg/BvcIyB1na7TPHP4bZv/ROfvqxzY7qpvP7HvUICI1uzE2vqUvJ96ouBj2fNcDtiXQOddYovPXo0BLNfmyZozIAclJsnUAs1mfPI8MNH3lwx/bD0g4S6GKCwNttIlbzM8NhWC/PbiO5/JaxaXiPOqWrn3EhTQ6gykerEjlsXozJGiYfmtYhMl6VLGdZHy1QTMiSaZfuyXpmtnCcwwRCZQGd92tDFIo4VhavbQOYO8ZuVKuRnE+fNrZfHkisTP5WnZG3YEaF1v4MhA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=softfail (sender ip
 is 84.19.233.75) smtp.rcpttodomain=cirrus.com
 smtp.mailfrom=opensource.cirrus.com; dmarc=fail (p=reject sp=reject pct=100)
 action=oreject header.from=opensource.cirrus.com; dkim=none (message not
 signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=cirrus4.onmicrosoft.com; s=selector2-cirrus4-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7Hfg5leaTA5ADfYbMe5TB2TJZm6TNCW1G0aNHg8L+2s=;
 b=L1InK8VjjpVKHkCoBu2O1cDJAL/NBUSkAyD6zUUUijKryLQrRQsvvtMcVzZLU8FbvpJTlMQtu4sZ4hJxT4FZ+ZwG/qfZFYcA7ANhpxAdVjfbj3gMJZqVEfhceGFsxCf9IT2/q/u5i3qwpeNa9cZL+oPG4dUnk0Oov8zwOl0vGnE=
Received: from DM2PR05CA0025.namprd05.prod.outlook.com (2603:10b6:5:386::36)
 by IA0PPFE58808BBE.namprd19.prod.outlook.com (2603:10b6:20f:fc04::cdb) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Thu, 17 Dec
 2026 10:01:33 +0000
Received: from CY7PEPF000000F5.namprd05.prod.outlook.com
 (2603:10b6:5:386:cafe::72) by DM2PR05CA0025.outlook.office365.com
 (2603:10b6:5:386::36) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.8 via Frontend Transport; Thu, 17
 Dec 2026 10:01:33 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=softfail (sender
 IP is 84.19.233.75) smtp.mailfrom=opensource.cirrus.com; dkim=none (message
 not signed) header.d=none;dmarc=fail action=oreject
 header.from=opensource.cirrus.com;
Received-SPF: SoftFail (protection.outlook.com: domain of transitioning
 opensource.cirrus.com discourages use of 84.19.233.75 as permitted sender)
Received: from edirelay1.ad.cirrus.com (84.19.233.75) by
 CY7PEPF000000F5.mail.protection.outlook.com (10.167.247.153) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.6
 via Frontend Transport; Thu, 17 Dec 2026 10:01:31 +0000
Received: from ediswmail9.ad.cirrus.com (ediswmail9.ad.cirrus.com [198.61.86.93])
	by edirelay1.ad.cirrus.com (Postfix) with ESMTPS id E1FFD406543;
	Thu, 17 Dec 2026 10:01:29 +0000 (UTC)
Received: from opensource.cirrus.com (ediswmail9.ad.cirrus.com [198.61.86.93])
	by ediswmail9.ad.cirrus.com (Postfix) with ESMTPSA id BF1D582026C;
	Thu, 17 Dec 2026 10:01:29 +0000 (UTC)
Date: Thu, 17 Dec 2026 10:01:28 +0000
From: Charles Keepax <ckeepax@opensource.cirrus.com>
To: Fabricio Akio <fabricioakio@gmail.com>
Cc: Lee Jones <lee@kernel.org>, Richard Fitzgerald <rf@opensource.cirrus.com>,
        Nikesh Oswal <Nikesh.Oswal@cirrus.com>, linux-sound@vger.kernel.org,
        patches@opensource.cirrus.com, mfd@lists.linux.dev
Subject: Re: [PATCH] mfd: madera: Assert reset when requesting the reset GPIO
Message-ID: <ayOy+ANCM2VyJ/qO@opensource.cirrus.com>
References: <20261203-madera-reset-request-v1-1-fcad9aca3996@gmail.com>
 <179681568742.43862.10317206818155894808@kernel.org>
 <ayFkktCytuwUnieL@opensource.cirrus.com>
 <CANxzQdHKT3_dk0UYQ6U6ZrWUw56o9W2CY3Kufzb4YLgCqwzhbw@mail.gmail.com>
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
In-Reply-To: <CANxzQdHKT3_dk0UYQ6U6ZrWUw56o9W2CY3Kufzb4YLgCqwzhbw@mail.gmail.com>
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY7PEPF000000F5:EE_|IA0PPFE58808BBE:EE_
X-MS-Office365-Filtering-Correlation-Id: 598c86dd-d1c5-4899-ed67-08df5c24b9c8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|82310400026|61400799027|36860700016|23010399003|4143699003|11063799006|56012099006|261009223027099003|3023799007|18002099003|16102099003|22082099003|261102123227099003|261021121427099003|261026121527099003|261028144727099003|261026140227099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	oh+3zqs8hDVXPmWqd2qIM3I74P4pH2PzZXyHXeKhS8HqeAUsQgLBXGolCN56Kt9ZSXpYW1YhrnMZ68NDgtd0//86QH5yvZTn8CGLXbH4E9sLnlTXuOg5C6qqtrW6u8w402QTvrGyROyR2ons6GxjXE4157rbHAo/r0wCB7/KLPFqrbO5/1aQxaMZxy0fLuCRVfg2W2BWeeUL9rU69VnSJQrmpoVG7AmFx/H7m6uIKVRuxriYmBnQE8oP+3PNg0A1OHZ3tQ1ZDCLwgygnos82uBH2/mYCkD145bqKyvHvMYil57FdXHa/rm1oWv8LvZYbZaffTBKEc5EBLRhAYqt1lHIWp2ILSe9+QRGzQwfguUcq+esHUDIwDs1Rj8qDlGJw0qXXT1guyLweDevPhz0vfEvS3XuyEQQrumKRwKBFFUO/OskHSxPcWqZAYrLUoZz+3/rUYg8R13W3U/nQ/xMPtWFCH9mpyEXAECBzqCn0qiFL4EOcb0kWfenji9zFYUncudxAHOpVTioh7EvrIfCrVvbDbqOOVU1BcZqJ0kfHctQp4QkzfphUVpsJT+gd5WOLsrWmxWY+kM+aHzqU1ucaG3LXfxy22kNrHCmaGcdpznFc26hWzKG9HLuEt724MRoil12ciZ+6RaruB++iOTx+UdKrhPsgPppdtRnizONGoXu7F/+QyAG3yBh+Dyl/WFTaVJpzR6D/Hc74h2RloXV6iQ==
X-Forefront-Antispam-Report:
	CIP:84.19.233.75;CTRY:GB;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:edirelay1.ad.cirrus.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(376014)(82310400026)(61400799027)(36860700016)(23010399003)(4143699003)(11063799006)(56012099006)(261009223027099003)(3023799007)(18002099003)(16102099003)(22082099003)(261102123227099003)(261021121427099003)(261026121527099003)(261028144727099003)(261026140227099003)(261022105027099003)(10067099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	4O8UCzQUqGn/ctd1pCUe+jLcNGEc+jqsOvr1yb+q6a5VfPoUoJZFzwLE9pZLcMz0N2pP9Cgq1WEM7LqMnSvweuenPXrK7Oa9Gfw6UR2dwibgc22aL8pemDOkjZUm26r9dcly5YaPJAhmVKbO2gWc4cRM42/uqUZzuua/XpM9hw2QZ6sN/OMIGhrR0Y15tPyaQciQOrybAw4SXbaw1zcKHKIKjTYqwzYiPV3qPB5s72L1iHNs+0OzkuuBnGdG29GlyTHgwNEDogHI61Mxrv9bALrBpVQDLyIhOE4P04u6PrfG0/qsxmJt1F4VXz3CrDaUlmJtM6CSHLYVHD4QZPBI3BhlBd9b/DLiNR4MQpxGZlApT0jJvQOhS6ElHPvqfuroNBJnRfsxKutCC2WseJZ6lPLK0n6tEPy8EszE2iCKWkccn3g5lU+6K8PQX8dkx2/S
X-Exchange-RoutingPolicyChecked:
	T1tVvkFspuFAztfoePmhPWijkEA0TuBtbd345LxFDxuUR677YwqccktXEbMa3j5pnBMYIJSnNyYqiIuyUturNYB+3Oz6RxJ8AeBfDIejHKAWvzPn7e8wCxxokCkdPZW9HvhPBLus061aVnq0lXYFcjpO4uvGq80YrrRnGpxPdd4meqduYlGeK9UL8SdJQuvm+rnGEWBh30MtFtzI8uJkwjs28uHXt2ZfiqsUcU9BqME1MJrYJZy4WaSBSF/vsjP2xfKQwFXASl6FDvw8On//KloyRQLyDhcBntulaIKHanX+vlDPZ1FX3gClfyMKQNj/w00UxCgmztSU+6fKbsxQMg==
X-OriginatorOrg: opensource.cirrus.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 10:01:31.2484
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 598c86dd-d1c5-4899-ed67-08df5c24b9c8
X-MS-Exchange-CrossTenant-Id: bec09025-e5bc-40d1-a355-8e955c307de8
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=bec09025-e5bc-40d1-a355-8e955c307de8;Ip=[84.19.233.75];Helo=[edirelay1.ad.cirrus.com]
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TreatMessagesAsInternal-CY7PEPF000000F5.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PPFE58808BBE
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAzOSBTYWx0ZWRfX0aTEofwg5rw1
 +wIojM505Vqrbh7rAZO9hw30xpIf3P5a+0eTrk7xPFMkGNTNC5O0IQvHvzm1QehfAORtZf+qzlP
 Rvbd5yfByWKaYS49X/yhWDcEg4Cbubo=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAzOSBTYWx0ZWRfX8SSAD6w9bOit
 NTwfTnWLRrFGqwtwLb83VWavvEssa+2u8Wy0wNTEcecVRl27ZJkedPS20UzVQX0dgJZwZLxghlZ
 ex1NHLPsIm0TNv7QaAbzRDZqcVBhaLN+5YndAkE5Ylz+URV8vo5zTcKiJJZeh9JVcnEiEItqN8r
 jod3jbwhPAYFPQs//snAYHWL5J8tNX1ttMbSWzrggesCa67bjKy2dEBqBmXFx5eGKN2DkG3K9bB
 vXf3wK26GLeaHVYA86yIlVj/aNkhV+RCmy+hu4wZ+uImDFyqJJ7ZwwIsWtl1l4AkXEb40XdX7Xj
 81LldJEiZHF6tDbiRM2UIR4TpDjHpSAqyMmpLPD+nxQVB5oVsZiAICzxQK1TgoMg5aLcIlDKbJC
 MTCNDiRJSW8dha2GmHAw2k0OM0mCC/SMedr0LGQdFI0oFlPMQFZtOMF80PlbtSPAgxG7Ld3dpWf
 5aA0oF1GvgQiVHsM5dA==
X-Proofpoint-GUID: 6ZWht58gzVPkL2QqJnika1mKL4HTj9d1
X-Proofpoint-ORIG-GUID: 6ZWht58gzVPkL2QqJnika1mKL4HTj9d1
X-Authority-Analysis: v=2.4 cv=MOT1C8Zl c=1 sm=1 tr=0 ts=6b23b2ff cx=c_pps
 a=X4ZH2kTj14Xf3yjbCCnrEw==:117 a=h1hSm8JtM9GN1ddwPAif2w==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=RWc_ulEos4gA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=iX4cTi3TZMoOKdANLEfx:22 a=Dj2-6B8FqX4mGL0U3gbX:22
 a=KYgB_yImq4Qx1G5hPegA:9 a=CjuIK1q_8ugA:10
X-Proofpoint-Spam-Reason: safe

On Tue, Dec 15, 2026 at 10:53:49PM -0300, Fabricio Akio wrote:
> > On Tue, Dec 15, 2026 at 02:20:51PM +0000, Lee Jones wrote:
> > > Would gpiod_direction_output_raw() make this cleaner?
> >
> > Man, I swear I looked to see if that existed :-) yeah that would
> > definitely be better.
> 
> I considered it but chose gpiod_direction_output() because the raw
> call does not apply the line's open-drain or bias flags, and the
> driver applies them today through its GPIOD_OUT_LOW request. No
> device tree in linux-next has one of these codecs, so I know of no
> board that sets them.

I think all the other reset calls in the driver use raw, so I
think this change should be fine.

Thanks,
Charles
