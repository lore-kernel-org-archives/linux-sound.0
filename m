Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.152.168
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796230018;
	b=tA/+6mldKsE+wkljTH79YZlpBWNFsjf8npdpdX+oLzzSmUsSMfOXJRPTolq+2maYTENg
	 diVHcu67npKfiFw4Tf57Hjibv8Fyqzox3Uay4rvGmzGNNSBRIdymZ1sAsLHDzAllS6wCP
	 SOTPww2U/5sI5srAzMuDWoGUbMU56xGEgOapYDrZN2CSzBFHZFAdAo/yiz04ynFWTliEm
	 SBkgSDDuC8R9x3DQTQ4GaUO5b0vR40EybYSwKfSCOdKK9ifddzrfL+OQyz+DcDMIZ5qmU
	 v22zcXVpkaD8og5jhndvodHzKlX//V1NKhh8DPg8+K7F05iGTDthOoQyOdag4a+4ZDA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796230018;
	h=DMARC-Filter:Received:DKIM-Signature:Received:DKIM-Signature:
	 Received:Received:X-MS-Exchange-Authentication-Results:Received-SPF:
	 Received:Received:Received:From:To:Cc:References:In-Reply-To:Subject:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:Thread-Index:Content-Language:X-EOPAttributedMessage:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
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
	bh=1YFKqGK9TWvq+CxGqEBbcNnOTqFSYLI5Fr8GWWWLwxc=;
	b=Lg39l4g1YPojh0SYP9CY6+SguiggmfNbv6Th+3Y59JUDpNYFxGcgUrp81mmxmCmbV4oQ
	 jb/QrzYxUSGMLFfPBrW0VUf4gNUJqoyXuBUFcB5n9TwMB/fM1M/AcXeok9tk9xdJz1slg
	 f+YaDOstKTMCSHl7p+Dg7kVyKkyp7Kr/scdE4+y4DIWAecDlFQGZufVXxcl+bZyiQBvU3
	 0zsnOy470csNjfZdUcVgVCWhtUfu/Sq8ICK4KQw21JAY1714r2NMONdW0q36L4DiKBua2
	 lcbWJOQlwuHKBlyoIiXm7oXD1f2/wg6Ubsg/X1a+8DQx3NhGxBRGmXB4ksrizvjPaBg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=opensource.cirrus.com;
	spf=pass smtp.mailfrom=opensource.cirrus.com;
	dkim=pass header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=RSHZpHw2;
	dkim=pass header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=XRYzkA92;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.152.168
Received: from mx0b-001ae601.pphosted.com (mx0b-001ae601.pphosted.com [67.231.152.168])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27AC6606A31A;
	Wed,  2 Dec 2026 16:46:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27AC6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=RSHZpHw2;
	dkim=pass (1024-bit key) header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=XRYzkA92
Received: from pps.filterd (m0077474.ppops.net [127.0.0.1])
	by mx0b-001ae601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2GNQeD902714;
	Wed, 2 Dec 2026 10:46:45 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cirrus.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	PODMain02222019; bh=1YFKqGK9TWvq+CxGqEBbcNnOTqFSYLI5Fr8GWWWLwxc=; b=
	RSHZpHw2vCB5bhVEyWGs296Q/LRP2VSwdHB2DsK1YeQup5/25JG41LpQWykhmtR4
	xiHOvy/OTDCXCkR8tUBTiuL991LGSf9qzbFkwA47S+sSdW2DbAXKNAIxRcHVCfcP
	WctNf/KsNaGfCgQNsyjYXAyOHt7HoDRni1mC0pwT401Ow67Pmn9DVqEk+rm418La
	arMkGndYqjDkafA2PboFBlRkq+Z2ouGJ7m7S/bVC58Be0ouIDevlAhPqnZdYAf8o
	XmwLD/jiYstDg5lmX2NPtjnUtQy1ni2E/AoC23JwQmUlPucmcpkEs9CS5gkfcmjV
	BKs4QbjHMgcCR/Nk7gf9mg==
Received: from ch1pr05cu001.outbound.protection.outlook.com (mail-northcentralusazon11020112.outbound.protection.outlook.com [52.101.193.112])
	by mx0b-001ae601.pphosted.com (PPS) with ESMTPS id 4ja81fh6tn-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 02 Dec 2026 10:46:45 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Ps617qYvnd89OUZB0u4xPp24CejZ17Q4pEFNJichtabmWIqrAfipgjeLefdjZKQ5xd4MiMhfKBi/lbQMxSBVpcxRBP8UNON19vkU5H/gNIh79iWNf/0p/SlhLVyupLm8gu2t7AI7pZgMGDnkyBG91OzUJwdXwMUADkTYtU4BXbgmEEsVoqwWKAkGTppsUOUuY+LMJDP9ILY0r0z1YfXr575qAIXYwfPXqNhlYY0qX4XBEFEQAmPv68rCqQjp1IcbsxOM0ROS8qbhp0pMyxb9mQHLukXBfK+xSAAG46lolTuhj3ZMZavovVZ2ef1U2hTX8iXVFADyLIL5KS1uehUC6Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=1YFKqGK9TWvq+CxGqEBbcNnOTqFSYLI5Fr8GWWWLwxc=;
 b=gmg8JDoLpHfi5LLbftmaQwhSfXptdpUKr0bitQro1uLGvLukQHpjaAI3J/wjdKkUM12f9eflafoazKe5+4IFcZA6YmA6h74s1x/voTTYzc0v7zVw+837kS165y61/3Xto+pJbKzmy05y8bspd7UzjnwiFk4CNjTz16crThLZzN+ZQkhY58nWYhr7CNYK2SBrLOn9w4C9qim8xypbuJwVUaAz+AwXui6p6qxiOXj9RJ/LugfuTat1m4N3MtAizneOULTiQHNzxquQL0GibwLtePuXeV4tZ4/J8G1OlHYzFPn4zcTZSlpiQX/dlOMHmtZz78U0cj6sino9AOCrp48zgQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=softfail (sender ip
 is 84.19.233.75) smtp.rcpttodomain=cirrus.com
 smtp.mailfrom=opensource.cirrus.com; dmarc=fail (p=reject sp=reject pct=100)
 action=oreject header.from=opensource.cirrus.com; dkim=none (message not
 signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=cirrus4.onmicrosoft.com; s=selector2-cirrus4-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=1YFKqGK9TWvq+CxGqEBbcNnOTqFSYLI5Fr8GWWWLwxc=;
 b=XRYzkA92vHJHocEePzvWtYAqYF2SYKCdaiHBXVfqZpp4cONcZnAtHaEMd2oEZSLR2XTaqlwJ/YeZrrX7oP8gyP06q36QIfl2ZHrfmmbGEcewyStb3zmfYx8iOk3CYLNuNcCqC3fRU5yyEeRwBzHVRpf7fDTyYSU//TmRIup453E=
Received: from CH0PR13CA0059.namprd13.prod.outlook.com (2603:10b6:610:b2::34)
 by DSWPR19MB007881.namprd19.prod.outlook.com (2603:10b6:8:3b5::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 16:46:38 +0000
Received: from DS4PEPF000001BE.namprd21.prod.outlook.com
 (2603:10b6:610:b2:cafe::6d) by CH0PR13CA0059.outlook.office365.com
 (2603:10b6:610:b2::34) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.5 via Frontend Transport; Wed, 2
 Dec 2026 16:46:37 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=softfail (sender
 IP is 84.19.233.75) smtp.mailfrom=opensource.cirrus.com; dkim=none (message
 not signed) header.d=none;dmarc=fail action=oreject
 header.from=opensource.cirrus.com;
Received-SPF: SoftFail (protection.outlook.com: domain of transitioning
 opensource.cirrus.com discourages use of 84.19.233.75 as permitted sender)
Received: from edirelay1.ad.cirrus.com (84.19.233.75) by
 DS4PEPF000001BE.mail.protection.outlook.com (10.167.23.164) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.2
 via Frontend Transport; Wed, 2 Dec 2026 16:46:36 +0000
Received: from ediswmail9.ad.cirrus.com (ediswmail9.ad.cirrus.com [198.61.86.93])
	by edirelay1.ad.cirrus.com (Postfix) with ESMTPS id 8B135406540;
	Wed,  2 Dec 2026 16:46:35 +0000 (UTC)
Received: from LONNCK4V044 (LONNCK4V044.ad.cirrus.com [198.61.68.159])
	by ediswmail9.ad.cirrus.com (Postfix) with ESMTPSA id 55C46822552;
	Wed,  2 Dec 2026 16:46:35 +0000 (UTC)
From: "Stefan Binding \(Opensource\)" <sbinding@opensource.cirrus.com>
To: "'Takashi Iwai'" <tiwai@suse.de>
Cc: "'Mark Brown'" <broonie@kernel.org>, "'Jaroslav Kysela'" <perex@perex.cz>,
        "'Takashi Iwai'" <tiwai@suse.com>, <linux-sound@vger.kernel.org>,
        <linux-kernel@vger.kernel.org>, <patches@opensource.cirrus.com>
References: <20261125115124.9130-1-sbinding@opensource.cirrus.com> <874icvws7h.wl-tiwai@suse.de>
In-Reply-To: <874icvws7h.wl-tiwai@suse.de>
Subject: RE: [PATCH v2 0/7] Fixes and improvements in CS35L41 HDA driver for System Suspend/Resume
Date: Wed, 2 Dec 2026 16:46:35 -0000
Message-ID: <00d501dd827c$b16ba3c0$1442eb40$@opensource.cirrus.com>
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain;
	charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailer: Microsoft Outlook 16.0
Thread-Index: AQGkdEP/QnFzx3+nl1+DFzkFDjlqxQEGDUXNt7PfofA=
Content-Language: en-gb
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS4PEPF000001BE:EE_|DSWPR19MB007881:EE_
X-MS-Office365-Filtering-Correlation-Id: 03936064-e901-4bea-9dc5-08df5093d4de
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|82310400026|36860700016|61400799027|23010399003|11063799006|4143699003|16102099003|10067099003|56012099006|261028144727099003|261026121527099003|261026140227099003|261022075727099003|261022105027099003|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info:
	SJ3LfBt4U20NHsRwWraeUudKceBAFyqFvshOxZw8CODVVyeQsj7PdeR3LQdjf3hP1CaE41lT3Of6SmXN8DSWk8hwDi6mQJw4WNK8bXAEza2OXrt+P/s8RrNS/zc6ccqTAB3uvAiqJ3W9swatv04hhCBkB1EQAcNekHNF5jpD1pVbc5UFty6+4dFzbwUB6IWV5+sLfnsVyODb3QOGtNmf+HFnrbxI+oFHQ4jqZHQNooNmdOsqoVkN1Cd0ahs5ZMcMQum0qFNTUo7gMKhHKCevtG1xPTtQ7X7Y+64EgmeVyw1CQufgPMw51olq5aas5+TZ0n3hw4f1TFdQ9ksUuUas73lWO1YCeLLbRD2TDPT1+qEF23PzHzbtA87uHuxta7ovbqvMyXtS1wW9kiTOhsS5sTTY+07IZOvCIFIhZUaUmfdvah7/9uaHZS7jrEEhRZBYZz3dw8UDDpl1bKHaLXI8OYU6XnpTMNEhxDQjrCKn4/Fl6456bNAYq/YCdEQNOoT5kdRu9q0GL8kAVjuGPZ6rBvowbdLprUC0PetQmTTXaFPSli6DbNk9v8AOdKz4nzWCiSY7ghW2/fefo0ubYW8nBaz5rL4MFv5br4Grs8GnLdjy2mQFtpKLRS+ws9tRo8G082BMNUMbpvPilwWy1aLyKcpxvazLaPRrqb0DY3yg2bzfLcHr4bYdS9ymJaD8/K1b0WdjbFAVo2/9KAFs0V8tLA==
X-Forefront-Antispam-Report:
	CIP:84.19.233.75;CTRY:GB;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:edirelay1.ad.cirrus.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(82310400026)(36860700016)(61400799027)(23010399003)(11063799006)(4143699003)(16102099003)(10067099003)(56012099006)(261028144727099003)(261026121527099003)(261026140227099003)(261022075727099003)(261022105027099003)(22082099003)(18002099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	xogrTyTNW+W9QO2DaL2O1QM+K0Qn6vSBAna6k84NCBbhUPGpl7Jh53XFF3IaHI9s6IamL4ZkEpnZhEeRLIYZd9Nnz59HS8GKc5Mv/7a1QPySj810KmoERarSurBo0vU40fepMYzfvEH2XRxcY+rF9ZpaLH38TkcnTbvX/sM9nwoqFq8NfoDLtFvzQcVAo4+vXyg4q/0j6jyOXB0lkS9Ybj/+qKgy9ptKaUDuCus1U3x5w4N/0T8pYF7jpAmZHg7TJk8341agOw76eqP5z+nnMB80kLf/vfCERaIQWarsZlT0RS4sk4qV41DTSx1QXfYKc7WuVLWeHCWA7r+wUlCWZJx3ZEImvuVKRfy3hf3jIFy4TEBJEmzYu/znB3HW0QzL8yrgtC7Ihv6g6G0ElKtCBT+EBQdmaNojhtSEZxgfleMKyOWkcPKvzCTwCRJG/UXA
X-Exchange-RoutingPolicyChecked:
	UEzIhctZGgUko8edLHhk4a8VXRB4+i58qd6bjwvT8DbuhX5Tnsk0MCeSqQe3WrvSONjB5DKZKiGjYs7nG0/g7n/4hzo+gArGqe2V8pkJSqxnQqG+tbcSHB1IYzJZSPAk64C3EqOqICM508ZAlqYhiOUyZXFuLDzYnSLBuwwCVmERsdcNJxrv+FC/RlrVS2XeeVOtGXb4OYxB0jPul8mnT6x4CBg6LCO8sMmPqIqqVFwmR4hc5GrkRH0dl482W7EF6dN2DxC9Loo/Nsbbvuk0IIRdsDoX+LrRhTH2a8qxdfwRI8ieW1Uio1syTqN9gjUHLcxR6RU07v6dI69AQkLiIQ==
X-OriginatorOrg: opensource.cirrus.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 16:46:36.9039
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 03936064-e901-4bea-9dc5-08df5093d4de
X-MS-Exchange-CrossTenant-Id: bec09025-e5bc-40d1-a355-8e955c307de8
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=bec09025-e5bc-40d1-a355-8e955c307de8;Ip=[84.19.233.75];Helo=[edirelay1.ad.cirrus.com]
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TreatMessagesAsInternal-DS4PEPF000001BE.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DSWPR19MB007881
X-Proofpoint-GUID: OlttxVyASupbDTz38g1eJYP9KG6rJcfd
X-Proofpoint-ORIG-GUID: OlttxVyASupbDTz38g1eJYP9KG6rJcfd
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA2NiBTYWx0ZWRfX8hp/faxERiF3
 V5x78Im9MnxS70ATbxDk79NHenzttGqWHjkpWEWB6LVisaodfCsBgKZQ6djRtdk5vrgzHG3e3b6
 9afO2HTd2IU1vTKUmuhxDvO64Nn9agY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA2NiBTYWx0ZWRfX16XzTkubmmlm
 SSv8VDVon+dS5fs1VaL8ObpsdWyK7dF6ISXrvfKada6eTcMXnmU9GG7UxBgOe2h6tS1pkj0ffOh
 kkOYMAFrdbYHjc9gX5YYzz6+YqAXA+k/K78DkHv2VgiMgoJj17dTO30kX+QI0ALdqv9iSutJDhl
 wpaGKlZv4y18oAZB/rR9A+ML49rEd5OV5BxXBcgl8jVCJWAuWkiGvUD46JQMucMfRf0Dcz1n30B
 MvLhEzWjp248vaSDYU43er2pCrj/IBnPn0fIM/wDIwRB4vFHPiDiOkSUDAtVc77t3pJ4O4fUaV/
 5IGbXridnUmFtODGEQdncG9Miu0EmS5FNZ3Zx+/UfybPzvGXj0cniBbgDaootFHqSKqXfKxN1d7
 dLe9reChba+4njVF6pciHlgm6GkwmiBjW/OQZ41YqAVdlBTu+3ENpQQHtyCI23fUwseedUQmORX
 am9DFQGE+/yV2qwprTA==
X-Authority-Analysis: v=2.4 cv=S7xMU4sP c=1 sm=1 tr=0 ts=6b104b75 cx=c_pps
 a=BaoCR4Tz6UZyH+gaSl67Ag==:117 a=h1hSm8JtM9GN1ddwPAif2w==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10 a=RWc_ulEos4gA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=iX4cTi3TZMoOKdANLEfx:22 a=KfkQE9S9VqCBgivYGm0O:22
 a=w1d2syhTAAAA:8 a=VwQbUJbxAAAA:8 a=iox4zFpeAAAA:8 a=Da-fz9Cfxd_P6CR6x0IA:9
 a=CjuIK1q_8ugA:10 a=WzC6qhA0u3u7Ye7llzcV:22
X-Proofpoint-Spam-Reason: safe

Hi Takashi,

I have a re-spin of that patch, plus an additional patch to fix an issue
with
aborted suspend that Mark mentioned. Its currently being tested.

Thanks,
Stefan

> -----Original Message-----
> From: Takashi Iwai <tiwai@suse.de>
> Sent: Wednesday, December 2, 2026 4:41 PM
> To: Stefan Binding <sbinding@opensource.cirrus.com>
> Cc: Mark Brown <broonie@kernel.org>; Jaroslav Kysela <perex@perex.cz>;
> Takashi Iwai <tiwai@suse.com>; linux-sound@vger.kernel.org; linux-
> kernel@vger.kernel.org; patches@opensource.cirrus.com
> Subject: Re: [PATCH v2 0/7] Fixes and improvements in CS35L41 HDA driver
> for System Suspend/Resume
> 
> On Wed, 25 Nov 2026 12:50:42 +0100,
> Stefan Binding wrote:
> >
> > A number of issues in system suspend and system resume have been
> > reported on the CS35L41 HDA driver. These patches fix some of the
> > issues, as well as improve the suspend/resume code in the driver.
> >
> > The main issues resolved are:
> > - CS35L41 boot issues after system resume (on SPI systems using S4
> > hibernation)
> > - a deadlock during system suspend due to a race condition with the
> > filesystem
> >
> > Also included is a patch to prevent issues with IRQs during
suspend/resume.
> >
> > In addition, there are 3 patches which prepare the driver for these
> > improvements and fixes:
> > - ALSA: hda: cs35l41: Remove redundant lock_system_sleep() calls
> > - ALSA: hda: cs35l41: Unset irq if not used or configured
> > - ALSA: hda/cs35l41: Remove support for alternative firmware types
> >
> > Changes since v1:
> > - Patch 2: Added Fixes tag requested by Sashiko
> > - Patch 4: Moved disable_irq call before suspend, and moved reset GPIO
> >   toggle into resume_early, as requested by Sashiko
> > - Patch 7: ensure DSP is shutdown on bind failure, as requested by
> > Sashiko
> >
> > Stefan Binding (7):
> >   ALSA: hda: cs35l41: Remove redundant lock_system_sleep() calls
> >   ASoC: cs35l41: Prevent software reset when using SPI
> >   ALSA: hda: cs35l41: Unset irq if not used or configured
> >   ALSA: hda/cs35l41: Split System Suspend/Resume callbacks
> >   ALSA: hda/cs35l41: Remove support for alternative firmware types
> >   ALSA: hda/cs35l41: Store filenames of successfully loaded firmware and
> >     tunings
> >   ALSA: hda/cs35l41: rework how firmware requests are queued and flushed
> >     to prevent races
> 
> Shall I apply this series for now?  There was a review from Sashiko, and
we can
> fix it later, too (if any).
> 
> 
> thanks,
> 
> Takashi


