Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798213276;
	b=u1ykxsNByHS8N/a+X+50fCkumyBiN4sk5gjSnkSI6Fyjewb6cujaqpxktU8nRmTdOq9v
	 Yn/gIGGi9qqWfrcEFIXVHoNu3grtbDiXixdB3Q5/FYUh8HwHT9ANt6hr93Tx/kkkTIeb1
	 W2h/tU0xpO3luG97jvyDC0sNNiUpUi6q9sQFC0vB6So6OJF+FMZU5p2Ie2h4IkO+Gt3hy
	 dvCj4Mte7Z1gd4rsYjW/CL1MBFPVtZ7B5IgQBblkele+PnOjBr7zkccC2HzwvCUU8nnXr
	 DkKJ9LEKlfqc6P0GxVTejMvS4fIaiXkUYXkC3ofOdDsn1X6e9kDTwcRo4HlaFYfWPvw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798213276;
	h=DMARC-Filter:Received:DKIM-Signature:Received:DKIM-Signature:
	 Received:Received:X-MS-Exchange-Authentication-Results:Received-SPF:
	 Received:Received:Received:Received:Received:From:To:CC:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-EOPAttributedMessage:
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
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=xfxtyQl7xdnAvsK70GT4l+r6+W3Ft6asmNRKuCdABH8=;
	b=PAgb0JnY/o8bCkSCPf+iGfw0lsckF5b8rUBRYWS7kXq2nUDTaVbmARR/fvZhVBxWgyQr
	 v6jKo84nEYTljGAU/oopujY9hPC4Pnbq5Fp33I1cRl8Jt8zLHsQIchUTHqPA4dWYZJq0h
	 9qqsIDqjY8vQVWNpJQnkcAflLNPLiinyL9B2+duHzDqamdNnM+ulx8fqu/jcJXdERzxZg
	 YJeF30RMhl8zG+7Z/BjuXlqfxsM/7MUnKFHgoRhLnriNHkAmsjfzQFSx6mcJ4SeFoO8vB
	 eiDdYocvtcrTXkfBOO5GQBoGxIgisIlct2nRJCJeQAGgB7Wi7rgqtbrZrL6fk1q2cpw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=bh3l7vaO;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=UdrNHoFX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com [148.163.150.75])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15042606A31A;
	Fri, 25 Dec 2026 15:41:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15042606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=bh3l7vaO;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=UdrNHoFX
Received: from pps.filterd (m0380145.ppops.net [127.0.0.1])
	by m0380145.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6BPCAQWv3354077;
	Fri, 25 Dec 2026 09:40:36 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=xfxtyQl7xdnAvsK70GT4l+r6+W3Ft6asmNRKuCdAB
	H8=; b=bh3l7vaOzwfSInAxITII8l6SLj9Gsu7lHx5PMaOOkXogG1RXHhO6kxCKt
	HpV9mnhTgaZTZZTGe3YxmOsv9Gs9izY0VYrhzOdg21rDnRDwCOFh2dL8scBP+jUV
	4ILbyI2Q0jB+26MMmZSy/5gs9QSDCqV7ZAR8p2o5QPV5DyGP+TvLH4aIsTgB1MHy
	jO+5I+0XwgIYog8qzfoskTWXmZyzgAdNtny1uIdtDhU2zK+BeP9DHSPt6wtZCzh/
	dL80XAmkvFpLQpxy5kTmJl/yF96vjqObc07DbwK31pqrOCySSQ3lef00oxHeb1eh
	sB7cN+j/+5deawaJtpdDhh6FCfQLg==
Received: from bn8pr05cu002.outbound.protection.outlook.com (mail-eastus2azon11011062.outbound.protection.outlook.com [52.101.57.62])
	by m0380145.ppops.net (PPS) with ESMTPS id 4jrxs1eh8n-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 25 Dec 2026 09:40:36 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=YB4Rodqw5kZl9K7Xc+3JizRSIiRr4CRzo5askAA7oy88+JPGpgZji2XW1I00aAI4IAdhZ6722pcPPjqOIYHyIGqTZ5a8ClbZAEBvLWg/g52Ogi7MIkayoUkTJHy3pRbe3uiPSpWMGlPCloPkfG71IOnK9BlLS/cJgwPwUjwCx19w9ot1zy636iZ3Alj8b0f7Eep2Vq+QqWdnRxVq0kdBtQx93RxE40ePQNXwsqEbjkogyKb+XkxiXFQr5tmFTO82r8xIHoZPgb1I2uTWh3rSTGwFAXpr0GMzCCKT2XEBGThzef65zAnaZhgba2AabesRbv8sy3r7riqih/xP6xQ/ug==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=xfxtyQl7xdnAvsK70GT4l+r6+W3Ft6asmNRKuCdABH8=;
 b=SVUygMXmp167Qk03pkcFA/syg7gvxwexOn34mhQA3Rl6GK5ml04p9poMnmWkdlqzFLwywbdY8ug61BHPcT03txD98G/7v6fY8oIuqJ7ZAnMvi2kbyH95s6zUWTFDFztLl/C3YRJuE1kzWUmTw5/VpIe8M5ZS7BTO+Zbw5OT2iJZOWZ9XUsy7xmik+lUKLanUqDLRKGoI8hzOVweYNPdTzAJ4Cc1+lw2fXTk4yhYwLEw6VLhtked4+PybapM9oVl2h87CuMroy8TBFgGNsSRpFsu/ijvdc5NetCru4Ubo0pGEC7vrcFc1TQu/dJUUiIVGKD+oxQn4zhMPESCzWjA4sQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.195) smtp.rcpttodomain=linux.dev smtp.mailfrom=ti.com; dmarc=pass
 (p=quarantine sp=none pct=100) action=none header.from=ti.com; dkim=none
 (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=xfxtyQl7xdnAvsK70GT4l+r6+W3Ft6asmNRKuCdABH8=;
 b=UdrNHoFXSHCmoNMOBV3HvYrbR+Yj2rC/GTAsYe0nsGQulPwlOOypaW2yF4neFtxYt+CxVwSRYMYAI8WmWKLLlfQ39ldY4NDDA9EWpi4DvYaOm7Pb44FOQE6cdSfobLOHA6i5UvKb4Xw2xLREk7aKDb0u8W7aziLIbv8EMbtX9KM=
Received: from DS1PR07CA0017.namprd07.prod.outlook.com (2603:10b6:8:44d::14)
 by DS0PR10MB997651.namprd10.prod.outlook.com (2603:10b6:8:313::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.13; Fri, 25 Dec
 2026 15:40:32 +0000
Received: from CH01EPF000BE940.namprd02.prod.outlook.com
 (2603:10b6:8:44d:cafe::50) by DS1PR07CA0017.outlook.office365.com
 (2603:10b6:8:44d::14) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.13 via Frontend Transport; Fri,
 25 Dec 2026 15:40:32 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.195) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.195; helo=lewvzet201.ext.ti.com; pr=C
Received: from lewvzet201.ext.ti.com (198.47.23.195) by
 CH01EPF000BE940.mail.protection.outlook.com (10.167.244.132) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.6 via Frontend Transport; Fri, 25 Dec 2026 15:40:32 +0000
Received: from DLEE204.ent.ti.com (157.170.170.84) by lewvzet201.ext.ti.com
 (10.4.14.104) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Fri, 25 Dec
 2026 09:40:23 -0600
Received: from DLEE209.ent.ti.com (157.170.170.98) by DLEE204.ent.ti.com
 (157.170.170.84) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Fri, 25 Dec
 2026 09:40:23 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DLEE209.ent.ti.com
 (157.170.170.98) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Fri, 25 Dec 2026 09:40:23 -0600
Received: from LTPW0EX92E.dhcp.ti.com ([10.249.129.114])
	by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BPFeBJu855190;
	Fri, 25 Dec 2026 09:40:18 -0600
From: Niranjan H Y <niranjan.hy@ti.com>
To: <linux-sound@vger.kernel.org>
CC: <linux-kernel@vger.kernel.org>, <broonie@kernel.org>,
        <ckeepax@opensource.cirrus.com>, <lgirdwood@gmail.com>,
        <perex@perex.cz>, <tiwai@suse.com>, <cezary.rojewski@intel.com>,
        <peter.ujfalusi@linux.intel.com>, <yung-chuan.liao@linux.intel.com>,
        <kai.vehmanen@linux.intel.com>, <pierre-louis.bossart@linux.dev>,
        <baojun.xu@ti.com>, <shenghao-ding@ti.com>, <sandeepk@ti.com>,
        <v-hampiholi@ti.com>, Niranjan H Y <niranjan.hy@ti.com>
Subject: [PATCH v1 2/3] ASoC: sdw_utils: unset the headset jack when the TI jack DAI exits
Date: Fri, 25 Dec 2026 21:09:54 +0530
Message-ID: <20261225153955.1021-2-niranjan.hy@ti.com>
X-Mailer: git-send-email 2.33.0.windows.2
In-Reply-To: <20261225153955.1021-1-niranjan.hy@ti.com>
References: <20261225153955.1021-1-niranjan.hy@ti.com>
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
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH01EPF000BE940:EE_|DS0PR10MB997651:EE_
X-MS-Office365-Filtering-Correlation-Id: fa1e9a27-18fe-4c3b-4946-08df629d6905
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|82310400026|376014|261223233116899003|36860700016|23010399003|1800799024|56012099006|5023799004|18002099003|22082099003|261026121527099003|261026140227099003|261028144727099003|261021121427099003|261022105027099003|261102123227099003|261102130727099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	Md/VXPjOjImcI25gLbB9GFfc+OV3ADcmv+ainxg4bt2uxi7XoEYjSNpcAzfi0BOMuKRntkpkFyqfCMRq3QXM7orRFUNfHIWJB4h0Yc60gTarJG9VSUw8/yAsq0g3pDgF33d7MyAjJQ4ErykO0BsQXWqchEA36FWsnlYeRX6IE5AL14BArlo/1yuCG86Sn1bPrJMxaH/+Dmbic3G9F5LNK6Mq2Z+LNzyf5ZcCh+c44rOAaJxpnFrzdFESKd8M1QxNVXSKYweqjz6QK0AZqlZ3qwLBh/+CEFcG+q0HuD4mFlQI8A6R2T0pO5cXpPUCCKPQBH0Zvp6UdN+wP/NxW2goxCvjyzwYaQicRxd9NBFsUNOf0xoV/d2UjZMfB47Keb6q1ChZhIyXc17rgfa9fH7eNWiKp5GhqGt4de8L8ycTwd3fzSY6VAFlGDF6NG9II9+FEx/IyczCEYGUWMJ3CfpTto07GKnN6DfHkpTliUPGMIYQfxJY4pZ7bqpFMatF+AlQsa9JL/DhVitmPVUHSLoW9Tk1vrxedcc5XW6Dk1LnUd6rzDSgm5rax1GWEi4TWzcNAv8bFGeclWM45oYf1q8iejBG3p2qFRBsvzthZLiFGHqNBKAgFRGptwe1kDTGxJuNv8jRrnj7RfpvfpnNQu12aFyLcLweSIVAd51tSAtOUqtz1VTppvYgyjcTr8BhkmFcMVDmfILnz3ErgGVtzuxruQ==
X-Forefront-Antispam-Report:
	CIP:198.47.23.195;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet201.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(7416014)(82310400026)(376014)(261223233116899003)(36860700016)(23010399003)(1800799024)(56012099006)(5023799004)(18002099003)(22082099003)(261026121527099003)(261026140227099003)(261028144727099003)(261021121427099003)(261022105027099003)(261102123227099003)(261102130727099003)(261009223027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	TBhr4MHXue2zuXHsYK+eEqOtMP8gH95yjwBofyv5PMUcW2TYzsQBfyeYgOKOLexgU2ZzLeMNfQb2m4qsAnn5Fh/zARWQtHuRKEE8NGR12tVhlZnYfNBoKRXzezqTu8KpTIEPq8oNDirY7ANOQVuBSDdLISsqQWjAOVqd6PloWUa09zLDihtwHXaFUOfAmVyMhybpxNJOAakxxMrBYXLzcuXZxnZjrob9JbLRXEkzBP6aZg9k61my+MGtD/2cn4wJX/QS0L/yVEUTZ2RXXJCxoJ3P/GD1MC1f84KLU4UCVrJZo+Kcb+c2ZRn2MRtQ8gnaCb1Azpn4VP3SYLw36keCq8UbI99XBvfw+4jkX+k6TWCpUQK4I2KWuhN333REgOs1bGohxh7zv66wMPNJEa4T88DRV4zdFtvAXw3WeQTYIgiVpLt0P1s3c9yCUVDMcPCA
X-Exchange-RoutingPolicyChecked:
	KRfdCK0MYwm1UvSfLJQguKJDvxOawXyklqchdvUsobTfn92xIfXztH8XmB1c165CftECjBDXKwMiIEv3G/83Zo67x50Bf5UQ2Z0UYg7E5KKTTO1nzxv5E65pU1PtroiMGKV7FyB/x74PSeCA2ffLJ5ByRHgT0CRttLMBxkgu1WawNve5Www5kKacsUmuvP/X0Vmeut8RKvSFQZaAqacgH8oyhUMpcAY+t+5Jalhg+PDSdEalysfVVVa0fVCFsiHNAdhFJS8kEUBaIR7VZ78A/aOwOIstBg2Cd02yS5Tv5VkmuFhzDEitpsOfBinkw40LcCkUhHaqovV5hvENKQRN3g==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 25 Dec 2026 15:40:32.0566
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: fa1e9a27-18fe-4c3b-4946-08df629d6905
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.195];Helo=[lewvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CH01EPF000BE940.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR10MB997651
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDA2MiBTYWx0ZWRfX/5p1JiPv9wCc
 AQU6XCUecfGXkcjodjMlg0uLcfsuxPFwUyzGTRamaZ/yAJFbb8C40IdzZQ62TaooZuUQLBre+Vb
 kyDBfrxvp2IXqZwfmZ5quXHIYg6rabp9Rr7RAixRNwJLZyC5e6+GtWiVyITYtv1/72SEAZLW5uO
 00nPuwxdLQkbsP+4ugdN+yBCDVCmskM40Dty4ItUTquxJbsPv/Sf1gb/qIzNaXRQW4uhiFVf5Jq
 bpnemwUEssx0jxXBd9n43ewXy4kLMzOWyR3TfnfEwOwQW4+cnNAFQicVAwuAQl/ZihlbHk0UkYI
 i6Lrgo5njHQ09/yv/snHaJ+C471ePGqZPcmrWzeTpufr4I3/uOHixdWGmTl5TtvGF0AKKLYJxhh
 kIe4UFV4XiyqgS/IMDEI8z8FqZ7r+3VDtVwhE6u8SL/t0Uc6vxAJxRicN+Fx2/MgjSyuFM+TtjA
 T8KSNNC5nWStTXVDb4A==
X-Authority-Analysis: v=2.4 cv=S8JMU4sP c=1 sm=1 tr=0 ts=6b2e8e74 cx=c_pps
 a=YV/sJQ11QjtKmCmeYosiFQ==:117 a=f+v6EHfkeJbVwR46tk4DMg==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10
 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=gO1vWkAQAl3rybz1DQOp:22 a=sozttTNsAAAA:8 a=CjblLOP6EzAEPVPkyW8A:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDA2MiBTYWx0ZWRfX4pLFUtqad1Jk
 ubQjlSne5584De/L9OxOhtwGRoZ+reDNIBf4SBjp0HsoZlEx2dD9NrRtBFAnV/RTV11Sg9cGia6
 1lqJ1IkddK6ApUgSnuFZEPlI+KR7agg=
X-Proofpoint-GUID: O6oQa3qcRlD6uXerRvCGagnocmYyTCN5
X-Proofpoint-ORIG-GUID: O6oQa3qcRlD6uXerRvCGagnocmYyTCN5
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 priorityscore=1501 suspectscore=0 malwarescore=0 spamscore=0
 bulkscore=0 phishscore=0 clxscore=1015 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612250062

asoc_sdw_ti_sdca_jack_rtd_init() hands &ctx->sdw_headset to the codec
with snd_soc_component_set_jack(). The jack lives in the machine
driver's devm-allocated context, but nothing tells the codec when the
card goes away. The codec keeps its jack pointer and keeps the jack
interrupts enabled, so a later jack or button interrupt reports to a
jack that no longer exists.

Add an .exit for the TI jack DAIs that calls set_jack(NULL), so the
codec drops the pointer and disables the jack interrupts at card
unbind. The tac5xx2 codec already handles a NULL jack.

Signed-off-by: Niranjan H Y <niranjan.hy@ti.com>
---
 include/sound/soc_sdw_utils.h        |  2 ++
 sound/soc/sdw_utils/soc_sdw_ti_amp.c | 19 +++++++++++++++++++
 sound/soc/sdw_utils/soc_sdw_utils.c  |  3 +++
 3 files changed, 24 insertions(+)

diff --git a/include/sound/soc_sdw_utils.h b/include/sound/soc_sdw_utils.h
index 418466438..810d4aae7 100644
--- a/include/sound/soc_sdw_utils.h
+++ b/include/sound/soc_sdw_utils.h
@@ -288,6 +288,8 @@ int asoc_sdw_ti_amp_initial_settings(struct snd_soc_card *card,
 				     const char *name_prefix);
 int asoc_sdw_ti_dmic_rtd_init(struct snd_soc_pcm_runtime *rtd, struct snd_soc_dai *dai);
 int asoc_sdw_ti_sdca_jack_rtd_init(struct snd_soc_pcm_runtime *rtd, struct snd_soc_dai *dai);
+int asoc_sdw_ti_sdca_jack_exit(struct snd_soc_card *card,
+			       struct snd_soc_dai_link *dai_link);
 int asoc_sdw_es9356_rtd_init(struct snd_soc_pcm_runtime *rtd, struct snd_soc_dai *dai);
 int asoc_sdw_es9356_spk_rtd_init(struct snd_soc_pcm_runtime *rtd, struct snd_soc_dai *dai);
 int asoc_sdw_es9356_dmic_rtd_init(struct snd_soc_pcm_runtime *rtd, struct snd_soc_dai *dai);
diff --git a/sound/soc/sdw_utils/soc_sdw_ti_amp.c b/sound/soc/sdw_utils/soc_sdw_ti_amp.c
index 83b0ce381..50c762eb0 100644
--- a/sound/soc/sdw_utils/soc_sdw_ti_amp.c
+++ b/sound/soc/sdw_utils/soc_sdw_ti_amp.c
@@ -233,3 +233,22 @@ int asoc_sdw_ti_sdca_jack_rtd_init(struct snd_soc_pcm_runtime *rtd, struct snd_s
 	return ret;
 }
 EXPORT_SYMBOL_NS(asoc_sdw_ti_sdca_jack_rtd_init, "SND_SOC_SDW_UTILS");
+
+int asoc_sdw_ti_sdca_jack_exit(struct snd_soc_card *card,
+			       struct snd_soc_dai_link *dai_link)
+{
+	struct snd_soc_pcm_runtime *rtd;
+	struct snd_soc_dai *codec_dai;
+	int i;
+
+	rtd = snd_soc_get_pcm_runtime(card, dai_link);
+	if (!rtd)
+		return 0;
+
+	/* The jack lives in the machine context, tell the codecs to drop it */
+	for_each_rtd_codec_dais(rtd, i, codec_dai)
+		snd_soc_component_set_jack(codec_dai->component, NULL, NULL);
+
+	return 0;
+}
+EXPORT_SYMBOL_NS(asoc_sdw_ti_sdca_jack_exit, "SND_SOC_SDW_UTILS");
diff --git a/sound/soc/sdw_utils/soc_sdw_utils.c b/sound/soc/sdw_utils/soc_sdw_utils.c
index b6acf7616..7635439b9 100644
--- a/sound/soc/sdw_utils/soc_sdw_utils.c
+++ b/sound/soc/sdw_utils/soc_sdw_utils.c
@@ -121,6 +121,7 @@ struct asoc_sdw_codec_info codec_info_list[] = {
 				.widgets = generic_jack_widgets,
 				.num_widgets = ARRAY_SIZE(generic_jack_widgets),
 				.rtd_init = asoc_sdw_ti_sdca_jack_rtd_init,
+				.exit = asoc_sdw_ti_sdca_jack_exit,
 			},
 		},
 		.dai_num = 3,
@@ -165,6 +166,7 @@ struct asoc_sdw_codec_info codec_info_list[] = {
 				.widgets = generic_jack_widgets,
 				.num_widgets = ARRAY_SIZE(generic_jack_widgets),
 				.rtd_init = asoc_sdw_ti_sdca_jack_rtd_init,
+				.exit = asoc_sdw_ti_sdca_jack_exit,
 			},
 		},
 		.dai_num = 3,
@@ -209,6 +211,7 @@ struct asoc_sdw_codec_info codec_info_list[] = {
 				.widgets = generic_jack_widgets,
 				.num_widgets = ARRAY_SIZE(generic_jack_widgets),
 				.rtd_init = asoc_sdw_ti_sdca_jack_rtd_init,
+				.exit = asoc_sdw_ti_sdca_jack_exit,
 			},
 		},
 		.dai_num = 3,
-- 
2.34.1

