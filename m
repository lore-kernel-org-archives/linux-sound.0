Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.149.25
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796038535;
	b=nIM9zYiUPTFTBwmL2S7XcMVQFu0rDNDb8zvM4jKJUKxKac4/66xrncaQ3RV9Ojc7Ewas
	 umQ5coaeORUnSOk8RNDnWfZh3ENhdeNChesbTbmNyZexm0m3vYTmy27arVhlQK2lkxBq5
	 NWvdp1C5bLmaA/5hwhxuwh+RCEKsFSV368hg1GO/xWWkTt5FzrBGxbyI0AXKxM7huQTZ4
	 iRPSMPnRwaJ9lSZR2aSt2lFyRCsHdBHuX6lmr+iJydmom8n+AgciyZbD3cVJLvYORN42K
	 NYDdIi+7pK4GecLZYCvfOpu+KUNFwaAOB9dVW+hJiqw13y7KcoqGYBggDZ28hCSo4Tg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796038535;
	h=DMARC-Filter:Received:DKIM-Signature:Received:DKIM-Signature:
	 Received:Received:X-MS-Exchange-Authentication-Results:Received-SPF:
	 Received:Received:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-EOPAttributedMessage:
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
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Reason;
	bh=5f4i/8N/yyb7pTgXggoDyNr7b/igwLhO8LiLgw84X2k=;
	b=sWann7KW4yJjHITzMd+jWRrMcjXsj8bFb5T++7kZJR+Yk3vs15Xm2CTYtPSDW579ZvYS
	 3EjWpBvFLQxQBnWjiySBLe/Z5q6+fOV3ndQp/wq9oDZT7CEIbC+AgvB4sJ+lVr9FMyJCZ
	 VQFC9xI/qSecBUovXKOY3dT9erYbIAh6wPOVBCIcLGcKvgmOqukAVCJL0hIzxdctZSZUo
	 RMGkkGyiELyBniSnKdgKDd5cz3VSMUuJSlsH/kL0RsH5z1R1fOj7+og2UGWKYl9H07ver
	 Rsd+jM82ViLGUa5snna58/9nzs0AivANR5IQcTvNV0e6CeAncjxQph2u6KiRrxlPNHw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=opensource.cirrus.com;
	spf=pass smtp.mailfrom=opensource.cirrus.com;
	dkim=pass header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=VTimtfsz;
	dkim=pass header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=ZiLPrfb+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.149.25
Received: from mx0b-001ae601.pphosted.com (mx0a-001ae601.pphosted.com [67.231.149.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32D00606A31C;
	Mon, 30 Nov 2026 11:35:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32D00606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=VTimtfsz;
	dkim=pass (1024-bit key) header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=ZiLPrfb+
Received: from pps.filterd (m0077473.ppops.net [127.0.0.1])
	by mx0a-001ae601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9YipO561338;
	Mon, 30 Nov 2026 05:35:15 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cirrus.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	PODMain02222019; bh=5f4i/8N/yyb7pTgXggoDyNr7b/igwLhO8LiLgw84X2k=; b=
	VTimtfsznk58YV2sbolo8Jskz8Q4tKkIDeUQG2lxJ87vZS4yHf2SVf2HwKwxPsev
	jmU667xFhVb7mAA2cfh+hvtZi4aYZ7CAt90ah8Ss5Vhu9iaX9OHAI/bNgP5kmHYu
	+FXwoCfxfPGwHFQGKg820SEWb3n4fQ5ipGIjMB6FZDGvJXAIvAn1TMeD/XlGDxu2
	Q57ktKY1EodI7H4cSoMFwLO2/dkeXKZeZlJ59kyauVIIpd8eeTxdtfEXTE92Q88G
	uju3mLjFGnLYMSWKih8p+ngXLCCM4E51kwAzhxxoIdShFmIHNig6U+sDApu/24JN
	EiO6oOcHuz5uFBooYJdgNA==
Received: from cy3pr05cu001.outbound.protection.outlook.com (mail-westcentralusazon11023136.outbound.protection.outlook.com [40.93.201.136])
	by mx0a-001ae601.pphosted.com (PPS) with ESMTPS id 4j7w8ct062-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 30 Nov 2026 05:35:14 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=AlJMczyfL1s939bT49Nqc43ACnqm+QpBmEFxU8ThO5inBasLwk4j5pGQee7RIecpbBtbMqJt5/TEO8IHkSD7IbnT0XZ5TZXvcrQL9YuYHlLea/JjfbUdOlp/ROvPoGyLDEtGoV1ZBlY31JYbrEQuLc3HY8JohYsQCVvL06QiS18h67zE1I/DrLVwO3iHMJyu+sLTYV6w/3+8dp68AqC8NPzZwHseWIy51z7aJvGBpUt4afbM7Ok/LWrsxUhlgMkzBRJnYZut0jPi6SKIM/rQYSkhNyFHcoORp9wiJgUtCfuoHueWfwKHrZxTGsWS51LFioWLLy06oiqrHpQkkbW1VA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=5f4i/8N/yyb7pTgXggoDyNr7b/igwLhO8LiLgw84X2k=;
 b=sUYYZw/Wvh7CjP4ZYLVln4rbGmhamCfxkE3xR4qsPMdNYrKw6sGPlAxqJgG7TBn6zRSixXZk7ssnwJTzmBYlt9RW6Ttn3dEgC74ctrI2aJjdwTFveuoLCwOQMw0QzgI3bEQnoX16hFzhi8zcKwPtvoWIFx7E56f4Sjh4oRhZqwICiYgSsq94LaN3kA8reLzsyoYXSBY5m4BPE5iOZopFWfN31YTwH0ymUqC8Dvn11qUl7AUqFJRxnItyK8zWuc7jLZz0TVQB4l441PYMv/+NNczolUB6HwM8I/j7o2Dk0w2LNkAS0HbsP5dVILm0h0vCBQCXdS8akpjhj0x2n3p1bg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=softfail (sender ip
 is 84.19.233.75) smtp.rcpttodomain=cirrus.com
 smtp.mailfrom=opensource.cirrus.com; dmarc=fail (p=reject sp=reject pct=100)
 action=oreject header.from=opensource.cirrus.com; dkim=none (message not
 signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=cirrus4.onmicrosoft.com; s=selector2-cirrus4-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=5f4i/8N/yyb7pTgXggoDyNr7b/igwLhO8LiLgw84X2k=;
 b=ZiLPrfb+GzeXb0gMvAKtSSAP3kr0+I+VH8nLjIcOjeQmyPyCrlH1Z22heLwG4nYcE1Qk3uk8PI/IQS/GSKa1qPpToFx6YUv55db66hiYiSwGHdnhgaRpF8mlKJjaiGfmAuQPzZXEMajD4/QvbYBgO9HzaWD1iq2s55TSN/I0Zxk=
Received: from CH2PR16CA0027.namprd16.prod.outlook.com (2603:10b6:610:50::37)
 by SA0PR19MB4382.namprd19.prod.outlook.com (2603:10b6:806:90::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 11:35:04 +0000
Received: from CH2PEPF00000145.namprd02.prod.outlook.com
 (2603:10b6:610:50:cafe::b) by CH2PR16CA0027.outlook.office365.com
 (2603:10b6:610:50::37) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.13 via Frontend Transport; Mon,
 30 Nov 2026 11:35:04 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=softfail (sender
 IP is 84.19.233.75) smtp.mailfrom=opensource.cirrus.com; dkim=none (message
 not signed) header.d=none;dmarc=fail action=oreject
 header.from=opensource.cirrus.com;
Received-SPF: SoftFail (protection.outlook.com: domain of transitioning
 opensource.cirrus.com discourages use of 84.19.233.75 as permitted sender)
Received: from edirelay1.ad.cirrus.com (84.19.233.75) by
 CH2PEPF00000145.mail.protection.outlook.com (10.167.244.102) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.5
 via Frontend Transport; Mon, 30 Nov 2026 11:35:02 +0000
Received: from ediswmail9.ad.cirrus.com (ediswmail9.ad.cirrus.com [198.61.86.93])
	by edirelay1.ad.cirrus.com (Postfix) with ESMTPS id 9224D406540;
	Mon, 30 Nov 2026 11:35:01 +0000 (UTC)
Received: from [198.90.208.12] (ediswws06.ad.cirrus.com [198.90.208.12])
	by ediswmail9.ad.cirrus.com (Postfix) with ESMTPSA id 7C53F82024C;
	Mon, 30 Nov 2026 11:35:01 +0000 (UTC)
Message-ID: <8cc8a6de-a84c-4caa-a1b4-dca009731b91@opensource.cirrus.com>
Date: Mon, 30 Nov 2026 11:35:01 +0000
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/2] soundwire: Suspend and resume asynchronously
To: Paul Menzel <pmenzel@molgen.mpg.de>, Vinod Koul <vkoul@kernel.org>,
        Bard Liao <yung-chuan.liao@linux.intel.com>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org,
        patches@opensource.cirrus.com
References: <20261127150101.48880-1-pmenzel@molgen.mpg.de>
Content-Language: en-GB
From: Richard Fitzgerald <rf@opensource.cirrus.com>
In-Reply-To: <20261127150101.48880-1-pmenzel@molgen.mpg.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH2PEPF00000145:EE_|SA0PR19MB4382:EE_
X-MS-Office365-Filtering-Correlation-Id: eb6c3a35-f77f-44ac-6e27-08df4ed5f990
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|23010399003|36860700016|61400799027|376014|6133799003|261009223027099003|16102099003|22082099003|18002099003|10067099003|56012099006|11063799006|261102123227099003|261026121527099003|261026140227099003|261022105027099003|261021123027099003|261021121427099003|261028144727099003;
X-Microsoft-Antispam-Message-Info:
	DexIEmyLVNmAOWKleMnABcLcg+GtVXzNahT6cOfxuRPMTuf94QlaHB2qpiHrjW6udgmlnQGGpbnVBSRZCw9wcLHnirTj3yydKzKzlSoEzU46IvVHEl8hlZMDLr+6CtFuw5cBv8K7ekRF212Eskh/TLTWl38yavtoF8eZOnQH2NLViroHIYpniTygunSYVDE9mN9UWL/eWl/tCuRe/vP0UDj26NaeRZjlTORzvmE2c4EWTV6at6x1OV7OrtIgpdzuk5DCvLxG90m6fbCbB1IX+xEUw7QBOkYH4A/S3Hj5jMDhl65Ob3rkrAErslxuKQD9efPw5+gBe8ny5HT8eVY/yaFHhQNUSCo3jLb9jWy6CtgVGdZDFZh37VxY5A+5c47L65lvOOnqucRF7/LV84Gtd/4yRHNj/9PZxea6IYIypIFrNw/hJQlzQfYumBG8NawFr5CVBIHlQVZGF9dGahIx4rDGBbRYso55Y/yfGMomR/v4noyDfHrOPzSM4jSP1UgU72N3v+m8d8vduOIFdvuUuM/JG/zBLMB3+aRwy9mFjC59z9rfEm3M+hq4kmgeQCSa4QFy5A0EgchQVOF58GM8SrdjXeYu72l7Fxoq2zoU51CW0Hqda2+ntyzgO16jN5Q46R4f0DU7w2SWkxCrE+dGJk33Gl+TD6ybPaUVGXPNvjX4Lq93sC4UipmyD4thW7p8cyvvyftCAsN3a6fFB9uRYg==
X-Forefront-Antispam-Report:
	CIP:84.19.233.75;CTRY:GB;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:edirelay1.ad.cirrus.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(82310400026)(23010399003)(36860700016)(61400799027)(376014)(6133799003)(261009223027099003)(16102099003)(22082099003)(18002099003)(10067099003)(56012099006)(11063799006)(261102123227099003)(261026121527099003)(261026140227099003)(261022105027099003)(261021123027099003)(261021121427099003)(261028144727099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	xv+KZzwbZc+8/zu+j4/gGbBXo1P4sKLWPw10yy3/qNuQzWC/m7Piw7TcI05VwTE0/Sg3E0roYvPWan9fUHwhYH9YmM0b3JXpczIBC08QsWexMZYvIGCT6CQtOfgnyOW6JVQZVm1aIWK7wXsaVeg9Lr4+AVORKl7y9RN2QDC+zsgqqu8X1Eguel7gcjX1c66yxD/2eLxNX8dVHq4cnlZQyvg4bG4uowOzk3MUy/W3WmT9MeuI7nAkdlFPFHhnE6wqeAX7z2LIfOJhUu7KdijkW4awA1LICnfKo6agq2xvz8gAGFosgugsYebkfnw7UxfbYlfw1N/yY9vIZsvGQDb3lJM/cqdkbwvXT7/KGwH2guQtm/yu+m8sKiXaCtgiM2M5vquXAzUyYjAT9dVMBDirixXpQtC2rk4SEKoWsbYpF2nhLU8zaEFqQaNbAMv2E34q
X-Exchange-RoutingPolicyChecked:
	g27L3OZUoeIJNmGO+ODF39R7Hb97ifBeeuz6+FaOu1ftGMlkr1nwvQPfMad6JUXeZSnRqN4izcITnhJyNT6quAyA5ULXPOTWNE8BblF29gbppCdybt3wximNIDUFcTepNMi52BIUWQq7E3zIMD6iZqRIJrl6Zue5jvE71TOOh8WvxuuI7Kaa9z47V/3cBsr8TmdX+xvIhSJXPOrEs00APgEO+lsAq0vFQ+IJyO+51jytK82SDm2UQ/zCYMk69OBxgXNz7TD+IOEAYaZx0fVt+ilbc2mDaVGYXro+FmjUVdAWoPFCD4mCKqDfI/583jpCFOgij+OI1ZDcQFc9/ZjrOA==
X-OriginatorOrg: opensource.cirrus.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 11:35:02.9596
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: eb6c3a35-f77f-44ac-6e27-08df4ed5f990
X-MS-Exchange-CrossTenant-Id: bec09025-e5bc-40d1-a355-8e955c307de8
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=bec09025-e5bc-40d1-a355-8e955c307de8;Ip=[84.19.233.75];Helo=[edirelay1.ad.cirrus.com]
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TreatMessagesAsInternal-CH2PEPF00000145.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA0PR19MB4382
X-Proofpoint-ORIG-GUID: pZfEMtb1bhEH7Q-Mgn-HbfA_F5IQ3pf_
X-Authority-Analysis: v=2.4 cv=HtvjiETS c=1 sm=1 tr=0 ts=6b0d5f72 cx=c_pps
 a=ppJUfaEfP5EjbsERzBeGhw==:117 a=h1hSm8JtM9GN1ddwPAif2w==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=RWc_ulEos4gA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=iX4cTi3TZMoOKdANLEfx:22 a=Dj2-6B8FqX4mGL0U3gbX:22
 a=oC_TKJtL57CD_Kf4vHkA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA0NSBTYWx0ZWRfX5+n3F2LJrdou
 Sbc4AD6m3t8Gnz5DYAuizdP+7sXtr5z54sh3NExFbfj8dUl3LCm3Joei/k9gc7IC7CkbYFu5U0U
 dXlEDIU2/oD9DCopUz9xmxV/TZOAkY4=
X-Proofpoint-GUID: pZfEMtb1bhEH7Q-Mgn-HbfA_F5IQ3pf_
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA0NSBTYWx0ZWRfX2w37rfQZame5
 1vD5nYrvcKy/hoMu1Mj4QJt0DO73j//8vjCy7uRH6R1HeQ6/D4aJj//nbILFlbzxAYzgvC/F0j/
 2NU/1DFB6OjYLe/AOGnrjoce/Qv6DsQt27vC4Qs0TMnHFMV08EIxxnMTJ1UeXBgyjUUI2ol1SNW
 c+uSXgWC7DP0FVOuMtyuK2u/0+QownhN3AVitwfBDSksfm4TqFVsFEkovm902nZRDDzC4fhhVBU
 tTTeMAsjs78IxpsZmCI2ViNsa5Z13YiWE4hLBxjegAEoDV4nxC5CiDplwpdSzS496NxKiYLA1BW
 PZSyk3sYTvYpNaF7FDtBvJMe6G2rSSTEhWcm4/3hH4PqMuRE48zcdrRr3napwAU5qTn/HbnYiYm
 7QG/3EOT/ny7MQ2QQR7bdeb66wFr4numXovZWCA8xCAPLhb2yzHmtOdPoPsfxzzBEcHthJgl26r
 fl3Af6ia8DJuUqtnCeg==
X-Proofpoint-Spam-Reason: safe

On 27/11/2026 3:00 pm, Paul Menzel wrote:
...
> Their span is 28.9 ms. With both patches, the callbacks overlap, and the
> span drops to 17.1 ms (median of five s2idle cycles each, sleepgraph with
> the device callback trace events). It is on the critical path of the resume
> with the panel on, right behind SOF, which waits for i915 through its
> device link.
> 
> Patch 1 marks the generic manager and peripheral devices, patch 2 the Intel
> link devices. The SHIM registers are shared by the links; patch 2 explains
> why the multi-link SYNC arm and SYNCGO sequence in intel_start_bus()
> tolerates two links interleaving. It is the part I am least sure about, so
> please check it. The second link’s power-up waits on shim_lock, so in 49 of
> 50 traced cycles the start-up was serial anyway; in one cycle both links
> were armed before the first SYNCGO, and the bus came up fine. If you
> prefer, I can serialize intel_start_bus() across links instead; it takes
> about 0.1 ms per link.

Codex GPT-Astra-ultra report:

HEAD~1 (9fef13a61342) can cause a same-link resume timeout

Sibling codecs can now start their resume timeouts together. The bus
still initializes one peripheral at a time on each link. It signals
completion only after that peripheral's update_status() returns. A
codec can therefore time out while the bus initializes its siblings.
[1, 2]

Meteor Lake supports four TAS2783 amplifiers on one link. After power
loss, each amp can wait up to three seconds for a firmware download.
Its resume callback allows five seconds for initialization. [3, 4]

In a timing model, each amp takes 1.5 seconds to initialize. With
synchronous callbacks in enumeration order, all four succeed. With
concurrent waits, the fourth amp times out at five seconds and skips
its regcache sync. Its initialization completes at six seconds. The
Dell test had one codec per link, so it could not exercise this case.

I would keep cross-link parallelism and either preserve same-link
ordering for these devices or account for time spent behind siblings
when setting the timeout.

HEAD (2818746b2ca5) leaves one Intel resume ordering untested

Link B can arm and stall before writing CONFIG_UPDATE. Link A can
then issue SYNCGO, clearing B's CMDSYNC. In the overlap reported in
the commit, both links wrote CONFIG_UPDATE before the first SYNCGO.

Intel documents CMDSYNC as holding command execution. Each link also
polls its own CONFIG_UPDATE before issuing a hardware reset. I found
no demonstrated failure from the early SYNCGO. I would test it by
pausing B after it arms and letting A issue SYNCGO. [5, 6]

Child-driver ordering

I found no new deadlock in the drivers reviewed. ASoC normally links
the card to each component. The paired Qualcomm WCD drivers explicitly
order RX and TX. SDCA function devices retain parent-child ordering.
[7, 8]

CS35L56 protects its once-per-suspend firmware delay with a mutex.
It asserts shared RESET in late suspend and releases it in early
resume. The PM phase barriers separate both operations from every
amp's normal register access. [9, 10]

No SoundWire device was available locally. The TAS2783 result comes
from the code and a timing model. Actual amp initialization times and
the Intel early-SYNCGO case remain unverified on hardware.

Source references (paths relative to the kernel tree)

[1] drivers/soundwire/slave.c:91
[2] drivers/soundwire/bus.c:1951, 2014, 2023
[3] sound/soc/intel/common/soc-acpi-intel-mtl-match.c:1077
[4] sound/soc/codecs/tas2783-sdw.c:43, 46, 1137, 1206
[5] drivers/soundwire/intel_bus_common.c:25
[6] Intel Core Processors (Series 3) I/O Registers, document 917383,
     SoundWire Link Synchronization (SNDWLSYNC), offset D9C
[7] sound/soc/soc-core.c:1814
[8] sound/soc/codecs/wcd937x.c:2792
[9] sound/soc/codecs/cs35l56-sdw.c:413
[10] sound/soc/codecs/cs35l56.c:1715, 1785

