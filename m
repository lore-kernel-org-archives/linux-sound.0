Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.149.25
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796817541;
	b=UkUJt9b9Lo4kbO4vPHDLUpYDam1ovhglxUbx4mjM8fUzm8QfrPda/3I4TKeiUEYeiYYs
	 hkik2UWkhFGy59Hxl3veva/f0C4a3vmF1L8mx7MRFNzNfvtx+S/M9dLSEHF+NGzSez6Hl
	 2j5F5QC1fxYqYnSlEAJuNN7S0lZGE0DPgRmVGzDnoDWbtLIDWmKqnDLslUMG2D3RhJ/2N
	 cAG/Ubwe/ZTJqauBwcQ28MPwT/3Ek3wCTu+ifAfM+iME9mvI/2Uyp7dbLSCwsF3btZfDB
	 N/FbBWpGqCowj7wzgQlEW3LvQUYQW822P05YeTxgFgEuAZb6FS8cpdAMCL2zH9Q5iFg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796817541;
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
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Reason;
	bh=J8eEzgIoiRCecq9Xo97YFWOqzX1e6kRXKFH8lNM9BJM=;
	b=uY9nlyCFO4O/yTrGBuyO0+OBwft9F59IXG3yjuut94uU9x5o2LuexdqquTXVkr08auWH
	 JczOnkjBX0d7fusS7FbyJY9MjBYD0nBJP17WHQUbQXfp98C24/BDn3OzePAlWhckrcME8
	 ZYjSWKADUgeSY+kmNFnvcIxuBCHYni5TmF/+ZNRDjJKOgvwqYFR6F60gg8jAp52pmULs4
	 dqRiQ8tTRGW8mRDp6X3ryLY7GSek+JLyRtOMKzzAvO+fozQMY5yHrJl9GUHkELMrFTftb
	 M9X3i+SPGeP403lKCDVkboVqOQ782yz4asofyQcVsSLpjcDbWRk4xQlUto7dW4d3TXQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=opensource.cirrus.com;
	spf=pass smtp.mailfrom=opensource.cirrus.com;
	dkim=pass header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=KbVyjilF;
	dkim=pass header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b="RxU/P+At";
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.149.25
Received: from mx0b-001ae601.pphosted.com (mx0a-001ae601.pphosted.com [67.231.149.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3ED9606A31D;
	Wed,  9 Dec 2026 11:59:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3ED9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=KbVyjilF;
	dkim=pass (1024-bit key) header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=RxU/P+At
Received: from pps.filterd (m0077473.ppops.net [127.0.0.1])
	by mx0a-001ae601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9BVVw0471824;
	Wed, 9 Dec 2026 05:58:51 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cirrus.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=PODMain02222019; bh=J8eEzgIoiRCecq9Xo9
	7YFWOqzX1e6kRXKFH8lNM9BJM=; b=KbVyjilFeMb69f9K+ciZF2DyiVU8rmKjpx
	zdjiDWc642sEUiiEUrHIxAyy/mF5dTy5II7ijJmw1HNv9i0xTxsGXOf5Kcbm7JSS
	8CDI4xSKbc/f+2j0mPTgXEhe1kyUo08CPEnJNgkB/soOmNsRg15z1k9lKs+QfU48
	GR6KRbFYj+e42EX94/J1vR/Hh6udhvWxmN+7NV9oYXjJMtRhbf4LmDcq9pL19Xsu
	8K+xD+EIMSSZiDKoGBGIk6PmDOH9s60d94BW372kWPlBz65GQBQ47ZSZ2J5WKTPM
	Qr3iOyXsbD2GPOWlR+63QYT7s2eF0JIFSHyaqn7tyjFcu/HNikGQ==
Received: from ph8pr06cu001.outbound.protection.outlook.com (mail-westus3azon11022109.outbound.protection.outlook.com [40.107.209.109])
	by mx0a-001ae601.pphosted.com (PPS) with ESMTPS id 4jeqve91px-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 09 Dec 2026 05:58:50 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=M76saPN55BWM74rYnrmnLj7NGgGJ0uPdVtfDVK9u+bPVRbT7znC4T0UlOJFEl2B4WWLWJaJS/bbS5JQ78gt8pc+NtsqOhTT6pRPaswqfM0zX+tW0LQYFYV1UtnYY6vjsH/mFGwGm8In8OAzlqbZp9gygK6Ep0WLsIfQvEeKS5opPIsr7LswCWuyy83Ot+0iyuWGCzWWsnk66ME4RuxJUy3o+sVddP5bva/Bd91JTFa87j9v7lyuWA7IiiUQcuxvT64wVmWhtdkNTzR3D79HUBm2N9v2hI/tTYSs4apR+QziQL4m9waxYsVF7p3CjoODQWQqnqm2tJzP5XnruNbgxmg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=J8eEzgIoiRCecq9Xo97YFWOqzX1e6kRXKFH8lNM9BJM=;
 b=QJYyYCffp8KY20YTSg+yytpXjcG/gQjhNbSVK9RaX6uK3tLvy02XRE7ipw5zX/Kzdgj7nMrUql7OxwxSWO5ek8jzZSb2YGhp01R78SnLRl+fUiJ/4ZjKJYMQeV0kSPUp1ThLoPsIhcTW+hDIwrnXY1ZNxR9A31ajYLlN0ysG2oj0Zo1T+7nfIHJ4H7S1Eq3rYF9jjqvowTLfeQj8tnqNSiTxfte6t13xFedxsPXzs/DoJJJ1RYe+8NwO+cIsZQUtZ6dZO8b0o2+wldJsXe4fDWeSACpitREDoK+IqP52/dZMMDIXyg4dPGMw8Mw5jg/pl37wszx7xZbvufJujiIA5A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=softfail (sender ip
 is 84.19.233.75) smtp.rcpttodomain=cirrus.com
 smtp.mailfrom=opensource.cirrus.com; dmarc=fail (p=reject sp=reject pct=100)
 action=oreject header.from=opensource.cirrus.com; dkim=none (message not
 signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=cirrus4.onmicrosoft.com; s=selector2-cirrus4-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=J8eEzgIoiRCecq9Xo97YFWOqzX1e6kRXKFH8lNM9BJM=;
 b=RxU/P+AtehkwzQlGGgcrYt+C2bDeo++SdP5eaP69KSbK+MDyHucOIjcTtmC9xyBgtXxWcPDMBr32cPgOHKaGrKSAiu3mVM7lNFQcCyUibwobtEIAolt8Qm6hT/l7ScNXS0A4SMWQ4OKPRPPvfaA4vJUc9ayvuyvCoGgJgIxvLxQ=
Received: from DS7P221CA0004.NAMP221.PROD.OUTLOOK.COM (2603:10b6:8:25b::7) by
 CO6PR19MB5417.namprd19.prod.outlook.com (2603:10b6:303:14c::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 9 Dec 2026
 11:58:44 +0000
Received: from DS8PEPF000000DE.namprd05.prod.outlook.com
 (2603:10b6:8:25b:cafe::26) by DS7P221CA0004.outlook.office365.com
 (2603:10b6:8:25b::7) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Wed, 9
 Dec 2026 11:58:44 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=softfail (sender
 IP is 84.19.233.75) smtp.mailfrom=opensource.cirrus.com; dkim=none (message
 not signed) header.d=none;dmarc=fail action=oreject
 header.from=opensource.cirrus.com;
Received-SPF: SoftFail (protection.outlook.com: domain of transitioning
 opensource.cirrus.com discourages use of 84.19.233.75 as permitted sender)
Received: from edirelay1.ad.cirrus.com (84.19.233.75) by
 DS8PEPF000000DE.mail.protection.outlook.com (10.167.23.199) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6
 via Frontend Transport; Wed, 9 Dec 2026 11:58:43 +0000
Received: from ediswmail9.ad.cirrus.com (ediswmail9.ad.cirrus.com [198.61.86.93])
	by edirelay1.ad.cirrus.com (Postfix) with ESMTPS id 4AE06406543;
	Wed,  9 Dec 2026 11:58:42 +0000 (UTC)
Received: from opensource.cirrus.com (ediswmail9.ad.cirrus.com [198.61.86.93])
	by ediswmail9.ad.cirrus.com (Postfix) with ESMTPSA id 30C7E820273;
	Wed,  9 Dec 2026 11:58:42 +0000 (UTC)
Date: Wed, 9 Dec 2026 11:58:41 +0000
From: Charles Keepax <ckeepax@opensource.cirrus.com>
To: broonie@kernel.org, rafael@riseup.net
Cc: lgirdwood@gmail.com, linux-sound@vger.kernel.org,
        linux-kernel@vger.kernel.org, patches@opensource.cirrus.com
Subject: Re: [PATCH] ASoC: wm8731: Power blocks before ACTIVE and OUTPD
Message-ID: <axlCcWKwd2vSnWhe@opensource.cirrus.com>
References: <20261209112127.3269002-1-ckeepax@opensource.cirrus.com>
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
In-Reply-To: <20261209112127.3269002-1-ckeepax@opensource.cirrus.com>
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS8PEPF000000DE:EE_|CO6PR19MB5417:EE_
X-MS-Office365-Filtering-Correlation-Id: f684bc21-cad6-4915-0348-08df55ebc5f5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|23010399003|61400799027|36860700016|376014|11063799006|18002099003|22082099003|16102099003|3023799007|10067099003|56012099006|261021121427099003|261026121527099003|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	xTsB3T201nFn171QIX+JZ4+9duW6odG2PpsYPk+MhSH+MCS/S2wJPES3Brgsi7tIUhWAj+yrSBXEDjJOFaLUPyRMKcBxB/wM0FJnl3IrG2LWzrF/r2WSDSpcArQEfHeN8AuZ4mNh+wmDOxTDqQeTW8oL9kcHB/Ac0cJaAcMvKE/eRWmNivKbb8coeY6sQi9Uq/wwx1gkZQJckuIzk44Sgkzc4Fr6963B6zbCgtvTmXmUXoMxzkYYh1NXVOc+E16+qOq3hHSQMehgYeOZBTYRY5bxuXhU1rGPGT0hvaU0X+DgF2tMADcXzrFh8kPQXWlzS1LPL0/2fZJoruU5QPeSd2zFK51xkoj8td4O4R+OzERlrXl7Dcoi9PBtnz7vZbryuVi77eYW0aH6DV3KaHFur1pXYFc+Mil0kG24P38k1ZFI1A8e4yTBFO0nn68FSS0J3VrAcKt0ccNTlbWwzqlFr1JF25q3RPyDL8M9nu3PJopvx8USh4sTfbUmFg2kCnKUKy60oq22cg51ImFa6xBZ4Sj4/bnqYuJvegsniQ3nLs4Gk5TtZl0IWn9Yy/T+fd4dsPGF1xlGHl3O4MMjOHpTdLgia/0EWKOZ4Sd3negyDYZOtv300bafY9THd8N3q53w2pOg0a//fR30yTp0snDLtzh/7aCY1RyzLfv+CWKHUNzMBjs9rz7VSoWfruofSo44wnpxCsg5MiXb6M4JtQFO3w==
X-Forefront-Antispam-Report:
	CIP:84.19.233.75;CTRY:GB;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:edirelay1.ad.cirrus.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(82310400026)(23010399003)(61400799027)(36860700016)(376014)(11063799006)(18002099003)(22082099003)(16102099003)(3023799007)(10067099003)(56012099006)(261021121427099003)(261026121527099003)(261102123227099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	D8zr5+EHAnnc/CaV8z8ZuPQnp0jlkvTy9/JPyyXk3rPYv5nfl3Dq+gtBzkT3T+ihvFMK+5Nn5Uw3IoHPPvcG7nxT3Rx+M5eh/BUeo9IrBdkZWBCfep0HMSCHlQnj/3ZJMUfDYMWRmOT3ifCF1SFhj4A+Bz/tRboz/GAY5AjXvmcucaLdGLglf8n3eUJbvzSTPaxrP+W0YarLlQml6NOI4X8bDMUicxrJuFxuQHCOPbRv6iisfnLTyfDJcKwRaJe0Z5Bb2XORP0oVm4zaoRjWcfUEKv5wRy+TQFYbzzadXWuFwtKU+Bb/muk9ZY0tRFyCikqlS4f8IpLZX8NfpImtUSNLBIYOQNMKlfPFovp/bRByZKfPAZd2WLeTcZW1EXKb5tnfMRr8o+DJG/vNITQ2vtHXfRdekX1NYjWFkBH8GU+KIzA8Qgj/fcbCv5dCUmAd
X-Exchange-RoutingPolicyChecked:
	EXiGGFz/ny4XZ6fE2rlUKNqLhdcWf3eRJF/sl38tuIlvyZpHr/GI7PNK5pPF7MrcNFqDubIaxxi5RWlHHNLQnd+nav1BDRQK1usKZBgrJXu1AckB9zk1+yBH6Rgpag0W5bk0ofuH4oxNp1z7OuAYzrpRh7xTt2AjPGNdxnAfqr/yP0vl8WtJorrVBQ9hNs74f8/OmZnZ0492Q+k7h1xbP0jH/HMm+E9IqvaQa1i2rl7AQlLVLl3m33tgLkU0qv82SZZeCaE4gwVz0w6iTMvXuOnNZAYC3aZoAxlj6tWrzhcJY5poAE3jYLFnPowKoBdNadyXnIEphHoCeF2n/2pDvA==
X-OriginatorOrg: opensource.cirrus.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 11:58:43.4130
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: f684bc21-cad6-4915-0348-08df55ebc5f5
X-MS-Exchange-CrossTenant-Id: bec09025-e5bc-40d1-a355-8e955c307de8
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=bec09025-e5bc-40d1-a355-8e955c307de8;Ip=[84.19.233.75];Helo=[edirelay1.ad.cirrus.com]
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TreatMessagesAsInternal-DS8PEPF000000DE.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CO6PR19MB5417
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA0NCBTYWx0ZWRfX1E+6yj5weAdQ
 NAqu40yj1FVgKMJhh8OWFYEmZxDJutK0efGlYUHAASXHpgbJul4hBaOWhO5fHJFbGGRuCn6r9Xr
 UtmiRrIjflg5lt9KIR5r5+HvABOK16w=
X-Proofpoint-GUID: Ew7UnqyhyxOPil8cGG3GMCGOg_KK_i5a
X-Proofpoint-ORIG-GUID: Ew7UnqyhyxOPil8cGG3GMCGOg_KK_i5a
X-Authority-Analysis: v=2.4 cv=KJ7Pn1Fo c=1 sm=1 tr=0 ts=6b19427a cx=c_pps
 a=EbZLtURYOTQ0fwzjyAv4Ug==:117 a=h1hSm8JtM9GN1ddwPAif2w==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=RWc_ulEos4gA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=iX4cTi3TZMoOKdANLEfx:22 a=Dj2-6B8FqX4mGL0U3gbX:22
 a=-0--ABlHTHapfDTKGCEA:9 a=CjuIK1q_8ugA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA0NCBTYWx0ZWRfX6g8HiwsTVsQt
 GgFDcg8/iYZUyd7af7Vhxxad4JW/ztI5S0DTqbubfetOAPxnTFrkvJYxPSAHRxRHiB/UOwaRvNA
 ErYj0ADpF18OoQXjDflKpl5kEOHSSmW3I9pMVlBqVWuPIrqxpiw1wb5cuuX4Fmkgnu+q0sDvTyi
 S/qX1d6trunTvKuLuym+ATTqsvEz71U/6q3oEwahr6zSm9GX888Km3qqzy0HYBET5W4wucPCqDi
 sGcTj4VIjuy2WFuZqT6JCN7AzUxc5CcjWAhlThHr7meZb2NENrJ+7JELdD3rj/vis+R5SnnoNTk
 MC/YC2DjpREKNl7Y3AgGptc3L4C7BPCzUddXP5kwl55BzOiciMoRcMPrtaTqrxoaTHGfg8001Pw
 kDHmirRcsBWkl6s/3w0eMHn3O4GKmi6f5Lbwc/exEsFTI7TRYQDymWgVJPjlGt55EID2gcbh1c0
 5DPUCL+R7HYpbnC2qaw==
X-Proofpoint-Spam-Reason: safe

On Wed, Dec 09, 2026 at 11:21:27AM +0000, Charles Keepax wrote:
> @@ -201,6 +210,10 @@ static const struct snd_soc_dapm_route wm8731_intercon[] = {
>  	{"ADC", NULL, "OSC", wm8731_check_osc},
>  	{"DAC", NULL, "ACTIVE"},

Sashiko has pointed out that active doesn't get set for the line
bypass case. I think updating this route to connect to the Output
Mixer rather than the DAC probably makes sense to fix that.
Although it seems to be pre-existing issue with the driver.

Probably a bit of a question if one wants the converters to power
up in that case as well, since I guess it might well make sense
to start a capture from the line bypass case.

In which case the Converters Power widget probably needs linked
to Output Mixer too. But let me know what you think.

Thanks,
Charles
