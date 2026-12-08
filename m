Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.152.168
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796737717;
	b=XRex9jvWa5sw0mW/8gFewTN2bNUi7umMVzsIbir6DvmhSgRozVekxK1Rgq3MsAH1unuT
	 JyTQioDIY4P/sHS1d55PURf5fVCnczGU5n931t28+XQCt0WR+vnv6rqLvL0J/9eubLYJc
	 APDo9B6AQ2MgeKqBQmNb/xhvNxIZX7NX6CedLi12rXfYpMjuBm1OaFzVq9Gx9QngJI+/w
	 HA9Pn2q3E2Rm0oy7SAz5zLubU1CBjaf9pZWlu3OnVQwgy9r4xkQ5e52tjWpl94cc2xcd+
	 WpDpbTgb71+GYWsxOwff3g9nsnGvD0x2TIEawhsAAuR62kERu1zGY4uAtBDUU6UVc2w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796737717;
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
	bh=O6d0Rw5yv5C/tSWa+ZIkhtndlBTVyfyG5Fe+9IKfvgY=;
	b=Lez47fQ2IpM1jLKUMBHIVUqFdT9gZjF+PO8u4FkazhyIppFuewy3sF7w5kjszOPMIm34
	 Cb0Xx4tpaqsR4wgxbIcOvK5FPZnuQykn9kRS/WIf2n5VnQUKEbxNVEZL4lwBVc87irQ4d
	 Cbm11EccaApBeFTJaOGBZjCE1jR/KDKLMp7mV6nVBtyfU9NTtkuqVjUcmpd+Rzm+LqvEa
	 yHPGx8adn6Yt9EQ6SullOqPVgqQiORmNEv6M/p3an3+DYCbVCQfcKW1VnooNAqZrbr0mU
	 bGE5bJFuMGEgyrTlUVsP+sMkasYG8Nc6tnhjTVsSet1UxnRik/mtDz+nsuQA+AS1bUA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=opensource.cirrus.com;
	spf=pass smtp.mailfrom=opensource.cirrus.com;
	dkim=pass header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=HD5Mcck5;
	dkim=pass header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=GiLplIB2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.152.168
Received: from mx0b-001ae601.pphosted.com (mx0b-001ae601.pphosted.com [67.231.152.168])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39F66606A31D;
	Tue,  8 Dec 2026 13:48:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39F66606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=HD5Mcck5;
	dkim=pass (1024-bit key) header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=GiLplIB2
Received: from pps.filterd (m0077474.ppops.net [127.0.0.1])
	by mx0b-001ae601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8Di9lN2846535;
	Tue, 8 Dec 2026 07:48:24 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cirrus.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=PODMain02222019; bh=O6d0Rw5yv5C/tSWa+Z
	IkhtndlBTVyfyG5Fe+9IKfvgY=; b=HD5Mcck5Ot+oUxD5czG99dEhv6KLJLfByU
	fWTGGgkUF4Odc7ffi5cNc+4U0phnnz/likdkWHUe+jlCrPwKNRmlb0TI7KkjLM/x
	DlbBKXZZMf6A4nzxM2PIko6AlPQamg4Wp3WgpJCmbKgVHR4Otn1aQKjsyTZrqm4O
	V2YXI1y2EpAQdKQ4063xamqQ8hIRRDLca447tKPUogMde+IZIOiza7Hv3b3SgIUc
	t6O1/nWpcwwg3TvTb/2gmmggo3QoosuApaq3y/TzKjmN1kUhMW4qh93wjdr4Jtzj
	55YaYY4M0HVEuOP4lcGzfHVN/RmDUhlwHo0s1W/9JeY6wYZQ4Guw==
Received: from ch5pr02cu005.outbound.protection.outlook.com (mail-northcentralusazon11022104.outbound.protection.outlook.com [40.107.200.104])
	by mx0b-001ae601.pphosted.com (PPS) with ESMTPS id 4jcfx1vdc3-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 07:48:24 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=bWUzkyux4gC6kJsFkXmkMXcA3W18YdESZR6QDVEVdsWGmP8zcPTYUljaKRVMVVEcrSKUb5xU2uqA36jUEjx6nKx3F2v30W5EQDiUMPLvoO2yZyz0wzg4Q5buDzvgYQVzuO6f2JSei4pvFXd/fJAF2wtAYrsSAw3nCIjfg+AdESvJ2/7rfU/n52/KFjmQZGzNFYBRWpyA6EcMYKQzscAhsBw+dDe0h7jQgF+l6pDUF/1IteyJ+CtBx4PnjWE45oV6QigHNcZjn4vnEwFvt7Vwlyu3VI7PXABSSdDhyfDuSI722ESVagPstriiox+XB+8JgdqI0tM5442i2sonjnkhYw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=O6d0Rw5yv5C/tSWa+ZIkhtndlBTVyfyG5Fe+9IKfvgY=;
 b=oQsACXXlCvKB3S23gjxMoSB+hF0BS26EdpKWVm28hGkCRidICLfKa6X3/fMK8jqlblSP2/4TVcuNDpH75qgvVAvTI3P3flm1biyQbv6H/K0K5z8dH7O8P3WXiQsLLgKFdIcCH1cRcJTgolaxPMKOcb/ysi580pFGOQ2rOO3psRyylyGEGbE9GAdSiLqfyfwF0T9pjoQtKZAT0BMBUdm1WQ1aCiYoG/MWqm6OZAVfVI1AuewsfiL2IjZGKnx2MeMR8E/dU/4OTzYWCpa2oytWMPXRQU8VCrWwFGYpWrA1WIkE09Zeh1SbRYjnG1WQwAzK67b7o7RGIu3wF+U2vNRNWg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=softfail (sender ip
 is 84.19.233.75) smtp.rcpttodomain=cirrus.com
 smtp.mailfrom=opensource.cirrus.com; dmarc=fail (p=reject sp=reject pct=100)
 action=oreject header.from=opensource.cirrus.com; dkim=none (message not
 signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=cirrus4.onmicrosoft.com; s=selector2-cirrus4-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=O6d0Rw5yv5C/tSWa+ZIkhtndlBTVyfyG5Fe+9IKfvgY=;
 b=GiLplIB2vEfGn0gIsP5he4QWxchtfSIAQDTg4JBh6fWePWf+rVNr2KdUwIQvKi08V6C+/cyTKYBMHozYNM/D2Ca03129fs8HgStGA3wPeY1nX0RBlHjnjbZhwUkzXDOEbHUbmx5r7oGnxszdoszIC562BtQqhkxGxV1sYr4RDfc=
Received: from MW4PR04CA0209.namprd04.prod.outlook.com (2603:10b6:303:86::34)
 by DS2PR19MB9673.namprd19.prod.outlook.com (2603:10b6:8:2d3::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 13:48:20 +0000
Received: from MWH0EPF000DD311.namprd05.prod.outlook.com
 (2603:10b6:303:86:cafe::8c) by MW4PR04CA0209.outlook.office365.com
 (2603:10b6:303:86::34) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Tue, 8
 Dec 2026 13:48:20 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=softfail (sender
 IP is 84.19.233.75) smtp.mailfrom=opensource.cirrus.com; dkim=none (message
 not signed) header.d=none;dmarc=fail action=oreject
 header.from=opensource.cirrus.com;
Received-SPF: SoftFail (protection.outlook.com: domain of transitioning
 opensource.cirrus.com discourages use of 84.19.233.75 as permitted sender)
Received: from edirelay1.ad.cirrus.com (84.19.233.75) by
 MWH0EPF000DD311.mail.protection.outlook.com (10.167.249.9) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6
 via Frontend Transport; Tue, 8 Dec 2026 13:48:18 +0000
Received: from ediswmail9.ad.cirrus.com (ediswmail9.ad.cirrus.com [198.61.86.93])
	by edirelay1.ad.cirrus.com (Postfix) with ESMTPS id 96053406543;
	Tue,  8 Dec 2026 13:48:16 +0000 (UTC)
Received: from opensource.cirrus.com (ediswmail9.ad.cirrus.com [198.61.86.93])
	by ediswmail9.ad.cirrus.com (Postfix) with ESMTPSA id 751D7820273;
	Tue,  8 Dec 2026 13:48:16 +0000 (UTC)
Date: Tue, 8 Dec 2026 13:48:15 +0000
From: Charles Keepax <ckeepax@opensource.cirrus.com>
To: Wong Steve <shyckless@gmail.com>
Cc: broonie@kernel.org, lgirdwood@gmail.com, hansg@kernel.org,
        patches@opensource.cirrus.com, perex@perex.cz, tiwai@suse.com,
        cezary.rojewski@intel.com, liam.r.girdwood@linux.intel.com,
        peter.ujfalusi@linux.intel.com, yung-chuan.liao@linux.intel.com,
        kai.vehmanen@linux.intel.com, pierre-louis.bossart@linux.dev,
        linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 4/5] ASoC: arizona-jack: Put the micd-pol GPIO only
 after the component is gone
Message-ID: <axgKn8KbdG+F4oce@opensource.cirrus.com>
References: <20261208111622.1453-1-shyckless@gmail.com>
 <20261208111622.1453-5-shyckless@gmail.com>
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
In-Reply-To: <20261208111622.1453-5-shyckless@gmail.com>
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MWH0EPF000DD311:EE_|DS2PR19MB9673:EE_
X-MS-Office365-Filtering-Correlation-Id: 9c3a428f-737f-4c08-efc6-08df5531eaba
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|7416014|82310400026|376014|61400799027|36860700016|4143699003|11063799006|5023799004|261009223027099003|261021121427099003|22082099003|16102099003|18002099003|261102123227099003|261026121527099003|261022075727099003|261026140227099003|261028144727099003|261022105027099003|56012099006|10067099003;
X-Microsoft-Antispam-Message-Info:
	WrD2AKIUFyMD3rlohHiAlIAOoMAuKhBgp8BIx32aBN/1XfGXD163DdFs2rypjXVAJ4Cfkk2jQIfzg8Dmf64PVkr71FBE/1v1pmbrT08xxZboBwaO6gW9gdvB0g5Eez4xLeYo8nwPhCwH6nwGrHULwgfiwc3yFrdkmeX8ID22PKLthujsiSYEzLoarMT3Ojf9X8IhLP4uSAfCWS30i7DcIIpillLy8zX/PU5YnDqBdfEdp8zVpVHgIKq7T8WrgaWLIoGdF7FdPQdSHP9VKKjTfVNoBPJnhpPoH2BOe+KX8V2UwlyW6H//PDYPJRAhSKMQ5iK39Mtd2DuIVFb02Z1fhp9p5dpKXzct+VNkG/ZbWmZaEvGWavE+Qitn0sOxmp9GfjJ4c3aYBvmieqe3O5RxgLUkegaMJBRtRkGAPVPLSN0vr4ce7gAfQYNuQHajLkutP5teQtHhI93zCsbQ78n+JAxzOBHmqNT8u7l7TSzgzKgT1UmVlaCIfA2BS/KanPJ77q2x6PeokaF7QONNsR8QBArociTg8Nw4JSb6upzqL/PF/jND6GMpOfuEgHOJF9P6HInpcitomGpboMV8DAuHsaKrGBl/IiHCIuHR1SKV7BXnFO0mV1cLnL7/VqWIrTjEh9qYJxvY7R8bZkTmxdJ8upTnNdHkV2MASsoR4QeEV/S4tXSDcXvHOBLFN8X3LfsfX2ElOjfnbqsVixStq3Fu1A==
X-Forefront-Antispam-Report:
	CIP:84.19.233.75;CTRY:GB;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:edirelay1.ad.cirrus.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(23010399003)(7416014)(82310400026)(376014)(61400799027)(36860700016)(4143699003)(11063799006)(5023799004)(261009223027099003)(261021121427099003)(22082099003)(16102099003)(18002099003)(261102123227099003)(261026121527099003)(261022075727099003)(261026140227099003)(261028144727099003)(261022105027099003)(56012099006)(10067099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	Ak5LzH+ScA9SbfAeO47v3Th3cP7kAvb1ACXsqSF40ApmneZ7tjHu5wMkRqRH3spi3NcF/F4Z+rrwtX1PqAoWYN174rd6dFLn9GoFuDpcA68WQ9JZmH9ICbo6UFBZ7UAzn4GmqKyIJ0uLkquyDUkQStH2J6aBn8KXipT98MkNLnPHfhKMacmB2zUGxOwvyl2zcS/j7fkTOuyWsFt4iftDtO2xHko5m98bmWPy7EwgxByga5bHGn9n4l5a4+MJtY4M7YYopHdYpRdVx1v/aNSziCyFNJtntwspR7v26SGS/uXYEfelmHs1ylCiPrt+1mGHoNVdTk/2miPc1qD6pCzDbuYt1O5V501hIIs0f7yZLa6SZPpl7K1NZUMCRZUieEDGwcq99uvovDHES+cLw+r+jpTUOCTcnILX/U64HVdk15CJJzz3jgzmZdB3dejXY+HD
X-Exchange-RoutingPolicyChecked:
	k6HAyfLi0iWYrrMMYasKIeBAPGBaoVB4eq/RZynGNP5h1aQWEKSyXzPlHyyXP54R5Rx9joLzJ9met8EXuSNeYWzrkJI1PJfMcJZNbUZR3bwy76O5ImUhKWBlPjOSbPU+6XQB7lEiN6f5jnfQSZHenZlrxy2xf+PxY1uO9wQIvK9hK75UnWYQdv3a1mvZSC/T6ulzB3ZBUnHzlf9dYXw4eQbtW8cURcY3cT4ReuKbDExG5qkQJT3WqX7s4Q9t3JAr9YdZzjIWvYL/o7AOEWqD+oJ4h2/wrnvDdocl/LOWFbhUS5OPVqHHFkdDlHEsL0VxCx1vAnMNfCGd/Uw2ylD1Yw==
X-OriginatorOrg: opensource.cirrus.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 13:48:18.6497
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 9c3a428f-737f-4c08-efc6-08df5531eaba
X-MS-Exchange-CrossTenant-Id: bec09025-e5bc-40d1-a355-8e955c307de8
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=bec09025-e5bc-40d1-a355-8e955c307de8;Ip=[84.19.233.75];Helo=[edirelay1.ad.cirrus.com]
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TreatMessagesAsInternal-MWH0EPF000DD311.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS2PR19MB9673
X-Proofpoint-GUID: C4XQ-8McTwIVKe0WgEeQezUCS0yxd0LA
X-Proofpoint-ORIG-GUID: C4XQ-8McTwIVKe0WgEeQezUCS0yxd0LA
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA0NyBTYWx0ZWRfX5X9rtz18LBll
 1Wpax7bS+mDEavhkkDNU2xZjL7IOrC6E1m4Rq7N5hHHNUGYb+WcmNqn2V0KZsB7DxgTlEwR6q51
 k0mQrwTjTFO3S9TqsTVdiwG0pW9HTZI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA0NyBTYWx0ZWRfX4kv7NxFfctxv
 +LLTLsvCNEX9AIuhr7AiDLOTEG0bPSdfYtb63n4gSk8sPjFTUKKixexLsQYlVbL/G1F2Qoxgzuv
 vlxPtr+HhrVpyBSqu3J69W2vLN9dkSAYv84SvfYZW5S0e40HvD4qxf4Eqmt6wvou5CWfn58NZ+u
 HWTrqZJXNI0Zcp5a+zLiUFJBnc2BapfNCJf1Cc9c39AjzGsENLG6d2GET5E8u83895okfpuLPBV
 ihYAJwVtiZctiushFRHCjL7CCbocsbRKgRfLyLTEidRyBo3k95KVLVnH5buEZXeFzpOum43Zwgq
 7lPBOKqnUPYy5k5o7JFCgwMEIfgqOWPtM9/xV8B6iQ6tE8bb5fM56KXdan/TkncMyMv+741R+p0
 OCRbTnYdawlWxuHawiNaLI9ULybPWcS8A+Cf60bPC9Ya511bppyRzPZYJpxQ76BVRgIDB+2D1HE
 +53vb8Nfkrrky4xnahQ==
X-Authority-Analysis: v=2.4 cv=CeCdd7rl c=1 sm=1 tr=0 ts=6b180aa8 cx=c_pps
 a=Yy30xeOXBChOadhm8XbUsQ==:117 a=h1hSm8JtM9GN1ddwPAif2w==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=_cs5VyESnjCv-jPQ:21 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=RWc_ulEos4gA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=iX4cTi3TZMoOKdANLEfx:22 a=KfkQE9S9VqCBgivYGm0O:22
 a=VwQbUJbxAAAA:8 a=w1d2syhTAAAA:8 a=gjdcnbkDpVk9aII-PDYA:9 a=CjuIK1q_8ugA:10
X-Proofpoint-Spam-Reason: safe

On Tue, Dec 08, 2026 at 07:16:21PM +0800, Wong Steve wrote:
> From: Suyuan Wang <stevewong@hust.edu.cn>
> 
> The wm5102, wm5110, wm8997 and wm8998 codec drivers register their
> component with devm, but put the micd-pol GPIO in their platform remove
> callback through arizona_jack_codec_dev_remove(). On codec unbind the
> remove callback runs first, and the component is only unregistered
> afterwards by devres. Unregistering the component unbinds the card,
> which is where the machine driver disables jack detection again. Until
> then the jack interrupts and works are still active, and
> arizona_extcon_set_mode() can use the GPIO that was already put.
> 
> Put the GPIO through a devres action on the codec device instead,
> registered in arizona_jack_codec_dev_probe(). That runs before the
> component is registered, so devres puts the GPIO after the component is
> gone. arizona_jack_codec_dev_remove() has nothing left to do, so remove
> it.
> 
> Sashiko pointed this out while reviewing v1.
> 
> Fixes: ffcc84b9e814 ("ASoC: arizona-jack: convert into a helper library for codec drivers")
> Cc: stable@vger.kernel.org
> Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
> Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
> Signed-off-by: Suyuan Wang <stevewong@hust.edu.cn>
> ---

Reviewed-by: Charles Keepax <ckeepax@opensource.cirrus.com>

Thanks,
Charles
