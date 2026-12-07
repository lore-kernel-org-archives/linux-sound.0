Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.152.168
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796662310;
	b=t7SexAzhjQV0+Jabo0mwTL1pegK+D2TyLxACty9Fopg4ti+PBFLfwsZFuTc0liAZ3b0t
	 mWPAdCs3EIkHhW+y3YYLJ5DCRWR4kNnpMPYGIqj+AxHu2KyCcMgY6hLG0BeMxj6D+Sp0C
	 92lPboEqjNNlNwRpYp/bCI4fMrVNja7t2OZETgiEt2iwATaq+hZriJuDhwe9wB8R+4NiJ
	 hK+ciRFZ+bUE79OiqBszUDWvWkCQX9LZKY+hIrmDXMxhLT5kzMJ0uNPVAccPHNPZZ2Ac3
	 xdZzAspA4Ac/rAWnBudAT6c8V3ayIYPUAPEcOwFw71JZBP2UOJvJ67Zg/jkeBLRCcrQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796662310;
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
	bh=8xidwLxrkw0b5SqsyiLcR0XQAPndYQxVuOG25EuT04A=;
	b=jyk5t1uSjyjAB3db55X9dhGIwNBEgkfxmwj4YNBVZqkPNFnYSTKqp1eZAp7LpQzGgkdQ
	 b7BtYDjH19PvPoH6s103OQW3eFK+d8rX2azGYaVuU31FfnACUsDGobVWPfzHEdUd1PyVt
	 FL5S1qZujreSmyd3kLNewYDkKxuXJkl8+w6mPabh8ODMDFCS/SQ5RDKsGcVQFK8M6+Dco
	 yNiLoTjFiVk2wVaIksuwlQUeCT1JAKxvlYiqL2Qr87eVM3+82Rw3k6aJOhknXTaH8CcpS
	 Z4wfOJ1KNRMmPcV1y3AKidN0DhGLEsFmunj6wmCgc7WRNq3KiHgM9JjPX3+fWNGx9Pg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=opensource.cirrus.com;
	spf=pass smtp.mailfrom=opensource.cirrus.com;
	dkim=pass header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b="dBwEI6M/";
	dkim=pass header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=IQ67CwTQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.152.168
Received: from mx0b-001ae601.pphosted.com (mx0b-001ae601.pphosted.com [67.231.152.168])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6820606A32D;
	Mon,  7 Dec 2026 16:51:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6820606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=dBwEI6M/;
	dkim=pass (1024-bit key, unprotected) header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=IQ67CwTQ
Received: from pps.filterd (m0077474.ppops.net [127.0.0.1])
	by mx0b-001ae601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7FBPB0522006;
	Mon, 7 Dec 2026 10:51:38 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cirrus.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=PODMain02222019; bh=8xidwLxrkw0b5Sqsyi
	LcR0XQAPndYQxVuOG25EuT04A=; b=dBwEI6M/0bRi0RJp2ueIGIwJ42IuTyAdls
	SpzQeeLPVn7+Vp6z6uihG0OljTeF1sMo55Bc+SnIZP9NXU1qoluy6V/bSNhBQPq1
	+/AEBVPlkcnfTFYaqW/qrm9pYgKQtpdizZlOF9QPn4+4BSg5w5Po+YTj6Km7gOG9
	JNx5johe1qC9cEgmWD1iAaqVUISp5d/Jo9Qqs8hM4+mVu2Jpqh0AYZn1LQ4RxBIH
	LcmI6sYlbQ3UCWbgmiw9LAxuzCOSOXqoGKVsBr+4NWgVlvb1iUhQ1Iq+5Hf4iLjA
	2y02aeSiQCofWL6geYnDhfErfDAtTZF43z1quxLEYT0gSbhFOIDA==
Received: from bn1pr04cu002.outbound.protection.outlook.com (mail-eastus2azon11020075.outbound.protection.outlook.com [52.101.56.75])
	by mx0b-001ae601.pphosted.com (PPS) with ESMTPS id 4jcfx1trwg-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 10:51:38 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=PMr+6kNnLezWcWSUXcGKH3gd0joG139lzGmea/J1IJ8x5heQ7LIO/9rEOuURBS57B9v94q4pm9QxCZIXAoHsZjl0cuWcT3Rwy7bLrX9ynMOo2YYJSnH5S7iA0epRoPdzwCP5IvmJVmEZ1+VRjZtjK9M8VhD7Jv/Lno1ErHXdi5jKAhN5eD43iOsbj1404LdblEeFK2PbxTVNj1UK0l+/mfSiPt7suQ6IW1keqPDkf0yhkNMkbd72IDNW8CXqBR8Nb5t0xK8HeegtfoFTz7zpA9XctUotYOCQkugmCJqY8aNTsNARAnCJNMKI9YhxNpeBU0380y0ZZoAjPnj1vPygDw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=8xidwLxrkw0b5SqsyiLcR0XQAPndYQxVuOG25EuT04A=;
 b=TsZoOYIo3wyvAKUiCYSLbkg8W524y2NKkoDBU5VnzNPf4fHh8dDaNVnGR0Yeqq+fhHPO0+5ZA3r0vG2yADaGsnNT/lS+O8qq200IrqX0ZGwnx/2lcwnTWPcvus0rY9n6IcS0u49adODneyu4E2YHhJyJmJhKYvjmEsdyFcnmH/Qfa6Q2WHC5RHmrN8QK+3UPrCR6uYYHtn8mvFXslxBcvY4NUnpMoGBpwl+CC0nX80eja3Ns3bwKklyyaMIWaInsLk1GLRwpaIcK7NzGkMHA6bZOvSyCNyHpA3rVTJBLYd9JUae856dd0IvNcd8uJgBCnBCzJSSR4yY+QovEOi9OiA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=softfail (sender ip
 is 84.19.233.75) smtp.rcpttodomain=cirrus.com
 smtp.mailfrom=opensource.cirrus.com; dmarc=fail (p=reject sp=reject pct=100)
 action=oreject header.from=opensource.cirrus.com; dkim=none (message not
 signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=cirrus4.onmicrosoft.com; s=selector2-cirrus4-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=8xidwLxrkw0b5SqsyiLcR0XQAPndYQxVuOG25EuT04A=;
 b=IQ67CwTQZ7b82JWpknSINoKOsGxPl3OtpoG8m/eYduW9omLC48J0UL6SxcDwlv73wLqkwpleZSK82qAaEyKxTUf7Ua1xgvDygjG+aqv+MWoK/VswLDX0ITWzIXboc1sk+PS0JlfEhbbad8xCk2Wu2hxXr8qxU3mR6XO3IBeSVjE=
Received: from SJ0PR03CA0138.namprd03.prod.outlook.com (2603:10b6:a03:33c::23)
 by CH3PR19MB7981.namprd19.prod.outlook.com (2603:10b6:610:165::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 16:51:34 +0000
Received: from PH7PEPF0000000A.namprd04.prod.outlook.com
 (2603:10b6:a03:33c:cafe::7c) by SJ0PR03CA0138.outlook.office365.com
 (2603:10b6:a03:33c::23) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.615.10 via Frontend Transport; Mon, 7
 Dec 2026 16:51:33 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=softfail (sender
 IP is 84.19.233.75) smtp.mailfrom=opensource.cirrus.com; dkim=none (message
 not signed) header.d=none;dmarc=fail action=oreject
 header.from=opensource.cirrus.com;
Received-SPF: SoftFail (protection.outlook.com: domain of transitioning
 opensource.cirrus.com discourages use of 84.19.233.75 as permitted sender)
Received: from edirelay1.ad.cirrus.com (84.19.233.75) by
 PH7PEPF0000000A.mail.protection.outlook.com (10.167.243.41) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6
 via Frontend Transport; Mon, 7 Dec 2026 16:51:32 +0000
Received: from ediswmail9.ad.cirrus.com (ediswmail9.ad.cirrus.com [198.61.86.93])
	by edirelay1.ad.cirrus.com (Postfix) with ESMTPS id 366B0406540;
	Mon,  7 Dec 2026 16:51:31 +0000 (UTC)
Received: from opensource.cirrus.com (ediswmail9.ad.cirrus.com [198.61.86.93])
	by ediswmail9.ad.cirrus.com (Postfix) with ESMTPSA id 1EB2B82255C;
	Mon,  7 Dec 2026 16:51:31 +0000 (UTC)
Date: Mon, 7 Dec 2026 16:51:29 +0000
From: Charles Keepax <ckeepax@opensource.cirrus.com>
To: vkoul@kernel.org
Cc: yung-chuan.liao@linux.intel.com, pierre-louis.bossart@linux.dev,
        linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org,
        patches@opensource.cirrus.com
Subject: Re: [PATCH v4] soundwire: Add a helper function to indicate a device
 will detach
Message-ID: <axbkET16gr+D6x+1@opensource.cirrus.com>
References: <20261207142447.2405389-1-ckeepax@opensource.cirrus.com>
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
In-Reply-To: <20261207142447.2405389-1-ckeepax@opensource.cirrus.com>
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PEPF0000000A:EE_|CH3PR19MB7981:EE_
X-MS-Office365-Filtering-Correlation-Id: 39965bbd-73bd-4cfc-5806-08df5482592e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|61400799027|82310400026|376014|23010399003|22082099003|18002099003|16102099003|261028144727099003|56012099006|10067099003|261026121527099003|261026140227099003|261102123227099003|261021121427099003|261021135927099003|261022105027099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	lalmOVctrjpACMQuMLzKJJpWIeYFo3poHsXRSMDs5WiBPaHhAe8ukFxXssfRUUvsirB46M+zKyzgcBbkk9xTVzGuK3sJNOhj1Onh3EHVOuItijXfTKf0hoZ+zQcstg/gByz8YoG1SLMpVJ6a9BgM5NVH6P3JP5VC88Wzt2T+NpuOpAjkdDdniMvH+FYzCZCWfwPkEcy29jicxLBDLTqOtDN18gw4m5HAf8xoRtPFtA6HN62V7YtNfyg+KUzjc+oz0Ldjb4DwXDNIb/hqZHy3V+QjxbcDjfFGPkivDy/m8Rfd7ix7C/VDxq1eQMJZcOyGc6gbNVizuDy+Oj3lNPWK92E7bvg13X5nh7m2ZjV5+a9bLmBWzMwJmAIfNWZ0/roDOygP9lqa0XuJdU50EBPikS5afm4nooFTrga5O+B+8ROjFNwPziMHKsfPNwK0MzN/vvlampo51yiEC5TGahT29fkKdUJ3cp0Fm1Cqf7FEtfPiDtsbIGy9B1qbK6HrFMkysgafxitdaWc61NwRzJh7b24YeLA+K/W3Y++/+rJ79ofWLt+fJVTjGMvr0KWvMcHuE93FbOYx4O0IC91cCbWEtzsEh/f1sswMn7yzYDTi1QWA0hGUsEKzu2/kQhEwE+mRpOa7H2T3bxHl7RcZX8lIJmD59NDzTX/JCHVE4LvNWQGHS+suuS2LkQbOrWCfK2AMfBhFWm12JU902PhDZunHcg==
X-Forefront-Antispam-Report:
	CIP:84.19.233.75;CTRY:GB;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:edirelay1.ad.cirrus.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(36860700016)(61400799027)(82310400026)(376014)(23010399003)(22082099003)(18002099003)(16102099003)(261028144727099003)(56012099006)(10067099003)(261026121527099003)(261026140227099003)(261102123227099003)(261021121427099003)(261021135927099003)(261022105027099003)(11063799006);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	jn0hOr18wE2aurPSpidfWU7cuxOo8sT7dxwtuh87Ya7tNh3JHE2tViP6OGV0djQ208fyp9EFAPMmlqMCLdnTurRKDePF2PvQ3mG80oioqLnl3xrAeQd1nrvPjomtGdy1VAjv/6MYzauZtL/eGTgR7cj2sBRESN6W1YjdTpfNUZXJo5B6Iio7Q1R8ioCHRFVUrTe0bS22ZwQlMqmeJrb/e4FJ5dRc3C5bSrkuMe8tEE3TgcXWXWyAveFyf6l4z3sReZO/rSgdwoP1keVRFqHeXTuSODtnW2lUs3fjAQN73pBEPN7zYLEJu+Rk/kS3IDMY6mmO+rZiw9YPFlU4+txal4T7lAlxgdX8ALvRtUQBXoyYLLHDA1T10kHrAVfRIUgXRAkvPeBNT8wOPCbeo0KF8BChVf8v9eeDbhJbtTSQ++yVs47pO2/BMToAOSFON8ix
X-Exchange-RoutingPolicyChecked:
	FqrSM0axRJpOCqEYO+kEHgKLpcHIV4UWYaRC9MHvio1nXfbGU6vPjqEy5JLeEQBHHr++uJU082JXwh+PPRmU5Ym9HS7bO8n2lC3TDYZOdyH1BVMd8xuo8QNItGl63jtdT/IMzLElqUtwvyioNslHpoR3DaTVVbFHnrU2U8CuYif1KhIR3jbEJDZJ7P/SwI3R+DdZPiXOfXzx+sPA5iGGtmOHpqkwL3RbSNO+QItWs+UkJPUAzCbqeALywUrQw5lvu/R3svTkevpgL8FUQcdCU1SJzgCnDbHdHEQlVVAoxZnOmnkGEXD/IQQdiMmvRw1gf3ciWZruDwY9nbR/3C3u9A==
X-OriginatorOrg: opensource.cirrus.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 16:51:32.5447
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 39965bbd-73bd-4cfc-5806-08df5482592e
X-MS-Exchange-CrossTenant-Id: bec09025-e5bc-40d1-a355-8e955c307de8
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=bec09025-e5bc-40d1-a355-8e955c307de8;Ip=[84.19.233.75];Helo=[edirelay1.ad.cirrus.com]
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TreatMessagesAsInternal-PH7PEPF0000000A.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR19MB7981
X-Proofpoint-GUID: cVDjPbzpEvX_bACPGRPKO60rfLXjbeKm
X-Proofpoint-ORIG-GUID: cVDjPbzpEvX_bACPGRPKO60rfLXjbeKm
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA1NiBTYWx0ZWRfX+hbff6fBS98U
 yYbwSa4wBIt+T9b7MRFZChZLJs06Rwpd+7LvXT0eaeuojnjLZavBl095c/K5hmoXkpbC3Z7MVI5
 dXasq93tvNu6Q5yYK81AUC8Nko+3gNE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA1NiBTYWx0ZWRfX9PW7DK6JLSbl
 04ZoEDpoLBxRgg5IIiDpu8SBKPPEH72eXk/Grcx2uogFuXDvXb1TYwVffmZxkL/4WkzLmsFRe2v
 D5O4DvW6iQNxTRX50vAccJxFwhYOF9tH589MkIFma12kwJJEEkK2hoFbH9pmXll5ABZi2vRsSbf
 9TSbVtJxbK9Oajb+wyiwa/SLARRhMyY3TiEYHT9vEsibEOO3HuFlJ0Zpb8HUrz/G70dbx8mrywd
 x4F/VVYIQ69GZoERa2ZjB3WIRFo+Hcm8jbJy008ezCRsO/QxwZYInDgLURXOyiFbtXoGiN3ZFLb
 wCD2UIMGkf5bgOtdhwaW2tEQ5IceNSUeIWTsAAWGeor7j4zi+MwEb3pg2xosCToICKuH/92VUVT
 9K992k34jHWVO56jzpoZc088ca+tNjGGi7vk/DBG7h8f4sULGKFserN170NSBO9nxw0N0/Ib1g5
 dFkNQPiATPs7T64KAnQ==
X-Authority-Analysis: v=2.4 cv=CeCdd7rl c=1 sm=1 tr=0 ts=6b16e41a cx=c_pps
 a=JPYgw6djPvulOwJF0XPiqQ==:117 a=h1hSm8JtM9GN1ddwPAif2w==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=RWc_ulEos4gA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=iX4cTi3TZMoOKdANLEfx:22 a=KfkQE9S9VqCBgivYGm0O:22
 a=w1d2syhTAAAA:8 a=8FrqaPdBR1ClVkhdyBcA:9 a=CjuIK1q_8ugA:10
X-Proofpoint-Spam-Reason: safe

On Mon, Dec 07, 2026 at 02:24:47PM +0000, Charles Keepax wrote:
> SoundWire devices will sometimes need to reset themselves,
> typical times might include when taking over the device to ensure
> a consistent state or after downloading a firmware update to boot
> into the new version. Often such a reset will also result in the
> device detaching from the SoundWire bus, in this case the driver
> has to be careful. Naively calling sdw_slave_wait_for_init()
> after doing the reset could immediately succeed if the bus hasn't
> seen the detach yet, causing the driver to proceed attempting
> to communicate with the device whilst it is detached.
> 
> Add a helper function that a driver can call to indicate it is
> about to initiate an action that will cause the device to detach
> from the bus. This will reinit the completions in the peripheral
> for device attach, ensuring that the next sdw_slave_wait_for_init()
> will not complete before the detach has been seen by the core.
> 
> Reviewed-by: Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>
> Signed-off-by: Charles Keepax <ckeepax@opensource.cirrus.com>
> ---

Will think through the Sashiko comments.

Thanks,
Charles
