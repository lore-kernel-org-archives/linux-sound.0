Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.149.25
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796389720;
	b=1+D7q3+MY6kxfsj2FcCJVrVKpU2DexPRiI+vgOEC0gmRpXRqsOPWIXtAchq2njAAk3xX
	 qfWx3c9wULRJId7q1XKLWRgnI7COuLu/ztY8FzY1OifnDuf2PCVsTADUiwhLrUdM6kPNv
	 Z11bZlorqHsBsa4y/Nyvbh0U+H6nbTEtYTHEteOZyULukWtqOGwrQhtUeR3Y1VjWPZba/
	 zUGW6X5J8OschVjCu98UXtox50yVPa8FEaiuporq3ALUVRSeiPYY9OY72JdIvXGNJbM+X
	 RL4b3cDHaGziUSlEXVDTBXs230MxRdJ2c/wbxqAHfBQKDHL+ynBaOFF7tFU7IPF6MIA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796389720;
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
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Reason;
	bh=gcGBaYIrInVc44tcVHLaH06Ut5qQ4RxQap1O3JW1cNQ=;
	b=DCAZQQL69sCaS5rvseYtAlHLzqeOQ1WXhxT7fWVtKn7MH5cD2mwx9uy+Q7hqwwBkoms1
	 O3tBtj06A50TWkHSjMfrazDUG5PH22FHN/B/KUKZNIc4y7JPYVsSfKKFapKVx2+BWMm+p
	 5Jh4JLfCko/ITdRXnNomk6ChMpIqM6KlSbIX2hEBHsRkl2lBDB0GfzxVLSCtjmGfwaLKC
	 li4a5W3WHlRf8T7yJAzeZIjyMz1y4qyB9Af8Q73XHG24iFrxnMoaj+h7SPGnPsEGZTbQ7
	 8N7spaYMgWmlWkQSXzpSZtcWtu0TKmFkt6DRNfSaTsqYaF22OVWa/Gr92yN6ltYrJHA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=opensource.cirrus.com;
	spf=pass smtp.mailfrom=opensource.cirrus.com;
	dkim=pass header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=TxZOHHMt;
	dkim=pass header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=nKysPTKH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.149.25
Received: from mx0b-001ae601.pphosted.com (mx0a-001ae601.pphosted.com [67.231.149.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 404E5606A322;
	Fri,  4 Dec 2026 13:08:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 404E5606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=TxZOHHMt;
	dkim=pass (1024-bit key, unprotected) header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=nKysPTKH
Received: from pps.filterd (m0077473.ppops.net [127.0.0.1])
	by mx0a-001ae601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4CXEAf1767567;
	Fri, 4 Dec 2026 07:08:37 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cirrus.com; h=cc
	:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=PODMain02222019; bh=gcGBaYIrInVc44tc
	VHLaH06Ut5qQ4RxQap1O3JW1cNQ=; b=TxZOHHMteJxXuM3SgL+TBCETvoeuY/4B
	xEe2DytU/STQIxN7WiC7LRKl5nKc6qPKYGTCipIvGsAFpPO49i80nnWTbgDqDUig
	HM3AxCL7Y4PlGM/UhSVxPIXMsMpDloTxJadU4FnWXj39zysVJbv32ODHT+DEG7UH
	AGg1/IMuZ/9a+gPJdO89mXhROHlbyswaM3rTJdkKPvPrXQEM+BmrcDAu5wfrlUWm
	+sDqFYRMk9Uh3MUj0Lbaj3+f9s9+jJhPiOR/1lopgnwhWzKnfuiKhKahkb0CUjz/
	DqS7/XdRp/KQYKrLrjU6oB1kCPVL0PUfvDeBCacDsiNE/J3o8AUxPQ==
Received: from bl2pr02cu003.outbound.protection.outlook.com (mail-eastusazon11021079.outbound.protection.outlook.com [52.101.52.79])
	by mx0a-001ae601.pphosted.com (PPS) with ESMTPS id 4jbq970gp4-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 04 Dec 2026 07:08:36 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qJ7mYcv/dzCvu1dCzJDbzCxppuqdIEyaNNKQMQk9X94cTAg3LM5kaq9Aekmgy1RT+flnGQbyAgxKCiqHl8EDT/oxqsmlsK//h7ssYxvrgKAHIOaBx8fw4Ef2PetpDhmvXrKhYcLqqIAC9+ahvhhRmy7CXC6n4k/9I1LiYMd5ATT0+PX6RQMLpmirw5Sr/UahSRLRGm1KngW8C3VkW0gH9s/zrg8qafcvREWLtfTrwV3tWFS1KpuVE7gkF7vUuBcAZDEfhtrmZucUvtfEsM6UdA/6OASHQSaOY5VHAz01Q4rwa2GZcqsows6Lezb83twI4sx5epWsaUSby+oMI6WvhA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=gcGBaYIrInVc44tcVHLaH06Ut5qQ4RxQap1O3JW1cNQ=;
 b=nTtcjfQj0eFM/hhS2STbPnCYRjJjnkj3XHLSEMBGwnsUL7/i2cPrt4kvbN0Gc97nbutIHy3aiCO3kpw/fSCh/6+vZ5dKSrSERy8Z2Lid8hGh2HM67lUNU4luhHbo0//cIK29DpnumTyXdCQ7Yaidy2RPdW25s7t7LfgTzONw1jWKFbVtKzXFbS0+teh3PuGyQNffH07FF4OJOXunTqit3TeRLUrOc0vEgBxST8dFI/OkDqEc0uSqUUAJMyUtZR4B7voqtWHIA085ifylYO60gPuTs1SHxWMdSEPk2rayrMqzoryO4DukVwy5272LmBmOKn+HX42YXb8jsfyc9lGkZQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=softfail (sender ip
 is 84.19.233.75) smtp.rcpttodomain=cirrus.com
 smtp.mailfrom=opensource.cirrus.com; dmarc=fail (p=reject sp=reject pct=100)
 action=oreject header.from=opensource.cirrus.com; dkim=none (message not
 signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=cirrus4.onmicrosoft.com; s=selector2-cirrus4-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=gcGBaYIrInVc44tcVHLaH06Ut5qQ4RxQap1O3JW1cNQ=;
 b=nKysPTKH8l3FGsBy7DwfioRGu9cu0Wo9QOnZZKoFhwSD8oPZ0OnrKCcgxH3XXVN4/GMq5bJB1y47LMSxgulH2Uu39yHpGBItNF+6rUwEhvgOmRb4XcDTBqFdeyCr0OCk/QrSMe4H5eSnGxn8j3reRtx6cfIPZfr47Zh85EWVuuo=
Received: from SJ0PR13CA0125.namprd13.prod.outlook.com (2603:10b6:a03:2c6::10)
 by DS6PR19MB997408.namprd19.prod.outlook.com (2603:10b6:8:460::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 13:08:30 +0000
Received: from BY1PEPF00026966.namprd05.prod.outlook.com
 (2603:10b6:a03:2c6:cafe::3) by SJ0PR13CA0125.outlook.office365.com
 (2603:10b6:a03:2c6::10) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.7 via Frontend Transport; Fri, 4
 Dec 2026 13:08:30 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=softfail (sender
 IP is 84.19.233.75) smtp.mailfrom=opensource.cirrus.com; dkim=none (message
 not signed) header.d=none;dmarc=fail action=oreject
 header.from=opensource.cirrus.com;
Received-SPF: SoftFail (protection.outlook.com: domain of transitioning
 opensource.cirrus.com discourages use of 84.19.233.75 as permitted sender)
Received: from edirelay1.ad.cirrus.com (84.19.233.75) by
 BY1PEPF00026966.mail.protection.outlook.com (10.167.244.150) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6
 via Frontend Transport; Fri, 4 Dec 2026 13:08:29 +0000
Received: from ediswmail9.ad.cirrus.com (ediswmail9.ad.cirrus.com [198.61.86.93])
	by edirelay1.ad.cirrus.com (Postfix) with ESMTPS id 3C8BB406540;
	Fri,  4 Dec 2026 13:08:28 +0000 (UTC)
Received: from ediswws06.ad.cirrus.com (ediswws06.ad.cirrus.com [198.90.208.12])
	by ediswmail9.ad.cirrus.com (Postfix) with ESMTPSA id 2E7CC82026C;
	Fri,  4 Dec 2026 13:08:28 +0000 (UTC)
From: Richard Fitzgerald <rf@opensource.cirrus.com>
To: broonie@kernel.org
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org,
        patches@opensource.cirrus.com
Subject: [PATCH] ASoC: cs35l56: Use RUNTIME_PM_OPS() instead of SET_RUNTIME_PM_OPS()
Date: Fri,  4 Dec 2026 13:08:27 +0000
Message-ID: <20261204130827.2363478-1-rf@opensource.cirrus.com>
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
X-MS-TrafficTypeDiagnostic: BY1PEPF00026966:EE_|DS6PR19MB997408:EE_
Content-Type: text/plain
X-MS-Office365-Filtering-Correlation-Id: b1563ccf-dd2e-4d54-ea62-08df5207b14f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|61400799027|36860700016|23010399003|376014|82310400026|30052699003|18002099003|16102099003|10067099003|56012099006|261102130727099003|261021123027099003|261102123227099003|261026121527099003|261021121427099003|261009223027099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info:
	SNYALis3wzKruZvdbX4/0ckV7RDYw8l3+a7slQehUYiLSMWG/KN7ONXfJmQeB3wqo8gGLaUBIe0AcbTx2yEU7DRmhVq6fC47t4Xbue0kaSQ6w0dsm9eppw2hl9mYdk0G5ZB2XL8qIdkoSJgtEhzGxR2EW/ecbU0NOQzJqp6BGza8qiUBR9mhahuumrzfIPPatEoJQ6yvfz492PbFm0rewWyxSoFK5bc3e5+oaysUFCR+U7BM5mzi1u35GXAWmahTkvbgzKH9F74uWA1hLCvA0QfybU6fr3cvSfGsvCrXPyaZ6yFLlFY5pXBVlIrHqnqpUh3gvIQSuzuN6k9rTzQo4iOnjBcgWO2dg6iKGrws1dyu8/yc0HYfW2xOlnUEWeAWqnJp47l4VRjuB/cfjhiyDcCAmyMuGS+InE3G3LFuCX1yASitlPzaOeD8OlPmNGpj0XX3xXrXMjzLnFLV3MSyTBCUeiV9SjJhkJ0thzvM/SiHEW8ruIL8PR67snXzJOV+FxFw0jXqfmoPSTYjspTsihjExN53eVcVoeERhWUloZgBw1/JyRqH4H0uwW+/4Qx2DFi8+PJhC2tC9TZmlIfP9PkKfUyecZwMBpLhTCfL9CRbyQXmVOy3YocPKHlUHg/3L2yDCj4BkaOkoQJj8MR9DoTSmx9TIoPuIwYNTXH+Vm0f9/PmKQek4wtv+0Fmk8rURjTgy2CLk4OWJS/PGPEfjA==
X-Forefront-Antispam-Report:
	CIP:84.19.233.75;CTRY:GB;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:edirelay1.ad.cirrus.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(61400799027)(36860700016)(23010399003)(376014)(82310400026)(30052699003)(18002099003)(16102099003)(10067099003)(56012099006)(261102130727099003)(261021123027099003)(261102123227099003)(261026121527099003)(261021121427099003)(261009223027099003)(11063799006)(6133799003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	3IJHGha73xZFu3SWoHwNKMR1hzaKjemg3Z2aoay1LW9Mi2SuUEpK/zCD/Fz62Avc9Lyqeq0qXurGCTrgeRV3e3bnusuSp+JKTWVfJxQDZNonhrj5dtIxEOJAr9gpiWFz1XqKXTXXrs3hZUhGLra2kDgLvAzCZlCiSpSuhUEs/pNnObThXrE/t1gyJOwI9vVrA8Hsd2ca2R7XNe9wSLCvhY+1mfaeVsphQS2VAuIL5ui+soIy3Q1n625L7JzEk2UyY7g6WGbPipkNNgdk5B7M2KeqZxdS1xFnNxqy3S1KM0cvxyCxM3kvCH2mu5UY5a9Rs3weudtmWnX9k88kRcqivhNNuSclQwdAsMxQGU5WtIrDy/MroLnV0jO3qDem/+0aRv5II9RlgN6tRs+Y0PEWqQLB1AnSGSXhHaxp81K8zHtlrPMEHYbxuqyq/WeSSpoS
X-Exchange-RoutingPolicyChecked:
	UkNW95YXcu9e1FB7xCE8ZnUxIA+qLcvY6HEFTRcxtyX8StppKxDF/sRFrD02tE2bSslwayFhWB+7upI6Lc1WfBmGu5o1ubUZ3i5zGoRWqhQx/Ifuf+RX6nObSATG9ptr4BueWtb1tKlT4v5m2mdIwXMoGcSCQY+VwxR59/vNgXUbMEh0OUhhR3vF2E+0wA0buvw/vaRCV/1g1P6zgWoXzEP8I6TJHawGKjw3Orn5BGxXHNqG5pfz1A4E6Wxad3CWKyIkK+XLlsrIEi+RcmmTQA/3rxbQB0SD+ofBhHSU/WyEVchwHhy5CcsN5D+cDRqeQd1ZbO1RBY9UtmWoh0APpw==
X-OriginatorOrg: opensource.cirrus.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 13:08:29.9736
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: b1563ccf-dd2e-4d54-ea62-08df5207b14f
X-MS-Exchange-CrossTenant-Id: bec09025-e5bc-40d1-a355-8e955c307de8
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=bec09025-e5bc-40d1-a355-8e955c307de8;Ip=[84.19.233.75];Helo=[edirelay1.ad.cirrus.com]
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TreatMessagesAsInternal-BY1PEPF00026966.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS6PR19MB997408
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA1MiBTYWx0ZWRfX2QuMCamt/3CF
 +lewgaA2G+v++2JLnK0hg9XbXBguhY7u6SqBt0WYL0GqpA7oEy+HfVAQOkGn+KqW0LRy3DeZyWk
 X8j4kTFDZLUQjvjKo4YIuvlRtKjvOjcpPL0vnt56b9TVUx5YM8Z0q7q8bSlsW1UjrPWKIPOIxOo
 zvp4F/3cU2umkrCkEuZWmmRkka7lP/s6NzrBddb58CA1M7QVdVbRIMOe6feARUhw/69Qu1ufjMw
 6Bg8y9xthXkRTeAKCjoncJfCytupxrIdxe3zZ+FhUSIMGZeE2MnsHLNZ4svuqN3k2N2no5+zxdn
 q1vDJIAjibRVvnW9pUdJztwEuLT+DZTCQU24xvUKbFx6hoO7fipHgCO2dR+F6dN5jJ9Oe6yreyd
 i5+Sa/3IJj9CtYDZqGVEHC7Pcd4wZluJwiTrbi4jwfEC7jFRH/TwsTwdXDtJW4jrVhPHfXy7PW7
 4m+xljIRrseqZ/yfgoQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA1MiBTYWx0ZWRfX+jvtT7NeV50F
 PwmhI45wNCTHEDEBIuQiUbFVNsVzS/0DwRme1YdYGpZsCnZjSMFPCobSdg86SZgvsnRRAqYwsw2
 vAi8y0nQdn3InId4kBw3DUhi3snNxfA=
X-Proofpoint-ORIG-GUID: n6H2Q8ra-tzZTzpy_gHaFCoMjUAggQQ3
X-Proofpoint-GUID: n6H2Q8ra-tzZTzpy_gHaFCoMjUAggQQ3
X-Authority-Analysis: v=2.4 cv=S7BMU4sP c=1 sm=1 tr=0 ts=6b12bb54 cx=c_pps
 a=Lzux+ftsp8NJ2nFuhgYiNA==:117 a=h1hSm8JtM9GN1ddwPAif2w==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10 a=RWc_ulEos4gA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=iX4cTi3TZMoOKdANLEfx:22 a=Dj2-6B8FqX4mGL0U3gbX:22
 a=w1d2syhTAAAA:8 a=Nv0SjupR1eXx6xNPcmQA:9
X-Proofpoint-Spam-Reason: safe

Use the newer RUNTIME_PM_OPS() macro so we can remove all the
__maybe_unused attributes on the functions.

Also remove the #if conditional around the cs35l56_pm_ops_i2c_spi
instantiation, because this was requiring a couple of the __maybe_unused.
The conditional was to allow dropping the PM functions for I2C/SPI if the
driver was built without I2C/SPI support. But the size of code and data
removed by the #if was trivial, and standard downstream distro kernels
include the I2C/SPI support.

Signed-off-by: Richard Fitzgerald <rf@opensource.cirrus.com>
---
 sound/soc/codecs/cs35l56-sdw.c | 10 +++++-----
 sound/soc/codecs/cs35l56.c     |  8 +++-----
 2 files changed, 8 insertions(+), 10 deletions(-)

diff --git a/sound/soc/codecs/cs35l56-sdw.c b/sound/soc/codecs/cs35l56-sdw.c
index 770a5fcd843f..f53797f89479 100644
--- a/sound/soc/codecs/cs35l56-sdw.c
+++ b/sound/soc/codecs/cs35l56-sdw.c
@@ -337,7 +337,7 @@ static const struct sdw_slave_ops cs35l56_sdw_ops = {
 	.update_status = cs35l56_sdw_update_status,
 };
 
-static int __maybe_unused cs35l56_sdw_handle_unattach(struct cs35l56_private *cs35l56)
+static int cs35l56_sdw_handle_unattach(struct cs35l56_private *cs35l56)
 {
 	struct sdw_slave *peripheral = cs35l56->sdw_peripheral;
 	int ret;
@@ -358,7 +358,7 @@ static int __maybe_unused cs35l56_sdw_handle_unattach(struct cs35l56_private *cs
 	return 0;
 }
 
-static int __maybe_unused cs35l56_sdw_runtime_suspend(struct device *dev)
+static int cs35l56_sdw_runtime_suspend(struct device *dev)
 {
 	struct cs35l56_private *cs35l56 = dev_get_drvdata(dev);
 
@@ -368,7 +368,7 @@ static int __maybe_unused cs35l56_sdw_runtime_suspend(struct device *dev)
 	return cs35l56_runtime_suspend_common(&cs35l56->base);
 }
 
-static int __maybe_unused cs35l56_sdw_runtime_resume(struct device *dev)
+static int cs35l56_sdw_runtime_resume(struct device *dev)
 {
 	struct cs35l56_private *cs35l56 = dev_get_drvdata(dev);
 	int ret;
@@ -398,7 +398,7 @@ static int cs35l56_sdw_system_suspend_prepare(struct device *dev)
 	return 0;
 }
 
-static int __maybe_unused cs35l56_sdw_system_suspend(struct device *dev)
+static int cs35l56_sdw_system_suspend(struct device *dev)
 {
 	struct cs35l56_private *cs35l56 = dev_get_drvdata(dev);
 	int ret;
@@ -485,7 +485,7 @@ static void cs35l56_sdw_remove(struct sdw_slave *peripheral)
 
 static const struct dev_pm_ops cs35l56_sdw_pm = {
 	.prepare = cs35l56_sdw_system_suspend_prepare,
-	SET_RUNTIME_PM_OPS(cs35l56_sdw_runtime_suspend, cs35l56_sdw_runtime_resume, NULL)
+	RUNTIME_PM_OPS(cs35l56_sdw_runtime_suspend, cs35l56_sdw_runtime_resume, NULL)
 	SYSTEM_SLEEP_PM_OPS(cs35l56_sdw_system_suspend, cs35l56_system_resume)
 	LATE_SYSTEM_SLEEP_PM_OPS(cs35l56_system_suspend_late, cs35l56_system_resume_early)
 	/* NOIRQ stage not needed, SoundWire doesn't use a hard IRQ */
diff --git a/sound/soc/codecs/cs35l56.c b/sound/soc/codecs/cs35l56.c
index 34588245a8f3..6be0e7eb23d7 100644
--- a/sound/soc/codecs/cs35l56.c
+++ b/sound/soc/codecs/cs35l56.c
@@ -1614,14 +1614,14 @@ static const struct snd_soc_component_driver soc_component_dev_cs35l56 = {
 	.suspend_bias_off = 1, /* see cs35l56_system_resume() */
 };
 
-static int __maybe_unused cs35l56_runtime_suspend_i2c_spi(struct device *dev)
+static int cs35l56_runtime_suspend_i2c_spi(struct device *dev)
 {
 	struct cs35l56_private *cs35l56 = dev_get_drvdata(dev);
 
 	return cs35l56_runtime_suspend_common(&cs35l56->base);
 }
 
-static int __maybe_unused cs35l56_runtime_resume_i2c_spi(struct device *dev)
+static int cs35l56_runtime_resume_i2c_spi(struct device *dev)
 {
 	struct cs35l56_private *cs35l56 = dev_get_drvdata(dev);
 
@@ -2436,14 +2436,12 @@ void cs35l56_remove(struct cs35l56_private *cs35l56)
 }
 EXPORT_SYMBOL_NS_GPL(cs35l56_remove, "SND_SOC_CS35L56_CORE");
 
-#if IS_ENABLED(CONFIG_SND_SOC_CS35L56_I2C) || IS_ENABLED(CONFIG_SND_SOC_CS35L56_SPI)
 EXPORT_NS_GPL_DEV_PM_OPS(cs35l56_pm_ops_i2c_spi, SND_SOC_CS35L56_CORE) = {
-	SET_RUNTIME_PM_OPS(cs35l56_runtime_suspend_i2c_spi, cs35l56_runtime_resume_i2c_spi, NULL)
+	RUNTIME_PM_OPS(cs35l56_runtime_suspend_i2c_spi, cs35l56_runtime_resume_i2c_spi, NULL)
 	SYSTEM_SLEEP_PM_OPS(cs35l56_system_suspend, cs35l56_system_resume)
 	LATE_SYSTEM_SLEEP_PM_OPS(cs35l56_system_suspend_late, cs35l56_system_resume_early)
 	NOIRQ_SYSTEM_SLEEP_PM_OPS(cs35l56_system_suspend_no_irq, cs35l56_system_resume_no_irq)
 };
-#endif
 
 static int cs35l56_reboot_notify(struct notifier_block *nb,
 				 unsigned long action, void *data)
-- 
2.47.3

