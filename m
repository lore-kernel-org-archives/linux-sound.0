Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.152.168
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796988755;
	b=BMqQkJyjKdA3jXbvV/oC2BBuMpyrCTjvvIOkqCX8IG44wzZWuWonvekPnazVgd9uQCog
	 SfxD7kV1545bjQEMVJ2Dka43tTDI5qToM+I45BTX9Bt0tXCprBHND2Bh+uH6n6IU24BW/
	 mGdJHOP5PJdKVW/yzm/IISqtgnqBWcJjHyNJoSU+pcWDVsCfJI1YK09cWC1cZkLFFDsfW
	 LhE1pJ9HaQfqjrhDKSJKWq6lr0OB0O2IyhAujIrHpHDB1JcWymK4bhzq2DS4ZZ6pkvGDN
	 KTqEKV9uBGrHNNQzLkEjKe7KpvuK52o2LHk9LWIV1KrR1b59+ArWttKIJK9zozqJqrA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796988755;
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
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Reason;
	bh=mIS5NP+Yqt5ZfZtCcdvfNC8SCvbPjdiRdR3vdheMZYk=;
	b=mUfzB7LCiewkEo1xX+wm30RpjOJdN6gr2uMs78yfBwb8PDhvtiD+XOm+a86yGhwisRDd
	 nlZXJxbr/kOgIUb9bQ7iUGYVkrkrPyE49ri+2kkNNTo3EpA76q9zBaiXnyrFYyNzkaPrV
	 +R+cRvwY1CiiWaHZhz9pH5HYgNTpQIHi/v1ijRKVNiSK/KUNUgPPBEu12ZwoxxfM/DxFr
	 SSkEdNoYmMrdjkW87rtu121qcqcnZ9+PC1hbA83xvl/7KAv4D5YgxW6Z5VzmichY10QOh
	 LQ8NtjGdLC+wv02GWiinD7q9DPBAnBqaXEJXAe0KOKAai/6gPBbfcqrkTtZM8sTHSAw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=opensource.cirrus.com;
	spf=pass smtp.mailfrom=opensource.cirrus.com;
	dkim=pass header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b="e/CyMNNW";
	dkim=pass header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=hOWCTqxk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.152.168
Received: from mx0b-001ae601.pphosted.com (mx0b-001ae601.pphosted.com [67.231.152.168])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 327D0606A31A;
	Fri, 11 Dec 2026 11:32:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 327D0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=e/CyMNNW;
	dkim=pass (1024-bit key, unprotected) header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=hOWCTqxk
Received: from pps.filterd (m0077474.ppops.net [127.0.0.1])
	by mx0b-001ae601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBAwhKi1628025;
	Fri, 11 Dec 2026 05:32:11 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cirrus.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=PODMain02222019; bh=mIS5NP+Yqt5ZfZtCcd
	vfNC8SCvbPjdiRdR3vdheMZYk=; b=e/CyMNNWFGM2oqr7+9fw8FjgReLgpCe0NP
	mDHaKyO+dcNsWfcAojPAqSsEIqxU5ZvUuBH41xxCzsDFbhrvjaKYxG9Dc/hoMt3u
	Ge5lV9h9MVUfrsB0fFk+RLZJP7G7KNvqh5w9swgRA8hH1LJZyfVn0TpgjBdkj0LB
	hua3Y0Eavvz4Q1mu3JZUJTpl9/rjpTm2AbnRAo/TODZb9lVKSnaczyhrwdqrBKDS
	gZy0NJTUYxtd4y8Wkolwy9/G6uB8fHbSeflLL3cGJUP0fvOjr4LCg2/dMjlyXXde
	sfVxjUdATILnToZx5ntnKXV8WdAzNzNuiGC2/zk/52jLrVjEzO+g==
Received: from ch5pr02cu005.outbound.protection.outlook.com (mail-northcentralusazon11022139.outbound.protection.outlook.com [40.107.200.139])
	by mx0b-001ae601.pphosted.com (PPS) with ESMTPS id 4jf9u73fjm-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 11 Dec 2026 05:32:11 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=cCzhxl9xjlSGqNRnyM3BGnjIQ0h/WEVNmpxmWuTLLqQOJf75IiDDaFRYuxuu2NLD012vBjL7ngogJzV4UsGyZYZ7XvPw9MHS+FRsBr1qF3t80QgewyoerAI+NZoG8f6dddabgD5QsDtRtWmDA76EhlPSMTo6Z+UPDD+D/IIRGai9zJ4v9hW0VoVE/i9QTXnQ6YNkrv83Cs89v5zM1QMXp+994H5g14nAlX47tULGoVFefT7VRoxljTOUHdZBQmhgatQ+AFT6RBOgzdgHJWJP1JlGW8wJuHRM11TeeKIB3DFcRVtBp3gjXEBw/89t7o5XDMKu9BLo2nxRvw0OmdOo0w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=mIS5NP+Yqt5ZfZtCcdvfNC8SCvbPjdiRdR3vdheMZYk=;
 b=S9Gr2cqYQ0TOStGTtvk2HqT+Vz5aeRSvyuNKrpa606uVkWPCdPinfVjJQHm+o8PhhYRb3tupyDxWtT5ZdlcVsUa7RpmYgvQnVoeeSRbAUYlJmgUvOo5wdMkqt2EKnE7A9y7cIijGqVMYywmhVfXAgBFia5Ouvvz/TninvUoWuDPSzX58VY4RlnYHEojGRsnjbjl1wev3iHp8BWX8+obgw4wWe9fg6EuqumPky7JeEk17QC+GabJmUISoWgcgtstqGSipX8OLAO1SX1eTlTIPhyyqK+So+LmbBIHdnsJ5UzYnvzu1dDmX8EXGtjqS4KP3SOIzTkt2/VnnWkUD8fR7mw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=softfail (sender ip
 is 84.19.233.75) smtp.rcpttodomain=gmail.com
 smtp.mailfrom=opensource.cirrus.com; dmarc=fail (p=reject sp=reject pct=100)
 action=oreject header.from=opensource.cirrus.com; dkim=none (message not
 signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=cirrus4.onmicrosoft.com; s=selector2-cirrus4-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=mIS5NP+Yqt5ZfZtCcdvfNC8SCvbPjdiRdR3vdheMZYk=;
 b=hOWCTqxkbkkGFoZm3vCHa1hLwRJFsnaqSAonZfLxh5BXQpftMrrYIKrRRbf91ckKltsoHljoqqHIWvCb029A45QMsKFUOtvBFSrXAZKlii5ot6rJ5DOrhBVuoi6+4Zeczm50VHywYJDEyh5uARpSLzTyE7OFlVv8apMh62oZttU=
Received: from CH0P220CA0001.NAMP220.PROD.OUTLOOK.COM (2603:10b6:610:ef::19)
 by SA0PR19MB4382.namprd19.prod.outlook.com (2603:10b6:806:90::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Fri, 11 Dec
 2026 11:31:57 +0000
Received: from CH2PEPF000166C3.namprd04.prod.outlook.com (2603:10b6:610:ef::4)
 by CH0P220CA0001.outlook.office365.com (2603:10b6:610:ef::19) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.615.8
 via Frontend Transport; Fri, 11 Dec 2026 11:31:57 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=softfail (sender
 IP is 84.19.233.75) smtp.mailfrom=opensource.cirrus.com; dkim=none (message
 not signed) header.d=none;dmarc=fail action=oreject
 header.from=opensource.cirrus.com;
Received-SPF: SoftFail (protection.outlook.com: domain of transitioning
 opensource.cirrus.com discourages use of 84.19.233.75 as permitted sender)
Received: from edirelay1.ad.cirrus.com (84.19.233.75) by
 CH2PEPF000166C3.mail.protection.outlook.com (10.167.244.231) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6
 via Frontend Transport; Fri, 11 Dec 2026 11:31:57 +0000
Received: from ediswmail9.ad.cirrus.com (ediswmail9.ad.cirrus.com [198.61.86.93])
	by edirelay1.ad.cirrus.com (Postfix) with ESMTPS id 15581406554;
	Fri, 11 Dec 2026 11:31:56 +0000 (UTC)
Received: from opensource.cirrus.com (ediswmail9.ad.cirrus.com [198.61.86.93])
	by ediswmail9.ad.cirrus.com (Postfix) with ESMTPSA id E7898820273;
	Fri, 11 Dec 2026 11:31:55 +0000 (UTC)
Date: Fri, 11 Dec 2026 11:31:54 +0000
From: Charles Keepax <ckeepax@opensource.cirrus.com>
To: "Holalu Yogendra, Niranjan" <niranjan.hy@ti.com>
Cc: Mark Brown <broonie@kernel.org>,
        "linux-sound@vger.kernel.org" <linux-sound@vger.kernel.org>,
        "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
        "lgirdwood@gmail.com" <lgirdwood@gmail.com>,
        "perex@perex.cz" <perex@perex.cz>, "tiwai@suse.com" <tiwai@suse.com>,
        "cezary.rojewski@intel.com" <cezary.rojewski@intel.com>,
        "peter.ujfalusi@linux.intel.com" <peter.ujfalusi@linux.intel.com>,
        "yung-chuan.liao@linux.intel.com" <yung-chuan.liao@linux.intel.com>,
        "kai.vehmanen@linux.intel.com" <kai.vehmanen@linux.intel.com>,
        "pierre-louis.bossart@linux.dev" <pierre-louis.bossart@linux.dev>,
        "Xu, Baojun" <baojun.xu@ti.com>,
        "Ding, Shenghao" <shenghao-ding@ti.com>,
        "Kasargod, Sandeep" <sandeepk@ti.com>,
        "Hampiholi, Vallabha" <v-hampiholi@ti.com>
Subject: Re: [PATCH v1] ASoC: sdw_utils: limit tac5xx2 speaker volume to 0
 dBFS
Message-ID: <axvfKpRsZXOr3zLQ@opensource.cirrus.com>
References: <20261210073311.3628-1-niranjan.hy@ti.com>
 <179692943508.176092.3930249947870449306.b4-review@b4>
 <CH0PR10MB49079A3FE18C86049B9682B888532@CH0PR10MB4907.namprd10.prod.outlook.com>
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
In-Reply-To: <CH0PR10MB49079A3FE18C86049B9682B888532@CH0PR10MB4907.namprd10.prod.outlook.com>
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH2PEPF000166C3:EE_|SA0PR19MB4382:EE_
X-MS-Office365-Filtering-Correlation-Id: 21d8771d-d6ef-41ad-a65e-08df577a5d4f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|30052699003|36860700016|61400799027|23010399003|82310400026|16102099003|22082099003|18002099003|56012099006|261022113327099003|261022075727099003|261021121427099003|261102123227099003|261026121527099003|10067099003|6133799003|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info:
	9MgUusX464bCbeiOFQLbtNbhuyL9YPWpcgMwlI8SE9vWb3z75b90Lhe5rj8PKKoIe4A+lpm+7w7NewRMpdpvdnIrEjDLh5PfBSZEWjk3MUVcwf0BHksFg377Bc8YMIcjot3PrVEjoSPqixU1wrkUpJacDaBmsXj8K6NtDkNaqMFcrRZyV9UPXNaCB2djZs5yzrNPZiRhsNXOL1YLY5mHGwSBsBWiH1XIEBeb2TjGNn4OlTX+jMhTDhXJGShBlVrnKBLg3cecosUpo2HMSBIETwk6mR1N0ipfBb14QQ/+MVXR8313sqv85Rn/Qj2aRaJo2vcYoh6X21U9rGd4h4wXIjmp8glTSjumgU69K7pHHKrWhM4A6i0CbZtX3iRaoJBQZ+jQb2RDfXTGarEVnY9ZKO+gWGoo/j60Cjs9hyy24RrGAoMlv2PMfu3UMvh/q6UkDcVStT3GlTUgF/ro1pcIGEpDjjdBb32KofiqqSr0H0ggG9YopB6HBcj9qTGD/KZNcryvMQhdQb9ng5+O/uJ0sr/jFUnYDdGdC1nuTBNKeYYbR7/uZKxI5i4DljBEZ9ldNyNI8MfDLCsO9W22YQYtzIhe3iIsnDuOsN8oXplPXlnMMgdy9X591ioJFdPhQADhJ97yXhdcWHsFHu3AvfNCXTvgRyZcedPnEO2aJBLPiaVw4vdclvzk4tz8SOoVcFZ9
X-Forefront-Antispam-Report:
	CIP:84.19.233.75;CTRY:GB;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:edirelay1.ad.cirrus.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(7416014)(30052699003)(36860700016)(61400799027)(23010399003)(82310400026)(16102099003)(22082099003)(18002099003)(56012099006)(261022113327099003)(261022075727099003)(261021121427099003)(261102123227099003)(261026121527099003)(10067099003)(6133799003)(4143699003)(11063799006);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	TBHuZfZ5RrtEed0JyLJsT0rR8xPBS8BSAMcH8WZm8TsomGU2AMNWxakhFTpertTZEBtJft745w+kU5DyQ8OR/hpTRlwktg6o8xWyV1h/QhPPawqy/7CjhKScTyG3OWQcWECUCWNlKzxw/Prdaehlvhly1DcWqyxjN/8Ijef8kPO0vGfUZdxT9WI62z6Wz5AhxwTEm2JmfjvdrX8sGUrrCSnvNj6aRFJx1wo0wagwuGNzXI9kzJiHUcBlXND/lh6iEiQBM99razzFd3jl/SNueYowXxaX2ZRopoAEgRfgMD3T70YPU2ni3DSiMcINtGB7dn33HDlmI+YcvBnhY/t1Xp357P+SxsDOCtQxLQiHfiV5QrnElznR688Hgn5eQRBRp5UNrcfSDNIuuEsZmurmsmfPGVKaHzj+xPGq/KwclAjsZ2ddmBH0UwQjareQCa1Q
X-Exchange-RoutingPolicyChecked:
	aeZJyfjlRIZahzMMYagSSGXuAYCHL4kP0YUHGuiJKEYvIAlr9XCXqEGcieEx2Sjbw9BAxGG2AzQdZtjHxI+OPNZ/T5NcHrlaUChqgfHNncXPWMPCE6ZbJxFNuV552olYO5xPevoTt2Dw4tlJH+E8PLml4CVpuQCpjPehqoKLTmXXXRyTC5m6mZsIBrFLHZzc2FFrkCCr9EhOcsvjTEIeOnZHrwYgjy97dVHhA9BIKiQEiH/dnMVLAi+/Bu8ZKusfQhtCSe8HKKejd8XC/lJujZ2RVNQhPPBmzS2gZduUlXuZO6C86gUlZiL1PYcXVKYcLJYgux705KJhypDvM2x71Q==
X-OriginatorOrg: opensource.cirrus.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 11:31:57.0664
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 21d8771d-d6ef-41ad-a65e-08df577a5d4f
X-MS-Exchange-CrossTenant-Id: bec09025-e5bc-40d1-a355-8e955c307de8
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=bec09025-e5bc-40d1-a355-8e955c307de8;Ip=[84.19.233.75];Helo=[edirelay1.ad.cirrus.com]
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TreatMessagesAsInternal-CH2PEPF000166C3.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA0PR19MB4382
X-Proofpoint-GUID: r3RidXLeKGZ_UL820HEE2-o3bwz6S6gN
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0NSBTYWx0ZWRfX1IIrpehdEIlD
 kmYvTvkaqpJxmJOy7s1UqDqvymg9DoRpc/me9Go7C88TfI2AOqwFPr1dSQU2/kwJdUiJNJWE3Gg
 ZTEo6uFrXbRvUVTCw724GcThjRkBuss=
X-Authority-Analysis: v=2.4 cv=Q89HcI2a c=1 sm=1 tr=0 ts=6b1bdf3b cx=c_pps
 a=3IUGx84TntR8WEbolwO0nA==:117 a=h1hSm8JtM9GN1ddwPAif2w==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10 a=RWc_ulEos4gA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=iX4cTi3TZMoOKdANLEfx:22 a=KfkQE9S9VqCBgivYGm0O:22
 a=VwQbUJbxAAAA:8 a=n2ioGdu3j2xff2xKUQsA:9 a=CjuIK1q_8ugA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0NSBTYWx0ZWRfX9B5hWLriOfbC
 +4eO/Qs9sgdisPYh8WmLoGF7yjXBwF3vFJCT2xmDzt4deYS77vZ6QmpQb4DbGYj6P6P+/eK8DtD
 kQeJvuKcS8JozZRbeBDem1mmAwr3QCCcNLrpHXNl+b8iowBAcFaLBKb0Y/+im9v7TV9c9fLVvIl
 P/6TrvYKtmH0qxJAWIY/3ymiUcxYQKzRT2ERs8AV3zjmefp1Wn66OlU2I0GF23tH3BcHMrzMgVB
 WmlIdyOagBHw9wax4FfRUfNmbhy4ugdBWPYKOuGjS9fZ/jKHkGOS0bmoN1eisKfcoCRSQ9M/1V5
 suVT04Ud5TodybmHQ/FYPd+KnwQIwlC8fB0u4BfhwkilRJwBkMnGgPxPRfziF6UWIs2M/y00Zgs
 tKiZt8qXwDz0i7V0BAki636OapGsAJvl4lw7i0YmObKAXRQ4rWfQDosuKypQiyNE1k2OQiEcCq2
 Vn7D75xE0L7RSSoCBoA==
X-Proofpoint-ORIG-GUID: r3RidXLeKGZ_UL820HEE2-o3bwz6S6gN
X-Proofpoint-Spam-Reason: safe

On Fri, Dec 11, 2026 at 08:54:53AM +0000, Holalu Yogendra, Niranjan wrote:
> > From: Mark Brown <broonie@kernel.org>
> > Sent: Friday, December 11, 2026 12:34 AM
> > Subject: Re: [PATCH v1] ASoC: sdw_utils: limit tac5xx2 speaker volume to 0 dBFS
> > >   tac5xx2 driver exposes the max speaker volume to 6dBFS
> > > via mixer control "tac<partid> Speaker Volume".
> > > Cap the max volume to 0dB to avoid clipping issues.
> > 
> > Sashiko suggests you need a change in q78_write() to actually enforce
> > this, that looks valid to me.
> 
> Based on my testing with amixer and ucm2 on Ubuntu it did not 
> seem to hit this corner case. This is good enough for me at this 
> moment with a fresh system. I can check it in my free time and
> send a follow-up patch. Thanks

I believe since the SDCA controls use snd_soc_info_volsw() the
info reported by the control will report the limited range which
means a well behaving user-space will respect that and not attempt
to write out of range values. However, if user-space was naughty
and wrote a value from the limited section of the range the kernel
would apply it.

So probably worth adding platform_max to q78_write() but it's
likely not super urgent.

Thanks,
Charles
