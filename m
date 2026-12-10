Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.152.168
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796912969;
	b=m49Nt7WXVjZG6vbu+OHf7tn+C2aa6jRdZbczyQCMQcNbK2rkv2cf1IgpSPk6dhru6KUM
	 2m4PBY9PTJCsHcCA2WQXFM58KxEmh2+9WcDnIGcCupgP9LmIKCSUaJIRgR8sWyTIbv/dp
	 v47Dmg/RyHpYHO4wOh8rlQCZGYpo7odU+19isGj/r+vTChdTkutW7CG+gNakM32NbGlOO
	 bgwJotByss9SpQ6kn4uY7d+1nv93pmsi2oP7v/E+pR71mH5u1D+LVUBBnQH237jmR6ll8
	 9sodTvHSFNnDOt88XFp9FleuZGX2iP+YeqIai/Z2nd9ZCG3oc5D12ZHlvN3iW1n5Unw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912969;
	h=DMARC-Filter:Received:DKIM-Signature:Received:DKIM-Signature:
	 Received:Received:X-MS-Exchange-Authentication-Results:Received-SPF:
	 Received:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:Content-Type:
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
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Reason;
	bh=1c28HiP6303cGe5V9F3pnxVHHzZrDTv0PyBvu0YV9Dg=;
	b=1E2Cj3hLefhwANcdAgUcmmn3T1UQ7cJZzl5xJORcnRoq53uyW4ppRo7KMToVpYHQPqx6
	 Mrt+6stCPhyXZJiAYsrzN0eYOBwNPz187ikqUI5GHgs0FQCfAfhNhaUH9ar5nvufO4Khq
	 1UpLExqs/JIQUW+Om5PbBgFxCvNQgVV9xCSkBAGo8cWFNUUkcVDnrogqmVASvOPhyzjbJ
	 xTlCBTTFyau2VWZ68dEs5z0AQsFUbSQhSRmZjZVsob8zTXMnSN40NCbkfXvaHOLEHKsuS
	 w1ZFg331W4lkRKI69PUiqpFv6yj1kHin28/qWgsTih2iwkd7L0328iYlPX6yqt93w9Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=opensource.cirrus.com;
	spf=pass smtp.mailfrom=opensource.cirrus.com;
	dkim=pass header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=oAFjaLCq;
	dkim=pass header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=d2EAOOE1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.152.168
Received: from mx0b-001ae601.pphosted.com (mx0b-001ae601.pphosted.com [67.231.152.168])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C004C606A31D;
	Thu, 10 Dec 2026 14:29:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C004C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=oAFjaLCq;
	dkim=pass (1024-bit key, unprotected) header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=d2EAOOE1
Received: from pps.filterd (m0077474.ppops.net [127.0.0.1])
	by mx0b-001ae601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAD9xga3553714;
	Thu, 10 Dec 2026 08:29:02 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cirrus.com; h=cc
	:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=PODMain02222019; bh=1c28HiP6303cGe5V
	9F3pnxVHHzZrDTv0PyBvu0YV9Dg=; b=oAFjaLCqr6HSFiJf3T2H91SA5ls0M8z/
	H8NzyZ1Ra/3HsmGVjRfZ5k+lNKlhcuuCkv/8aAxRMCZ9hAnWvM9cy9m/hmtFhH9B
	gkgsg6dJEqOlR5c3pxO5q2iVCOa62Y6UHvMzvFVUxkupShQXjrY3H/+cdHYs1PY/
	E5OlPnZR5JgYKJxReDY0o1XqcW8NEJru0tpbzHI5Yw9zAquQAA+4lN9j8eyBG88K
	7QreeeTAzMWebY/cAjucvdM1/ERIy6QmgFnC4G0eK12pKBbdGl24z9+t6szKotQk
	6e3YcIEiXL0baiiFLSg4xrtt2r1Ub1ViafxrwxZ9SburVo8BSTm11A==
Received: from ch5pr02cu005.outbound.protection.outlook.com (mail-northcentralusazon11022119.outbound.protection.outlook.com [40.107.200.119])
	by mx0b-001ae601.pphosted.com (PPS) with ESMTPS id 4jf9u71uw8-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 08:29:02 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=sIdCurEjY0hZJaZmaDBjHJLTql2+rFTQncSVVzP57ElgVYUqgHbQlxZDIhiWuCXLEmorlH/iA5xChYInyRcrmJH6/zcKP90uPzzqdPDLjVIbDfCWbCd3ZmoWe5jdbPFzFbbg4YKuKL2OTW9rTQ/v2Nztd/2JEsu+fxNZKyg9NTUFwlWnq2hSdIRhi1HEA55Rqv3W3I1/it7u+94o1cjIZGnoQtSwrL/rRE1BjQGauBdA2UlL4h0NkGBga0iKcSyMnSyWqIxLp+cliZuIS2uTIF0nk/MHp2s8V4ztwP/DUSYpFlX5TpnkiaGVvP5pGWGir1J1USSydqFhvp4QE/ebTg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=1c28HiP6303cGe5V9F3pnxVHHzZrDTv0PyBvu0YV9Dg=;
 b=tZp3HSp+9peG2Y4z7W3kkxXggbSL11vccheOHiI5Y7p7ZzUlLPZ98tBn16fxVqEuOicrN8rKvpaNcE/Xa6Cq/6F2ldKGZgByKs1WHuZGFwFRv/kaLWycnrncu9NfspVS4tK6eVVs/DR8FXL7lQOuHt0CIBtZ/YgIyuArU/kS7uDXaGPRXgiOrcFPQg5LCHWsG4xvdPEn+zvTM//3IurqPHVJuEGCoJVY0jCI56Lqj6eqoCCAb4Q2U/7CfxnHDn42gYXL13mrZAqzfzp7r9DBW4Ka6pTDlWWeL6gBv/yRHOZrT7H8KDh9NFTIn0O6dImdUO3VYr0ScYwp7gJquW2a8A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=softfail (sender ip
 is 84.19.233.75) smtp.rcpttodomain=cirrus.com
 smtp.mailfrom=opensource.cirrus.com; dmarc=fail (p=reject sp=reject pct=100)
 action=oreject header.from=opensource.cirrus.com; dkim=none (message not
 signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=cirrus4.onmicrosoft.com; s=selector2-cirrus4-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=1c28HiP6303cGe5V9F3pnxVHHzZrDTv0PyBvu0YV9Dg=;
 b=d2EAOOE1UDgnN3cndGCsLILHV8pT9LBW+Cka6tvaKURJzFVJyrZJ9HyaL9T9LrRWezv7uLtP6RXxEOefthJm2vP16YzzWvkRQrjheCkUraj9STBGhxXcr4ermRVtev7kUsMgSnDTVim+a8esIqwnsCbTkDqZ34OUPEo/oX1Rz0A=
Received: from CH0PR04CA0011.namprd04.prod.outlook.com (2603:10b6:610:76::16)
 by LV5PR19MB9082.namprd19.prod.outlook.com (2603:10b6:408:307::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 14:28:58 +0000
Received: from BL4PEPF000003F0.namprd04.prod.outlook.com
 (2603:10b6:610:76:cafe::88) by CH0PR04CA0011.outlook.office365.com
 (2603:10b6:610:76::16) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Thu,
 10 Dec 2026 14:28:57 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=softfail (sender
 IP is 84.19.233.75) smtp.mailfrom=opensource.cirrus.com; dkim=none (message
 not signed) header.d=none;dmarc=fail action=oreject
 header.from=opensource.cirrus.com;
Received-SPF: SoftFail (protection.outlook.com: domain of transitioning
 opensource.cirrus.com discourages use of 84.19.233.75 as permitted sender)
Received: from edirelay1.ad.cirrus.com (84.19.233.75) by
 BL4PEPF000003F0.mail.protection.outlook.com (10.167.249.4) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6
 via Frontend Transport; Thu, 10 Dec 2026 14:28:57 +0000
Received: from ediswmail9.ad.cirrus.com (ediswmail9.ad.cirrus.com [198.61.86.93])
	by edirelay1.ad.cirrus.com (Postfix) with ESMTPS id 0FA96406543;
	Thu, 10 Dec 2026 14:28:46 +0000 (UTC)
Received: from ediswws03.ad.cirrus.com (ediswws03.ad.cirrus.com [198.90.251.17])
	by ediswmail9.ad.cirrus.com (Postfix) with ESMTPSA id E39DC820273;
	Thu, 10 Dec 2026 14:28:45 +0000 (UTC)
From: Maciej Strozek <mstrozek@opensource.cirrus.com>
To: Mark Brown <broonie@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>,
        Takashi Iwai <tiwai@suse.com>,
        Bard Liao <yung-chuan.liao@linux.intel.com>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
        Srinivas Kandagatla <srini@kernel.org>,
        Johan Hovold <johan+linaro@kernel.org>, patches@opensource.cirrus.com,
        linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org,
        Maciej Strozek <mstrozek@opensource.cirrus.com>
Subject: [PATCH 0/2] ASoC: Limit CS42L43 headphone volume on ASUS UX5406AA
Date: Thu, 10 Dec 2026 14:28:18 +0000
Message-ID: <20261210142820.1907103-1-mstrozek@opensource.cirrus.com>
X-Mailer: git-send-email 2.47.3
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BL4PEPF000003F0:EE_|LV5PR19MB9082:EE_
Content-Type: text/plain
X-MS-Office365-Filtering-Correlation-Id: 9f6cda1a-eea0-4744-8f39-08df56c9ecde
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|61400799027|36860700016|376014|7416014|23010399003|16102099003|18002099003|10067099003|261102123227099003|56012099006|261021121427099003|261021123027099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	6kS0wTpavkztmgGUMXKSrYfuNo/KMJQOaMIGWzuWVszI05sHDxTKsmHpXD+rs/CAnZXVXCRm4WEQIyxV8AYSpJILgAdClCrsyUjD6EX4b2duLV9ngCqYdOdxz7OwAUmIODXehm10dmjCFAdYvVN3qQP/CXo49M1Dh/vV6qSQOos13+85DNNl1ZDUYK9MDLmCNu9RpuR3g9+eCXfjJUwsBFB+fdwMXAQL1wt5OPm0pc7WwJ3WHQHzfuYT+Gw5aRh/ZFkRGBV3+723j9LGwGj0qWbFeMZjIVz75UBO40CsR5g4TDeSQbkybMwlqS6v8gs6HN4ozVtrO9XaxZl3YFsl4Z4H8MTjQBpXaqXXZtaJv9vle0+gdQwc/Li2k/nnQ1QW4qDQr1nMSj/l1sVDBi7zaaAzEKs4JG1lflMlwsohBTxjcNZMLsMhOUOLqur3jbs2Y4LHvTazh6MJ4RVpBbiI7vBnVlaZQPd3CWFjeuY8j7nQr+eSDJPzg0Itfc7Da4Jpm/qEKxkvH+du8vwlGe5c1Gy2vwX/jTn1HmM1Dg9TViI4GEbrMhuIQrf+VmMUGpWvxp1GowZL3mJbE5DVkAeFM3pVQvXVNeyRY2TrRJMb7dSd0DDjXQc+KCEseNKrvFieH9PNdUrJOdXMbuXqWBf11YwMrF4jskr38i6bacPaBW5LYMTwoDfpFzM2DzIEpj2eaELQDxddPn105D18JY5JHg==
X-Forefront-Antispam-Report:
	CIP:84.19.233.75;CTRY:GB;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:edirelay1.ad.cirrus.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(61400799027)(36860700016)(376014)(7416014)(23010399003)(16102099003)(18002099003)(10067099003)(261102123227099003)(56012099006)(261021121427099003)(261021123027099003)(261009223027099003)(11063799006);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	4X/Cwm+7AbF4EeHVAWImT0VZIcHl3Q2Z41dKUbY15zlji5ONuuZKSE3tJB+nWfihyaMgxR2JBqrnCTPOq0a2d3BMypXuW0OeqgjYJ/JUzwdVx1doiY0jUAzk5tw+kZtq5IJKXQx8h26L7sZ0mLC3IYYm9aMeSP9hh7T6pgdApnak8HmBwG+3V623aD1qQRR6cWZ9G42kIIalCyuswpGxSOpx8IOPS2t1m6OWjkTcmmlcKwnQbgzlnhb59ugMPHELCT9tw6Uhn12iCjrf+nS188hkhVMkNn+gZykdvKg8+LPLZjarWBM9YeBgaYEkdR+y0aO8a1Sjc7sznFLPJ2AMeHHMRg8Hs3MHSi/jpmrZrVdjJtMXIVaKoMnEC/SXREs+Dk+7sCXeFRtfZ99kpwvqM3E7eKbgeXoDcWu7ImZ80Wlw+LO880jRrgrKA2rGs/cU
X-Exchange-RoutingPolicyChecked:
	VCOhJkBXK6NrCx86GgWy9mFnZwOXiVSbt+UcRLJ4XnRJ7F8Hu+pbkr3FEKKBSy+8ky8WMwB8ljwRjm72dbL88tNbY9N5pyWyaovrQSc2FhGMHk8wHaefoAWHDj9wojI5nYr0WbOybjg31ZTgFCtdEQzplKzJ824TVoxuVaX+17sS5MKIAd1xXXwiPB/JRlMKCSV/hPHcYM+s+NkJmYtr4/stkwelkAMx5qVXJ+LeQaYxoKW36jAwo8EoaSPKl1Gp9NqEvjZrATiijXx+BRBolMgmCNMK8h8l2L2E3TRtIxfVxDErew9oSBdnbpqaJ0Miu9/P5hHkxd3m/fcR1w1Kgw==
X-OriginatorOrg: opensource.cirrus.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 14:28:57.0096
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 9f6cda1a-eea0-4744-8f39-08df56c9ecde
X-MS-Exchange-CrossTenant-Id: bec09025-e5bc-40d1-a355-8e955c307de8
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=bec09025-e5bc-40d1-a355-8e955c307de8;Ip=[84.19.233.75];Helo=[edirelay1.ad.cirrus.com]
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TreatMessagesAsInternal-BL4PEPF000003F0.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV5PR19MB9082
X-Proofpoint-GUID: LPGN7yzcCzP1KIpnzTHMvPTuL5Fpevw3
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA1NyBTYWx0ZWRfX2ZATfcpcqTQM
 evacwuJh41JtrN33rOrcmczMzuNGSuFiYc24Q/MjnH42B6CEEjhSnYOhMLGvwegvLiI1LPEuJHT
 HY2ADDs9nmufITXZ4NVHhq4lCC3Q8+g=
X-Authority-Analysis: v=2.4 cv=Q89HcI2a c=1 sm=1 tr=0 ts=6b1ab72e cx=c_pps
 a=GEmlRGLg+63oxBMrosuRog==:117 a=h1hSm8JtM9GN1ddwPAif2w==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10 a=RWc_ulEos4gA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=iX4cTi3TZMoOKdANLEfx:22 a=KfkQE9S9VqCBgivYGm0O:22
 a=CQ9WvihXnR0MsKnQmMQA:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA1NyBTYWx0ZWRfX1/SpoWSolgbw
 V4bWamFDvO1RSSnoSJvc5eElkABTGEabN1ZHbTUUF3MWMWfvfkeKn1XXt4bukTPFEwwv37IxpsC
 0W4PdyKDBE9JGfrow+axfvRb3zYrPiJVPBsD9dyva1qcnC0iUmKzOJeaSittiXb8oZMgJmULGf8
 r0RcgFkJFAXuETyYcqkCdkz61BEWi5lh6FBLUwlHnta4invnUIuJ/tH6zWUEfB18cyJECAC+0yf
 ToNbon6t6KRR1dVV6iZUKh066qhv3ZxEQolH+uKRw7Lb+rVY6cJErRVO3Fk25hLT/M63jGAOH68
 Wr7M3XCx95OtjiPViW2iJkcL/VT6J6qGV7w9H/QRNBGwOaLQ0BeHQddxzc9wbUXJwqmz1mA4Ku3
 3SFl+hilxmQOyL/4zJEHm1DELXkyFhKvwtGWIes/5/FBZF9KVokKqSGIzf4CWB7gSwwBvkmEsEs
 fF8rMQTW0IbNunuiXXQ==
X-Proofpoint-ORIG-GUID: LPGN7yzcCzP1KIpnzTHMvPTuL5Fpevw3
X-Proofpoint-Spam-Reason: safe

The first patch fixes how the volume limit is calculated in
snd_soc_limit_volume() for SX controls, which is necessary for the second
patch to correctly limit the headphone volume on the ASUS UX5406AA, where
maximum volume causes false button interrupts.

Maciej Strozek (2):
  ASoC: ops: Fix volume limit for SX controls
  ASoC: sdw_utils: cs42l43: Limit headphone volume on ASUS UX5406AA

 sound/soc/sdw_utils/soc_sdw_cs42l43.c | 11 +++++++++++
 sound/soc/soc-ops.c                   |  9 ++++++++-
 2 files changed, 19 insertions(+), 1 deletion(-)

-- 
2.47.3

