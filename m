Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.149.25
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797249583;
	b=huTSPYKIh+3vGQFv6tk5JaH1pi3uyxixZ8S6z3FSBYAdjG94xdVlBG+2WQXubMShTl/7
	 wDfX1h1F40Li+MhFrj1YXbFxvWMjhA/kG8vymZSL6Dvuq4HEwduEU9Zaj5Zsiku9GvTkr
	 TYb1dixpWUWk8Qx4B4u07ZpeIW5UN+4p1oGvq9gb54Oqr4QSi45IgobBe1Hv4Er57SXle
	 PvKLDEX/epusXHAfnwBMUDtwonY76R5BmY2weBLIAvxKomUbbbtCV2c6xcAycFBXd+B+C
	 ezbFIr7y501S7skaXYhhkZxm8J13FE7/qb08ur4jhIm4i8QI5y94eTUyqj6lIsqdwAw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797249583;
	h=DMARC-Filter:Received:DKIM-Signature:Received:DKIM-Signature:
	 Received:Received:X-MS-Exchange-Authentication-Results:Received-SPF:
	 Received:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-EOPAttributedMessage:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:Content-Type:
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
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Reason;
	bh=9FJwBfiihwwmjBgu4p+PWnI28A2PvSqR6JsyU7PqKac=;
	b=lal8ml7oVjve+Nq/69LEjwZyAbKdqRNnzlSVskUg3Z2KqiZ5BYm339O+LCLcD7R5UoXS
	 jf/HeMk3KctQt4m6Z3IvUxe0uiFgLH+aYPDBGDAEm5laA32hTpakJNGPcC9+uPvjf8MuU
	 1/9X5Ep+fzx4Oh5UGAZ2uSu66CYxt7yzGQZHZgkNeeI6p50purdaPm9nVq6zGiGKReyJC
	 fxhdTg5o6SSJiYkHviuBcImGsy2I0fljL/Zfn31z09ifc1msyg1pyeeP8HJtqRzqYDXQt
	 FArTaRKOgWRRLuYe6aDZXJ5GTNP4oTY5OkciRpGY675lNoLYNWlAGrHigebWRe839EQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=opensource.cirrus.com;
	spf=pass smtp.mailfrom=opensource.cirrus.com;
	dkim=pass header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=M5o2JF0o;
	dkim=pass header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=QcrIB+UN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.149.25
Received: from mx0b-001ae601.pphosted.com (mx0a-001ae601.pphosted.com [67.231.149.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2AB6606A33B;
	Mon, 14 Dec 2026 11:59:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2AB6606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=M5o2JF0o;
	dkim=pass (1024-bit key) header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=QcrIB+UN
Received: from pps.filterd (m0077473.ppops.net [127.0.0.1])
	by mx0a-001ae601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBvDoX3589847;
	Mon, 14 Dec 2026 05:59:41 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cirrus.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	PODMain02222019; bh=9FJwBfiihwwmjBgu4p+PWnI28A2PvSqR6JsyU7PqKac=; b=
	M5o2JF0o2cjNQSMuFgdXcXjroP7rfnGhy9mKqfz5TsE4GsUF1GAaji2f1+Y2mGtE
	4/1qOfw0JVFfXoCwPsAmVXhGXu1ibXUaMEs8LSOKGGeDlGmPQ/eb9mv/QUE6/b8J
	b+PJpZfRWSDsgpsBI6KPaAHTjh43FBLvnAUA9TL6lldMxPHx2gXsoPRFcWjNf8rX
	AXED94yg+QlPLwh/CVKytYn13HHMUv6v8vIv8Ur8sltLuep4kMpRAZdZWrOXDBSV
	PinKwSyNt63p+FEqJE9xNdzOVciLH/tv5IVLpBfNHx5ooaOJt6ulVRCFcoJBdzL4
	KIFKUniszVPI1OAuqv5dMA==
Received: from ch5pr02cu005.outbound.protection.outlook.com (mail-northcentralusazon11022139.outbound.protection.outlook.com [40.107.200.139])
	by mx0a-001ae601.pphosted.com (PPS) with ESMTPS id 4jh4jbt2b2-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 14 Dec 2026 05:59:40 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=d5kA97kJAvLnOsbMtHLjOp5VUkpj3DE+V8Kn8Bcs/+cvi9ZOzy74t/2on41+C6uvNnXfphWrkUyRNkL3jmQey/ejx/4GdbqFFCl72BsaAVhQzi/nVUQHl4m/LSWBoeE+hOnbJIiMZC00678It6KjZq93lYKMyhTo1chDzgvmDzVUQnCsg3rJVUZZ2hwVXUWgXF5/vnFF4cOhwAgG9RedO5iBgx/+ArQYi0nQaT1zz1+zuf6vVKtI5CQg5/KRZl2HspKsONXA3uuN+HKLGlpvRkfFRn8nmmmR/beurFn1y6cfvKnhLAGqYVG5Cwsu6Q4oTgARSr20gWov0eJS5glOUg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9FJwBfiihwwmjBgu4p+PWnI28A2PvSqR6JsyU7PqKac=;
 b=B8VujcWKRcSaYVMPVLHnDOjXOMgq83ZH6ONzbEQ8DsP3lLWse+Rhfyxmqm5tYZoh3AyfFU82qwqARql1/rDsoyhIF+9Hz75afToK/86/HEuJAqo5scS87zGWsiGHtDFq9IS7ifogPTWuaNP0cwl6Ml3nCSuDVwZVu/lJCTEUfmNw1sYTry4r3iFG8Ul2vbT4vSzBwz+JPT+MIpz1YiOJ1dCdN/BJ0fJ6RHeu6aOxjPsjczpasKxfqlWUEShRRrT5v5Dy4OV+Hmlvg0wHqFG8yNO3k0YVQEHJXJKyvJh5O9hm+47vcWfc37prEkoen2iMEdE/DsiM3cOI2We0+jf0aw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=softfail (sender ip
 is 84.19.233.75) smtp.rcpttodomain=cirrus.com
 smtp.mailfrom=opensource.cirrus.com; dmarc=fail (p=reject sp=reject pct=100)
 action=oreject header.from=opensource.cirrus.com; dkim=none (message not
 signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=cirrus4.onmicrosoft.com; s=selector2-cirrus4-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=9FJwBfiihwwmjBgu4p+PWnI28A2PvSqR6JsyU7PqKac=;
 b=QcrIB+UN84wheEGpZcn13IpGeElpGmUGaFkOJkwaa346h55yt/gQi2mGe963Ip7jUlk0fhUgBiudaS3pIAXfhzNFZAixudKq+niTFRL6viepW7FjQ5WrNzZkaBrv+xuyUeXcSYljgdx9GWBIiVDAJnIQNpOeeUOKDsaYIG/QLKs=
Received: from DM6PR08CA0038.namprd08.prod.outlook.com (2603:10b6:5:1e0::12)
 by MW4PR19MB6823.namprd19.prod.outlook.com (2603:10b6:303:207::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Mon, 14 Dec
 2026 11:55:21 +0000
Received: from DS2PEPF00006E24.namprd05.prod.outlook.com
 (2603:10b6:5:1e0:cafe::4a) by DM6PR08CA0038.outlook.office365.com
 (2603:10b6:5:1e0::12) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Mon,
 14 Dec 2026 11:55:21 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=softfail (sender
 IP is 84.19.233.75) smtp.mailfrom=opensource.cirrus.com; dkim=none (message
 not signed) header.d=none;dmarc=fail action=oreject
 header.from=opensource.cirrus.com;
Received-SPF: SoftFail (protection.outlook.com: domain of transitioning
 opensource.cirrus.com discourages use of 84.19.233.75 as permitted sender)
Received: from edirelay1.ad.cirrus.com (84.19.233.75) by
 DS2PEPF00006E24.mail.protection.outlook.com (10.167.23.217) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.6
 via Frontend Transport; Mon, 14 Dec 2026 11:55:20 +0000
Received: from ediswmail9.ad.cirrus.com (ediswmail9.ad.cirrus.com [198.61.86.93])
	by edirelay1.ad.cirrus.com (Postfix) with ESMTPS id 3248940655A;
	Mon, 14 Dec 2026 11:55:19 +0000 (UTC)
Received: from ediswws06.ad.cirrus.com (ediswws06.ad.cirrus.com [198.90.208.12])
	by ediswmail9.ad.cirrus.com (Postfix) with ESMTPSA id 1F114822554;
	Mon, 14 Dec 2026 11:55:19 +0000 (UTC)
From: Richard Fitzgerald <rf@opensource.cirrus.com>
To: broonie@kernel.org
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org,
        patches@opensource.cirrus.com
Subject: [PATCH 5/5] ASoC: cs35l56: Remove symmetric_rate on unidirectional DAIs
Date: Mon, 14 Dec 2026 11:55:18 +0000
Message-ID: <20261214115518.175744-6-rf@opensource.cirrus.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261214115518.175744-1-rf@opensource.cirrus.com>
References: <20261214115518.175744-1-rf@opensource.cirrus.com>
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
X-MS-TrafficTypeDiagnostic: DS2PEPF00006E24:EE_|MW4PR19MB6823:EE_
Content-Type: text/plain
X-MS-Office365-Filtering-Correlation-Id: 879db39e-a580-413f-291d-08df59d9211c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|61400799027|36860700016|376014|82310400026|16102099003|18002099003|22082099003|10067099003|261028144727099003|261026140227099003|261022075727099003|261022105027099003|261021123027099003|261009223027099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	Szsk/kyPvilHmJ8+FIr6gYYAWKElJsD8A4P+JzkHiXHDKhYJeVPHBmv0aZkAN4Vn6cz3VEtb22hIuFkaT5cczC1Te0dFYESjcZOWv2y0bqH4usGyGypLhPP/W2JZkXqdJTA6CyUnqMCr48Lg4cn1qvGWqGmbZXEnriPhhEp7ydc2YHRL8AwYoS8cS5ikQalDwT28rhlARNCf8ISIFwjEI7E6Fc/hiCH3RAvNMt4Lx9LNdhdcBsvLxNAXC9hN66negBPl/OGYLr9udG94C0yOh7EeZNe3Zaj9cg1h+AG1VS8nUp7/DN5DdgqRgmBG8re6s6D40ZiHfMutiRCrV7IwWUiGgK+NG0cB2AGN7BxpPOJUmR3ldXvE4ucD4HhwgQJPWVOmo29VNS7vSY6ZdZ5T/5xws0cccUSrgOkR3k2y+04VCBjSyajZpw6xwlnX+YtcvKouF/jMvUDtv/dx+ee8YPJcM1kmaNiRLWos9RmMpTrh3Lx0IJZTfMqTyV1tLvV3EWy/Y3OiG9WRxEFp2kSmBkWvdg1zSEntFkE6sAbTBSFZ1K2VJaC4mq+nDU0m7507GEJDorg0BP3ri+ij54yOTcwxawqCPvRHMnYdvnbniUI122brS3OtCoU0D7i1Oh/sJ8mYNzxnTvcAi1vM+bhni7flPFyrm0tkHNPtMVWfmNp9s5Pm0DJ4fb01uIm1AuPvzYmmaDkuv8rhIMo3Vp9X1w==
X-Forefront-Antispam-Report:
	CIP:84.19.233.75;CTRY:GB;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:edirelay1.ad.cirrus.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(61400799027)(36860700016)(376014)(82310400026)(16102099003)(18002099003)(22082099003)(10067099003)(261028144727099003)(261026140227099003)(261022075727099003)(261022105027099003)(261021123027099003)(261009223027099003)(56012099006)(11063799006);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	MmWoYkDjZPT6b8yHe1pYkU+8dq959MEMDfQfbCXvjpUB8DDJ1PZnLFKxKfsAWBIS92rqX02/6t0+w8TQ/oqGRRhXrNcMxklPPg56c5x9I1EffNV1NtYyZD2V7efxFrqoxppLZhtPaXX3/1Ygb0PwXMbjiBPXPlSiFgmcA2AldOMShQWY540e/0PP+vlR4xT/M3FfDbZRWJ2rN8sAYNWSF1+lWwAZrO5f4sO6A+lSyILz+ZalpRhoCGYUh7O59ZOHoRQREv0H2DvKZn1z+1VbRz5SaicbH2YdaV8YEC5nLpzi/aQB5pnEtQ98PzmqhVbLA6DGP6CSIYwfSv+ZwTK55IyxvEBwfhw9DzrqLfhYk/tT1OXD15pRz7NwVQUX/bd8qZauMg7GAfOSdJOVByfNCi8cfp3B1+zO8lIdIabLLTnZM2sMmhoGxnLs07ZbX5fl
X-Exchange-RoutingPolicyChecked:
	Y/wkVNpCaDSgVwledeiwKT+1UZYawRX7Av3TPbVrVIZ6oJRtrAXpVGz4DkRZdfNwxfBjI1kM6B8aMyRNmx6I8og/aRIgQ/Jm37JJAoqf/2RVAn6e6G+QIz8CYvb7JUfiuFjXfGSW4Y/07DNLlK0ILTJ0Dwld6lFl6Ct+wn3AyGhWSj02Vy9Pu/QEhYNk/cvDp08Qe7NW3Hk9ZFhOoqS+VK4qJTW0hjLh0S4wku4ZKZSYQQ6Fe5S6WwNfL734p8dbRSHWTG7oXDnXNtkNnbckJb8xBbT7W8GIzrIEd+30hfOWC4IQqMUp0q7xhARQ1fC2oaxZxahlN43fsjbORKJQbw==
X-OriginatorOrg: opensource.cirrus.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 11:55:20.5594
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 879db39e-a580-413f-291d-08df59d9211c
X-MS-Exchange-CrossTenant-Id: bec09025-e5bc-40d1-a355-8e955c307de8
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=bec09025-e5bc-40d1-a355-8e955c307de8;Ip=[84.19.233.75];Helo=[edirelay1.ad.cirrus.com]
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TreatMessagesAsInternal-DS2PEPF00006E24.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR19MB6823
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0NyBTYWx0ZWRfX7g37Q9yRFrDh
 NQsLgh1a+JA7N06/vwE2H5ZxGagB8B/sW5SFGbqhHEp2ZLZLPC5m+sx9h6W6XcSMZjwqybu4Euv
 U2XgUnagqU+LmdWs6lNlZYh6wql8mUTqPtpKUGhuxFDy8P1YMnWSKvRuLrRgptN0AFDZhIyZU/x
 QjFrUimFRQxjpQ0QZBksC8XwPbjGj36p7u5ggvQspjVjZ+U3EYrGuduA/w39jxqR43gHKP8HE7r
 vAsYL3xgW7G6mIqO3V7CwE56/tXg/KO+0Iy9zBMdAM+pJe8MV20JoZ5cNoUkRraqGl/Uuu2aCQ9
 x3EpiSQoqIiPm5ig2qD+pj9kdZuzYB05/KshkPuTKMp51dELH41oSX11rdXbIZvViQfUtJTZB38
 CFZiTQQVDyHTaReIHYe3aI6XV31pC7BJFH7w5W7iSxeEgKEn9DOeYhlA1c0IQ+NVYVHEIQ9Dv8K
 3mjC2bqzXlidi1ZGWig==
X-Proofpoint-ORIG-GUID: 3CdleBRirltcsoGiYQl-wUjmPQFXvjvv
X-Proofpoint-GUID: 3CdleBRirltcsoGiYQl-wUjmPQFXvjvv
X-Authority-Analysis: v=2.4 cv=VsO2kO2n c=1 sm=1 tr=0 ts=6b1fda2c cx=c_pps
 a=3IUGx84TntR8WEbolwO0nA==:117 a=h1hSm8JtM9GN1ddwPAif2w==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10 a=RWc_ulEos4gA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=iX4cTi3TZMoOKdANLEfx:22 a=Dj2-6B8FqX4mGL0U3gbX:22
 a=w1d2syhTAAAA:8 a=EcstWeDJYrbMtt2xjuwA:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0NyBTYWx0ZWRfXw4Gukqw4RZ86
 QPINhjC9sNbqjo36yIG47Z6KluCihTcyXytoNVLY5GjIKzj7ON7yyTu/xDt9T/kV2rIa1ou2cZC
 uExR+t/2nisiFWSTjObad0oXmWG2xBI=
X-Proofpoint-Spam-Reason: safe

Remove the symmetric_rate flag on the "cs35l56-sdw1" and "cs35l56-ot127"
SoundWire DAIs. These are unidirectional so the flag is redundant.

The symmetric_rate flag is a legacy of when these two DAIs were a single
bidirectional DAI. They were split into separate playback and capture DAIs
by commit 5547e7ca1220 ("ASoC: cs35l56: Split SoundWire DAI into separate
playback and capture") but that commit didn't remove the symmetric_rate
flag.

Signed-off-by: Richard Fitzgerald <rf@opensource.cirrus.com>
---
 sound/soc/codecs/cs35l56.c | 2 --
 1 file changed, 2 deletions(-)

diff --git a/sound/soc/codecs/cs35l56.c b/sound/soc/codecs/cs35l56.c
index 1cb7f745e82f..75bba26f686f 100644
--- a/sound/soc/codecs/cs35l56.c
+++ b/sound/soc/codecs/cs35l56.c
@@ -753,7 +753,6 @@ static struct snd_soc_dai_driver cs35l56_dai[] = {
 			.rates = CS35L56_RATES,
 			.formats = CS35L56_RX_FORMATS,
 		},
-		.symmetric_rate = 1,
 		.ops = &cs35l56_sdw_dai_ops,
 	},
 	{
@@ -767,7 +766,6 @@ static struct snd_soc_dai_driver cs35l56_dai[] = {
 			.rates = CS35L56_RATES,
 			.formats = CS35L56_TX_FORMATS,
 		},
-		.symmetric_rate = 1,
 		.ops = &cs35l56_sdw_dai_ops,
 	},
 	{
-- 
2.47.3

