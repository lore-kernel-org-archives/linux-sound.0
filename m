Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.152.168
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797415534;
	b=zMsmgY3V00QlEXCnJ5qz7IFNKDGhYPA6VRPy59HDJibzALxuNqTOkgKyMxPSj/icq8Zi
	 FUipIpwkVxN2+qbm1J5DIxHjxZryUQx5eCl4s6Vm36CRwViHoYsio86ScnQELDkMH+L3D
	 vTXPhnSl/Rn7rUl8T0WUBJBxylhnowgsw4xWujAO/nG9DjxKG49TvELYVn8bb8wwovkUa
	 1+DQLGvhNVkNhBZSQQ4SO952cXY+st5iaXPGRHxiBGfzkR/lStLZK4puQSU99dxnc10y+
	 VMdjxgzx4SieiA1lTdqXDX8lfPExC8xLuUcgH5XkAdDq0hO3yE29IsZodHHiebpgJ7g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797415534;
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
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Reason;
	bh=u4jvAhzDIH8aDIZSWI9so+sb5MU81YqhlQrp6L0nKTQ=;
	b=Mv39RwVLr4VuoN5dKcjT4wZGpbIGFXAqvgMgNMx9G8mADgYiirB6tyfhjIp1HGWH/jNL
	 /T6mQrnbcYnBgv0EjaLZm/VaK7a+WAziyn+CcwsrvW83+1NLQ4PvNfld0A/Xc7aP18SKI
	 Lshukd01RbhAt0Ith9qylPlvTPGGZHz6CiaKvPnO/HDVZPWbCHug/HwvjI89u+hqreL7F
	 hFjqwHnFZnzL1aayYQEW31GSCmD6mHXVWFDBqa0lQkJe1at0tM11AX9H2UyGdBA14p/B/
	 MVV1elK0CZnj5saZlRJ27+UhTJUP3xrSfwlDLN7SAbweO5PPMTjqSr910AQ6vJgxenQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=opensource.cirrus.com;
	spf=pass smtp.mailfrom=opensource.cirrus.com;
	dkim=pass header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=p0QqaS59;
	dkim=pass header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=OaaYtdo3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.152.168
Received: from mx0b-001ae601.pphosted.com (mx0b-001ae601.pphosted.com [67.231.152.168])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51E22606A691;
	Wed, 16 Dec 2026 10:05:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51E22606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=p0QqaS59;
	dkim=pass (1024-bit key, unprotected) header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=OaaYtdo3
Received: from pps.filterd (m0077474.ppops.net [127.0.0.1])
	by mx0b-001ae601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG97Erh1156344;
	Wed, 16 Dec 2026 04:05:09 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cirrus.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=PODMain02222019; bh=u4jvAhzDIH8aDIZSWI
	9so+sb5MU81YqhlQrp6L0nKTQ=; b=p0QqaS59ShaseOhbRNhY0sV7YbJUurSeJq
	UpGDVtoFIgyH9bhBXUliXG6dbEuA03nYfGE965vUqgGMnM9bfKwwu6CbbOumBemR
	xs5U8QdEzQIYMMjk/jeigcY1jz3YehtDQJBSkUvtZsa+Tg5suafxNxcxSYs7OgML
	aiNblYACk2NoXoSOKR5nW+MHX/88MrwpI+cQ6bH8i0F1za6B5pPtbf8/9xMHtRxZ
	qk8xuzOE3cIruSk653COABC8lR530Tncn9gaLBmvAvNC+dHfgDt1YpC7WwRPNICC
	4yM1KnFyii9UrIMWMltTMf7M+XA6NfgQfBZ2e2H21roN1Fzm6oFA==
Received: from sj2pr03cu001.outbound.protection.outlook.com (mail-westusazon11022118.outbound.protection.outlook.com [52.101.43.118])
	by mx0b-001ae601.pphosted.com (PPS) with ESMTPS id 4jk68kj48h-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 04:05:09 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Fr7t8ieiUeGyXprKujAJAPzslkPutWJg/dz3yU0LJVObIhrU8zb2EUo76D3yCEjtGDF9xeAEq47fNRRIIs+Jabby/tKroHkhRtIwRny9Sub55lOaiYKh4jxlYmJR1lYgE+K0/e76VqxovvZZLFACReKJwiHdnyybHHpzM+wysOsjQbKd5CKlhjifzO0tBfwyslBumEvqp9tKUUGelC6BFqA7GRyGGYzJlB7bUpnTs0Hecj6mGsKrarDNGctzqum7XB8CASfD3T380izlzapJ5jtaygFPuRYCl5J4uW5H3AhgarD8lX2QsylzStnEp1TyfeC+A39EVSB+hpjHA2eBew==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=u4jvAhzDIH8aDIZSWI9so+sb5MU81YqhlQrp6L0nKTQ=;
 b=Oki8/Z3caTbSuEMGbKBkfqGxShIc30R+DVsUIzTeEW/CNJe1cOZ5juPMw3IsHetQ5GTYxcycn0J2PxiDWKghI/lDKLM7Dt06HCNsyyvMg0ZajIvfYCK+1qbzBi6FqvIGHa6trBGa6xxgjadZOUvrMNIyIjuhT9icIC5x2eDU/CDe7wJiPfgh/tVNTRrfEgYnmKLNhsHlBXPV24tm4vlVRuliBc/Hj4+lezNaBfzNlteXCM0O0zdfyA1M8tZgL4xfEkGi5+8oLNYQSHXk//yFO+UmdXfcjb+FWGGs66VfZBPXdXUd8fDLmIzgB/lotODpQ1ppEFRLyd8BbahP/U3ehw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=softfail (sender ip
 is 84.19.233.75) smtp.rcpttodomain=gmail.com
 smtp.mailfrom=opensource.cirrus.com; dmarc=fail (p=reject sp=reject pct=100)
 action=oreject header.from=opensource.cirrus.com; dkim=none (message not
 signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=cirrus4.onmicrosoft.com; s=selector2-cirrus4-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=u4jvAhzDIH8aDIZSWI9so+sb5MU81YqhlQrp6L0nKTQ=;
 b=OaaYtdo3HncUh7U0f9isopDzoaC0rGI9U6KjB3I3aY74ZB5VU8mpx9BEQeazANrpJlYAO4Vqoz1UmIE0XydvFIiAMACx+fSroIcz0cvavqMxHJjNJd02JSOpZVsrJK67xpqK1TIBifU4/jw2sIXewZzfe6tP+hH48uwfTx9OtC0=
Received: from CY5P221CA0214.NAMP221.PROD.OUTLOOK.COM (2603:10b6:930:a::9) by
 DSBPR19MB248800.namprd19.prod.outlook.com (2603:10b6:8:b08::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Wed, 16 Dec
 2026 10:05:06 +0000
Received: from MWH0EPF000DD30C.namprd05.prod.outlook.com
 (2603:10b6:930:a:cafe::53) by CY5P221CA0214.outlook.office365.com
 (2603:10b6:930:a::9) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Wed,
 16 Dec 2026 10:05:06 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=softfail (sender
 IP is 84.19.233.75) smtp.mailfrom=opensource.cirrus.com; dkim=none (message
 not signed) header.d=none;dmarc=fail action=oreject
 header.from=opensource.cirrus.com;
Received-SPF: SoftFail (protection.outlook.com: domain of transitioning
 opensource.cirrus.com discourages use of 84.19.233.75 as permitted sender)
Received: from edirelay1.ad.cirrus.com (84.19.233.75) by
 MWH0EPF000DD30C.mail.protection.outlook.com (10.167.249.4) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.6
 via Frontend Transport; Wed, 16 Dec 2026 10:05:05 +0000
Received: from ediswmail9.ad.cirrus.com (ediswmail9.ad.cirrus.com [198.61.86.93])
	by edirelay1.ad.cirrus.com (Postfix) with ESMTPS id BAA72406547;
	Wed, 16 Dec 2026 10:05:03 +0000 (UTC)
Received: from opensource.cirrus.com (ediswmail9.ad.cirrus.com [198.61.86.93])
	by ediswmail9.ad.cirrus.com (Postfix) with ESMTPSA id A5C3382026C;
	Wed, 16 Dec 2026 10:05:03 +0000 (UTC)
Date: Wed, 16 Dec 2026 10:05:02 +0000
From: Charles Keepax <ckeepax@opensource.cirrus.com>
To: Niranjan H Y <niranjan.hy@ti.com>
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org,
        broonie@kernel.org, lgirdwood@gmail.com, perex@perex.cz,
        tiwai@suse.com, cezary.rojewski@intel.com,
        peter.ujfalusi@linux.intel.com, yung-chuan.liao@linux.intel.com,
        kai.vehmanen@linux.intel.com, pierre-louis.bossart@linux.dev,
        baojun.xu@ti.com, shenghao-ding@ti.com, sandeepk@ti.com,
        v-hampiholi@ti.com
Subject: Re: [PATCH v2] ASoC: sdca: enforce platform_max in
 sdca_asoc_q78_put_volsw
Message-ID: <ayJiTjyIVNGeJMJG@opensource.cirrus.com>
References: <20261216035451.5149-1-niranjan.hy@ti.com>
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
In-Reply-To: <20261216035451.5149-1-niranjan.hy@ti.com>
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MWH0EPF000DD30C:EE_|DSBPR19MB248800:EE_
X-MS-Office365-Filtering-Correlation-Id: ec4ae312-f28a-4fbd-5590-08df5b5c0f29
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|61400799027|36860700016|376014|7416014|82310400026|16102099003|18002099003|22082099003|10067099003|261009223027099003|261102123227099003|261021121427099003|261022105027099003|261028144727099003|261026121527099003|261026140227099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	iabiTU6yUEDbm60hVjwafYt6W4v9UWgJ3O3aPSfvJ7xlDyPU6GmRi4svgMFgdaYLdNDQHYjKyvqEd+wUrs9DNOcOQbrkYQQf3AtzBibaxgvg656aEBHb/KLekxq2oOORJLimtcttT5EnC6K3dqywbWQR7KgZ2L3JEocetJfqMwxjrGpI71SLfZS25r2d/TxC8B6swjVxn8jjQ83UiDCC0z6xWXMV9kLQZ+BlZOqV5RisNepQ57IMqHrVeWJbQln92js77cwu4SgtmD2cAVYmSbTTiO+Tv0y5qYdNtNiF2V41eu+LZ9QHJYYRzzsbD1NdBWGt2iGFu5/bMO7lS4taFnE836GjuTcjuT2EYxF3lYL61LxCJOKQGYlBJIZbhNN1KAKR8jZ8zS4wgHuaOe5kpZaxkLE8Cc46a4qlaKjqmzx6fLn+LM3v+wqDpnK5IDt1Nb+tzHdL0QWHR6zS9IoXaZq7gXeSFievDra5ryqa7gFiTXUNdbB85xBGibz3Sc1teI66/qcmPLoGhjHTzK5v5OnHGyMDwQB/8fXvsWD+3ARM4/E2l3Cz2gCSR7BCOfv2+nr0eMuqsEvhV2OcwdBl4u2tpI7U46WWY7ea1pkZCzWKIRYkKwQn3yBKXWSFTJ2n02VGMNyGoys6EM/4LuGkqMLaROBPRCVAahQP9PwiOJimJPhnHy2rMXzbjTaUkYz7yLi9WDaKFD3VkMUlX9WiSQ==
X-Forefront-Antispam-Report:
	CIP:84.19.233.75;CTRY:GB;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:edirelay1.ad.cirrus.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(61400799027)(36860700016)(376014)(7416014)(82310400026)(16102099003)(18002099003)(22082099003)(10067099003)(261009223027099003)(261102123227099003)(261021121427099003)(261022105027099003)(261028144727099003)(261026121527099003)(261026140227099003)(56012099006)(11063799006);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	r/iuFeH4OkRdyz749qSaNcJizzZQZuLuzzH3cUMCIDseqkNeyI5KR7AU7XCPhwa8rf4KgHS7Tk+F42oFiR8MGnlg3atjZffc6flSbd8etcFmQ4bakpGivhLMa2sKZX6y1mz+Vnf8oMhJbRJvTNdbksZ+4uT3PNNMMXI2gYFwQeBhg91sRC2MDbh/K2F6d23O+ert+OfQLTNQHSg+OD37b344X0qHJ3JoYo74bMH6HA4JRjMZO7FQpuOZ72AIebVZfvC9F2EBjWpv7eQqhjqYYfcP+gY26axj8ZPEZVkqhSN/+76wxkiJHWzSCc/yPp89PGnyyYEjVhl1jLrcwat5W7pVTACV+Bo/sKilanUT2yKpJnIty1nOL+rKE6TD434kDi8iE24jUll0m47OuAdeo3wwPtz8ZAz+izAfPGQv4Zz7sBIWweLmJKrXYJgqfINT
X-Exchange-RoutingPolicyChecked:
	kDp1Fb701XQqXe1ElAlBgVSIh/BGfVu/an/TJxgDSqH6xw4cQqPVjo5nHe8TeSD11QQR8b2dU5WlILPwiIMeABWnmUh19bQMJ7WBG1bi+CQglfEEKqZYxI+cIyi3F0IbwwuokLR3wSKucjTFK4p/cdsX94zx34Cn7iec4MJq5/mC/OztwXPT9GvDYX7VQ/wKDPV7xRunR4CSLG1wmOkunENCIgmwaS1imW77EzvFQEQJS/MDSz8eWI2UZw7YDORtCe+/pJOCTcJ5XOJcg6PdVAIIxlobJIcWP4fDOrLhjQ+xFKXDkyhfDKhkeefEHbftTcVFjZBmBoP9KFBYBrKPig==
X-OriginatorOrg: opensource.cirrus.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 10:05:05.6128
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: ec4ae312-f28a-4fbd-5590-08df5b5c0f29
X-MS-Exchange-CrossTenant-Id: bec09025-e5bc-40d1-a355-8e955c307de8
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=bec09025-e5bc-40d1-a355-8e955c307de8;Ip=[84.19.233.75];Helo=[edirelay1.ad.cirrus.com]
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TreatMessagesAsInternal-MWH0EPF000DD30C.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DSBPR19MB248800
X-Proofpoint-GUID: ODQ5zfv4Ev6sE_zNrQwCNGoVx8UyyhMm
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzOSBTYWx0ZWRfX+j7pKdwet03B
 xawMQGhRcM9jYD2PekBqUB8/TFAeaW3kS7LdiNG1BeNk/D4zVj9gglyk5TxFzzAGianNPfWFQ9S
 VTCeGCW434bp5/yjV7GrPQoIviWIGlvsZc6zzFyyB5qWYuvxJ0XtypR6QuslmdUw4V1yQoRAcSk
 +MUSLHdj8lD2uvDWVjJWWFFtZJ8gr6N6Cz5KhgmmZviHncipEZrwZwLOucyccRfyW8+wwv2NoJS
 UzZ8sFrVM1HsiwpREHtCcwHpmsASIXE4meX+S82a/Qf03Jt9t2CeGWVCOffdeOazvWSVIdTSkzc
 1R4ZhEG2rOpck+fLZ3NPK+2kp7ykSr4nkyl9FFJWpzWrhtlinV9zX2ByEhZUSgBH0OV4j0DsCtB
 23GT/yRB8Cvv4sQ+TdfYXLTai3CpgbiF3MMNz4nc/sbIQNj0Oxc0a6yvx94Wc9KO05mrwxhbTcI
 kCqgRqo5dvHrKrRL6gQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzOSBTYWx0ZWRfX49lobD52tYuJ
 lAMAy3s0JAWT6+4XlRXZSkn6yioCHZO2Jt1ohB2RYz7Ra7H5eSF3h+LSJnCW0Ub7u4hyibyDgKs
 MqEzK5jsiO5MW2uHqIf+TmLo0CZVoy4=
X-Authority-Analysis: v=2.4 cv=RcEFmFtv c=1 sm=1 tr=0 ts=6b226255 cx=c_pps
 a=IM9eEZCEoeE/lAIW3pMUqA==:117 a=h1hSm8JtM9GN1ddwPAif2w==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10 a=RWc_ulEos4gA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=iX4cTi3TZMoOKdANLEfx:22 a=KfkQE9S9VqCBgivYGm0O:22
 a=sozttTNsAAAA:8 a=ilFyiA7-OyOfhYskL3gA:9 a=CjuIK1q_8ugA:10
X-Proofpoint-ORIG-GUID: ODQ5zfv4Ev6sE_zNrQwCNGoVx8UyyhMm
X-Proofpoint-Spam-Reason: safe

On Wed, Dec 16, 2026 at 09:24:50AM +0530, Niranjan H Y wrote:
> sdca_asoc_q78_put_volsw() validates mixer writes against the
> full hardware range (mc->max - mc->min) but never checks
> mc->platform_max, so a machine-driver cap set via
> snd_soc_limit_volume() can be bypassed if raw ioctl is used
> skipping the .info callbacks. So add this check to return error.
> 
> Add the same guard that soc_mixer_valid_ctl() already applies in
> snd_soc_put_volsw() - platform_max == 0 means not set, skip
> the check so there is no behaviour change for controls that do not
> use snd_soc_limit_volume().
> 
> The check is placed in sdca_asoc_q78_put_volsw() rather than
> q78_write() so that validation is done on the long integer values
> from ucontrol before they are narrowed to int. This also ensures
> both channels of a stereo control are validated before either
> register is written, avoiding a partial update if the second
> channel is out of range.
> 
> Fixes: 501efdcb3b3a ("ASoC: SDCA: Pull the Q7.8 volume helpers out of soc-ops")
> Signed-off-by: Niranjan H Y <niranjan.hy@ti.com>
> ---
> changes since v1:
> - moved the check to caller function sdca_asoc_q78_put_volsw
>   and check both channel for stereo control.
> - add Fixes tag
> ---
>  sound/soc/sdca/sdca_asoc.c | 8 ++++++++
>  1 file changed, 8 insertions(+)
> 
> diff --git a/sound/soc/sdca/sdca_asoc.c b/sound/soc/sdca/sdca_asoc.c
> index 1e69156ed..20b3847c0 100644
> --- a/sound/soc/sdca/sdca_asoc.c
> +++ b/sound/soc/sdca/sdca_asoc.c
> @@ -877,6 +877,14 @@ int sdca_asoc_q78_put_volsw(struct snd_kcontrol *kcontrol,
>  	struct snd_soc_component *component = snd_kcontrol_chip(kcontrol);
>  	int ret;
>  
> +	if (mc->platform_max) {
> +		if (ucontrol->value.integer.value[0] > mc->platform_max)
> +			return -EINVAL;
> +		if (snd_soc_volsw_is_stereo(mc) &&
> +		    ucontrol->value.integer.value[1] > mc->platform_max)
> +			return -EINVAL;
> +	}

If we are pulling the verification to before the writes I think
it makes sense to pull the existing verification out as well.
Probably add a helper something like:

bool q78_validate(struct soc_mixer_control *mc, const long val)

Thanks,
Charles

> +
>  	ret = q78_write(component, mc, mc->reg, ucontrol->value.integer.value[0]);
>  	if (ret < 0)
>  		return ret;
> -- 
> 2.34.1
> 
