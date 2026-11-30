Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.149.25
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796037646;
	b=iwHhCjIG5l8lFn300h8ZSwn1/83V7FHycS5ZMjW3Th0wpaoRlDpxEUqUOpzBRX7REV2n
	 XaxdANMXdUPQsp/UnqZXHc9cSNRTbt2CovsejwaTaQKEoTzl1+jxV3q00/pop83JXrIdi
	 7UIxsMNvv3Fc9FAd1vY9+kBGEd6opd61D8AJZsJ8dLKO2ilzLEndMMHeXHy50uLIdfZcv
	 bKCHWdSBDkId+cRCs1xcMK5Hhz63or+rkhmG6Kfs6xSrvl3SmGVYjplZBkptbzPnRZpAm
	 OljsYJ4eoRhRyoVG2DgXi/7LmaooqBNfKh9fe94/i1ukFHdvBDNu4gPwzyuvUQxZ0KQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796037646;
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
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Reason;
	bh=ypzbE2LKHVYdynjXp5NYXnvHHvYmksR8GQnB2yp/gyc=;
	b=UwLpd7IQKDGcU23fModyFuuQ9+s3p6kfUB+b4Yn1U4cFMYLFoMnRFFvcwIs/2xATXE5A
	 iP5ehsmcQJD6LeTfbWzVQf6RioI52jjLkX8ZxhBD6V3MM30X8t3sC8Uey0XBEcT+qkrco
	 Cqx0izrcS+x/rIKPGz5Txn0Lg2j5aaJYzkcoMRsBtfXQ17nAu+V/NKo5usNGX+FSxktcN
	 LINAQ10WqyYHycjXkTLCiFF3ZwfmJfDNEW2aFjgGqrZC80y+c7dbRRm0LSB/bpvRnvd2l
	 fYGPRsRzbqTY3yBknZ+H+AUdIA7f9YU7Wwa7ZrNL+YvxwSqWjdzfwEq7atghNHcxGZQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=opensource.cirrus.com;
	spf=pass smtp.mailfrom=opensource.cirrus.com;
	dkim=pass header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b="Xl3q7YC/";
	dkim=pass header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=efuRQWux;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.149.25
Received: from mx0b-001ae601.pphosted.com (mx0a-001ae601.pphosted.com [67.231.149.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 793CD606A31C;
	Mon, 30 Nov 2026 11:20:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 793CD606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=Xl3q7YC/;
	dkim=pass (1024-bit key) header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=efuRQWux
Received: from pps.filterd (m0077473.ppops.net [127.0.0.1])
	by mx0a-001ae601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUBFfuV722034;
	Mon, 30 Nov 2026 05:20:33 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cirrus.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=PODMain02222019; bh=ypzbE2LKHVYdynjXp5
	NYXnvHHvYmksR8GQnB2yp/gyc=; b=Xl3q7YC/yJjEjKpHXfFbQwjmRLaQLquecp
	/vSs7eFVvkg7NCjIqXbwsQNOEqrJF4WRo/sD9o506JwZ28Qj6BdwI//tQYpuVnvz
	sDjHXg7JBhUZatLghh3wySMSRt0baNAPY7GuHOqIz3U2Ud0askCtxQ6ZPFO0gt63
	UK52O8TeASQA5ORI0HVDn5LwFlqD5xqwvHLy5ROz6yDHKtjNolXCBL6CdZKzE3mL
	nifsr45PuFcKShk+hwrK4da3t787ar22NJFFhInn2mFG7Rzza/ooRN8Jd6/hj5d4
	e/+CIDCZpF1F5jpnhdYgwjx7nawX5lbVTLRvmGzCV/++ZLVf/sYg==
Received: from dm5pr21cu001.outbound.protection.outlook.com (mail-centralusazon11021088.outbound.protection.outlook.com [52.101.62.88])
	by mx0a-001ae601.pphosted.com (PPS) with ESMTPS id 4j7w8csykr-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 30 Nov 2026 05:20:32 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DaFYs3lvSleQ2/eY6SSlechSeLabmeUVdP4SSR2cO0pMUMiLBz/lAH6JMBGzKnm9VEpkm+SqDcI3tuwCOVqhGCg3+uX9GTfgAKGlx/pLTHH8dxdYdG2dh/qRulLhojyYHv3wCTxox0C+hQW3ENSAJB6vP6m//9I37CMKorQbdRDLfBL1zFPH21ao2ZM/v4WlVJY7cI2Xlj0+u/tqSRWnF4OiStsbTM10DalHHNydwZtGKVcw5Ru3OrK7KqaC4XpMbX4rc8b3yjwsY8rgB3jWvLi3vH1u6wD+cIiezgeuSm238I6LpjYNvdC2s7x6lYEyedIOAbRwHlSSxWXyxQun1A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ypzbE2LKHVYdynjXp5NYXnvHHvYmksR8GQnB2yp/gyc=;
 b=Y5NvodqgjyZw4yzk7Z2QacCDw1wtLqYbAcrDF3hSaVpJNW9Lovm/qTX5cT1//XO6bIB0ElojKEWaelvoTs5dtwqpkWMHknFLdQYLaId3UI4seOR2zmoVk0E5f9D8cE2ItrYvIHLRnbNdUp2Q2/D6RmNZp22cD012QmdzY5rBJXfPjSFJp0mQ1pUpmhALpkwRVLXce/XUkz4Zuh07DCfD6M4wiy9fbAtAOHKBFkG9u4dEob9YbHW9jodLZq06Nqj3nm6A5i+hn7V8VKevuhCgP43t8aBTSu2sonthgP3knhOftEqi7wzLot15zAz2aOZI0XSUZOnX65puoPdUl+ZHsQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=softfail (sender ip
 is 84.19.233.75) smtp.rcpttodomain=cirrus.com
 smtp.mailfrom=opensource.cirrus.com; dmarc=fail (p=reject sp=reject pct=100)
 action=oreject header.from=opensource.cirrus.com; dkim=none (message not
 signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=cirrus4.onmicrosoft.com; s=selector2-cirrus4-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ypzbE2LKHVYdynjXp5NYXnvHHvYmksR8GQnB2yp/gyc=;
 b=efuRQWuxs4dpov6103a+f8Wo4BT2vVbpuR7MLUVFug5IVspcTmNxxOGo1ahhQT0nrQ+NV5DkrhZSvXgS6hvPcMLduAOSGSQsHPTLu13MjtKDYpXJi/ZG2zJCF+CdMZgghxY3ACdrdDnXR6IxNeYE/67NEqpz6RuXQjGMoWUT2do=
Received: from CH5P220CA0006.NAMP220.PROD.OUTLOOK.COM (2603:10b6:610:1ef::29)
 by CH9PR19MB9419.namprd19.prod.outlook.com (2603:10b6:610:2da::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 11:18:41 +0000
Received: from CH2PEPF000166C5.namprd04.prod.outlook.com
 (2603:10b6:610:1ef:cafe::6f) by CH5P220CA0006.outlook.office365.com
 (2603:10b6:610:1ef::29) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.639.12 via Frontend Transport; Mon,
 30 Nov 2026 11:18:41 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=softfail (sender
 IP is 84.19.233.75) smtp.mailfrom=opensource.cirrus.com; dkim=none (message
 not signed) header.d=none;dmarc=fail action=oreject
 header.from=opensource.cirrus.com;
Received-SPF: SoftFail (protection.outlook.com: domain of transitioning
 opensource.cirrus.com discourages use of 84.19.233.75 as permitted sender)
Received: from edirelay1.ad.cirrus.com (84.19.233.75) by
 CH2PEPF000166C5.mail.protection.outlook.com (10.167.244.235) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.5
 via Frontend Transport; Mon, 30 Nov 2026 11:18:41 +0000
Received: from ediswmail9.ad.cirrus.com (ediswmail9.ad.cirrus.com [198.61.86.93])
	by edirelay1.ad.cirrus.com (Postfix) with ESMTPS id B6F57406540;
	Mon, 30 Nov 2026 11:18:39 +0000 (UTC)
Received: from opensource.cirrus.com (ediswmail9.ad.cirrus.com [198.61.86.93])
	by ediswmail9.ad.cirrus.com (Postfix) with ESMTPSA id 9B03482024C;
	Mon, 30 Nov 2026 11:18:39 +0000 (UTC)
Date: Mon, 30 Nov 2026 11:18:38 +0000
From: Charles Keepax <ckeepax@opensource.cirrus.com>
To: Laurentiu Mihalcea <laurentiumihalcea111@gmail.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Sebastian Krzyszkowiak <sebastian.krzyszkowiak@puri.sm>,
        elena.popa@nxp.com, cosmin.stoica@nxp.com,
        patches@opensource.cirrus.com, linux-sound@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/3] ASoC: wm8962: implement GPIO .get callback
Message-ID: <aw1bjp6Dx90N8Zk7@opensource.cirrus.com>
References: <20261127170039.663-1-laurentiumihalcea111@gmail.com>
 <20261127170039.663-2-laurentiumihalcea111@gmail.com>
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
In-Reply-To: <20261127170039.663-2-laurentiumihalcea111@gmail.com>
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH2PEPF000166C5:EE_|CH9PR19MB9419:EE_
X-MS-Office365-Filtering-Correlation-Id: 836c5efb-8476-4773-4d3d-08df4ed3b054
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|61400799027|36860700016|23010399003|82310400026|376014|10067099003|56012099006|261028144727099003|261026140227099003|261022105027099003|22082099003|16102099003|18002099003|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info:
	G1ZGSqwvSm2+Db9u2gchKzdQHknKOLnP2jwoVPruKpyrcwwnBmLsC6zdTwn/1ePy/8KehXsb+f5Meo6kljaTAWI5tKBK10i5C8ENEGEI3fIY0yfhHR0RyFCW4qCmWMTkgaMrQXJ7NxMrCZj+eB2ZjHC2jydHCY8fs7tQdVsvUdvh0uy/nc1jcKQN8moYUotTl7i2xG68+7CPCKMcBU1z6Q9xotQZmHXPjuTxveLCFdp47/A/hgL9Eecg/lZFjlm+bYwVvlcPwRj0FqsvIt8DbCuGlTEBHPTfnbfNhpStX7m1IYEXTgfg2ceBpQ3FXlz9mlojE68cOaOzV2BVavLHnVXHFbeLZLIfC5Ccwwd6QhSAOYGzzHXcMAn4qJwPKiEixmOVeT7URkVLxXtN15cfhJnWMIYLa4tLlQ/Trzy8wd2WsIB5Y+jNxKJawLROT0YBVG7HUii1fF6MPUPYKDPEvWFE7bc6tTR73tpBV9cDBZOz7qUoPJCjybxx6AdJjLI5dbzzo2OiNP7ugsBB+hJMV5XayAAyUAIqR+hCdiycqB8fB8AxqcaeYjsRocwuQdjln2hZi3Em/hW8uNUP0Lx78ZoTyFjyxSzaEpsJPNm09zH9eJdaU1rn17ygTaOi27O57nj+LUxXx3BeENjaZnEU2gdfuX4xJJ6NUfYwbIvyiXuOIS3Y0kUgZipY7XnaAKJz
X-Forefront-Antispam-Report:
	CIP:84.19.233.75;CTRY:GB;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:edirelay1.ad.cirrus.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(61400799027)(36860700016)(23010399003)(82310400026)(376014)(10067099003)(56012099006)(261028144727099003)(261026140227099003)(261022105027099003)(22082099003)(16102099003)(18002099003)(4143699003)(11063799006);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	4hM4DbT6WNvWwrrrYmuo82tBD1azEx6P2yVZcnOZsiA6DfmyXP5R75tJUA49PJzlYczRtjbBvuZxYkbp7kjhUc2yoeffMquRCd0S9yqgYU3CGzW0KKKntnpBkkM593njIN4OXxRk3oUT0Xv6uRgE1ol+oW5PnwHz3QRv4Q/DWx1k2G8u3Zu7sEcLlKI3UADuADMkdqxkIzFAYbDDgcR12B9eon1RTq+q97D42pV2xlvCq/kl9wboRq6vtMggIhosWD1aX8JH50dJku9V3CUht0kAh/t18DvH3c8OUtyye8kaxR8J5/kAQd5130Jw42CXeLMo6TmcImwYGmA+pFgvwQ7w/bjfUAxGPtTQtuOYxQdyYkw9r/uuLec9go7VEntgSFu3KlNJGGnOHrq6sX+k74PxVNoPzgWfGjc/tXNnYTkqKkbcuqwcjr0UD32UybHr
X-Exchange-RoutingPolicyChecked:
	kWWZLPUPMT4ssaoEIUkbM7PakcQwQ3/J81DKYSZMEMKtT9cPM7M9DmkYEOe2oKBpPHjnsqdqsXgxdvWBWgOmM/EbxpuWbW3e+K9wlDlC8C67LRGYSv6bE8mxvFF5zqBDzLyP604prSnlXc/pR+Z1h5npm4doGbFltf07gJZt2YQ128WVTM/TuopyiR4SLZFewunmMr6uaEhVeydUrEgr87GZbYBDdqOuGV42/TY4j9zyjxLoWzwjmVZkOasJuBfFP68p0k+6kyQkNEebx3aaXs+DCOfiwGrnQB0VRMbEwOC1r2ZxwoNsHsJDTna6Y89Bbiuh+9V81VTm31P6jACw0A==
X-OriginatorOrg: opensource.cirrus.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 11:18:41.0910
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 836c5efb-8476-4773-4d3d-08df4ed3b054
X-MS-Exchange-CrossTenant-Id: bec09025-e5bc-40d1-a355-8e955c307de8
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=bec09025-e5bc-40d1-a355-8e955c307de8;Ip=[84.19.233.75];Helo=[edirelay1.ad.cirrus.com]
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TreatMessagesAsInternal-CH2PEPF000166C5.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH9PR19MB9419
X-Proofpoint-ORIG-GUID: ToK0sIWvMwnJ62e0FsZRxA8ujzj0P7vH
X-Authority-Analysis: v=2.4 cv=HtvjiETS c=1 sm=1 tr=0 ts=6b0d5c00 cx=c_pps
 a=cooaqHSabeYmkmrBM5QRww==:117 a=h1hSm8JtM9GN1ddwPAif2w==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=kj9zAlcOel0A:10 a=zJRp6_cAMcgA:10 a=s63m1ICgrNkA:10 a=RWc_ulEos4gA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=iX4cTi3TZMoOKdANLEfx:22 a=Dj2-6B8FqX4mGL0U3gbX:22
 a=vz_jEuxqB0Ge5ewna1gA:9 a=CjuIK1q_8ugA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA0NCBTYWx0ZWRfX3sKAt751TAtv
 Wh8lRghJA+LjHpdF2xUmE11dqhxsM3WVOiU1zPgWIXTAskD9+cyq4hxCvTbDK6esoqoJzWHfGrV
 JvIngZVERbBnIaIFPb896SuXJJJul6E=
X-Proofpoint-GUID: ToK0sIWvMwnJ62e0FsZRxA8ujzj0P7vH
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA0NCBTYWx0ZWRfX4YFlqSKC1P9P
 phvsYNlmVQr8AcHsqukU4e+9SK2O+rFfI4lVLRrIkLWnNoFoAn8NO4d0h3NflCcGtwUA+7xz1DN
 4tGvb+Q1nQMAEN1RjV2vtt1lm/nAqWqy9vK9QZucFgi/giAETzkjHmb6MdxSGtbJe40Sfl3yMwk
 o2klc2AEByjg8WQlxJsTqOIglh6EKGFwrCD/IYSi/edoxLIe8O1ZD+K7Md4hpRyD1RaDLSFJuRH
 F+5S2NoY4ieUaY3IrhrOCXweClk5cp9lUbw7k0mlw3EXe8CqqEd3a5xyYltLMBtmK/ijte2d+6U
 WAOl5Bxu2qEhYPMBH8GbCOn9zztyXzsqqO4nX72vdu6J1bUu2Y3JPHSS0GJX1psvbBVPdrxqeZY
 YpTHLaB2qvgkGGQf/NcxeZ7G+zaN+tSYVg9wIAwbYmcCviFnVMPtv8ryjTj18nZyOyWu+PqGdOr
 3Lu5rttWNdlu51HUp2w==
X-Proofpoint-Spam-Reason: safe

On Fri, Nov 27, 2026 at 07:00:37PM +0200, Laurentiu Mihalcea wrote:
> +	/*
> +	 * only GPIO5/GPIO6 can be used as inputs! Note the difference between the GPIO
> +	 * index and the register offset.
> +	 */
> +	if (offset != 4 && offset != 5) {
> +		dev_err(component->dev, "Only GPIO5/GPIO6 can be used as inputs!\n");
> +		return -EINVAL;
> +	}

I feel like it would be better to add a direction_input callback
and fail there for the other GPIOs. Better to not allow setting
the GPIO to an input than to error out whilst reading it.

Otherwise, I think this looks ok to me.

Thanks,
Charles
