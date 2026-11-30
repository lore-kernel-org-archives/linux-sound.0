Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.152.168
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796052935;
	b=L7XUcIEbx2+jNmsYSqiaNHOt5jdoO5TTPYjZi00l9s/uRiKWvxIjXWwxRnoC/VallF+j
	 xWO0PZ6GvaqaOqdSMUL/YbvJdkIG/eW2pcWhcAdvvsumWR1pTYiB3NPcgvAautCvVPnQ4
	 Ifbb7MZp9tTJHk6wLJrwiRl7ry8SBLegBXK8G62h0082G+yRIFfOctmNSI+zqPW1UkT4M
	 QYASvE2flPP0CBTT0N62vHZK7ml8hbWjJwFTTYWGHjyKf/FiLYoN4G8NI/1rAZYBFOfuN
	 tDgq9N7TZ8yzHM7kHXTmLbavWZ6QAAGJPd8211hLg5uAX3NA8m9VAAy+/oBOep8/yLA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796052935;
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
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Reason;
	bh=x3oppwmgv5Nst3QB4jdGJf3Uqkg/VO5wC9dn3Dbt4MQ=;
	b=Pmpg1XxhQJmCdop/+Ca/QJ9CeVNtYRoHruz5VekcUYr00YT9OMEo7NGGKG6MfGpAZJWU
	 dlTSBPl/HCrkgFd66ClJcQ02HBKUGBkwmx8/Z20MPtrtqUOpSnNozE41TUc+ug1M6YbfJ
	 kaRJiEUlrATZ23rfIfcnhluvuMChDFgHhNl6Z4OJhRCRyOkyOO/mBpF1TbF815mhP/5Ll
	 DZfg/iKn6MtfpwS4hDM+nEGRqiJWZyLx6jwtEWCVzjc3DEr6RcHA2gLrLGlvMIePkre2E
	 0eKNXCqCCG/gk08p73wU4nECOSelmCzc5RdoQ2LUYARLXLQ00Y7WOpC6G5mnzAJ4XLg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=opensource.cirrus.com;
	spf=pass smtp.mailfrom=opensource.cirrus.com;
	dkim=pass header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=MhzH+EUJ;
	dkim=pass header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=qLN5gX4D;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.152.168
Received: from mx0b-001ae601.pphosted.com (mx0b-001ae601.pphosted.com [67.231.152.168])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08B86606A320;
	Mon, 30 Nov 2026 15:35:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08B86606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=MhzH+EUJ;
	dkim=pass (1024-bit key) header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=qLN5gX4D
Received: from pps.filterd (m0077474.ppops.net [127.0.0.1])
	by mx0b-001ae601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUESAEv4122342;
	Mon, 30 Nov 2026 09:35:10 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cirrus.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=PODMain02222019; bh=x3oppwmgv5Nst3QB4j
	dGJf3Uqkg/VO5wC9dn3Dbt4MQ=; b=MhzH+EUJZApg20SBgoT6/Xi78Chwd5zbRW
	uf7CPGgHozDm6/Gb2gzd/H3ZzJXxYjnZL1QLrQyDxh/2kkxDqcz3HlNDHm7iq735
	+gCTGxXGrn1ijAK0ACOZ/KYtrWusR+C5zeO4qHyMYAtm0x3Oir64HH6Hw4VRkcuU
	Ip7wrVurZBnIDUhypVNcvmGS7pTBWB+OGrewzSEb5UDF/xfKyr+64/7xqwIcb6db
	7KAmq9qFZDfPQxP9bq6KvYqoQvAcTCmqowmyChl/bp4OgN7cIvWw3be/crJpcDoK
	5sliagUdAqOBY0SVQisuwplOIUmMzr6iEJXyoAiKpa4X6SMQ+ICw==
Received: from cy7pr03cu001.outbound.protection.outlook.com (mail-westcentralusazon11020110.outbound.protection.outlook.com [40.93.198.110])
	by mx0b-001ae601.pphosted.com (PPS) with ESMTPS id 4j7v91adn1-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 30 Nov 2026 09:33:55 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=UT9lDCy6Fo/4XSkeJHkIoLeghxHHGokUz2Wb24xYfIIxMjDGj3YvVa1E4oF+eGTo10LTn9ypZkA5oEkhCxk3kquVB4mHHFC2vZGZzPmMd6k+QqbRjdzESHV/mzPjvn036al25SC/b3FEeEIJewKDhyHsXGn0vwxIS29v4FhQPUSt5iT5OIXzTSnD0E+ws01qe1mkpxsMTguhwq9tY9+OmnSytklKC1hABA4NujUTvsw7Jnnbu0ukZL2ky3WekESI6MLnJk9kO/M2PtLAx7Y1IqLuRjURdj+p+tNWocZCUXU2RMcEUjQZ1AFQqzv0gHSmrs5rqeV+f4cRQ2WM5JZI0w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=x3oppwmgv5Nst3QB4jdGJf3Uqkg/VO5wC9dn3Dbt4MQ=;
 b=TLLRnNDPvJjC9B9Lvrc7HVIZ/H+IGm7/Mw7F0FvCfwdKggDVty9y6DJENaCzEXxZgstJPBpAth4/CbA//xQI0r0xi8SNKvqRuR2VyVusgBLI6IQyJwqqRYJbJoT1OQZizx7/SQF4dvoOJmQkS/3+zLe1g93M1wE3WQJqQLVq+lGP+UF24yYVmk2bih3R6r0ObKgPMuqtl88i8nGQM4kVAfTYbxvFwcoT4Ern4DvcKV4/X+i+v5PYBNMugiJRJoVOhlhPIQe5DZeUxJPD9oO+3O2IFF35fJLqKC35iAyh5cFOiwTzIjSUyLcohdqvIzB0zNtN1OGEfTb+qw00kx6aMQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=softfail (sender ip
 is 84.19.233.75) smtp.rcpttodomain=cirrus.com
 smtp.mailfrom=opensource.cirrus.com; dmarc=fail (p=reject sp=reject pct=100)
 action=oreject header.from=opensource.cirrus.com; dkim=none (message not
 signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=cirrus4.onmicrosoft.com; s=selector2-cirrus4-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=x3oppwmgv5Nst3QB4jdGJf3Uqkg/VO5wC9dn3Dbt4MQ=;
 b=qLN5gX4DVydP22Esq8OUFxC2HAaFJXqyAaoCCmKc21KSRNOtvYBPLlHnPFGj9Ve0SsMGk28kgNUTisjTsCEiF2gaFC59ju6RZ5Utodn3bW4n5p+lIZYJDUEwziDjP3eyQrvhUTS4bScZ5A/P9LIxBku3viHVTJfTlqlMBQv88f0=
Received: from BN9P223CA0011.NAMP223.PROD.OUTLOOK.COM (2603:10b6:408:10b::16)
 by SA3PR19MB365191.namprd19.prod.outlook.com (2603:10b6:806:50f::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 15:32:19 +0000
Received: from BN3PEPF00022BD9.namprd03.prod.outlook.com
 (2603:10b6:408:10b:cafe::3d) by BN9P223CA0011.outlook.office365.com
 (2603:10b6:408:10b::16) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.13 via Frontend Transport; Mon,
 30 Nov 2026 15:32:19 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=softfail (sender
 IP is 84.19.233.75) smtp.mailfrom=opensource.cirrus.com; dkim=none (message
 not signed) header.d=none;dmarc=fail action=oreject
 header.from=opensource.cirrus.com;
Received-SPF: SoftFail (protection.outlook.com: domain of transitioning
 opensource.cirrus.com discourages use of 84.19.233.75 as permitted sender)
Received: from edirelay1.ad.cirrus.com (84.19.233.75) by
 BN3PEPF00022BD9.mail.protection.outlook.com (10.167.248.107) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.5
 via Frontend Transport; Mon, 30 Nov 2026 15:32:18 +0000
Received: from ediswmail9.ad.cirrus.com (ediswmail9.ad.cirrus.com [198.61.86.93])
	by edirelay1.ad.cirrus.com (Postfix) with ESMTPS id F2D86406540;
	Mon, 30 Nov 2026 15:32:16 +0000 (UTC)
Received: from opensource.cirrus.com (ediswmail9.ad.cirrus.com [198.61.86.93])
	by ediswmail9.ad.cirrus.com (Postfix) with ESMTPSA id D2FD6822554;
	Mon, 30 Nov 2026 15:32:16 +0000 (UTC)
Date: Mon, 30 Nov 2026 15:32:15 +0000
From: Charles Keepax <ckeepax@opensource.cirrus.com>
To: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Cc: Maciej Strozek <mstrozek@opensource.cirrus.com>,
        Bard Liao <yung-chuan.liao@linux.intel.com>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
        Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        linux-sound@vger.kernel.org, patches@opensource.cirrus.com,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH] ASoC: SDCA: push port+cluster caps into DAI driver
 properties
Message-ID: <aw2W/2/bGC60CdFG@opensource.cirrus.com>
References: <20261130121702.321036-1-srinivas.kandagatla@oss.qualcomm.com>
 <aw2Uew7C7hJe/ULL@opensource.cirrus.com>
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
In-Reply-To: <aw2Uew7C7hJe/ULL@opensource.cirrus.com>
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN3PEPF00022BD9:EE_|SA3PR19MB365191:EE_
X-MS-Office365-Filtering-Correlation-Id: 75f8f314-60c9-4915-2625-08df4ef71e64
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|82310400026|36860700016|61400799027|23010399003|11063799006|4143699003|261009223027099003|16102099003|22082099003|18002099003|3023799007|10067099003|56012099006|261028144727099003|261022105027099003|261026140227099003;
X-Microsoft-Antispam-Message-Info:
	CfyZAHcX5qWw4D6JwGFIr1PGMyg4QOqhrnn+w97fJlXMoJKhl9MKKVsL5A1WneCodwx0VLs987J5b8wrghMoI5OMVhidMaNUuC9z1XCzhGwfUqCmy3vXTiqVFJEIw70/zkLG8E/ArQQ+hhDNPg7hBDj/05RP5mNwe8dUfYl2gqHHpNavieD0oowd9JxcLp4UR5BODlaSZXJ0R8tUwC8nbrvhTWKMwGbvhCgr+YX7VK1kXr5zg102jhLkM3jF2mH8N1ae52n6yyMV7f03/7kkOwroidwbzsXeROdsSBV8jXQR144c8XeVJDsUVufWgPs8CmR51N4SbFV14CgUZIYBMbqDcE0M/Yl8zxEd2IMpKwjIVOlHh/tsidw4sCXX4us8pe4R1vUYcp8mOEFYCKQ/KWmAF03xdmkG5Hq1Cjo/OD2ow4DeqyF171YDKeDlhBEJ0F3ydJ5X5JDPRppoYsRzEAku8VE4WY2aiVPWZ9mGRg7iHqMuZxsRWQPMmx3NC8B9MQSYqBGpUfXitFitKcev2w5h0C24bCHtfNVK2nKFlPX6CIOao6P1iRPeVQopfKsCx/YtmhIvnLZ4ZmGq9unkGiaTTAVcHmgGEw+TtQN6FWQG19unCm3VKJ+LFRKDNY3LFj04kkuDFHhaU7hGCQh/iOgQIQ3MyLZ9V+x3LVayyx4oDS8O62o4VLNn9NFsKx3eVD//m6rnTctCIVZBvke0JQ==
X-Forefront-Antispam-Report:
	CIP:84.19.233.75;CTRY:GB;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:edirelay1.ad.cirrus.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(82310400026)(36860700016)(61400799027)(23010399003)(11063799006)(4143699003)(261009223027099003)(16102099003)(22082099003)(18002099003)(3023799007)(10067099003)(56012099006)(261028144727099003)(261022105027099003)(261026140227099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	yb4xAuODqoB/0wEow3J2w5PV4hRwc7adZbV9Z0gAPrWvV3FN4IXSZaN6MKakpmkB2c4LL6kCmUVzyI3nLFUdru135lyUQJ0V2NxT3NmtMHzwj5H6BqteLyPFTitzQciHIp+uuwx+uYKOgPNjHVZB+Fqu/8VL//fhCB7I1cY4gVsHyB5AUY8GDyzOOXcaGS5tN78oIpuXa8VK6DnpEkh5C+jgF1pb7JStO3dty0ygN8dzHlO5Zoe8BydwKBaFliT1+toVzd6GkqjGS2MQIQJK8+yixGME4tN+BhakTmII4TP+mjeJPRFLNORFXPbAo+XlNmk8uQfOrZwRTrEeCRw4SK+4rT2a9hDBU5fBmCOpPhRlgax5ZLwz6caNAApCzzUORTvC4VYlxoIKTBm3h7jdEUi/pwSZw1iBCN4m1N6/+54kqQ1XBhl2TLE+6rdqAnV7
X-Exchange-RoutingPolicyChecked:
	aKjJozOOwfoWt2nmeWtfPpvgxM8BIj1589tYfC6/UUsq/nhevHmzdSHXMVvtoagO2nKAHlOBVMN1Q17QHYHUqz+ERdRklbJuPpUMZiFJ0SyAHNeRsa+N0H1hQ9HKZEzYaSnGXOCDGnwJjdHmyN2FcNfjwA3Yrq/+CPMIYdHzP6Ewxb4NlIqnp1y85luMQcHsEt7COSF1JGQe9OTYGWOhkFJjHVNJms6TbYd2AYq5qK4U+88GvUaMGAYF+bXO2mRHkUUM6wJJgdEl1hd838N1e4DmXlaoJL30/laV4Tf/3ewbGEY6ocbtrcH9c/MH+XoNIlz5ppKXaOAPXAXGK+QfdQ==
X-OriginatorOrg: opensource.cirrus.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 15:32:18.1516
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 75f8f314-60c9-4915-2625-08df4ef71e64
X-MS-Exchange-CrossTenant-Id: bec09025-e5bc-40d1-a355-8e955c307de8
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=bec09025-e5bc-40d1-a355-8e955c307de8;Ip=[84.19.233.75];Helo=[edirelay1.ad.cirrus.com]
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TreatMessagesAsInternal-BN3PEPF00022BD9.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR19MB365191
X-Authority-Analysis: v=2.4 cv=SvsFe/O0 c=1 sm=1 tr=0 ts=6b0d9764 cx=c_pps
 a=hCP4nzqXrcc9mCxPAALvyA==:117 a=h1hSm8JtM9GN1ddwPAif2w==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=kj9zAlcOel0A:10 a=zJRp6_cAMcgA:10 a=s63m1ICgrNkA:10 a=RWc_ulEos4gA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=iX4cTi3TZMoOKdANLEfx:22 a=KfkQE9S9VqCBgivYGm0O:22
 a=ZsKfjziYK3WFEN3ROCEA:9 a=CjuIK1q_8ugA:10
X-Proofpoint-GUID: 3XPk4u0e4JTsg5SGkk02cHSbTnPKwC-H
X-Proofpoint-ORIG-GUID: 3XPk4u0e4JTsg5SGkk02cHSbTnPKwC-H
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA2MSBTYWx0ZWRfX2bZxhOJyPh1F
 vgw+d2pcd6mCYAftMcHG+kOXlqLIYSy9P73YAjgXxeI90ys997WQoWfeWNF3OEzA+KtaqHonZRR
 qfBQznNz2dkfgCX9NkvyfwdFQMSMIxY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA2MSBTYWx0ZWRfX4R0beTys4mhN
 5tX0NQ2XogkNzUR/zEifNGtbnZNT56Nq/xu14fXJMDsxCX0YuKfik4r0bZjLSKuJLCBHauCnnKH
 RxHqsTEpNqbQ5iBZWxZGj11neVxZ1Q5VIuKXVC7lqsFd4UELZO+gOpSsaVhu5+Loc155yjwU4ur
 T6e3fhP9q2oJyXihpnT4XZ8pc4c/QpXjuBHwdaSl8hPK8S1W5N1WDliZIbui25RPUghzHEJqi0A
 /4iGv7NxE9xbI/xw+ZcdP+PNb591Xs7Nzwtk53xOuptcAfONOo0grAawDnC/w2UnqXTxjQRZewO
 kc5Pld5pVTFTVA5csy+kXeFcxP6D9m1DY0zcAMD8fA61xx9WxmkoOmuDbpAUJPDC9t6Rj8JVCTW
 sWpEkbRyMesiqZ8OUOC8NsHV3iGL6b2RAzGlyHWgDFyXKLsT80P5LxDk3hVdtFqrYepqwMUpkNb
 n2HaRfRHEGS3CmkaKiA==
X-Proofpoint-Spam-Reason: safe

On Mon, Nov 30, 2026 at 03:21:31PM +0000, Charles Keepax wrote:
> On Mon, Nov 30, 2026 at 12:17:02PM +0000, Srinivas Kandagatla wrote:
> > @@ -441,6 +428,11 @@ static int class_function_probe(struct auxiliary_device *auxdev,
> >  	if (ret)
> >  		goto err_pm;
> >  
> > +	ret = sdca_asoc_narrow_dai_caps(dev, core->sdw, drv->regmap,
> > +					drv->function, dais, num_dais);
> > +	if (ret)
> > +		goto err_pm;
> > +
> 
> Hmm... I think there is a bit of a problem here, I might have
> missed in my initial look. We can't really assume that the
> port assigned is fixed and available at probe.

I am kinda wondering if just going with your initial approach but
with the addition of a FIXME is maybe the way to go here. I think
there are quite big problems to solve here and from our side we
only really needed the port constraints for the bit depths, so
losing the channel stuff isn't a deal breaker.

Thanks,
Charles
