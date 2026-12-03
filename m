Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.152.168
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796307278;
	b=jbYjyiy5YGRGEet/MnpfyGzhwBpIq1QNsKlzfhVrgcPrm/VYHmVCTn4uPbeifBALwjBn
	 uydF4LDeOnCUwm1+0eyX9TELlBcYjySE299cCTasrsAK968/n9dzPCxmi8trlajmAUXbI
	 lBmMBbokzdtV4GpMnQLfQ2J1392VqfaT3oVoW7dhBpdW4uRm4YD6L/orkC75B/eEOSZnS
	 00y6IMrlLsqCku/d5icUUm6k84JUwcnHWL4+SjFEYMo1X+iptdW1/Sk6J6vU6SlXxeAlB
	 uq256gXBuRyOYcCaQqQRC+9Q764vpFPFS6HmOR/0fYyqqtNlexpdZZngPsGcGj3YEPg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796307278;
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
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Reason;
	bh=VTTdcuY25eUbYi02Gkppsfw0ND+hPCMKG8DxqLp9gAw=;
	b=khlQ4jSbEQpbW7Rj9pSdw/FjvXKhY9NHDP4yb3T9sER1DLSTEMC92+doCIBkC6QiDvOY
	 wPrYhil1dydUyv6exRlcn4Wp2P1kdn2QiB5mj7/Yz4akelZw8M4yn8x3j6+8vZfDI4uQ9
	 IW6WE/pF9OTFFodNAKFUhRXuU+7zpEjyIL3XSpx5LJjNrC0h/eoiv25Gq3lrewAwZbNz4
	 1eDoMzPj5A9zfYjGUT+0+awJYeJTQrTxfHnyPFeBHVDLZdlkd8boITvk/ejsjfLAY4b16
	 oHkx+5SMhySHGBKsAynXrFnqYHGRstAFAzjhLZLGt3ssDtAbvLjEGB3LqQIXL4OTtgA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=opensource.cirrus.com;
	spf=pass smtp.mailfrom=opensource.cirrus.com;
	dkim=pass header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=RJpyoF+8;
	dkim=pass header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=SCMYWJLS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.152.168
Received: from mx0b-001ae601.pphosted.com (mx0b-001ae601.pphosted.com [67.231.152.168])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DF1F606A6A9;
	Thu,  3 Dec 2026 14:14:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DF1F606A6A9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=RJpyoF+8;
	dkim=pass (1024-bit key) header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=SCMYWJLS
Received: from pps.filterd (m0077474.ppops.net [127.0.0.1])
	by mx0b-001ae601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3ClfC33016682;
	Thu, 3 Dec 2026 08:14:22 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cirrus.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	PODMain02222019; bh=VTTdcuY25eUbYi02Gkppsfw0ND+hPCMKG8DxqLp9gAw=; b=
	RJpyoF+8sXFH+798aGY/P0XkiXdmISwGa3t9CCXhOXWSg4gvU8TvodMggdrf3gbE
	QUlyWQagYz9g9ZoawVdqjzgGE088WgbCCTdcAlaHctza6Q8pC019JrETU1LCzw93
	7AFsfyo4hlstZLUYEIvR1fL5gPR9PSQTUacIhGj7oZKRDxGQhCx3rqfql1W2zTRy
	X3YsVczkyka05mcSCACMrpF7FyBlKYp0iWWh94RKW46Cgw9ofGGnXiLHA5burXIv
	DDeKraBSC+z3XmqovcgJtkZ09q7Iyp/CamOsBxK5niVUQe2rwFeuBKpd9NA5LQB2
	DW/Vn0v+oRIMnmArhoHHqw==
Received: from ph7pr06cu001.outbound.protection.outlook.com (mail-westus3azon11020118.outbound.protection.outlook.com [52.101.201.118])
	by mx0b-001ae601.pphosted.com (PPS) with ESMTPS id 4ja81fjrka-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 08:14:21 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=cr/5XQcQA3AtNKw4oLW7ZHojkwFOP+xMsV/0UIAYv/yH3gLOKYiGLHQ/GMaWpA5IqSz++HDDjqZzW8eYuIZAPuztEaPQS70dlXsiZ9DOcj7l/Iwb9lB5hEcBYGWmaEm25uL9Fp0JHa3u9FlO3osrJmijEOVmQiXHz8CjGUZfyC/JRwuK8mO6jmjIPCDnnPIHf3bm52fQPjUKh5k1yEhHSrWJJzA/tf593OA/C2UYv9I5czXCP3r3AaNJx7BoEktBhvZCpP9k0DByVj7VBIcpjA7EelFvtbCl2YTDORqkEYvj+zCCYDQpovrgVPAbi5SMTjuMmmW2CGwTJ24VUSRxIg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=VTTdcuY25eUbYi02Gkppsfw0ND+hPCMKG8DxqLp9gAw=;
 b=vTXBWSCqxRx3wMOwnL+ivVOJo6Rr8A0mRgLKefM2863zNdYOmYrAcaI0TWeNYDWuWpRsUrPqwslxwlAL97jgVYczjyu/w3zt+Qc4Xq9DjXf9+ROA6Xw+zHUKnDPrljsLvNVO0vDrlCsB/xuzyCfIz846veI0rhfDEaXROGBikpEYPWm5TQdHyl8sJyc5Xvk+p40u5CIf4br8QawFWfFfF/qUMZJp/3Zs6cYb7+fsFPBiYEcsLAHrX+ckCw9gPQQPOOf5IkcW852kygfMIrNhyY8ciEIzja3Q3DvXU1oWtgeOJQcwmw9XEowQvP8UjJfRKGj18pP9skho/tJoKTnQ7w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=softfail (sender ip
 is 84.19.233.75) smtp.rcpttodomain=cirrus.com
 smtp.mailfrom=opensource.cirrus.com; dmarc=fail (p=reject sp=reject pct=100)
 action=oreject header.from=opensource.cirrus.com; dkim=none (message not
 signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=cirrus4.onmicrosoft.com; s=selector2-cirrus4-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=VTTdcuY25eUbYi02Gkppsfw0ND+hPCMKG8DxqLp9gAw=;
 b=SCMYWJLSnc8+vx6hbDKHySXL/wJpyAG1Oe+iHLzOk0zg2GBvc4CbEz8Q1zY9GwFKOa2Eze+06tOHF11MuvqXk9KaXAqY3nNFu42TQivKnTakDGfkaW8eZ0dGL4bnKMfa02EdCyyHNYiqQBivbsvBoiPR4v4u4szTU59qV+DKQ6w=
Received: from SJ0PR03CA0337.namprd03.prod.outlook.com (2603:10b6:a03:39c::12)
 by DS0PR19MB7424.namprd19.prod.outlook.com (2603:10b6:8:142::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Thu, 3 Dec
 2026 14:14:17 +0000
Received: from SJ1PEPF000037AE.namprd03.prod.outlook.com
 (2603:10b6:a03:39c:cafe::72) by SJ0PR03CA0337.outlook.office365.com
 (2603:10b6:a03:39c::12) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.12 via Frontend Transport; Thu, 3
 Dec 2026 14:14:16 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=softfail (sender
 IP is 84.19.233.75) smtp.mailfrom=opensource.cirrus.com; dkim=none (message
 not signed) header.d=none;dmarc=fail action=oreject
 header.from=opensource.cirrus.com;
Received-SPF: SoftFail (protection.outlook.com: domain of transitioning
 opensource.cirrus.com discourages use of 84.19.233.75 as permitted sender)
Received: from edirelay1.ad.cirrus.com (84.19.233.75) by
 SJ1PEPF000037AE.mail.protection.outlook.com (10.167.244.183) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6
 via Frontend Transport; Thu, 3 Dec 2026 14:14:15 +0000
Received: from ediswmail9.ad.cirrus.com (ediswmail9.ad.cirrus.com [198.61.86.93])
	by edirelay1.ad.cirrus.com (Postfix) with ESMTPS id 5B6F3406552;
	Thu,  3 Dec 2026 14:14:13 +0000 (UTC)
Received: from lonswws02.ad.cirrus.com (lonswws02.ad.cirrus.com [198.90.188.42])
	by ediswmail9.ad.cirrus.com (Postfix) with ESMTPSA id 2B4A782026C;
	Thu,  3 Dec 2026 14:14:13 +0000 (UTC)
From: Stefan Binding <sbinding@opensource.cirrus.com>
To: Mark Brown <broonie@kernel.org>, Jaroslav Kysela <perex@perex.cz>,
        Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org,
        patches@opensource.cirrus.com,
        Stefan Binding <sbinding@opensource.cirrus.com>
Subject: [PATCH v3 4/8] ALSA: hda/cs35l41: Split System Suspend/Resume callbacks
Date: Thu,  3 Dec 2026 14:13:06 +0000
Message-ID: <20261203141359.150688-5-sbinding@opensource.cirrus.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203141359.150688-1-sbinding@opensource.cirrus.com>
References: <20261203141359.150688-1-sbinding@opensource.cirrus.com>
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
X-MS-TrafficTypeDiagnostic: SJ1PEPF000037AE:EE_|DS0PR19MB7424:EE_
Content-Type: text/plain
X-MS-Office365-Filtering-Correlation-Id: 15c007f7-0364-4154-e9bc-08df5147b685
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|82310400026|36860700016|61400799027|23010399003|11063799006|6133799003|261009223027099003|16102099003|22082099003|18002099003|56012099006|10067099003|261028144727099003|261102130727099003|261102123227099003|261022105027099003|261022075727099003|261026121527099003|261021123027099003|261021121427099003|261026140227099003;
X-Microsoft-Antispam-Message-Info:
	n6uOYeLuxEPx8g7vdpMIGA+NqpBiUBZiHHoCZTDkI1kS4Hpn0mrBxsz4ubwuRUkNGn90BUeRS0n0THNI84D6SdfNySQRoL6q/ItlxwTB2fECr0xhjXjUZg5po+/o8eXc9OaA+6ceZXgisYtHPkVog3clmKF4zH74HkC9eToc1klbpHgvy1nabZiCpnPji47X9gIFoiiN6EHH3A49ZS83Jj74WT2PPlXXRpzTnn2hV/wgaVxtd1NqfZZG2yh/FVdWKMmtSrQk5hcNtYIi40Pjc/2LM8iG/LBujnBPbw3HGhwVjO2C83f1xMMvH68K26aaxwS6470E3TxFlaBbc127B9s2DOr7hUgS2TBbuCuxZlpHzdRhZU5h+ihqo3ulbqv7tYtK/V4F2PTj7XIfRa9Dq+kyjjHm2WwA21/fm9GDaL4xh4T713/0AjqWUEN468UpV4GH+obgsOGUYn7ZOXKE+d/iZ+zBQoh+LATeiSjPJt5YbEls8J98YtuZIPd2iVsKTWjv90c0AumQycPuAv80OIizjjSzRox1CXzfggrQs0Gp1gc1mCsUBcR6E2kTCbiRVY+gYCcLkUoETYky9CB0nrBgfFM3XC0+hPzmNCZZwStJLy/VHbmFAkFqhgI/nV9Eo/M+Xbqv4QHL/YbSKBy+W0fFirDkdgQWw7heSOPq5X0HmyLtfQFno5+au8INK/vKj+wfXNwOBSAMuLUtLH807w==
X-Forefront-Antispam-Report:
	CIP:84.19.233.75;CTRY:GB;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:edirelay1.ad.cirrus.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(376014)(82310400026)(36860700016)(61400799027)(23010399003)(11063799006)(6133799003)(261009223027099003)(16102099003)(22082099003)(18002099003)(56012099006)(10067099003)(261028144727099003)(261102130727099003)(261102123227099003)(261022105027099003)(261022075727099003)(261026121527099003)(261021123027099003)(261021121427099003)(261026140227099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	ff+uUUA9ay2GXtOI1WtiWq04sBJdUPNkBxpu69PWv8/+Au1f8YR03D15o3jl6UCMTC1NNVGXRp/rzxI/velM9VM8YXpKqgcH3e3CAjo+koJHx5SsMT+YVWlb7/UNUNRgOfWLERRPrFec+gqDrt6RL/uumLk7Mq+cSsJOvpmp03EjCGhxGdv2gODmasIbUjj1YJTkD7/4tdCqC26S2jpz4maXY9YbZZu3KYPeH14qdzTyzfItplg1vSP1kLPH9vSWk6BC2F8UIRNTpbyOqpJS71IwyImENct/cTsXt5yUSEAOmaTK3++B4loS6AbMwAxc6VHszry0LU3iS2ZWqNN1B7xT8Li+p3obO/PuUfUCfGJ466T5mGLtGlI0vbBxSu4tspautHal7efkXbmP3BVKLSDrLDdK24A2rHDDRFx4y1RO4pPLyU0TX6Vg9lty2JFX
X-Exchange-RoutingPolicyChecked:
	jGP7SKIBVTE4e/u+7ACI9hKkYogiYWAxkv7plbHzvdl4dZU6qujnd3T4QF1jeHFZhDCLm2fKq2pPyb0xCtxIwbRmOtXI2Qjjt5SQiQTjdga1TNKYgP/LFrwkce/j2PSXkcEQj1aAi2pVGsQ/bCGChgX+55H0qv3DsIvI0V3esRbh59wVuPct/W0pMVn+Xx2ewZhRJ0swAAOqh5MAXfcjNf231DSoCAmOJifjNCq7L+Y34bi5hHIKix/LjFvQGZDZw80qexZ9+PFabLApg6WLIfpXJ4M3301Ij+DlaOzJII34nKPzZQ8CdHElniayjfDrwJNzVQRdk7FkDeltOJF/zw==
X-OriginatorOrg: opensource.cirrus.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 14:14:15.3214
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 15c007f7-0364-4154-e9bc-08df5147b685
X-MS-Exchange-CrossTenant-Id: bec09025-e5bc-40d1-a355-8e955c307de8
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=bec09025-e5bc-40d1-a355-8e955c307de8;Ip=[84.19.233.75];Helo=[edirelay1.ad.cirrus.com]
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TreatMessagesAsInternal-SJ1PEPF000037AE.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR19MB7424
X-Proofpoint-GUID: yalPMJ3HrLkeTDe5lx8yUmFGPGHfIYO1
X-Proofpoint-ORIG-GUID: yalPMJ3HrLkeTDe5lx8yUmFGPGHfIYO1
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA1NiBTYWx0ZWRfXy0rA/TCDgb2q
 n5j3j6YBpHhxX5HRuhv0YziR/wxARweRs7d1a2H8GQ7FZdT/4I29EuheYqXbDlQjhHYwFlTQMxo
 MVmBxwBA69nSXJt0HcBVEN8wF/AxUd8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA1NiBTYWx0ZWRfX/2Iy4O/fUy2H
 irpWDfosXuuEeiDxQSeIdBgtGTw8U/boxegA9ifx7sJzM2O7tqojDFZriIhyZ370YtGyfHaT2hy
 Z7NncQLllk3iHLj4hrIaiKspQinOk0Hj8ZXl+q0fhbVPiMkE5yn3LD7XD7Lg1ob7Z/jkwanS8Dk
 m8TlHkdSvh4yGhExUemyXIrf+YMc00DHMXGqrRL1S+KK3qrakd4ri+iqzbDqCTkeJmQ3o9923CN
 4duOqq/NxlGYbIga2hyZOLKO1z5SXVKfr33aAYiNwsQeWFABo1fTWQ36HYFgvktrfyJuAcYw2Ug
 R07TjzIY/izttmtqGx/0+09T4nDgC/RKme396dovEvlGGzGMdwCUxgAMFX1WyZT8sH7qPfThGpk
 wfFc39LjHq9pp9gWKPNMwWZxR0rSsf562zOsMfpaFeHSNfMmr2CQdSoYZGgQWqGbfN0SRzEcz6Y
 KeP0qor2aqg42Vz+bEg==
X-Authority-Analysis: v=2.4 cv=S7xMU4sP c=1 sm=1 tr=0 ts=6b11793d cx=c_pps
 a=daxDSgogzWWW+9bXC0Fifg==:117 a=h1hSm8JtM9GN1ddwPAif2w==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=pUM-KoujPXoA:10 a=RWc_ulEos4gA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=iX4cTi3TZMoOKdANLEfx:22 a=KfkQE9S9VqCBgivYGm0O:22 a=w1d2syhTAAAA:8
 a=VihFFcK-PB8VhYcDvmoA:9
X-Proofpoint-Spam-Reason: safe

Currently, the CS35L41 driver does most of its system suspend and
resume functions inside single suspend and resume callbacks.

Ensure IRQs are correctly disabled and enabled at the right times
during the System Suspend and Resume process, to ensure we don't get
spurious interrupts which cause issues.

Additionally, move the GPIO reset into the .resume_early() callback to
ensure both amps are reset first, before the .resume() callback is
called for each amp, in the case where there is a shared reset.

Signed-off-by: Stefan Binding <sbinding@opensource.cirrus.com>
---
 sound/hda/codecs/side-codecs/cs35l41_hda.c | 101 ++++++++++++++++++---
 1 file changed, 88 insertions(+), 13 deletions(-)

diff --git a/sound/hda/codecs/side-codecs/cs35l41_hda.c b/sound/hda/codecs/side-codecs/cs35l41_hda.c
index 2e2bf231d3fc..b30f000dab71 100644
--- a/sound/hda/codecs/side-codecs/cs35l41_hda.c
+++ b/sound/hda/codecs/side-codecs/cs35l41_hda.c
@@ -942,18 +942,27 @@ static int cs35l41_system_suspend(struct device *dev)
 
 	dev_dbg(cs35l41->dev, "System Suspend\n");
 
-	if (cs35l41->hw_cfg.bst_type == CS35L41_EXT_BOOST_NO_VSPK_SWITCH) {
-		dev_err_once(cs35l41->dev, "System Suspend not supported\n");
+	if (cs35l41->hw_cfg.bst_type == CS35L41_EXT_BOOST_NO_VSPK_SWITCH)
 		return 0; /* don't block the whole system suspend */
-	}
 
 	scoped_guard(mutex, &cs35l41->fw_mutex) {
 		if (cs35l41->playback_started)
 			cs35l41_hda_pause_done(dev);
 	}
 
+	/*
+	 * The interrupt line is normally shared, but after we start suspending
+	 * we can't check if our device is the source of an interrupt, and can't
+	 * clear it. Prevent this race by temporarily disabling the parent irq
+	 * until we reach _noirq.
+	 */
+	if (cs35l41->irq)
+		disable_irq(cs35l41->irq);
+
 	ret = pm_runtime_force_suspend(dev);
 	if (ret) {
+		if (cs35l41->irq)
+			enable_irq(cs35l41->irq);
 		dev_err(dev, "System Suspend Failed, unable to runtime suspend: %d\n", ret);
 		return ret;
 	}
@@ -963,46 +972,110 @@ static int cs35l41_system_suspend(struct device *dev)
 	if (ret)
 		dev_err(dev, "System Suspend Failed, not ready for Reset: %d\n", ret);
 
+	dev_dbg(cs35l41->dev, "System Suspended\n");
+
+	return ret;
+}
+
+static int cs35l41_system_suspend_late(struct device *dev)
+{
+	struct cs35l41_hda *cs35l41 = dev_get_drvdata(dev);
+
+	if (cs35l41->hw_cfg.bst_type == CS35L41_EXT_BOOST_NO_VSPK_SWITCH)
+		return 0; /* don't block the whole system suspend */
+
+	/*
+	 * RESET is usually shared by all amps so it must not be asserted until
+	 * all driver instances have done their suspend() stage.
+	 */
 	if (cs35l41->reset_gpio) {
 		dev_info(cs35l41->dev, "Asserting Reset\n");
 		gpiod_set_value_cansleep(cs35l41->reset_gpio, 0);
 		usleep_range(2000, 2100);
 	}
 
-	dev_dbg(cs35l41->dev, "System Suspended\n");
-
-	return ret;
+	return 0;
 }
 
-static int cs35l41_system_resume(struct device *dev)
+static int cs35l41_system_suspend_noirq(struct device *dev)
 {
 	struct cs35l41_hda *cs35l41 = dev_get_drvdata(dev);
-	int ret;
 
-	dev_dbg(cs35l41->dev, "System Resume\n");
+	if (cs35l41->hw_cfg.bst_type == CS35L41_EXT_BOOST_NO_VSPK_SWITCH)
+		return 0; /* don't block the whole system suspend */
+
+	/* Handlers are now disabled so the parent IRQ can safely be re-enabled. */
+	if (cs35l41->irq)
+		enable_irq(cs35l41->irq);
+
+	return 0;
+}
+
+static int cs35l41_system_resume_noirq(struct device *dev)
+{
+	struct cs35l41_hda *cs35l41 = dev_get_drvdata(dev);
 
 	if (cs35l41->hw_cfg.bst_type == CS35L41_EXT_BOOST_NO_VSPK_SWITCH) {
 		dev_err_once(cs35l41->dev, "System Resume not supported\n");
 		return 0; /* don't block the whole system resume */
 	}
 
+	/*
+	 * WAKE interrupts unmask if the CS35L41 resets, which can cause
+	 * spurious interrupts, and the interrupt line is normally shared.
+	 * We can't check if our device is the source of an interrupt, and can't
+	 * clear it, until it has fully resumed. Prevent this race by temporarily
+	 * disabling the parent irq until we complete resume().
+	 */
+	if (cs35l41->irq)
+		disable_irq(cs35l41->irq);
+
+	return 0;
+}
+
+static int cs35l41_system_resume_early(struct device *dev)
+{
+	struct cs35l41_hda *cs35l41 = dev_get_drvdata(dev);
+
+	if (cs35l41->hw_cfg.bst_type == CS35L41_EXT_BOOST_NO_VSPK_SWITCH)
+		return 0; /* don't block the whole system resume */
+
 	if (cs35l41->reset_gpio) {
+		dev_info(cs35l41->dev, "Deasserting Reset\n");
 		gpiod_set_value_cansleep(cs35l41->reset_gpio, 0);
 		usleep_range(2000, 2100);
 		gpiod_set_value_cansleep(cs35l41->reset_gpio, 1);
+		usleep_range(2000, 2100);
 	}
 
-	usleep_range(2000, 2100);
+	return 0;
+}
+
+static int cs35l41_system_resume(struct device *dev)
+{
+	struct cs35l41_hda *cs35l41 = dev_get_drvdata(dev);
+	int ret;
+
+	dev_dbg(cs35l41->dev, "System Resume\n");
+
+	if (cs35l41->hw_cfg.bst_type == CS35L41_EXT_BOOST_NO_VSPK_SWITCH)
+		return 0; /* don't block the whole system resume */
 
 	regcache_cache_only(cs35l41->regmap, false);
 
 	ret = cs35l41_reset_and_boot(cs35l41->dev, cs35l41->regmap);
-	if (ret)
-		return ret;
 
 	regcache_cache_only(cs35l41->regmap, true);
+	if (ret) {
+		dev_err(cs35l41->dev, "System Resume Failed: Boot Failed: %d\n", ret);
+		if (cs35l41->irq)
+			enable_irq(cs35l41->irq);
+		return ret;
+	}
 
 	ret = pm_runtime_force_resume(dev);
+	if (cs35l41->irq)
+		enable_irq(cs35l41->irq);
 	if (ret) {
 		dev_err(dev, "System Resume Failed: Unable to runtime resume: %d\n", ret);
 		return ret;
@@ -1015,7 +1088,7 @@ static int cs35l41_system_resume(struct device *dev)
 		schedule_work(&cs35l41->fw_load_work);
 	}
 
-	return ret;
+	return 0;
 }
 
 static int cs35l41_runtime_idle(struct device *dev)
@@ -2083,6 +2156,8 @@ const struct dev_pm_ops cs35l41_hda_pm_ops = {
 		       cs35l41_runtime_idle)
 	.prepare = cs35l41_system_suspend_prep,
 	SYSTEM_SLEEP_PM_OPS(cs35l41_system_suspend, cs35l41_system_resume)
+	LATE_SYSTEM_SLEEP_PM_OPS(cs35l41_system_suspend_late, cs35l41_system_resume_early)
+	NOIRQ_SYSTEM_SLEEP_PM_OPS(cs35l41_system_suspend_noirq, cs35l41_system_resume_noirq)
 };
 EXPORT_SYMBOL_NS_GPL(cs35l41_hda_pm_ops, "SND_HDA_SCODEC_CS35L41");
 
-- 
2.43.0

