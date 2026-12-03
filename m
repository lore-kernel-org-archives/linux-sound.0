Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.152.168
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796307275;
	b=uS3obcnPF4o2O+i7ZXz5Knpin0Y0L5q7PJqBu2N93nmupoMKZgnWaxChFBvCvhNvwk80
	 5huevD1fvoUioeMq+JgWsLms7h23WBPnMxu5GYgs79z/L646FIeIjx4GAREtrTut5/XuV
	 ZobVFQhp2gXgYjcrvcIL5izsVD226ky9gFHwXotn6Kvz30xbYn6pn6tIsIKsA3W47Tg6A
	 P4uwZw6HmQraaxT930dthiX6c5n5kJzC6eQ9+R4YdV5J+kSodXetIAvTHMFuY6aV/Mwva
	 ywTW2mL329MVftI3lIKwW/9kj03v0KKhORJuNHm9Xxm35cM1yIC9h4hBEYS27j6IRNg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796307275;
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
	bh=jeTkHhHRWUg5+/2TpUxlgiLDE1PGH7ho1IXQlvPEz6U=;
	b=iC2130ayN+ftvEqRxe7suFaqbZ7Ruflhyb2zHLxw94Q0IXfVovqwJSy20dTYf82vGT69
	 P+ORd9hJj3So5B8FKuUvFXq9RnLdivd30zL3DlPXgALwrGFEF93V4hwEFImD+Bvfi2gfs
	 EPt777qFx53AwR6qRVQzXWCAat1JuaX0H3GPs7E/xszecn6VlkUO+uPRLBQqwPSQ1xhsw
	 Tvv7b9NfIad7Rb/Uh5asorQ5PBiybopPPNmtMW43zkYhYeBiopkKh1hA67pBMWRZ9Gswh
	 75TSTw7iNMd0EFk7SKhTAIfq+h/VyNOrYrP6INKJt0/cz+aMHwkMDOLHchVrAYABgPQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=opensource.cirrus.com;
	spf=pass smtp.mailfrom=opensource.cirrus.com;
	dkim=pass header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=d1QVLuvY;
	dkim=pass header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=Wusge+Ak;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.152.168
Received: from mx0b-001ae601.pphosted.com (mx0b-001ae601.pphosted.com [67.231.152.168])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51A0C606A32C;
	Thu,  3 Dec 2026 14:14:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51A0C606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=d1QVLuvY;
	dkim=pass (1024-bit key, unprotected) header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=Wusge+Ak
Received: from pps.filterd (m0077474.ppops.net [127.0.0.1])
	by mx0b-001ae601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3Dbc4K3104830;
	Thu, 3 Dec 2026 08:14:20 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cirrus.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	PODMain02222019; bh=jeTkHhHRWUg5+/2TpUxlgiLDE1PGH7ho1IXQlvPEz6U=; b=
	d1QVLuvY4GqCq3mQ79/W96G+cOSq5PQVWc6VntHvNbVreXoTdUmChAR6yk++9dZb
	GKxg5SeOE3EUcCUQOrZNmWryH2EDK5LxHfC1naGOgF5LVLpI9STy3rdVEJd9tOzs
	QQLt1LmdchtdJDsUDIazfg7qdxGmTpadXJLQIgeu18olWU+/i22i7Zodn5ZaUG5g
	fliYjEeJ8Kd6PlQj7ClOLC5yYUs95OMzrU0RkIG2u0MUBCLHQZ5ndLtJ8PCTLrle
	0qa2ttVxclMcfrmXelYK/WnpYCTz/M2UG8gO+nqk9vnFCKvh42rccLXAT36WeLSM
	CNKNckZPOHy2w7dG7VLc4g==
Received: from ch5pr02cu005.outbound.protection.outlook.com (mail-northcentralusazon11022131.outbound.protection.outlook.com [40.107.200.131])
	by mx0b-001ae601.pphosted.com (PPS) with ESMTPS id 4ja81fjrk7-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 08:14:20 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=udVpiNuAF9uU1D6CE3LPD7SrFyjp15FPhtmUtsNMK45dr4naYD+mUDZ6B6+G3Py8jIQaCSk+wgCrkNn2yuXC1bNRm7YW1Go+TswyX4aS66xV/8Z+Fld7W24T199YVLve7FxWZ7kv6Us5YNgBkgMGKMlGFxDpwdEKN6gOVxTzVMHVCSqCnkjAUz1mOW4Uc8OsbNFNsPuXmFUHZ6n6DHbo6bl6mBWQeuxjLbO8F1E/afcubRxmmwkoodFJ+Z/x4vdVa3llR3DLJVrlAnmI4Obsb9FjbxaD/71ON3o8MUeM3BpJn4+UmHWlGlOsxF+aCNU40P0ttxXSLNezU89XKN9rmA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=jeTkHhHRWUg5+/2TpUxlgiLDE1PGH7ho1IXQlvPEz6U=;
 b=GDQ7OolVcPH+Y03aJNZHfTCuyQdcSSNB5vtE3VPpT5XWoY1LtdRZHRI5M9+Sq/dye2t6wdUmHseArNSBfdRF/i0qmPlf4KpTvlsZz43wF8buRlVzZxZ2mh559xv0AfGmsgrGBy1orFcOq//n7kZLK+PraJjtQH9BHWvag6YsP4h2+CrS+ND/5AUoWkfTGr0kt1jdz9hezGZgrp+PEy3X5VU5t0gVilx/nZ1Tgqax4Qu+BUU+CVg7nodP24PFa0SGrIX0zsUVuLAat9tmtFfxsMA2sWmlfCNx9mI1ZG+g6LFvg7aJ9tAVHrr66KIXnsd9CYIuGexfGFNDgZXOp8eHyg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=softfail (sender ip
 is 84.19.233.75) smtp.rcpttodomain=cirrus.com
 smtp.mailfrom=opensource.cirrus.com; dmarc=fail (p=reject sp=reject pct=100)
 action=oreject header.from=opensource.cirrus.com; dkim=none (message not
 signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=cirrus4.onmicrosoft.com; s=selector2-cirrus4-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=jeTkHhHRWUg5+/2TpUxlgiLDE1PGH7ho1IXQlvPEz6U=;
 b=Wusge+AksDqCRnl1oWOy8VrsG6YfAay4zwmA/WU2dECMSC2q++P2WgquJI6K1ElnsoWhaVzUcXzlmS2wfyREeX1wVYkYso0rQNTgOJzmDIYIDcgUQGV531sqAO/vdy5bURUKZk/34hJFzZHrXjC/g8vd+LnlaX21oXro/dFKPS8=
Received: from BY3PR05CA0035.namprd05.prod.outlook.com (2603:10b6:a03:39b::10)
 by LV0PR19MB9454.namprd19.prod.outlook.com (2603:10b6:408:320::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Thu, 3 Dec
 2026 14:14:16 +0000
Received: from SJ1PEPF000037AF.namprd03.prod.outlook.com
 (2603:10b6:a03:39b:cafe::85) by BY3PR05CA0035.outlook.office365.com
 (2603:10b6:a03:39b::10) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6 via Frontend Transport; Thu, 3
 Dec 2026 14:14:15 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=softfail (sender
 IP is 84.19.233.75) smtp.mailfrom=opensource.cirrus.com; dkim=none (message
 not signed) header.d=none;dmarc=fail action=oreject
 header.from=opensource.cirrus.com;
Received-SPF: SoftFail (protection.outlook.com: domain of transitioning
 opensource.cirrus.com discourages use of 84.19.233.75 as permitted sender)
Received: from edirelay1.ad.cirrus.com (84.19.233.75) by
 SJ1PEPF000037AF.mail.protection.outlook.com (10.167.244.187) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6
 via Frontend Transport; Thu, 3 Dec 2026 14:14:14 +0000
Received: from ediswmail9.ad.cirrus.com (ediswmail9.ad.cirrus.com [198.61.86.93])
	by edirelay1.ad.cirrus.com (Postfix) with ESMTPS id 27214406550;
	Thu,  3 Dec 2026 14:14:13 +0000 (UTC)
Received: from lonswws02.ad.cirrus.com (lonswws02.ad.cirrus.com [198.90.188.42])
	by ediswmail9.ad.cirrus.com (Postfix) with ESMTPSA id E93B482026C;
	Thu,  3 Dec 2026 14:14:12 +0000 (UTC)
From: Stefan Binding <sbinding@opensource.cirrus.com>
To: Mark Brown <broonie@kernel.org>, Jaroslav Kysela <perex@perex.cz>,
        Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org,
        patches@opensource.cirrus.com,
        Stefan Binding <sbinding@opensource.cirrus.com>
Subject: [PATCH v3 3/8] ALSA: hda: cs35l41: Unset irq if not used or configured
Date: Thu,  3 Dec 2026 14:13:05 +0000
Message-ID: <20261203141359.150688-4-sbinding@opensource.cirrus.com>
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
X-MS-TrafficTypeDiagnostic: SJ1PEPF000037AF:EE_|LV0PR19MB9454:EE_
Content-Type: text/plain
X-MS-Office365-Filtering-Correlation-Id: 0ae41e87-9e67-470a-a53b-08df5147b645
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|82310400026|36860700016|61400799027|23010399003|11063799006|261009223027099003|18002099003|22082099003|16102099003|10067099003|56012099006|261102123227099003|261026121527099003|261021121427099003;
X-Microsoft-Antispam-Message-Info:
	3WspA0w/n2+44r/s2zxN6eP/1LrT6p7YDz9J40deLBSRvBWp95YxE629dQPue5Sh7Xbt1OPAbGFmW15a1sq95xCWcyP+zvEJo6BVr5WdGUb4nG/or6vvqNowQNBJ1AXKw+8nTJlkU/P7Qe6bEBMt7dnvLzjUcfX+HFc+pgB43JNwJMz3hE3qAtIrpW7uxSElaZ/c1Yo3hCkFEW+W5Q+9WLuJAKbgdXux+YbRNtLjhii/uLJSjVQfSsZLmyyvwckglCwun763oC6j6zG20zexOjG/LmlsAdSISf15ZJX5AwLe2DerwIKSui8w1HWiXNDtV7PLJibsJkAZgXOZ2rVJ4M4tPhb/r2G0+ujiHVFoGlGd0+wTwBuGWvU+AGxyikKBR0fM9RnjNP/8KdG1xj8m1Rs0HNVQka7cI/MxJn1xskdrDBTf2l4r+70xaf7laHqsXjTJ/fJiwGM/xqkgMnhymLmWTvEDUKn9DUGZl9hs4XUT95BMDlnpb+EhaG3HKGWI/aSt/6aAf+Wxsp7fYTmYqCMN8CwJbG+R3V/aBbg3qXS6Zf8zMPAoiENpY7XUseECRSvUwXOxe3EdiiXK5JyhEa7WTrOJYsGAIC4+qmZBzScTMZK4+gsHHbaiSECnprY9EEQA6B9Aks7iiY8JNgZ518gAfOsJMOo3m2mQcZy9aUgr8kghQjmvqFZTcxgMYkxeR4IWCQTeW4AsvWrOpTp1jg==
X-Forefront-Antispam-Report:
	CIP:84.19.233.75;CTRY:GB;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:edirelay1.ad.cirrus.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(82310400026)(36860700016)(61400799027)(23010399003)(11063799006)(261009223027099003)(18002099003)(22082099003)(16102099003)(10067099003)(56012099006)(261102123227099003)(261026121527099003)(261021121427099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	68nykl9ZGoPLgDW6q8tDOY1wtixDSkjyPhGRr9RIeMmGC0ZY/oyCe/qc3qs+habyYZe4f/lqJS+vfhVegvB+kBlRMC3jmglR4FRQQ1FWstNcfIuyvCXq57O5jsMvmrru9aCf3AYK4Kd4MTI3U5PHrSWpIlsqk46R2uBhKCR6zHtes91JsjXjd9n/jyrZqbvosIkvJTSWkpJ0ysgDrAeybhwU0/Why69eB9D3oQTo0bLiosB3SND3OkkMv7E0azx7mgv+USOugHzXLF7s3V880l9z0s1YYuYqT241Y9X3MxcJj6KFys9B1uemb/qRF/e+bVI8Iqq1jrXMk1dw/GA+jgrBJOOtrYeNq9AnmQdyV1IJlMY6VH1g35ZOfhuIGIKhYISlDgD7c4aYTsF/CEf4TrZYHz5gsZlM3QjKEI9NTCvtwgV60U9XB6ZYcflD1oGz
X-Exchange-RoutingPolicyChecked:
	c+eGOcLLNaPq5EkY6YR5EFtg6FXScd6sHK9UxR8SC8OtDDwNHVR9XekiE2e8Jhogd72IIGoztM7eEtkTNpCutI6DkIsVGeXP4NH4gjq01jLWmwN7UMW+P2+QNJrLsiCoDISWgVJHOy0U3XzGfqiYd31fE1bZTbhiXJhfaxT5BYwrOItUd57qNxro4Y3wnQ7iZTmxOMIdHOopZMnDCHNn8ZdHfp92cO65nYJCnFM0znNpMQZzBE8w+hKpDPurceQ+s1R2dahvu+A8sfp8r4oSPhQrsgG9FKddcovu0iri2jxRltR6gHv2dGifoO2P6ThcULK5yucVzgIkgiy/x7a8Lg==
X-OriginatorOrg: opensource.cirrus.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 14:14:14.9271
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 0ae41e87-9e67-470a-a53b-08df5147b645
X-MS-Exchange-CrossTenant-Id: bec09025-e5bc-40d1-a355-8e955c307de8
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=bec09025-e5bc-40d1-a355-8e955c307de8;Ip=[84.19.233.75];Helo=[edirelay1.ad.cirrus.com]
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TreatMessagesAsInternal-SJ1PEPF000037AF.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV0PR19MB9454
X-Proofpoint-GUID: 3ulJE-dxtJYsCBrAz35ZPJSALoy-bPCX
X-Proofpoint-ORIG-GUID: 3ulJE-dxtJYsCBrAz35ZPJSALoy-bPCX
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA1NiBTYWx0ZWRfX7TV1T6IObvbK
 Gt+2J0Xqk1FKtBxP0yJI+11ogT20pEGeLAoWuhO4RyDjG3uhXuZk+sD9V6ywDOoAZRFHMLD5HhN
 tsgBEDT4L6ewo3ArC+GiSCKttgW6ZJo=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA1NiBTYWx0ZWRfX/eyuxJslTy+A
 k5vGq8nip4LfYB0P6LUQCuDPhw7N9mwbe13GJuSbe7P7xCfv1gHhJBB9OCb/j+RKhFWD0xwVjBg
 UW65pFr/z7v63HKXkkC3M1uaW//J9Psij0rZEZtphYDzp1IvmbK9epHXndWeYhlGpqmy3mR7Pqb
 NKg2F+yy4vWAQ92WDSN7eGakoxNR5USQyFvjLNVUPiCeN54bG0fV2DILj7DSGOTdomNKvzYU70w
 Z2DvtYCJOPbKqnGbUOC08vBCdd9BJLvk93uxJWy6PnMviK/UonTq1dqbn2tgQfjX08kuVucx4yC
 du/e4sRiXESGrZLmcou4c9UBk1leOeZfgl9WVZgu/r6HQ2doeuwxY/2JsOJz8FDAc3w5IV/gPPB
 kMNBgAi9m9fucbAhOlsF6PetORd4WDcngO6uDR06o/Ca1lPdQ4zwNe+zWOM6C68g4zOZ4f/mnC0
 6lO09ZJblegXK35l3aQ==
X-Authority-Analysis: v=2.4 cv=S7xMU4sP c=1 sm=1 tr=0 ts=6b11793c cx=c_pps
 a=YuZhOgY8ddb7gdPWH8k3TA==:117 a=h1hSm8JtM9GN1ddwPAif2w==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10 a=RWc_ulEos4gA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=iX4cTi3TZMoOKdANLEfx:22 a=KfkQE9S9VqCBgivYGm0O:22
 a=w1d2syhTAAAA:8 a=MW-7GC1dHaY6nPwQOzoA:9
X-Proofpoint-Spam-Reason: safe

If the irq is not allocated, or does not exist in ACPI, clear the saved
irq value. This prevents the driver from being able to access an
unconfigured or unused irq later.

Signed-off-by: Stefan Binding <sbinding@opensource.cirrus.com>
---
 sound/hda/codecs/side-codecs/cs35l41_hda.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/sound/hda/codecs/side-codecs/cs35l41_hda.c b/sound/hda/codecs/side-codecs/cs35l41_hda.c
index f6910916ad47..2e2bf231d3fc 100644
--- a/sound/hda/codecs/side-codecs/cs35l41_hda.c
+++ b/sound/hda/codecs/side-codecs/cs35l41_hda.c
@@ -1633,6 +1633,8 @@ static void cs35l41_configure_interrupt(struct cs35l41_hda *cs35l41, int irq_pol
 					IRQF_ONESHOT | IRQF_SHARED | irq_pol,
 					0, &cs35l41_regmap_irq_chip, &cs35l41->irq_data);
 	if (ret) {
+		/* unset irq if unable to be used */
+		cs35l41->irq = 0;
 		dev_dbg(cs35l41->dev, "Unable to add IRQ Chip: %d.", ret);
 		goto err;
 	}
@@ -1712,6 +1714,9 @@ static int cs35l41_hda_apply_properties(struct cs35l41_hda *cs35l41)
 
 	if (using_irq)
 		cs35l41_configure_interrupt(cs35l41, irq_pol);
+	else
+		/* Unset irq if not used */
+		cs35l41->irq = 0;
 
 	return cs35l41_hda_channel_map(cs35l41);
 }
-- 
2.43.0

