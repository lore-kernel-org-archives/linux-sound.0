Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.152.168
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796821279;
	b=MDa8CDycckws/ypEXKrikPAyUt2VP/6l55GILhOEOBMGpY1P3AR85KZfXLB+zN17PVNP
	 2AYvr2EC+bf+1pFFsXZQ8YTLpsoIKXrD5g9QC7CnAppdXpPBC7JXDQilXXdQbx4RgCuEd
	 f/2gm9/JSilNHL5xYugcD3h/h8M7BIcYP/M6dA3obK6Sw9j8/7R7DQkEf1AR+4e0xA/+f
	 3YFvHXzJNj5A2+xYFEQTvfoiyTwVy3DVkP5BpZqgAQMZhA2hbBvgYQi6GIXZ/NMxLw0RX
	 DwIaKYO3mfF+cqAJQ6Cz0S+b417bZrFezAYuUAg1+6Vh9guUcDRJ8Z3emLmDEu8gDTA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796821279;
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
	bh=BNOsfKp1BSIzjlMwqv4coZoJv+sf0efb9wJl3ntZCRA=;
	b=Ncvskf56VtA9zKhI64c5yBUM40hVGOPIRrWmv84n7PiFrB43RfFjOsxQO/nGH681z8ev
	 hae6beisG8NcSczaZ6ka+InEWOyy2HY41sBquzOHBWycEQBdAZD5gtXAmI+aouWQ9TVpd
	 xJbRd6k03TUiXz1racATBfEQ74rXO4t0cb4i6Q2OIjOa6+S5n9Yjz+BLHEEudQ5oxi0FJ
	 AZ5uIxcXJXErVvHEpgB5NSiuc15hYZXS4x0O5mBd+Y5Bh1lkUUYm67kiW2kstJeBwgvfx
	 5um3zlXHkWM4Em/cEG0Tbc8bl4vrOGesDi5E6SNAHQPPPoKKtvJXT5Hvm5Mavof1viA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=opensource.cirrus.com;
	spf=pass smtp.mailfrom=opensource.cirrus.com;
	dkim=pass header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=YRi9hnk5;
	dkim=pass header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=DyueflyO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.152.168
Received: from mx0b-001ae601.pphosted.com (mx0b-001ae601.pphosted.com [67.231.152.168])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CED3606A330;
	Wed,  9 Dec 2026 13:01:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5CED3606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=YRi9hnk5;
	dkim=pass (1024-bit key) header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=DyueflyO
Received: from pps.filterd (m0077474.ppops.net [127.0.0.1])
	by mx0b-001ae601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9CU8Gx1004370;
	Wed, 9 Dec 2026 07:01:04 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cirrus.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=PODMain02222019; bh=BNOsfKp1BSIzjlMwqv
	4coZoJv+sf0efb9wJl3ntZCRA=; b=YRi9hnk5gk+7Upn0lwwZm3cyWzPkFokMPw
	4+zzJCpkkvwtlmO1dn2Ezv/YlBXKYtf5T1r45rI5jnDZlwPrl3zgzUgRH1TlAlzl
	9599tjRpynCvYVFTff5wt3+ZvNnVetr1McD3B4iMB0c92G3lbgTnm4QKkK4GTK4U
	nCwhdRLPI2dWNr1iOqCBN99TTuvX6ma2k1E95amuX8xzoQpWsE/v0CnPcNoKOCPP
	h5LAk/5zN+ngxXnq8nGMfWP/3ao7ALJen5nCxQvQUmgN95uEAm4VJZc4Nx06o6gv
	pInlzroQUHrnXjO4t6DNbZCukIWe99IzH7kPe0pcg0b7+YjVQObg==
Received: from ch5pr02cu005.outbound.protection.outlook.com (mail-northcentralusazon11022125.outbound.protection.outlook.com [40.107.200.125])
	by mx0b-001ae601.pphosted.com (PPS) with ESMTPS id 4jcfx1x5hn-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 09 Dec 2026 07:01:04 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=oDCyar/C2Sffw9fmqOumRuk1Y3DpaSpsuDfyRtthyMBgGPGnw4FlPG49gl2XI4AROvfsnLDZq2/GiyXIR+OPErC4OQHFhr3+XAGSJujrnq2DKJF/mO6j6JDZbxgD8H6Rv0z9n3vPMEDoBAt3ovJgkjgUgDp+E4IQhN9VC7/wQ/i/CEVZ6Gr+JfX9OiTipgEU3EEvl5EiDJ/ggBoQGcesgjCcz6ogtNuXLXxL1GYcrAbaHfrRvynJM3SV5CzQJXmVVcjh1kWVeyrK+ok1nroL+tSMTK7noX7bjKRGwXTo5cFqEbVsPGAbTUXdeaWIEBYPxlp9148P/F1+yp5n32ywRg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=BNOsfKp1BSIzjlMwqv4coZoJv+sf0efb9wJl3ntZCRA=;
 b=TpOyHvl/C8wPu+inyO0lawta20Bn68COI5J1DZAlcLW/7SpqzE0QCfCeLYfvqsz+08FYLctc5097DszFJsuR90w1FNkwWh6TDuQ4wTmlKK1rDOxAza/8QA03nwDa/9zMT0w6xe7B7J8pjOeugIyMa+qLZPJwzFHVDRS4x4t41isg34I1ZKxHJXfJR6zX7402TvkVWh5lq/FljgvcV9csxjkDCFc7bn55OvQiws3yy6hBOUcNOk/HazjAim3sQzIzxQuChIy/nIhkTf5CvgRWPEmwX5NQwAcrMGyTI8C2vR7BpyWJ0hUnNzGYf+O82EfjfIq+y8n6WcCBjnvrkYrCqg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=softfail (sender ip
 is 84.19.233.75) smtp.rcpttodomain=cirrus.com
 smtp.mailfrom=opensource.cirrus.com; dmarc=fail (p=reject sp=reject pct=100)
 action=oreject header.from=opensource.cirrus.com; dkim=none (message not
 signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=cirrus4.onmicrosoft.com; s=selector2-cirrus4-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=BNOsfKp1BSIzjlMwqv4coZoJv+sf0efb9wJl3ntZCRA=;
 b=DyueflyOzXw7c/DsSHA2fZ1rvHfBai8a2PofOCEh0UM7ETvfmdqnyzc2wRo2nklKGUY2USmkwWtBoOwuQKjLOhXSVTki4/LgW1WRNoof1MSyVAAKX8PMwy2IS1dqgZlYoUwH/yqJS96YQBW3ewGgHmMo8oNQ/nKLmIoaTTXTz/c=
Received: from CH0PR03CA0322.namprd03.prod.outlook.com (2603:10b6:610:118::27)
 by SJ0PR19MB4461.namprd19.prod.outlook.com (2603:10b6:a03:289::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 9 Dec 2026
 13:01:00 +0000
Received: from CH7PEPF00000019.namprd21.prod.outlook.com
 (2603:10b6:610:118:cafe::8e) by CH0PR03CA0322.outlook.office365.com
 (2603:10b6:610:118::27) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Wed, 9
 Dec 2026 13:01:00 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=softfail (sender
 IP is 84.19.233.75) smtp.mailfrom=opensource.cirrus.com; dkim=none (message
 not signed) header.d=none;dmarc=fail action=oreject
 header.from=opensource.cirrus.com;
Received-SPF: SoftFail (protection.outlook.com: domain of transitioning
 opensource.cirrus.com discourages use of 84.19.233.75 as permitted sender)
Received: from edirelay1.ad.cirrus.com (84.19.233.75) by
 CH7PEPF00000019.mail.protection.outlook.com (10.167.244.168) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.639.0
 via Frontend Transport; Wed, 9 Dec 2026 13:00:59 +0000
Received: from ediswmail9.ad.cirrus.com (ediswmail9.ad.cirrus.com [198.61.86.93])
	by edirelay1.ad.cirrus.com (Postfix) with ESMTPS id 3AB51406543;
	Wed,  9 Dec 2026 13:00:58 +0000 (UTC)
Received: from opensource.cirrus.com (ediswmail9.ad.cirrus.com [198.61.86.93])
	by ediswmail9.ad.cirrus.com (Postfix) with ESMTPSA id 2B73F820273;
	Wed,  9 Dec 2026 13:00:58 +0000 (UTC)
Date: Wed, 9 Dec 2026 13:00:57 +0000
From: Charles Keepax <ckeepax@opensource.cirrus.com>
To: shyckless@gmail.com
Cc: broonie@kernel.org, hansg@kernel.org, lgirdwood@gmail.com,
        linux-kernel@vger.kernel.org, perex@perex.cz,
        patches@opensource.cirrus.com, linux-sound@vger.kernel.org,
        peter.ujfalusi@linux.intel.com, tiwai@suse.com,
        kai.vehmanen@linux.intel.com, yung-chuan.liao@linux.intel.com,
        pierre-louis.bossart@linux.dev, cezary.rojewski@intel.com
Subject: Re: [PATCH v4 3/5] ASoC: arizona-jack: Use arizona_stop_mic() when
 disabling jack detection
Message-ID: <axlRCXdJwFmEgdsn@opensource.cirrus.com>
References: <20261209-arizona-jack-remove-v4-0-a4873503303d@gmail.com>
 <20261209-arizona-jack-remove-v4-3-a4873503303d@gmail.com>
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
In-Reply-To: <20261209-arizona-jack-remove-v4-3-a4873503303d@gmail.com>
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH7PEPF00000019:EE_|SJ0PR19MB4461:EE_
X-MS-Office365-Filtering-Correlation-Id: f1577322-5127-4166-011b-08df55f478f6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|36860700016|82310400026|61400799027|23010399003|16102099003|22082099003|18002099003|10067099003|261026121527099003|56012099006|261026140227099003|261102123227099003|261022075727099003|261021121427099003|261022105027099003|261028144727099003|261009223027099003|6133799003|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info:
	PueifSh8Q1SS+o1gSweMn/pJuJLEKCoNjaoz6ipa32M8Vr1EiBweN+dK+YZCOBNYzLYnOKi/aQeM5zu0+81I47oyzYpiXwuoDwI1ODrKSK3O0J2cxIksLvO1C8N0JObU6XOXbsnBNSFwdcC/7WJvPdF6VJWRdXatUWMshuSEZNMMuT3q+Iy0B7DvE5xBQuY4usZxC8A/HlyDz4cFnrI9HjUOh5355BbKPK/8ox4+l6Oab5XZATNTeKW4dFbnCcEa04y8ukheFtNuNXwlB2MVnl6QBv9Oua9HPQ+TA9s0/eTEKZ5w/k23VHMdfxwyyOCyoO2JeiaebAJr3nemhgCwLfr+91yAMrxck0kcCOxTPEwD6p3drgmgJKob2RIKs5vLFg1brL4vyTEcZD2iNNwkDt4GQcaCehhwn1mkLRZp9qo71WbkVxehVhR5IfKbaF+rXqNM3NmR5PJp4FMrNNQchVKmKWNPH+yuBo/Vav66FHO6xjUWOXbgBwjKrfS4FqidMDNIqAlJCYIKDw44nSBVAGVh1uqrJeeKmmJjsmVVT2SZKOEdkLSjw9FVtuiAv76OoNYtytAAzEXumAXEM16+5Fvxrqu5L5dnrmL/PgicUFT9duiwjrlF+nkhVltPeybjVBYXT6cLK/a0poHDxn+Fe1F/vUue2JT8FPEcEf4cXDw6CqFkuSkLbstjHMQwJo/uSwd20tqtLcXk9gLKdx24HQ==
X-Forefront-Antispam-Report:
	CIP:84.19.233.75;CTRY:GB;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:edirelay1.ad.cirrus.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(7416014)(36860700016)(82310400026)(61400799027)(23010399003)(16102099003)(22082099003)(18002099003)(10067099003)(261026121527099003)(56012099006)(261026140227099003)(261102123227099003)(261022075727099003)(261021121427099003)(261022105027099003)(261028144727099003)(261009223027099003)(6133799003)(4143699003)(11063799006);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	g8dXaTJvIgcKogbkfiwIbrelg5HKxkLO8lzRY6ugM95T7yLKXLebNxYfO4azFoimARC+HDHodvYXLdg3bVBStACOXzUD7rkbyBYFZ6aBI5mI5bnC7MqhnAfZxaDDABzDRpM60rZ6JnzlQp7AFWbQ9wxlvguakPWbIEm7s8ZQ4cggoQL17qF6xE2cxcnXFIxY3U9w6OBPScWtpHl/eGLAManahYxyIefuaWy1kgf54c5IlP6EM1Qy0d70MPD4s23H7A/Vh1aNbInrm2YXCmgWE+/5r7HvVzWhwVayNfBSf2JgcGJCNEoBZ9Tprbp1Kzn2ddBrKFITbnaCmPr7oFYTT8nXDJ2GnRzlHrHkPRtZ67QPfMXZ1R9IdD7zeHW+++NQy1H4kx1k4zrlJ2ubznG7tufK+HxRrvcivd5+E4ZQXlHzDPVrSwL4DfibckpIyZJz
X-Exchange-RoutingPolicyChecked:
	H4ckahXQbwg6irhzDs/Mm3rsppF/b9oQMPQvK88mt6DCrRXAr/hGTIqdZOlZAj5NOssUBFUO7XZvCHB4e6/ftSfdVCAdjSqc30+2yaSVSkUz+Oxr9C4Rv/mp55uwlgqERyRvRsJyU8n4P9u/JvmfDYAlBP0vx9hObOAMzth0I5IZka96kSWvvpsrLMrJBrsTw/nHhxhDcmdG8XPddidVibyRG5Pd08MwNUwiLRuuh9M96YZ+98JnbfcHdj1A6S184G5/P7ngm58qCmP5noYUSq5u+Y5vpOVOw4B1QUyldgpBjDBAcM62fvPjsPH796FVNrLCx2LdO4VUSu8stpuXtw==
X-OriginatorOrg: opensource.cirrus.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 13:00:59.7296
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: f1577322-5127-4166-011b-08df55f478f6
X-MS-Exchange-CrossTenant-Id: bec09025-e5bc-40d1-a355-8e955c307de8
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=bec09025-e5bc-40d1-a355-8e955c307de8;Ip=[84.19.233.75];Helo=[edirelay1.ad.cirrus.com]
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TreatMessagesAsInternal-CH7PEPF00000019.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR19MB4461
X-Proofpoint-GUID: udFsbj3FutNBrhOxygte4joGWnJHvFg3
X-Proofpoint-ORIG-GUID: udFsbj3FutNBrhOxygte4joGWnJHvFg3
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA0OCBTYWx0ZWRfX0IWwso8J4Wsy
 nP/42MVX7s2O2lnL1ZHqG13LmiiZsO5DwWsOp/7hNWe4rtCbyE86LVM6plxE6y+YlJJP+5uem9R
 l4Mf1By96NPd61ODs9VtjaH6B6ipXn8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA0OCBTYWx0ZWRfX+wLqzpvTKTuk
 5KmzJI7K1QWydXxmwI9KE5xM4BK2RZWQjFGk3MkfpPdrLQWCh9jiLL7avSZSueYoX/XniYw7m4y
 HKTtHOkv3+LNZiBgJBa1V1ZyyTafL/tzBhosN9qzBb/d9g8GG9VznLDrMh6veIcRq5aD2Q3pikl
 SipWhdui6SbaFlrXEMfPoulV4LxHkbFCapeSS7dwZDCDoBsEtV4XMelc613T1HQEQ0o6hiFCCjq
 eQVQ5+6ECb+wanqu9mV/g4yR1MzrKgoi6hdJrJbW4aasP8w2VFovXIwZKdtWjq/bhygiuyoFwiT
 46DNUvs+Ic+AboqxN+H0TBr2uYoxCnkxUtOnUkEW/Dp493mdiBLBu+lSxmC1+pgaYp5rL4QI4b9
 eG5XadO4OHhUfWgHUzZjoaayiLDg6MURMI02Gm3TARkMdlreomDG0qs8oFZV859/24jP8ADn9AL
 RYB9fpNB65LzS+Bku9Q==
X-Authority-Analysis: v=2.4 cv=CeCdd7rl c=1 sm=1 tr=0 ts=6b195110 cx=c_pps
 a=rSDpQ5I7qE382Ey34cf7KQ==:117 a=h1hSm8JtM9GN1ddwPAif2w==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10 a=RWc_ulEos4gA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=iX4cTi3TZMoOKdANLEfx:22 a=KfkQE9S9VqCBgivYGm0O:22
 a=w1d2syhTAAAA:8 a=oPNeH4Kzidw7swV6o7YA:9 a=CjuIK1q_8ugA:10
X-Proofpoint-Spam-Reason: safe

On Wed, Dec 09, 2026 at 12:36:33PM +0000, Suyuan Wang via B4 Relay wrote:
> From: Suyuan Wang <stevewong@hust.edu.cn>
> 
> When jack detection is disabled while MICD is running, for example with
> a headset plugged in, arizona_jack_disable_jack_detect() clears
> ARIZONA_MICD_ENA and drops the MICVDD and runtime PM references itself.
> That is only part of what arizona_stop_mic() does. It leaves 0x294 at
> 0x0 on wm5102 rev A, leaves MICVDD out of bypass, and leaves the MICBIAS
> pin enabled if micd-force-micbias is set.
> 
> Call arizona_stop_mic() instead. If MICD is already off, all it does is
> restore the bypass and the rev A register, which is harmless.
> 
> The open-coded version came from commit 00053de52231 ("extcon: arizona:
> Disable mic detect if running when driver is removed") in the old
> extcon driver and was moved here unchanged.
> 
> Charles suggested not duplicating the rev A sequence, and Sashiko pointed
> out the rest while reviewing v2 and v3.
> 
> Fixes: 00053de52231 ("extcon: arizona: Disable mic detect if running when driver is removed")
> Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
> Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
> Signed-off-by: Suyuan Wang <stevewong@hust.edu.cn>
> ---

Reviewed-by: Charles Keepax <ckeepax@opensource.cirrus.com>

Thanks,
Charles
