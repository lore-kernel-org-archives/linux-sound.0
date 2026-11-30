Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.149.25
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796033055;
	b=1nBO0uGhc8T58Xs8vVaY/pX7RFGsOprxJLIrRTfr8Q+zUjqIabZLDRSXZal5huNOU+fE
	 IlneUjnNrUsrTwLRTmcS3sqZypKOOYLeOpfSrSP3gnOXwFE9XAW3iOCm0ZminicUDFAhj
	 JQYuOZZjYiDZ8qbZ+rqZd0aG5rZLRL4/KB0lDdpR62+VL+a2Ohm7wVGN8UXv54cMOLOZg
	 G17YmvUUHTsYlLmY4kkNcyHyG8lPf783dTSas3uuvKE7sf8jtzLh+6Z8wwy0Eui8f2dOm
	 Rr0sdiOlTrHcVtG+z+wO5G4aZs+AkAaIxR3p/a/ir4dr9/YNJzhfhY4Sv1LWA8YY2UQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796033055;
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
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Reason;
	bh=v5kJr/myfD+C7DxTHQAdSuiKhWSJ+YQhcI1ZeskKg3Q=;
	b=DnS3ZcXNSuz8qOdExssjy1NbRjt4LFoWFAxASQVQnN38PetE6OI2KYEsJlVIQKd8a+Yy
	 eNX1vGEyf4xYT9tEUi4pCFCPG/Yp6MEB9BkOm0x4OXFfNt/ptuaviGjCbcaNntjbL6hJG
	 iLGH+1svBPtBcMIvNWOx0/1xUlFhqXmOrRmL0S19S9nxs/Qaw3sutl60cN8AiIpxj+GEg
	 s2WQHyJP0fEiXXzNuB3p7MqqmWhhwfu+x+f/+1Q8MjbLCm+T0Rv7u7r7M2dQ2ZZI3xFle
	 L2d3eOTG3YS3DSOBfEVK92bRKgRZZAk2l1KZ5bxeDBiIMn/hrdygylUl9tIg6qu90aQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=opensource.cirrus.com;
	spf=pass smtp.mailfrom=opensource.cirrus.com;
	dkim=pass header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b="EdDws1z/";
	dkim=pass header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=Fvwhg1+P;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.149.25
Received: from mx0b-001ae601.pphosted.com (mx0a-001ae601.pphosted.com [67.231.149.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB1E6606A31C
	for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 10:04:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB1E6606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=EdDws1z/;
	dkim=pass (1024-bit key) header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=Fvwhg1+P
Received: from pps.filterd (m0077473.ppops.net [127.0.0.1])
	by mx0a-001ae601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9Yil8561338;
	Mon, 30 Nov 2026 04:03:44 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cirrus.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=PODMain02222019; bh=v5kJr/myfD+C7DxTHQ
	AdSuiKhWSJ+YQhcI1ZeskKg3Q=; b=EdDws1z/2yjq58NcJgsifXQ4ktj+Q7e2Wi
	7efa7eTBakr7EYJzuGf2zdumW2oSEmkcoFDDeBEr6cWdLY77oqP2ssMZIpf8KEIW
	bYk7HFQtHdldbGhukXVz/Yp5v+xvO5uodPz84FL8caB+gIV60CcXSVQgw36swMeD
	4Jk2UD4gbnSVV8E8UDPQOWp3kiCO0jYN4ucGRZJ8fNHWARsgWMcKhqLbGh1UsY0d
	4FtYDD3e+0aEd5ssyy6ExQ1oHA+Bpv0qqxf+7tO/49Ig9DmwPBWTVwAmZ+GYhrir
	mZOgJHcXSIsoCovFvSMtdO6dd9FIFKuuaJ9iYFrb46o/Wbu55wuA==
Received: from dm5pr21cu001.outbound.protection.outlook.com (mail-centralusazon11021134.outbound.protection.outlook.com [52.101.62.134])
	by mx0a-001ae601.pphosted.com (PPS) with ESMTPS id 4j7w8cswa7-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 30 Nov 2026 04:03:44 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mxrvqABb7oe/nr9gITp2UB3viQkZMvz9CZbvtGc5pWHASu8tgyaAPZ/Uxa21ceIC3z0DYYyB8ZifYFcbLaUpVDRDkBHUPX6ZLvm8CA/N1AmgMH7DyTHHzf1M/AWAxNYzypB7FKmR/tm56t50kM6dfuhFLaW0VU/CCIhYZP0MoH/MvLAeBx4NTn4GbEMRG3b/ML/DIgfV+9WoDTzr9ovQK5YTMkfoZJhf99T0BzRo0wbZrdmYUnu0C+45l4/71g+XuGP/FyqRfeX4lu9kXx5Q1qLNmZkOl+kmkNbR8J1p9G+Fspg5mTqEf49Et0QWUhkhgvjvwBKn2XhhJFIOSG5hdA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=v5kJr/myfD+C7DxTHQAdSuiKhWSJ+YQhcI1ZeskKg3Q=;
 b=qQlXWTTubVl+4MbgM9t/hwyPXZOzeTArG1SvWEhCUAP3uLbIZVdyuDK5EaGLFco5GSB1iSXQ9zufd54PqiEBv4Yqaiyuny7ogxz9ilYkuuRVimYD2E2M0OsNBPXHCF6xvUv76HlSEhSNvwuKbeGyht69cXw1pU0Z8hFHWSGmpdtxu0+yZDvUWakr/72ZddwLpj0VfrNfpAr9DWE6Rst1XLRPQtybVxGxixPWg9yhQl0Fo1hQSCOUtK8qSlNXmY2yEO7ytWGXCQvXUUU5O/sNy7oE46GG/unoS0DZ3CTikNArfOY8mqINrAHlEXPv8RL/X1a1uMy7XpPItn00268qmA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=softfail (sender ip
 is 84.19.233.75) smtp.rcpttodomain=cirrus.com
 smtp.mailfrom=opensource.cirrus.com; dmarc=fail (p=reject sp=reject pct=100)
 action=oreject header.from=opensource.cirrus.com; dkim=none (message not
 signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=cirrus4.onmicrosoft.com; s=selector2-cirrus4-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=v5kJr/myfD+C7DxTHQAdSuiKhWSJ+YQhcI1ZeskKg3Q=;
 b=Fvwhg1+PPaa9WNZ/ttFlOWyAzx9e0EKuUJYjWHvmdpcxxKEuXTozz4M/xtyL0R/5MApd80EqkaTxLCNvDaq7Mxy1VO634WgnR3lnlGAGc3VCYXnMbplqHhs8DgASaCpxz87/CerjkE3le0bIsiBidTzotM7FMtZUIQ8QRGyYDUE=
Received: from CH3P220CA0003.NAMP220.PROD.OUTLOOK.COM (2603:10b6:610:1e8::17)
 by SJ0PR19MB4796.namprd19.prod.outlook.com (2603:10b6:a03:2e0::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 10:03:41 +0000
Received: from DS4PEPF000001BE.namprd21.prod.outlook.com
 (2603:10b6:610:1e8:cafe::77) by CH3P220CA0003.outlook.office365.com
 (2603:10b6:610:1e8::17) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.13 via Frontend Transport; Mon,
 30 Nov 2026 10:03:40 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=softfail (sender
 IP is 84.19.233.75) smtp.mailfrom=opensource.cirrus.com; dkim=none (message
 not signed) header.d=none;dmarc=fail action=oreject
 header.from=opensource.cirrus.com;
Received-SPF: SoftFail (protection.outlook.com: domain of transitioning
 opensource.cirrus.com discourages use of 84.19.233.75 as permitted sender)
Received: from edirelay1.ad.cirrus.com (84.19.233.75) by
 DS4PEPF000001BE.mail.protection.outlook.com (10.167.23.164) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.0
 via Frontend Transport; Mon, 30 Nov 2026 10:03:39 +0000
Received: from ediswmail9.ad.cirrus.com (ediswmail9.ad.cirrus.com [198.61.86.93])
	by edirelay1.ad.cirrus.com (Postfix) with ESMTPS id 2ED97406540;
	Mon, 30 Nov 2026 10:03:38 +0000 (UTC)
Received: from opensource.cirrus.com (ediswmail9.ad.cirrus.com [198.61.86.93])
	by ediswmail9.ad.cirrus.com (Postfix) with ESMTPSA id 0C84182024C;
	Mon, 30 Nov 2026 10:03:38 +0000 (UTC)
Date: Mon, 30 Nov 2026 10:03:36 +0000
From: Charles Keepax <ckeepax@opensource.cirrus.com>
To: Rafael Diniz <rafael@riseup.net>
Cc: Mark Brown <broonie@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>,
        Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
        patches@opensource.cirrus.com, linux-sound@vger.kernel.org
Subject: Re: [PATCH v3 2/2] ASoC: wm8731: use one sample width for both
 directions
Message-ID: <aw1J+Einw64NCTvZ@opensource.cirrus.com>
References: <20261128092306.1566199-1-rafael@riseup.net>
 <20261128092306.1566199-3-rafael@riseup.net>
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
In-Reply-To: <20261128092306.1566199-3-rafael@riseup.net>
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS4PEPF000001BE:EE_|SJ0PR19MB4796:EE_
X-MS-Office365-Filtering-Correlation-Id: ee77b34d-e8bc-436f-cbf0-08df4ec93560
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|61400799027|36860700016|376014|23010399003|82310400026|10067099003|56012099006|11063799006|261026140227099003|261022105027099003|261028144727099003|18002099003|22082099003|16102099003|4143699003;
X-Microsoft-Antispam-Message-Info:
	McAG/qK7Rj38KKeMBoEo6/NE9EWVo9c/Ur4zXOMlp6Yapr8Ox29lkboR3gY9KMuhSW1WO5ICao5PIObb6sGi5AJHXIpUNcHn+eNvl/nvVOtRklHcBs/+PcT3c2NJG6lq09xv79DE9TSj4vF98lPxkZIm+4/XwU4aPUGZOFIHLtkUJHM1HMdRfOKhAzf2/6KO0YDXMWKRjVoBY129cVpsWl3MnmVpQBbAEnPGcmbZDdHTQNN6+srQj0q43snbhfHPEHCq202jBB+GZ9yEDSIqBwd9Qg8sC5cfDAut9/YualedLZw7GruoCj9jfBlkM6YPMjc39cKxHB5rz4CiB3xSbpbLkgx2nzbGq97IXnIpzOw8u16cgUqpd0Tm94XF4t6bg0wTnrHrymgRU/gqOJug9u5wojXTDgUZye9qIEseYwW4mWzmB4NwgRtwGEdM9odZwCdEV4A7dbI4iR8DWeASJ5+z5qOiBKhCnBLYs4q8d0+9Y9eJkyJWBT0XVu5jfSVp/vlgJnjhsVfIYZKoXPk+75j2C2UYpOkA1Nf6AilX1+TGFdLWAqcjW7G/wTm/5b7Exw9onDQmm+Fcra2ch6u4HAaJRWJZBWsm2rHi5E9ko3hFGGwerRqnBD9XpC+s070BvSjwRO662QMV2d5uTyEmzyVZ/OlGIMxkB2hY02qfY0NwzXG5xHawSkuyjwJyvv39H3xD0+EdWyXzdqPvmlLzzg==
X-Forefront-Antispam-Report:
	CIP:84.19.233.75;CTRY:GB;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:edirelay1.ad.cirrus.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(61400799027)(36860700016)(376014)(23010399003)(82310400026)(10067099003)(56012099006)(11063799006)(261026140227099003)(261022105027099003)(261028144727099003)(18002099003)(22082099003)(16102099003)(4143699003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	/OMRhi0gUkKczoExsNwP2ECa9hgPBQmRgrtcT3A3SaVhrwSwEv6cCCuhcuFGgglW9EI2i8lSinDC37GWrxckbMigVJfo0FFSK52rI/BUA/h9u77eaxnXrw+k47w4XjESE6R0PBUzba7HFfSn5TWQlpocU60YruiVLtuBR+VohK6LWCQ/mipD3wX247M9z+/nUa5JRFRbc+V6Zusklf3nPmJsDYdVCqflFjlDKFZ/gJCCA3qhce2mz5b7YJtklttgCZ4PcAbKuMtWc1H2MC8SGQJMEqIkPZU18I35SYOJM9k3R5ue8Dvo+lmy1b3Au0EIlgy0wb2ezcKPz1zGgVpoJC1jlMJ7VAhIdQnvsBSREQM6/u6xhdNS+PoZwOktnm8FACZ96r58BAwmiVQgTMgKVTiep7Lb0DcnsB+sQLd3d5zZ3A3FcVMkekou4/s6N11b
X-Exchange-RoutingPolicyChecked:
	n/1BWZYsTPvGybUgmJE+jGYcil3pd5fwAfVFzf1Y1aQz5qox+3zF9I2z5PCPAI/l78y5oguZpIKXXbCv9FbJu2C9hgdCxG8Gjuh4qFrh3lvotL4a00+bwYw2OWsDjbhGKp47eTTKhbp3X+4+4smslE62STXB8XjSu8D3nbfVZcZNRx01X6mzcgRQfzwDZy8ztbPM6lJFOAmtbIbX5O2+Ndg4fseipZuDEFT7/S8pXj1jpozf9pPQu4pz+ZzVMn9vCpUauHULrTVHDK0hl44PTTETovkZWFBa8FHGg0JMsVMwYAabTPSBY2IfTF1AzMv1xcaCdiqBoKR4c9f6WFWa3Q==
X-OriginatorOrg: opensource.cirrus.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 10:03:39.8052
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: ee77b34d-e8bc-436f-cbf0-08df4ec93560
X-MS-Exchange-CrossTenant-Id: bec09025-e5bc-40d1-a355-8e955c307de8
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=bec09025-e5bc-40d1-a355-8e955c307de8;Ip=[84.19.233.75];Helo=[edirelay1.ad.cirrus.com]
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TreatMessagesAsInternal-DS4PEPF000001BE.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR19MB4796
X-Proofpoint-ORIG-GUID: ioiYBSSlxPzH-2dItL6ZGcGjWZE8LvaA
X-Authority-Analysis: v=2.4 cv=HtvjiETS c=1 sm=1 tr=0 ts=6b0d4a00 cx=c_pps
 a=/XbX8ElQ4hGN2tIQCGLJ9Q==:117 a=h1hSm8JtM9GN1ddwPAif2w==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=kj9zAlcOel0A:10 a=zJRp6_cAMcgA:10 a=RWc_ulEos4gA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=iX4cTi3TZMoOKdANLEfx:22 a=Dj2-6B8FqX4mGL0U3gbX:22
 a=bBqXziUQAAAA:8 a=w1d2syhTAAAA:8 a=hObeLUltd3bFVSFVWZAA:9 a=CjuIK1q_8ugA:10
 a=BjKv_IHbNJvPKzgot4uq:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzOSBTYWx0ZWRfX09Wng9dPisiS
 LQ5qXYNUEeys4+rVPhk2fQJYYGwVpBtfQgkze4GwNkovR4l4H5zjSOKIEoWlbGY/Tv3koAHP3xh
 Jbpt7ACgPSw7KPfmf7IMCh/qX4SQ8Ow=
X-Proofpoint-GUID: ioiYBSSlxPzH-2dItL6ZGcGjWZE8LvaA
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzOSBTYWx0ZWRfX0xEurQKHFODO
 DgrKy6jmSFThkz1TX8t+8/qwAs9WMCjnvMYE7oaJJMhp2+21w0QUCxn+kOElgDFhabFsSiJATPk
 fUM9GHGbGjGGlPdbO+G9tLkKETt1yqFPZflA6W81HukArxa0DyWyTI49wNIE3HG76qn0KKUyUTg
 MqwqCYQs7I8KCBeaYqeuHwbGBhZt4pmOEcmYY3bpYCPjAVTghj9zZWzC57qB2Ri0K/lJG6piHAf
 dxOqiGhq7GXGvJp4CrVkX3yD+2b3vjuhpb8SZ9P/pXgNhGPE27qIyJ5tZcxU2OlKKwC70znM6yC
 gb136pXT9uHfVzo5ONcNX9LpOdTYsqE2Bmt32lsam7vWy8Q7LMLk+x/37Q/Sx62NRhGpim8WUfY
 XhxNkjX4OMJvK6PZUucfaFUouLhtBlT7ztnAo4VtZZqxunIs1ax+Hef/jRrMLHbt+qZtTT+uqjl
 cGukyN/o0Jl5vcCCDzQ==
X-Proofpoint-Spam-Reason: safe

On Sat, Nov 28, 2026 at 09:23:05AM +0000, Rafael Diniz wrote:
> Playback and capture share one interface format register (IFACE), whose
> IWL field sets the word length for both directions, as SRATE sets one
> sample rate for both.  symmetric_rate already makes a second stream use
> the rate of the running one, but a second stream at a different width
> rewrites IWL under the running stream, which then carries samples of the
> wrong length.
> 
> Set symmetric_sample_bits, so the second stream gets the width of the
> running one.  Its hw_params then writes back the values already there;
> rewriting SRATE and IFACE with their values under an active interface
> stayed healthy in 12 of 12 trials on the hardware below.
> 
> Tested on a Raspberry Pi 4 with the AudioInjector stereo card, 6.18.60
> (Raspberry Pi kernel, where the driver is the same as here): with a
> 32-bit capture stream running, a 16-bit playback stream is refused as a
> format not available, and the register trace shows no write to IFACE.
> Built with W=1 on mainline.
> 
> This patch and its changelog were written with Claude Code (Claude Opus
> 5.5) following the review of v2.
> 
> Signed-off-by: Rafael Diniz <rafael@riseup.net>
> ---

Reviewed-by: Charles Keepax <ckeepax@opensource.cirrus.com>

Thanks,
Charles
