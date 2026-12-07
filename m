Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.152.168
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796640819;
	b=YTC+F8wFv62fRpOl9H3NKNVxTOgxTswu8KkKj4ucBZSLvP9TDETS4FtNy6YpGabDG1cC
	 fxEoWv1nRklgtAuj+4AZnxXxB+6GAOgz0aG1WksDrN0oon6kglX2F7uMB2Nw1o7Ru5PKF
	 FbLOwFDWSyo+E1BtFPNrHSgYJW5V4TZqoxI5gdLRBihgNHQQmvCGQqrq9dk4RYse90fnz
	 xWKsBTxRdu7jign6uU1N1KvdY3Dd2E6vD2//M7JYL702yuHbSWnJE8EKsIFCFrMpP+1/u
	 sVA8UMguHFuwTWUS6t/ZWcLnMDwv0jWgaopDWjfsUkNe4tM+NSr5vQcErbm0lCgd9Gw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796640819;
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
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Reason;
	bh=TDuX1Jq1TeXPFk3DDFTNSN4H3dO0nE89cKgaRGsZ9Sc=;
	b=4X1RTpOESGD5aEMNXDaswxrRB1Wjd0Pka/YeRZqBI2GQCskPAGZeT0nUXYoemY8OSfxP
	 jAijfAVlYskd/nwHKdjOzrg1+KuRAvR9oUAkVKP/5eh0XccpVzr7SkLccpmvUmTn01lmV
	 gyG7zl7kU0ZnASmynq/WmNmlxGcSn4upnHnMlO9GMdHMg6p8W/hhP4aQ4A7e8r+VzOCX2
	 o0GQd7khvQVqKblRMCUjg26z5NV3SzSN0R3sqHqwnffPYc1EfoCDhEIzQGZKGly/GHNRI
	 yHX7FJ1ktUSjVv9fbc40yB5bNSvtOhLJqO6//atiOqGQdY++Hi1eOBDlcttb7hQJ7ew==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=opensource.cirrus.com;
	spf=pass smtp.mailfrom=opensource.cirrus.com;
	dkim=pass header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=iQw4Is95;
	dkim=pass header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=oyQsYGvb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.152.168
Received: from mx0b-001ae601.pphosted.com (mx0b-001ae601.pphosted.com [67.231.152.168])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3EEB606A330;
	Mon,  7 Dec 2026 10:53:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3EEB606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=iQw4Is95;
	dkim=pass (1024-bit key) header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=oyQsYGvb
Received: from pps.filterd (m0077474.ppops.net [127.0.0.1])
	by mx0b-001ae601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B78uDqd4071359;
	Mon, 7 Dec 2026 04:53:36 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cirrus.com; h=cc
	:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=PODMain02222019; bh=TDuX1Jq1TeXPFk3D
	DFTNSN4H3dO0nE89cKgaRGsZ9Sc=; b=iQw4Is95/gAUWGlWQrBTrLxaztoZyxLr
	CNc7k/dZz5WvVaRKemzctNbo5mhayRs4bF1BzHxJykmaaUm+ZFMcqmJw3vR3lpok
	RrVIFCqOU2RXONesZ/oIEc2TL3zYpc2eyyBmM30JY+uin3C3dY5838YMeUjAY5/Q
	imQ2ICZu3bOPyP+Z54Wv3Uj4XCJoTWj/Utd3QdgUcFO8X7hMbQcwa2XGzdIrN04O
	xXW6zmn2jgMCxvw3ErwsV0RL/MR4cp3tHe8SKkYy0LI25mDZR0nBUkzQQ07GxPdX
	iIK6x1I4IVYBNbQ9/n4vYdbOyrU/BmMXE0mQvL0NSl5FcyvNXRgDSA==
Received: from bl0pr03cu003.outbound.protection.outlook.com (mail-eastusazon11022100.outbound.protection.outlook.com [52.101.53.100])
	by mx0b-001ae601.pphosted.com (PPS) with ESMTPS id 4jcfx1t49e-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 04:52:21 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=OCY2tUA9ntNjbPcleOy0BZCDVA1ug3FuMdS6/mc1A6va8RB1JERyPj6/4umKjML5M3/sV7GfAegj0BHObMqVvTCKrC6IoLM8ANwcX4WTuCr0Ue79+V4BnLJyVu2GjOtP/zZdOQQRoIRgQSiRaYVyuw9FOAjXVCzUBCX3o/lfjzOWcOkshU2hPYmBcxhNQSSo47dudLvxCQ++ROoY28chN2G9bxTlBMvaGsgX9h8viTNw6EiQ3MIjgGU5JTRUd8AUOlp4oieAhWy116nEiq2vp31oOrumcp0E9btt/2UdSYo5v/BwT9euXIN6Ai3lOI/loNJdNAox0b8I8q3SUYsxnA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=TDuX1Jq1TeXPFk3DDFTNSN4H3dO0nE89cKgaRGsZ9Sc=;
 b=dNVKLdrCeEyv6pI4CtKdYByWo3Yt3SY2UYiiDkOdmMZbnS1SuFuSEp5Obj6YueL092OA2VyUlYm9aMOkIMxO3iYW/gwtQbZjj0Zs7zafq5P7gGmXqlwbnp7cPZk1VShYtXFrlkqAZnPzf+BIxJYmfkeEwWeQyrriXJn0K0z6EOkEjZLEexintOOEL92m7AqGtZISFdRoGNqkdCTciOf97buh31HoMncvsIKqCyY/L0+DX3KVuZnSqd5T5nEQDFM3iF6VmOU4wAYA3nGWVqYCWfYCKvLaX9SNWrqWrIsC6bfPoD5Gro+FhjwveKQqpybAb9aM3E8cp5d+94k1gN3lkg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=softfail (sender ip
 is 84.19.233.75) smtp.rcpttodomain=cirrus.com
 smtp.mailfrom=opensource.cirrus.com; dmarc=fail (p=reject sp=reject pct=100)
 action=oreject header.from=opensource.cirrus.com; dkim=none (message not
 signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=cirrus4.onmicrosoft.com; s=selector2-cirrus4-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=TDuX1Jq1TeXPFk3DDFTNSN4H3dO0nE89cKgaRGsZ9Sc=;
 b=oyQsYGvbWEGNVQ0G07pmly/xkFcuqGHk2+PODaVVo7UfbNhRKKpzE+AU9lVyARG3oOzNDKHeuDV1WvPLjh9y2zBCFhpmX6fsXMv8lnbSc782dzlLXO2OZuRgAHfxVcXWzcVXlATryBGLI9okctrylupts3D4dG86DRLJPuoTOKw=
Received: from DS1PR07CA0011.namprd07.prod.outlook.com (2603:10b6:8:456::7) by
 SA0PR19MB4604.namprd19.prod.outlook.com (2603:10b6:806:b5::20) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.15; Mon, 7 Dec 2026 10:52:09 +0000
Received: from DS1PEPF0005344F.namprd04.prod.outlook.com
 (2603:10b6:8:456:cafe::a0) by DS1PR07CA0011.outlook.office365.com
 (2603:10b6:8:456::7) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Mon, 7
 Dec 2026 10:52:08 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=softfail (sender
 IP is 84.19.233.75) smtp.mailfrom=opensource.cirrus.com; dkim=none (message
 not signed) header.d=none;dmarc=fail action=oreject
 header.from=opensource.cirrus.com;
Received-SPF: SoftFail (protection.outlook.com: domain of transitioning
 opensource.cirrus.com discourages use of 84.19.233.75 as permitted sender)
Received: from edirelay1.ad.cirrus.com (84.19.233.75) by
 DS1PEPF0005344F.mail.protection.outlook.com (10.167.23.231) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6
 via Frontend Transport; Mon, 7 Dec 2026 10:52:07 +0000
Received: from ediswmail9.ad.cirrus.com (ediswmail9.ad.cirrus.com [198.61.86.93])
	by edirelay1.ad.cirrus.com (Postfix) with ESMTPS id 70CDB406540;
	Mon,  7 Dec 2026 10:52:06 +0000 (UTC)
Received: from ediswws06.ad.cirrus.com (ediswws06.ad.cirrus.com [198.90.208.12])
	by ediswmail9.ad.cirrus.com (Postfix) with ESMTPSA id 6ABF282255C;
	Mon,  7 Dec 2026 10:52:06 +0000 (UTC)
From: Richard Fitzgerald <rf@opensource.cirrus.com>
To: broonie@kernel.org
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org,
        patches@opensource.cirrus.com
Subject: [PATCH] ASoC: cs35l56: Delete bogus dev_err() in cs35l56_runtime_resume_common()
Date: Mon,  7 Dec 2026 10:52:06 +0000
Message-ID: <20261207105206.21760-1-rf@opensource.cirrus.com>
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
X-MS-TrafficTypeDiagnostic: DS1PEPF0005344F:EE_|SA0PR19MB4604:EE_
Content-Type: text/plain
X-MS-Office365-Filtering-Correlation-Id: c3a0d905-3a41-49c4-578d-08df54502395
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|36860700016|61400799027|376014|82310400026|16102099003|18002099003|10067099003|56012099006|261021123027099003|261021121427099003|261026140227099003|261026121527099003|261022105027099003|261009223027099003|261028144727099003|261102123227099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	tIRS2cC7MRbWGJFCo8WrgwaQcnhw4KipAbGWBKGJoaWDqQQQLTSJSnoYyabe77iKbPBsOvjebOuazBiJnxHDhB46cqYX7RNXBn9aj8kTpdkluKMxZ1f6nujzDuFzSrkgK9uuZ2yPgo5YyiGgr8ADGJSAbGOLXHTStf6xRW7h/qdThM39GIK7oS2ATH8a7E21XbDardnsKXejx2dGbsdNGOcbZsTRZSUab1/W9WyaCicCAxhLf2SyP9tNbay9Lgex/vTRShto+iEFZvgsbaexqwaLRiz9PMelsLmTd+zI87ZbPGUA9MNgFtHLOkswsjvPkwqxS/aIcILS1dR5gGBY9R61ukq2226QIdt/vb5Zfb66jXPblDTE0/2SmV8XmV9yNtRdzPhLZJ+f0P//bRjD6LGsy+Zr86JNGAy3yAn1qds+ruY8MCQRgnhpZhECjYw2AiUQ3GWK4bwTOS8DYWvZUS6rCnWmZ5NZpI4fjVzf6lvdDf3Wq9WdsKTaCWbbrqQCB88O/aeo4YJBgqss7pmYi4+b23FlooT7RfshmRF2k34d6txytRMVMh6Cf1mU9JW4XShh+QkumiCtJowpwfJKVtm+mdk1hO9t2i3+fhvhqjrleHl8mCC5tP6HvdERmOOpMazGXfHA63bREiyBpyiE4NKknefRcHCuwluwGQApxgH6O9L+r1KarFNPOAVf44m0zQ8SpWSFCeRF4iG9CpldsQ==
X-Forefront-Antispam-Report:
	CIP:84.19.233.75;CTRY:GB;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:edirelay1.ad.cirrus.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(23010399003)(36860700016)(61400799027)(376014)(82310400026)(16102099003)(18002099003)(10067099003)(56012099006)(261021123027099003)(261021121427099003)(261026140227099003)(261026121527099003)(261022105027099003)(261009223027099003)(261028144727099003)(261102123227099003)(11063799006);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	MIqfsBDfjS+tkSw+oFJrpAXkPqMLEVA2PVWQWYgj3+6hGDkE51R0QDCywYxorg4IavSH6PD4SU8HN8kHi6v1vzq1xRf4L6vUUo76ih4ggPsRNI9oAPA6/VA9DyOScjZ6zfkLpPLqLZoLBP11dhOokBpH8dUiVkwxfh+7Bpcwb/+GJgGePsTl0ecboqAF6lkXolQyiqKTvonD3QotkrsvGQe3Q8q/6SSRIrUchTkiz3DfbizwvWd8b4SF0kX7r14Iju2HT7dgQ/fms9Peb5GIyucT9Dzh3wlfSBIWzzLg6/M+V31LsA25pGsB7ACi8YN2efWM+jS3KB7xtIJo17WMblKbX3qCJKuKOuAVc2ZTax782ffmIhq7+/K3DKwK8a69aF97HZR+EYYylMKbb6JJQ2AK0sxRFN/0wn6wjTooBycCClDI9XNdsHgccHNeELxu
X-Exchange-RoutingPolicyChecked:
	RjAwxfc1XzWFJpije1CsW0IKcDweHgVhTCWQ576w/FKm7V7+sTYbndBNl8ZiHc8XHlxmbjwPZCHses1OicNcaIYard+z7DXglzm/TeLVKa9OsyIh+w2OgOTIxqe9A+smn3t2RcSA5PB+c5zTXaH5sZ3y3eSMw7FEUl2IrwVYyrvbeewdcMqIgyYllr9SLEefC1fn5iBHkWsHTIm54o4+fHtb5kX7Ub9CGpuwhgCVFMw0nKufhoMAENeUDQpl9oKqBGmRQzcZUqVuZ+40DQI20ZuJi8DHjkWgsB4LfU20MC1TixGzJkMQnrkTuUg93z1kSJDzBMzziArqTpWdGZrTvg==
X-OriginatorOrg: opensource.cirrus.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 10:52:07.8366
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: c3a0d905-3a41-49c4-578d-08df54502395
X-MS-Exchange-CrossTenant-Id: bec09025-e5bc-40d1-a355-8e955c307de8
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=bec09025-e5bc-40d1-a355-8e955c307de8;Ip=[84.19.233.75];Helo=[edirelay1.ad.cirrus.com]
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TreatMessagesAsInternal-DS1PEPF0005344F.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA0PR19MB4604
X-Proofpoint-GUID: 4-iuiOAJbbQK9QMrTUjCoynvVtgJERoe
X-Proofpoint-ORIG-GUID: 4-iuiOAJbbQK9QMrTUjCoynvVtgJERoe
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzMyBTYWx0ZWRfX/qBiO5NTOvdJ
 eo0EarRyCPNIcz19CisV7IRnfk4wzpJSZgCzYPvFsY6sgGjVsDIakVkyqYFnCAtF/MH0xNk0xTS
 eDqv9k0ZazyLO56f+m/Pn6fBLYNmg44=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzMyBTYWx0ZWRfX3tFRVt5QQ8Ig
 25D3l8TjeT1zTMT9+9hhzCLQTJp1oiYSzfGyMVJO68NU8BebtpT7oU3KF8fYY+emL7kd/A85adf
 /bbailaSXKuhNp3XmU6X6u6MWft7ASxJ0cRBgP2ot3x1nZ7RGJXRR4FOCTGsecov6cUZXxcuVTQ
 +suyGtfbmA8QQOrJ+tcFMNk4oOSNOcLbDNtbQ+Dp3ii/dm3f6BdxxNjbKmaY4qsU8mgglXhRE/+
 ontY7a/EhUpM72mtw7Yg/kAUwm8bvvgx+tDv76JCXOVUNHEApy551/vs26VGWflXBW9yB/PJuKq
 LrZ78jmrXeW2qzIVD20GkZwqmwklZ8eGSzEhxPvlTg3nv4S4fSPJIpqOw2LvzWJVTf8cCt0KR33
 LpYvm+1HLxzYz/dpTCzzEEU/oZguF6m598gpnXG3f7Pw8zam7a3gmaI5sOQlToPLQXmnTcudu90
 jnnmIcF85nyKwdy4hNw==
X-Authority-Analysis: v=2.4 cv=CeCdd7rl c=1 sm=1 tr=0 ts=6b168fe5 cx=c_pps
 a=DKSSrQ+NYQ8T18zF/YpGLw==:117 a=h1hSm8JtM9GN1ddwPAif2w==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=pUM-KoujPXoA:10 a=RWc_ulEos4gA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=iX4cTi3TZMoOKdANLEfx:22 a=KfkQE9S9VqCBgivYGm0O:22 a=w1d2syhTAAAA:8
 a=gMPQlJ8EOr_vpelboRcA:9
X-Proofpoint-Spam-Reason: safe

In cs35l56_runtime_resume_common() delete the error message after the
call to cs35l56_wait_for_firmware_boot(). This message wasn't accurate
and cs35l56_wait_for_firmware_boot() already logs an error message.

The error message said that a hibernate wake failed, but the driver
doesn't know that the amp was waking from hibernate. All it knows is that
it couldn't read a "booted" status from the firmware.

Signed-off-by: Richard Fitzgerald <rf@opensource.cirrus.com>
---
 sound/soc/codecs/cs35l56-shared.c | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/sound/soc/codecs/cs35l56-shared.c b/sound/soc/codecs/cs35l56-shared.c
index f7374afb7097..e8fa22649f6a 100644
--- a/sound/soc/codecs/cs35l56-shared.c
+++ b/sound/soc/codecs/cs35l56-shared.c
@@ -761,10 +761,8 @@ int cs35l56_runtime_resume_common(struct cs35l56_base *cs35l56_base, bool is_sou
 		cs35l56_issue_wake_event(cs35l56_base);
 
 	ret = cs35l56_wait_for_firmware_boot(cs35l56_base);
-	if (ret) {
-		dev_err(cs35l56_base->dev, "Hibernate wake failed: %d\n", ret);
+	if (ret)
 		goto err;
-	}
 
 	regcache_cache_only(cs35l56_base->regmap, false);
 
-- 
2.47.3

