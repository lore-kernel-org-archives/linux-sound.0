Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.149.25
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796295366;
	b=pnUMqZOOcXMCPXoN6jz2ABGrl81/10jw5C5KMBqX7xfK/XPa/Ek5i/SNBp5w1IoT5EBY
	 cmoktjwUtPxFGC+N8Fr8qMwOkTHv8bWkgqW5S+dif0IWu9GESQm6wwKna1YPnaJxxFDDP
	 5vPrTUKb3P58iu5I8woVVPnigbOrFheU8mSJPzRu8dvHruoJE5Nmi9RppJuZDJopRr2nh
	 LDxQumUrNG6iDIuyzNTEXhT4/IVleGJwgbVRay2MK8JFfHQJLb9fFanGmyOjx5csKNfgc
	 Yg23Ns1aF8os8VD5o41xZINFCmIuCw2ZrhimkYxmHX5jV5qyaqxKtQkmFG4k+mO3SAw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796295366;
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
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Reason;
	bh=5oFS04JAAWhd0VaV4PCvqhmK0ehz4YjAK1sVpPSAQm4=;
	b=MpOET3EN0YxiwcWUm0BAwI9V+0a2rBnRUP9fq7kUFqfVtu0k95TuxX2ejDrnsSgLWcKs
	 SZaYwihSRLzwRj5Pv3MyT8TjGstnb3Z91UJFg3hEWVh+pBCmVlvR+P+AMvg+0Fsyg/lha
	 t4gk2z2k79OCWywhErRRz8xzcFxSE9Q5a4vBKyOpavByAFMxI5PSNxpiK/bokculA1Ld4
	 lmxQVPbJtp/eDMNadSsl3fRrdHif1Xyj4vbs9OqPhTA6heStDtp7vp9ZrtvoedA7H8ZWB
	 FPFr8OCR4pDU6WzWRvPBCER6+HEDfeO4G+L0Edn3HfmhRLxrSL/OPmpRA6PSXRvxcxw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=opensource.cirrus.com;
	spf=pass smtp.mailfrom=opensource.cirrus.com;
	dkim=pass header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=AOiTG4O7;
	dkim=pass header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=SGP6jZlt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.149.25
Received: from mx0b-001ae601.pphosted.com (mx0a-001ae601.pphosted.com [67.231.149.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94319606A32C
	for <linux-sound@vger.kernel.org>; Thu,  3 Dec 2026 10:56:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94319606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=AOiTG4O7;
	dkim=pass (1024-bit key, unprotected) header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=SGP6jZlt
Received: from pps.filterd (m0077473.ppops.net [127.0.0.1])
	by mx0a-001ae601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3AtW963490233;
	Thu, 3 Dec 2026 04:55:33 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cirrus.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=PODMain02222019; bh=5oFS04JAAWhd0VaV4P
	CvqhmK0ehz4YjAK1sVpPSAQm4=; b=AOiTG4O7bV9RgCAQBd0aujw+vaprL7DWZ8
	c0mLr0De6+drdgAf3kkmlXp1xnBH3VY1Nd+Nn+jcGXB37xN+eIDdsgYXcF4efvJE
	/fcIMoTxJzsgcr7RqlVlEEt+TTCCtE9feWb8PTViS9F3wk7x6VsvSQuii7wosTIv
	hAluvCKn3kr3brf7K8xbvMWNRgF0gBEFMkpcQxt1wZLJTMhzq/9+gBXn2Vm2HLY5
	fnIKRaP6O37QyrE2sChS1cOYyqPmq2Uwax5vKWNFbvq5Ny+/3r3Pio2yiAdoEw9M
	swCtDAuXRy4B14ahDpyG1OAdE6a/w8ZxpijJEpcNr/oCE9NMHzng==
Received: from ch4pr04cu002.outbound.protection.outlook.com (mail-northcentralusazon11023141.outbound.protection.outlook.com [40.107.201.141])
	by mx0a-001ae601.pphosted.com (PPS) with ESMTPS id 4ja81vj9dc-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 04:55:33 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mZJoL0Ck46n+HrV2W+Pz8hSDnOhlN3O4MGS5I2lACUXCNx9ZFVH8w7GniKnoH24gHtK9Vsur0vK/39sTY90qOM3HsScMqK1uib2vovZNjz6lGERCdp9gqkCT/PzCw9O31P7nMoxD6PQFcJCP/VftojzRqEgI2UxVzHWANJNfa28g0R74cqLNCtmflw+QdrwhKYy1G+U55BXFYUcoH8HEuV9FXf64MR2rq32+Ug0CswzNcaMFiOeHFQygJRg9ghAfgF8MTZI43W0yoE0seTKE5bB7gqiY4HoG+oE4TLJfyqUdYkJXgGOHdeZKc5AzhFonBhmC740oyjwMlEZOHydJHg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=5oFS04JAAWhd0VaV4PCvqhmK0ehz4YjAK1sVpPSAQm4=;
 b=HQTNg05gPy4X/1WRBkZdEbWPY2iglzQCC4URy7fb0Z+H+ipYLYvNMYc+kX25rYITV7NCDViG0KNmWClCjJEirE3L54aLPSggj0STfOa8FeESZRwsQjSqnpWe0f6Lp45+/5I3QiZZv19QNDqELQ7hfiZ9I8Zj01U8ltu9IqgejuShzIQLBef/nMRVF7LG834OmG6k13A3kIBevLUKfTiyZS1QwmFbfDB9yWedRw9d49g5j4D26XhNJdedBeZK1cFlXMnVsthosEoVyBChSKjP/cr9gIUuO6FMhFGreS9edbvQJ5JIAkBCmr97xIwZp//Y/nbOpjgdICj03r1XkDKRPg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=softfail (sender ip
 is 84.19.233.75) smtp.rcpttodomain=cirrus.com
 smtp.mailfrom=opensource.cirrus.com; dmarc=fail (p=reject sp=reject pct=100)
 action=oreject header.from=opensource.cirrus.com; dkim=none (message not
 signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=cirrus4.onmicrosoft.com; s=selector2-cirrus4-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=5oFS04JAAWhd0VaV4PCvqhmK0ehz4YjAK1sVpPSAQm4=;
 b=SGP6jZlt4c3LOVjuHgTGdux3Hg72ilQhqkhnjQ5+fr89E8lP9XEOPIhGY/xGkaSc+Vor6dMK161y/78jfiqY6Taw4Z5DTiMSKMetZvkKWNfvLtwNUaBPir6M9Wq792znwtO3/N2NlgvIV7csH1fX/r1zHQMMA64Ro+ChyDTfFAo=
Received: from SJ0PR03CA0378.namprd03.prod.outlook.com (2603:10b6:a03:3a1::23)
 by DM6PR19MB4011.namprd19.prod.outlook.com (2603:10b6:5:22b::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Thu, 3 Dec
 2026 10:55:27 +0000
Received: from PH7PEPF0000000B.namprd04.prod.outlook.com
 (2603:10b6:a03:3a1:cafe::af) by SJ0PR03CA0378.outlook.office365.com
 (2603:10b6:a03:3a1::23) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.12 via Frontend Transport; Thu, 3
 Dec 2026 10:55:27 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=softfail (sender
 IP is 84.19.233.75) smtp.mailfrom=opensource.cirrus.com; dkim=none (message
 not signed) header.d=none;dmarc=fail action=oreject
 header.from=opensource.cirrus.com;
Received-SPF: SoftFail (protection.outlook.com: domain of transitioning
 opensource.cirrus.com discourages use of 84.19.233.75 as permitted sender)
Received: from edirelay1.ad.cirrus.com (84.19.233.75) by
 PH7PEPF0000000B.mail.protection.outlook.com (10.167.243.42) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6
 via Frontend Transport; Thu, 3 Dec 2026 10:55:26 +0000
Received: from ediswmail9.ad.cirrus.com (ediswmail9.ad.cirrus.com [198.61.86.93])
	by edirelay1.ad.cirrus.com (Postfix) with ESMTPS id EED51406540;
	Thu,  3 Dec 2026 10:55:24 +0000 (UTC)
Received: from opensource.cirrus.com (ediswmail9.ad.cirrus.com [198.61.86.93])
	by ediswmail9.ad.cirrus.com (Postfix) with ESMTPSA id CECB182026C;
	Thu,  3 Dec 2026 10:55:24 +0000 (UTC)
Date: Thu, 3 Dec 2026 10:55:23 +0000
From: Charles Keepax <ckeepax@opensource.cirrus.com>
To: Rafael Diniz <rafael@riseup.net>
Cc: Mark Brown <broonie@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>,
        Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
        patches@opensource.cirrus.com, linux-sound@vger.kernel.org
Subject: Re: [PATCH v4 1/2] ASoC: wm8731: activate the interface after the
 inputs, before the outputs
Message-ID: <axFKm39wVzqjvIag@opensource.cirrus.com>
References: <20261130201710.3737693-1-rafael@riseup.net>
 <20261130201710.3737693-2-rafael@riseup.net>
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
In-Reply-To: <20261130201710.3737693-2-rafael@riseup.net>
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PEPF0000000B:EE_|DM6PR19MB4011:EE_
X-MS-Office365-Filtering-Correlation-Id: 517c8169-a805-43b7-a92b-08df512bf06a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|23010399003|36860700016|61400799027|82310400026|16102099003|10067099003|56012099006|261021123027099003|261021121427099003|261026121527099003|261102123227099003|261009223027099003|18002099003|22082099003|11063799006|5023799004|4143699003|3023799007;
X-Microsoft-Antispam-Message-Info:
	V/yqX4rFlszR6ZXbTkLjFxQD9hoHQYYhpCFC4IWYRA1rRMm3QGkZhf+NiitXvvVbpAYUN4ucJVQ4KUCwJjKc3mTbPWeGUr9Jd606gOFAGVsI99Gdo7Aj13h+r/Xb90MDckvpf3/5BXKeKk5aWHMw8a77yYy+FRpNXjOjxRuH3wMHI5NMWh0y+K5IpUytI+9Jv1OvMpdg5fz39Cgu/eX/478pvXWGE+YFhopbgmn1tWYa/IPvmgJAaG+jQtoeilMyPozK+XRmxpLDPpLsGXlG8v6tBC8Jg47tLx6+M5k/E/FZtEI3JRLe4ZVoxoOLlRJE41/UxXUFxFP5a05cnKLaRelmrPX8Uc9GmJm6eKuKEAHW3E4GJ29ca7YLOOWhLxPHFLM1LNckmgG0+nSCiTy2rJoLgpd/fiyMR5yHj69q8aaozSO6voh+ZYKylghrS8CSQsBQkv/LDZV9arTYvHAXaACG3RfEhVKabJHeEdGwBUjNMDdn5bWmRU1MLXDJyHzRgK3HTBAO0quHsZdrQoY8x7MCvogemyiEDxD0KZWaqBj+ngUB/kBNIf05FS9gWsrWfDKDxvKMfU12vdWUuLXav4SOu0Yh/WIzvYCZ7gXlzX9xTKmmjzqDEd28XzJ7pV6DOf9eNXArb72HeYI//JJjAAR8xazEgB3dy9ao1nvWSZYcBqAUEa38v8v5iML6UZ9JG5IVvVSDDWo0sNPk16uKgg==
X-Forefront-Antispam-Report:
	CIP:84.19.233.75;CTRY:GB;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:edirelay1.ad.cirrus.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(23010399003)(36860700016)(61400799027)(82310400026)(16102099003)(10067099003)(56012099006)(261021123027099003)(261021121427099003)(261026121527099003)(261102123227099003)(261009223027099003)(18002099003)(22082099003)(11063799006)(5023799004)(4143699003)(3023799007);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	5IJA00qEIGFz/c2x5qsjLVgdTNy5dXt+MJRmiQcf9K+mQ9TKl1c7wRBgAzd3UgZgxB2Z8zcypxJ+gdiFU/ByuFCOyElanYVbpNJ1TldxpHAGPBOoJsj9zzN3PkwKHF18itv+EN0EkTXDUVZjrbtXiCEjPxiTKkMR6ltB6EuRpsPGLo0Ju/fPDfM+eaONmTH7eGDwfgTuMAjXEjk/REjPTjOkp1+nkdx0BriZBDjlnhE6C/2WqQX2yP6LsbEKjs+c5u1vQnuFl2jeMzySG+AMFxNc7qybv/rnYS45yKuZ7loqgR0NU+Ys1LhZAj45Fuo3Jv+DsImpGKvOug5TNMJhskqFEy/6z/jxk4+o9+lKPlKEWgJTBsAD/c9MwjrCCmQCZC2+nVKeK07ASV5AVTyIdbXteFP4mbOx4wRrDQDBVWLzxp+7eS9BnlXu+J7gFI4P
X-Exchange-RoutingPolicyChecked:
	BkvDW7uXsu6oM3DFKtHYt0iX+J11HvoNMHSfiQVDk19b++IkEFMt9dzbkfHPB1iRloFS0N7/JNo9GIw7/FQ6lFT1Bl21vA8ohJHQ/CMctEtqlPhzMvmZr4mkQzyEkEcW25gmNsbdTA3UCqFxsbnTQV7l36lq5E4CWRxtqnK2ETyTXC8RStANA/CBjGSqkL1gZTe1QYDPG9TSyWcusDADEI4bPQ0VY7AdPlt3JkBBndc+x65TA9d8x0yuUA4aI/zPBaYXWi0E5O1QeLJMalQjbKVwTCCVJrFYftx3NPxm4RYQwmJw2O8dzJNDoFi39mYcQKJwQEsXnktwOC7mNA17Rg==
X-OriginatorOrg: opensource.cirrus.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 10:55:26.5819
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 517c8169-a805-43b7-a92b-08df512bf06a
X-MS-Exchange-CrossTenant-Id: bec09025-e5bc-40d1-a355-8e955c307de8
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=bec09025-e5bc-40d1-a355-8e955c307de8;Ip=[84.19.233.75];Helo=[edirelay1.ad.cirrus.com]
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TreatMessagesAsInternal-PH7PEPF0000000B.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM6PR19MB4011
X-Proofpoint-GUID: KxAT4FTdDFZJkUfITGkhf7aN9iEuL3rB
X-Proofpoint-ORIG-GUID: KxAT4FTdDFZJkUfITGkhf7aN9iEuL3rB
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA0MyBTYWx0ZWRfXzIb3kXkFgAC8
 0aXSEMCDWbSFGz7jrbO6+QbLpth800mQKwrXNdq9Pm8WWyTyroFOqrQkXrZDN1PJga3rnNdwZRx
 Gjv4YTXipz+XrE+UkKTLCUcqZCSiUc0=
X-Authority-Analysis: v=2.4 cv=L7+I0OT8 c=1 sm=1 tr=0 ts=6b114aa5 cx=c_pps
 a=Fw0ky2jKRwgN+c0iFCliFA==:117 a=h1hSm8JtM9GN1ddwPAif2w==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10 a=RWc_ulEos4gA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=iX4cTi3TZMoOKdANLEfx:22 a=Dj2-6B8FqX4mGL0U3gbX:22
 a=zHXFYw0zd9Ad24ONBcAA:9 a=CjuIK1q_8ugA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA0MyBTYWx0ZWRfX6YdfSs/TLjdj
 CtTIYOCAOZitBBTnkHMJcd7pJr3ygpapsVaTINssdPQTAoAcfdvQypQ6ARqp38lQW0+PbBYT00W
 Pe8up0M7zd4ZNGrann8FNMwVZuYaj8cz6C4XjmtuQBzg4ZVjcUNGuRXzwK5SNF6kTWxxv608fsi
 Zr3JX+0eDmiSWbzCZ60E50GCVxuBxiJYC/22khMVWkMcdkfLzq5Jem8OTMVWne0XbdAru0fjgCB
 UefXk8bHyCiFhLNgYqgpbYFoFaaFZ5jsBUPfr8jbv2BPprFeQIwB4d0sruPcoYpV5qW4AKTQ+z8
 tApUTgnvmEva2SqqTy49rS4oktB/SwwY3SC14I68MRJTlLQHBjJl0YUHA+c81vIJ+EWU2gl+LGF
 lYROFT4bFkIl8JC2UycHdwf0rGu+K/aIN4fQlR+GyOaCRXfF1izL/tvsEf69iekxhHqoumskb7q
 Wkd4eynzBD+zx3+ayNA==
X-Proofpoint-Spam-Reason: safe

On Mon, Nov 30, 2026 at 08:17:08PM +0000, Rafael Diniz wrote:
> +static void wm8731_activate(struct snd_soc_component *component)
> +{
> +	snd_soc_component_update_bits(component, WM8731_ACTIVE,
> +				      WM8731_ACTIVE_ACTIVE,
> +				      WM8731_ACTIVE_ACTIVE);
> +}
> +
> +static int wm8731_converters_event(struct snd_soc_dapm_widget *w,
> +				   struct snd_kcontrol *kcontrol, int event)
> +{
> +	struct snd_soc_component *component = snd_soc_dapm_to_component(w->dapm);
> +
> +	switch (event) {
> +	case SND_SOC_DAPM_PRE_PMU:
> +		snd_soc_component_update_bits(component, WM8731_PWR,
> +					      WM8731_PWR_CONVERTERS, 0);
> +		break;
> +	case SND_SOC_DAPM_PRE_PMD:
> +		snd_soc_component_update_bits(component, WM8731_ACTIVE,
> +					      WM8731_ACTIVE_ACTIVE, 0);
> +		break;
> +	case SND_SOC_DAPM_POST_PMD:
> +		snd_soc_component_update_bits(component, WM8731_PWR,
> +					      WM8731_PWR_CONVERTERS,
> +					      WM8731_PWR_CONVERTERS);
> +		break;
> +	}
> +	return 0;
> +}
> +
> +static int wm8731_adc_event(struct snd_soc_dapm_widget *w,
> +			    struct snd_kcontrol *kcontrol, int event)
> +{
> +	wm8731_activate(snd_soc_dapm_to_component(w->dapm));
> +	return 0;
> +}
> +
> +static int wm8731_dac_event(struct snd_soc_dapm_widget *w,
> +			    struct snd_kcontrol *kcontrol, int event)
> +{
> +	struct snd_soc_component *component = snd_soc_dapm_to_component(w->dapm);
> +
> +	/* Otherwise the outputs' own event activates it */
> +	if (!(snd_soc_component_read(component, WM8731_PWR) & WM8731_PWR_OUTPD))
> +		wm8731_activate(component);
> +	return 0;
> +}
> +
> +static int wm8731_outputs_event(struct snd_soc_dapm_widget *w,
> +				struct snd_kcontrol *kcontrol, int event)
> +{
> +	struct snd_soc_component *component = snd_soc_dapm_to_component(w->dapm);
> +
> +	/* Not for the line bypass alone, with the converters down */
> +	if (!(snd_soc_component_read(component, WM8731_PWR) &
> +	      WM8731_PWR_CONVERTERS))
> +		wm8731_activate(component);
> +	return 0;
> +}
> +
>  static const struct snd_soc_dapm_widget wm8731_dapm_widgets[] = {
> -SND_SOC_DAPM_SUPPLY("ACTIVE",WM8731_ACTIVE, 0, 0, NULL, 0),
>  SND_SOC_DAPM_SUPPLY("OSC", WM8731_PWR, 5, 1, NULL, 0),
> -SND_SOC_DAPM_MIXER("Output Mixer", WM8731_PWR, 4, 1,
> +SND_SOC_DAPM_SUPPLY_S("Converters", 1, SND_SOC_NOPM, 0, 0,
> +		      wm8731_converters_event,
> +		      SND_SOC_DAPM_PRE_PMU |
> +		      SND_SOC_DAPM_PRE_PMD | SND_SOC_DAPM_POST_PMD),
> +SND_SOC_DAPM_MIXER("Output Mixer", SND_SOC_NOPM, 0, 0,
>  	&wm8731_output_mixer_controls[0],
>  	ARRAY_SIZE(wm8731_output_mixer_controls)),
> -SND_SOC_DAPM_DAC("DAC", "HiFi Playback", WM8731_PWR, 3, 1),
> +SND_SOC_DAPM_OUT_DRV_E("Outputs", WM8731_PWR, 4, 1, NULL, 0,
> +		       wm8731_outputs_event, SND_SOC_DAPM_PRE_PMU),
> +SND_SOC_DAPM_DAC_E("DAC", "HiFi Playback", SND_SOC_NOPM, 0, 0,
> +		   wm8731_dac_event, SND_SOC_DAPM_POST_PMU),
>  SND_SOC_DAPM_OUTPUT("LOUT"),
>  SND_SOC_DAPM_OUTPUT("LHPOUT"),
>  SND_SOC_DAPM_OUTPUT("ROUT"),
>  SND_SOC_DAPM_OUTPUT("RHPOUT"),
> -SND_SOC_DAPM_ADC("ADC", "HiFi Capture", WM8731_PWR, 2, 1),
> +SND_SOC_DAPM_ADC_E("ADC", "HiFi Capture", SND_SOC_NOPM, 0, 0,
> +		   wm8731_adc_event, SND_SOC_DAPM_POST_PMU),
>  SND_SOC_DAPM_MUX("Input Mux", SND_SOC_NOPM, 0, 0, &wm8731_input_mux_controls),
>  SND_SOC_DAPM_PGA("Line Input", WM8731_PWR, 0, 1, NULL, 0),
>  SND_SOC_DAPM_MICBIAS("Mic Bias", WM8731_PWR, 1, 1),

This looks slightly better I think this gets the power up to:

1) Power OSCPD
2) Power ADCPD/DACPD
3) Power MICPD
4) Set ACTIVE
5) Power LINEINPD
6) Power OUTPD

That still seems to have the LINEINPD in the wrong place to me
and it seems quite complex. Why the complex handling on the
active bit? It seems to be attempting to delay disabling the
active bit until the very end of the power down, but I was
expecting the power down to just basically be the inverse of the
power up. Is there an additional requirement in the datasheet I
am missing?

Thanks,
Charles
