Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.149.25
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796638973;
	b=xc7XkCbfZ97sEavsXNw+LrgF7Ccweb/cN2ibowxBrU/h9OMAi7lUojtb3INH+tq3PjPg
	 cyo6BYNzUqa/VjLQJccvPbGz6uH4w4Ra367vNuAokjn75ef+S2BAW2DYqwxB/stzeDvmk
	 QWDHyFFaEg0El65KeungwXrZ4o/made90Rimvjdt+H9vHw1k+6jNb59E6T7ad+hiBY5ps
	 hqR/7KJJFKJk+51EM5/40nT/D7nm5izVQ+x7oi99L5b+yoTWhpaDs9dbsSF9CMijBdAyi
	 QQNIf2dV2yulAje6eVzTEk1svKV9x0UYnFmNK8tFXNq+sxPCxtZh8jwh7I1esCqT2dw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796638973;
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
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Reason;
	bh=d6WnlG7HPEvncH+N2ki/T8oFiCna9/ZvgggPMQqm+18=;
	b=OgJTkooGQQODL63waGu9b5WXjju7oq0Lke+Gb12K5eU+X/UrYMw4tqZ9wnduE6KlrYuE
	 W0bK8wpAui7XvrScoq3WXnhvKlR0Eyz7oh41cODA5SDSez5+Kh1JBE+Kk4/SRMobkmFCs
	 5NBkQ8iDPp3v0xSZzLWbK4Y4ECp9oOJfgANdas6l9BZ3q9/AX5ZoFU/3uRAqKY+3heNRY
	 KdHJ48v0sMggF+aCP+pk702j6Rl01Z/lzsV8IvB22CyuEnRtKZhL2NoPPE6kgy6xoyASe
	 ZF9/kXLulq8mnh79LJsdB1OfChSB0a/EO4jjYYpeQIckZnyXdfenRV4CsU2SoLvinYQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=opensource.cirrus.com;
	spf=pass smtp.mailfrom=opensource.cirrus.com;
	dkim=pass header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=CVHN7uGD;
	dkim=pass header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=fbudchwo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.149.25
Received: from mx0b-001ae601.pphosted.com (mx0a-001ae601.pphosted.com [67.231.149.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E35F606A321;
	Mon,  7 Dec 2026 10:22:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E35F606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=CVHN7uGD;
	dkim=pass (1024-bit key) header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=fbudchwo
Received: from pps.filterd (m0077473.ppops.net [127.0.0.1])
	by mx0a-001ae601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AEkZ54169744;
	Mon, 7 Dec 2026 04:22:23 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cirrus.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=PODMain02222019; bh=d6WnlG7HPEvncH+N2k
	i/T8oFiCna9/ZvgggPMQqm+18=; b=CVHN7uGDQ9iF/VH4JdSnKC7QVHNVER5Fy2
	yED2ei2PkmLJ9NgSgj5mwWbQ7UNj5BR1Q06LYpMCqBu7Yo2ecpEiLnzN87d4ylWF
	99+JIxM6PNEu2Umf3OZjrjajwTGdwswtom15eoEip7jzqyS9elRUxHVkBfeRZIe4
	GbXxHxq1G+HMEcofeZJ7GKvED1FcRRcJxuIMvgg2vdU2AF/ULAB72Q45qnpctvG6
	Q46TcYDlAJdXrldaY1jtKwAVYQA74KsbP3XvnKM3FStqwzR41rHDujj/At6H4Dur
	YlFsA/igZav4Uu/f7CeQewAGSEaMtrpnX/JcSS6D9FtfjCn7CIHw==
Received: from sn4pr0501cu005.outbound.protection.outlook.com (mail-southcentralusazon11021105.outbound.protection.outlook.com [40.93.194.105])
	by mx0a-001ae601.pphosted.com (PPS) with ESMTPS id 4jcgwb21d5-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 04:22:21 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=KMeTPVUJDO9t3Sm6hY6xVjIy09K01IG3LloGLAzOKpdTUvdmCG98d2WFN1Snh23rRNr+ER1Ic2ctiHmhkTvfdw1v9OOnMXcoNKGpbzS1n9TJsP1zTM/mc1fb4rXO9PLxNDhwjJpVDn+YVeHBFdM7Rw+g4Q28anMqkoJsNmWksw5xs1g9kKrvY+J+DJX6JtAfiASW/hNIZ7w0YygvipO+unZgK+YLXFuNkHkjosvrmuvuLaY9RLit7uHWVP1o91zuNLi5mfWt5D5Kg9HxcAScEU21KG6DkNP/VcKqmvVqjhGODuQT9G6jAHyLLpNaB9pMRQKGvuVNTRj1oHtr59iwsw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=d6WnlG7HPEvncH+N2ki/T8oFiCna9/ZvgggPMQqm+18=;
 b=B9aOjOOvNvD5Mys9FwLM2gt+ORedHg6VKTB3WAmo2JcZASfZZ3aYGhm4j5QgVLLHpiJ3L/LKPxa81gdnUWecZRYWeESa1h0FGilbAj64goZ3scSd0oPvTJdb0mNwfLYO2AmaOjyctdRch9LIub4Dtxz8LbOJphqcNzbpcS3pTjalUlvv+H6Z3GV0u8FpisUGy9n+0U1FuVacqg+0IlcRfb/ijL93dz5DUGEbkLEACBW4tVJ9GLSrQW7eFh0Mu7MaBI29LIQ56fJXHlp2VNUWeQ4PQhFymY8uJZqB2SORlZO4bmXdGRJvLpb8VEMumFrMBZIBEnXV8+tTBkIaS2rEAQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=softfail (sender ip
 is 84.19.233.75) smtp.rcpttodomain=cirrus.com
 smtp.mailfrom=opensource.cirrus.com; dmarc=fail (p=reject sp=reject pct=100)
 action=oreject header.from=opensource.cirrus.com; dkim=none (message not
 signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=cirrus4.onmicrosoft.com; s=selector2-cirrus4-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=d6WnlG7HPEvncH+N2ki/T8oFiCna9/ZvgggPMQqm+18=;
 b=fbudchwoJ3XIPwp40Jm07YOGDwLwdIAH6vUR5eeHzK5SIeFiEbMH3y+hPgGF770+6H/2yWEZqmzviXeRW5r0J9dKfmVTO3HpREzohmEsmjIV/6YWXCPijtSXjignZcCxAHF1RRDhfasAdF3RX2CVi9Nfm7AAHoesEa3kIOXHPjw=
Received: from MW4PR04CA0284.namprd04.prod.outlook.com (2603:10b6:303:89::19)
 by SA3PR19MB407338.namprd19.prod.outlook.com (2603:10b6:806:50f::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 10:20:12 +0000
Received: from PH1PEPF00062F2F.namprd03.prod.outlook.com
 (2603:10b6:303:89:cafe::23) by MW4PR04CA0284.outlook.office365.com
 (2603:10b6:303:89::19) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Mon, 7
 Dec 2026 10:20:12 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=softfail (sender
 IP is 84.19.233.75) smtp.mailfrom=opensource.cirrus.com; dkim=none (message
 not signed) header.d=none;dmarc=fail action=oreject
 header.from=opensource.cirrus.com;
Received-SPF: SoftFail (protection.outlook.com: domain of transitioning
 opensource.cirrus.com discourages use of 84.19.233.75 as permitted sender)
Received: from edirelay1.ad.cirrus.com (84.19.233.75) by
 PH1PEPF00062F2F.mail.protection.outlook.com (10.167.243.136) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6
 via Frontend Transport; Mon, 7 Dec 2026 10:20:11 +0000
Received: from ediswmail9.ad.cirrus.com (ediswmail9.ad.cirrus.com [198.61.86.93])
	by edirelay1.ad.cirrus.com (Postfix) with ESMTPS id E77DC406542;
	Mon,  7 Dec 2026 10:20:09 +0000 (UTC)
Received: from opensource.cirrus.com (ediswmail9.ad.cirrus.com [198.61.86.93])
	by ediswmail9.ad.cirrus.com (Postfix) with ESMTPSA id C2BCA82255C;
	Mon,  7 Dec 2026 10:20:09 +0000 (UTC)
Date: Mon, 7 Dec 2026 10:20:08 +0000
From: Charles Keepax <ckeepax@opensource.cirrus.com>
To: Tian Xuechen <202300460064@mail.sdu.edu.cn>
Cc: lgirdwood@gmail.com, broonie@kernel.org, perex@perex.cz, tiwai@suse.com,
        patches@opensource.cirrus.com, linux-sound@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH] ASoC: wm_adsp: Fix potential host buffer region leak
Message-ID: <axaIWPsK8aMdznk3@opensource.cirrus.com>
References: <20261206014234.3413193-1-202300460064@mail.sdu.edu.cn>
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
In-Reply-To: <20261206014234.3413193-1-202300460064@mail.sdu.edu.cn>
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH1PEPF00062F2F:EE_|SA3PR19MB407338:EE_
X-MS-Office365-Filtering-Correlation-Id: c2798c2f-af5c-4f5a-1042-08df544bad35
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|61400799027|23010399003|376014|82310400026|18002099003|22082099003|16102099003|10067099003|56012099006|261022075727099003|261022105027099003|261028144727099003|261026140227099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	xJQ1XFU9q/fqQ+Jef9zhVGACv49dVh6m7OkbBKJppt7HnjoZ+QGORFHjBKstXoVxTwH+9lGYMwhO99d/wruu1nA+UR1v5VgcVR05hDJZTGP5zIx5ZJcVAscB4QAZfMWO4Yn7f5DKvYwaXEP1qwBVFhnHhuUBmmN8bwluGsg8IFHR1ebcqnje7ZuiVcL20DAII8a/F2KSs+KIWhz1etqP0UAKtfGBeMxKGz5UCWEJ/8L9ih0Qj6O+4PiGfUNlo0GdjfFV6K+4sthuRzdXNEUTEuwGOyo/Ju5S83AAfTfN9eo8o/1FvaTzKNvTF7hSGr72nVCkBXx19Q9by8/8h6RpMAm1pcquf3CzVfOfXl8xPMvXvMqFT78SyQdmScovX5BilNoSmidvyAXFHtHoWhWZJAseuYk+nWAfzHqDo+ljFPoosu6FJWR8cVFaKebEP+RkfSHlD+ie55Qp3eiF3pjhVWjCx57EE/22bbEOdjNS9paAPaT0ryEMjiBKCmdN6En5d8/8aofXFLgybhfobFuUHOX4722eliQCBphcf6cJHDD56xheOkoX+bWsT1Q9l098TqSriPM+Jmodoz275xrGGBQ1hL4HlZ0Ki9400pPRdUqRL0z9du4RAADGbtDkMJwjnQ6lpWnZbEAWdyCUsqawf59gKD+UwX0EfmldnoK4k96Wndsii6iaehMeRuC1VPNaDKv5l4dMLgIHhiw4Qxe8bg==
X-Forefront-Antispam-Report:
	CIP:84.19.233.75;CTRY:GB;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:edirelay1.ad.cirrus.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(61400799027)(23010399003)(376014)(82310400026)(18002099003)(22082099003)(16102099003)(10067099003)(56012099006)(261022075727099003)(261022105027099003)(261028144727099003)(261026140227099003)(261009223027099003)(11063799006);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	khM7yBdJKbof+kFflD2IvIA/dpGnej/0Su43oP+q4xGOIWXoI6MyU3vR8Cr87XXBij15uCS1wOf75rl2lbzGxqR0bU60u5FT5AXHUqq7zN6j1RuASDEPSCVTH4+G8yUf072HuAkARAJ4Adq6u4qL0n0aJ+rRsXRyUnm1CQWnpXYEuCXAIODNkofwk30N9+1imoPOQg0oH4/+FeGIjaFFeZ0EhFkrF3lHmHBc0XlYpZJ3r1GIar3mUqSICwzQAX0bcumPMhwtGNR0vj2FXvdI48G+11zwF8vtXF6eUftosZYXSJ+Br2M7eWoFDszLRzSCF/GelPv3TzQrFqyFN+50xvjX74CQPfBMGh+L45YGXulOAcb8fvBZRIRoRirPs06XQ/QZzRnfm5XPat/lA9/aFh5PJa/tTsXZGeNDpnraY2rwZQe1sraLLVcjVb3v1D2K
X-Exchange-RoutingPolicyChecked:
	Ezyeb/yJ+Oiu1bXJCh2PMJ+K9cg1qI/PUT3wEoeTgVFjHiFXy8djnSyISq13hwX6QYflwu8Yll5iWpiy9b2LIMHCt13HdZKVZszubq5sNhoGjoI5xys5ybOyxw6bU6OPmcvqe1mvdewEYejCndCHx/51qpyI0VlAw6fZtSxq/49IHUuAt1/743AKja4QZFVtQ7uYdv2NGSm1Pjnny9oDaTmJX/e80+XzLleACFBOmqpnaK8rw2L2LOkCJMxMUUrKZygM+EhgMXmDlJy1vScmGrpzJyXYCpr98SIdg9iAwIQlbVGA6yDlJ2/YcEHGqvzDQo2o7ZJwJFgDnJha0O2+Ew==
X-OriginatorOrg: opensource.cirrus.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 10:20:11.1995
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: c2798c2f-af5c-4f5a-1042-08df544bad35
X-MS-Exchange-CrossTenant-Id: bec09025-e5bc-40d1-a355-8e955c307de8
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=bec09025-e5bc-40d1-a355-8e955c307de8;Ip=[84.19.233.75];Helo=[edirelay1.ad.cirrus.com]
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TreatMessagesAsInternal-PH1PEPF00062F2F.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR19MB407338
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzMCBTYWx0ZWRfX3wU1TbSWJhxB
 qlHBC9hcR2oXjfiZhavnmyu69eMkr2q20OULrQ/lW+HdjqWe/ekhVHqtX7AJ4IcLvFKo+B/yim1
 TxuGFKaOTSIaDqw98fh5ayB3ImRCzLc=
X-Proofpoint-GUID: fDUgLHGLni6V9gkaUnWeVXEyrc4eGN6A
X-Proofpoint-ORIG-GUID: fDUgLHGLni6V9gkaUnWeVXEyrc4eGN6A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzMCBTYWx0ZWRfX4CvdaWXLkbWZ
 skU0YtKp15BqakYXU9ArLYZXmu+bRHEs/1lzvv3vPiDuCIkKLaEMaf4b/AyvKq0gSNY+kHTVMOW
 cdpz9Nb1y/Zs5ufkiTjIGD1TeiPQtkr0C0NnFW8uQZScduu0vdVWeIamGWPo4F54O2bwPkAPLn/
 2vN9A6rCbWevxUsRqB37AlKCTYCvGo+hD+cOixVzOeT5VIhKwjuwYSUcUUs4aXUHSVAlfimiWx9
 mLHfeo5gyVCdmsB2MS0KLVwEqxwroFd/UF4uqMmNC2Ymb/ievPwhzRrpFLd0YDo/iaEzhCSCmPF
 sqPopTZkuSY17QRXGuaAe/A3ATK/rW/PgQsREgd3mwZ3ochIIwg3VnjziRDTohE3tkCXXAOsIIi
 s7D6pppbMAI07KoXIMLBvdYSOMNonZMWKpCj8vM26Cu2vlW4oeJ9D9eBjpF5Q4F+KePllLZfsya
 NX5IZdameJ9SdndzF5g==
X-Authority-Analysis: v=2.4 cv=UbTE26SN c=1 sm=1 tr=0 ts=6b1688de cx=c_pps
 a=zmg3q5OHj3OrxBnMicu8lg==:117 a=h1hSm8JtM9GN1ddwPAif2w==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10 a=RWc_ulEos4gA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=iX4cTi3TZMoOKdANLEfx:22 a=Dj2-6B8FqX4mGL0U3gbX:22
 a=w1d2syhTAAAA:8 a=fEybcUu3rMqtWAGhlpQA:9 a=CjuIK1q_8ugA:10 a=zgiPjhLxNE0A:10
X-Proofpoint-Spam-Reason: safe

On Sun, Dec 06, 2026 at 09:42:34AM +0800, Tian Xuechen wrote:
> From: Tian Xuechen <202300460064@mail.sdu.edu.cn>
> 
> wm_adsp_buffer_parse_coeff() populates the region array before checking
> the buffer version. The unsupported-version path frees only the outer
> buffer, which has not yet been added to the cleanup list.
> 
> Free the regions on that path. Population failures retain their existing
> local cleanup.
> 
> This issue was found by our static analysis tool under development.
> 
> Fixes: 0f1d41a85bda ("ASoC: wm_adsp: Make compressed buffers optional")
> Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>
> ---

Reviewed-by: Charles Keepax <ckeepax@opensource.cirrus.com>

Thanks,
Charles
