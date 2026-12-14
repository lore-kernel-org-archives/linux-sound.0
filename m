Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.149.25
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797248752;
	b=fSTWkyTYIjslOrvKAYqJAouN1E9w7XjGPxBp8JTr+jC5yUy4RUjkDQS/OZ2oulErpAZS
	 +NdQW/LcKo1n3eARq/X61I58W6vq2F/5jr0pTfgQcWoX915FXQmuG4MAhNcocB3RTbj7T
	 8NzeLwUBanM3sVav6crJDaGqspVHKrZuTABtJWIv070IXXQgRzFcXahMsXDTIxOn8atOb
	 IuYrxzHuLby+j1UvuXShPI5Q8gie0ubFmbWMCsorYlD0mrNyraF5h3OiTUJ5oI6zjhTx8
	 QJabVfzHQC7IJSU2W9aIpfiLF6dj2/n96y36fBqzhkg3FUJ6cK1cFu4lOnxIoa49xFA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797248752;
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
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Reason;
	bh=71PsOUoPUNlbeAbtRxgphVuU9yYl0jYw2jGnV9X9J+s=;
	b=NKqbllwjWrM2aZiJrNUPpaPvBAJCqSbGewID/ctGdP2ypKijoIFN3xm/G7+JWOSxJuuS
	 rw9Cwg7GOD2cOBwhi3qC976G14fnWxPC3nzlS9WQ2BkcN2PWeG/TeHSW4L5gdwGUYLSaw
	 e7/hkvhxOmXyzwY0Q5F2VxpzJPFUJCRkAQby5b8BPC7p+aPyqy8LZFMsa7+ejX/qHXhyu
	 bRTtBgpOFg46WNhoFag2dpR13m48aiXNonb/ZJPqj76Du2EKMeesXrJaYpghQbxcBRbT2
	 aT7FQDVq7uPri77/Zz5NPHKN7aQhKoTO/j7zcUODxHTdufcIkdVPTw3NnXd4AGFkmIg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=opensource.cirrus.com;
	spf=pass smtp.mailfrom=opensource.cirrus.com;
	dkim=pass header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=kzTe3eec;
	dkim=pass header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b="Zkuq/yGf";
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.149.25
Received: from mx0b-001ae601.pphosted.com (mx0a-001ae601.pphosted.com [67.231.149.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AA36606A31D;
	Mon, 14 Dec 2026 11:45:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8AA36606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=kzTe3eec;
	dkim=pass (1024-bit key) header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=Zkuq/yGf
Received: from pps.filterd (m0077473.ppops.net [127.0.0.1])
	by mx0a-001ae601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEA8Sv43410839;
	Mon, 14 Dec 2026 05:45:45 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cirrus.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=PODMain02222019; bh=71PsOUoPUNlbeAbtRx
	gphVuU9yYl0jYw2jGnV9X9J+s=; b=kzTe3eecb4E+qyCWKnP4hm/3oQ/Qn+8fDs
	yYnbmD05deFe2fcj5LW+IvosjQ9KXUR+gEvyN/zJeRoZay+JktSkxCMlghPmjVYl
	CDdre8kdbEb8jCjV5wJEtMhPBsnUA3WIxvja94zijptp6ZsqpCoZ2uwBMTmym3de
	j4AZJQcv8GyRxz2qezbSR1H0nwTUvYgWmCPlB8CIB4NoduPVxFOzZ9O58ih9VXVx
	6HgmYA9hSlItqcen40t5GKimuSY4Jug12BRpV3XxduzuKHP3ujys/Eg3870IpsK2
	qSM5DZczmE0iNvB6Mz7ENqqDZmagTrKYeh/mx1FSfs4jhKtAYRGQ==
Received: from sn4pr0501cu005.outbound.protection.outlook.com (mail-southcentralusazon11021087.outbound.protection.outlook.com [40.93.194.87])
	by mx0a-001ae601.pphosted.com (PPS) with ESMTPS id 4jh4jbt20b-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 14 Dec 2026 05:45:44 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=HYWEwC/dZKjCW9zAcKmVnNFQ0PGQ4v168bVbF/wCBV0Uxhpm33POKaf65XY1QJOKFE895F5lX+yhoMR3gyQJDZObDCJaQI2p/aiRYm/0kGiZ/pEMFMypnHNXehxskvseAn0YES5r4Se1EKAeVZm374R7Lwoai60GY7wbO99BNcUUTpYn0TthxR1cvgr5SkEDm1SW0qBPgqWAV1Eqge/EqKoX3sw+hJUePnkYgeO6/ADXTGUsHFZrGW7K1rYbekh8HFhB4vIKPYsdNK1SPBZ1inXWVW1Dsqs1JkqzDUdwNhblU2ZK14ZWz/nGrsMKY/umbUS1E6gWfvO2Us+F6fLofw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=71PsOUoPUNlbeAbtRxgphVuU9yYl0jYw2jGnV9X9J+s=;
 b=wDNfwCjyZLen/kH05PLtMR1pzX0Yy7sRydNnfJbmGoKNwsMYWAED7bOyaaw4Iwx1PhurLmoAvrF94ENwG46oXhsQz0sX5hCBUSdp9iLPtWae86gwhV1M7u5O3B66++nGGBnYFZDoGok9PVR9mFtrOFlzLtUolBjhrODRtZZ2T/2xxLL+NaKm0bYhXqVJw3aCxkb3KEBbIvURKFzbadiUP2y0kvyljHAhhp1AnlJcic2bN9gVULs4AnuFPO27NzXOgxPOrGnP5Y/4icYYTDGeug3JIPrFqyNLzpHBegEHi583uq1JORPCaqsjh7pdHL7UP26XSucJyWkrA0ZBKIlhcw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=softfail (sender ip
 is 84.19.233.75) smtp.rcpttodomain=cirrus.com
 smtp.mailfrom=opensource.cirrus.com; dmarc=fail (p=reject sp=reject pct=100)
 action=oreject header.from=opensource.cirrus.com; dkim=none (message not
 signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=cirrus4.onmicrosoft.com; s=selector2-cirrus4-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=71PsOUoPUNlbeAbtRxgphVuU9yYl0jYw2jGnV9X9J+s=;
 b=Zkuq/yGfqYqGCq4nhAAxIP6PG/JaVnzj6U7G9ZwpH87GRsexuxsoWa6ZZfAZH2eqpfKoSU3WEthuK8SL7mOE6PT8E7yG2bq4C89hxFYLLJuyIqV1i0fVLt1fKYnoltMetktuhFxCOfb1XM/vqdcvSahsmcLohNsuXo42f8EWxtg=
Received: from BYAPR21CA0007.namprd21.prod.outlook.com (2603:10b6:a03:114::17)
 by DS3PR19MB997166.namprd19.prod.outlook.com (2603:10b6:8:346::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Mon, 14 Dec
 2026 11:45:40 +0000
Received: from CO1PEPF00018869.namprd03.prod.outlook.com
 (2603:10b6:a03:114:cafe::44) by BYAPR21CA0007.outlook.office365.com
 (2603:10b6:a03:114::17) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.5 via Frontend Transport; Mon, 14
 Dec 2026 11:45:40 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=softfail (sender
 IP is 84.19.233.75) smtp.mailfrom=opensource.cirrus.com; dkim=none (message
 not signed) header.d=none;dmarc=fail action=oreject
 header.from=opensource.cirrus.com;
Received-SPF: SoftFail (protection.outlook.com: domain of transitioning
 opensource.cirrus.com discourages use of 84.19.233.75 as permitted sender)
Received: from edirelay1.ad.cirrus.com (84.19.233.75) by
 CO1PEPF00018869.mail.protection.outlook.com (10.167.249.154) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.6
 via Frontend Transport; Mon, 14 Dec 2026 11:45:39 +0000
Received: from ediswmail9.ad.cirrus.com (ediswmail9.ad.cirrus.com [198.61.86.93])
	by edirelay1.ad.cirrus.com (Postfix) with ESMTPS id 4FE9C406554;
	Mon, 14 Dec 2026 11:45:38 +0000 (UTC)
Received: from opensource.cirrus.com (ediswmail9.ad.cirrus.com [198.61.86.93])
	by ediswmail9.ad.cirrus.com (Postfix) with ESMTPSA id 2ED99820273;
	Mon, 14 Dec 2026 11:45:38 +0000 (UTC)
Date: Mon, 14 Dec 2026 11:45:37 +0000
From: Charles Keepax <ckeepax@opensource.cirrus.com>
To: Lorena Tanase <tanaselorena3@gmail.com>
Cc: lgirdwood@gmail.com, broonie@kernel.org, robh@kernel.org,
        krzk+dt@kernel.org, conor+dt@kernel.org, patches@opensource.cirrus.com,
        linux-sound@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, daniel.baluta@nxp.com
Subject: Re: [PATCH v3] ASoC: dt-bindings: wm8741: Convert to DT schema
Message-ID: <ax/W4XvNTURffP6Z@opensource.cirrus.com>
References: <20261210152620.11885-1-tanaselorena3@gmail.com>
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
In-Reply-To: <20261210152620.11885-1-tanaselorena3@gmail.com>
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PEPF00018869:EE_|DS3PR19MB997166:EE_
X-MS-Office365-Filtering-Correlation-Id: 0fa3599e-08ee-44ff-3fa7-08df59d7c6e6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|7416014|36860700016|23010399003|376014|61400799027|11063799006|261022105027099003|3023799007|22082099003|16102099003|56012099006|18002099003|261026140227099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	USgJItI5NHQIVpbO3XPwO8EScUzptfott8vL4mgsUY4DSPxkgCeui0RU34m0xZEmNC9TOcrjIaZI2zWv2nLbbQU7PXZ89fp2K4C/U4cLvLFy/Nmo+diaL1uIsaEgiXruL930JOjyT6pyJk38Oq0y3ycP9irJNjdswDv6faXcMltJib2h9wI8jeYg9slyFLqjOiGXpvH0xMU684Rbs4WzLVLbKoStiRsZW68zb3wspXUIO07xDptoIzlw27JSQLg/FVFb9XChtFvlHH3q6+yp7TRYtXhktlaQhZ6aNYIE9hz2KLAGNfv2VB8kyV+4GOLk9HT5TTESVHYHkEBGNDnBb/Tgg8gTqH3KIaahKxSgB0lIqJn3Yty049P5GZwWnJSLZ88DsiWman7qU7l21e/2eKWt7iE6/vDeYEuyNu3dJi1i85C9LIp71vQ9qy+AHnyuqElee6fCPFI2pNoMw/1MccZOnfBCGFcuGlHkwtwLzUPi6+ZOtQdmStG7JvmoqjQrTgc3oKQZu57iTDVDAYdg0kNiyiANfJ6bTxGA5kzsivea4kBfnhHD6TKTVxJYIsyyegDSyIKeiPqpNL/HtEUSynomWBpDuBZM3eXw+A8dweT7U8NGLvydx08kQbdh+TLDAY8CHk64F0l3L98wAq574v1OFsi7lpbUKOR2v0/OY7RkQGaVz6DpO6TlsKiekYhmUiAoBGEieNxaGWj5BhA15w==
X-Forefront-Antispam-Report:
	CIP:84.19.233.75;CTRY:GB;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:edirelay1.ad.cirrus.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(7416014)(36860700016)(23010399003)(376014)(61400799027)(11063799006)(261022105027099003)(3023799007)(22082099003)(16102099003)(56012099006)(18002099003)(261026140227099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	8UapzkqrL90T97YKFqmtVYVo3lqZRazAvWSU64i5CL9z6U7P0SV1aZX+WvC8Kj2+QPVmwZGKKeHD8t1PSGIxxe4qFLJf0kq/KcA2FNif5zJddfCpiea5kUorbeRUcKF0EmjbAPTJEvR7t33nHAAUx2zk1OiUn22qxQjhseN76JGE64KBrM8Eg6zCCGzeHXnV0vlLWr+5EYf1y8TC03VIh5lkpGFgpE7sm+8AJZhbb6oMobLuA4cppRE4afJyN0c75lRIunZRsCJW7vjoz8GIOlqzh5+dVoldR6R/UaZt5huhWndKd9//Hf6Zrv+7oifTHw+bnR+hZTwH9tCYFA6RhtjyRMja7wUcP05nDOY4ICqTPikaZouSzq1BkwZvIUhNnj9zF7e6ihhf2lHcY9K2liFEO36EBLu9SxdNMK7AkVr7PbZIdnsELEHnwdaX3Cw1
X-Exchange-RoutingPolicyChecked:
	f1aUt3RLS0sSW88YKKP8HR4qo1K+0FUjkTUzLoeOkEZ9K4l4xhn05xHwCQYXDyyx3uP97DnblonvCX/3E80BKDeJB/iR3hC/LPgW6ZaSfABxEpiOaHw2eNvzAablepR7noET00qaPzsgWI6iQl9+zYq7UKYuB1TT+X45/nI5GDBdEGV27gGdh4qsG2cZpmqIn5YrZ9cD/UQDzv68Kl4jDnYvexWLRvGbQPJ01VuUz8qIc3hKxhKqKNn/i+xlAMHCjU/rfpnN/hNNXKaUWJ2GJz1VPI+FRg328JutgEr3/K8Q5OpeAP2A6yWWAa4ZhmT7kRqYjnCnPiEVdjZakv5NPQ==
X-OriginatorOrg: opensource.cirrus.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 11:45:39.6453
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 0fa3599e-08ee-44ff-3fa7-08df59d7c6e6
X-MS-Exchange-CrossTenant-Id: bec09025-e5bc-40d1-a355-8e955c307de8
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=bec09025-e5bc-40d1-a355-8e955c307de8;Ip=[84.19.233.75];Helo=[edirelay1.ad.cirrus.com]
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TreatMessagesAsInternal-CO1PEPF00018869.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS3PR19MB997166
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0NiBTYWx0ZWRfX+nGVDBKIw534
 +LQnKJ0gfcLnQJtm9Sm/a5YE8ur/irEJKz9lpVaBcbfKYdtJSVVI9odiJf4t1C/6/4Mh/xCddyc
 jTCSHi+7GnYDqvyC8+5Lpa82UJJqHeLwg+qZnWGwjlRiLIkUiim92JJ/X4o25AGwCkF6nl05vf2
 88sLKwDCSvbk/nLaXujqjKJ+Hz/7JZjKmGYXxtziHesWcxW0oPvE4TeSCRzXuc8qbQooIDPi29N
 LrpOUHVNplVKWbgWx1oIHvxJYxfVZfD3TpOh2BqdFVW11yFGWSTtyk66B/sI7AaK2leTVru+JhQ
 PO0ebjduqd0/HWLXRd5ATWGq85rSMF/LOSRzF5GYS0dJnKaK1G2YjdUdllQjRzBw8yq7pVIUzaO
 pBu7J6fL8iiXZ11zj4H9ug/RVxjha0wmwaWYxM76Zdkcy6cmXKT/V2ZT0xZLdmjAT5JPYHaOOFZ
 2K25KAXDMAFff1GQJhA==
X-Proofpoint-ORIG-GUID: U6b24ysyHHiKym1EjCzb0cHKC8qd8hH1
X-Proofpoint-GUID: U6b24ysyHHiKym1EjCzb0cHKC8qd8hH1
X-Authority-Analysis: v=2.4 cv=VsO2kO2n c=1 sm=1 tr=0 ts=6b1fd6e8 cx=c_pps
 a=rTqH417Se8lxsOiWxu6Vqw==:117 a=h1hSm8JtM9GN1ddwPAif2w==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10 a=RWc_ulEos4gA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=iX4cTi3TZMoOKdANLEfx:22 a=Dj2-6B8FqX4mGL0U3gbX:22
 a=pGLkceISAAAA:8 a=w1d2syhTAAAA:8 a=v09spdWR-XQc0SuoZVwA:9 a=CjuIK1q_8ugA:10
 a=LDCGr_ng_M8A:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0NiBTYWx0ZWRfX39zg6A45i0Kr
 p3gQJL96FciXt6L7OrwjEWyeBGTAOFxegR7RL/1HLq0uWvu6UCkTiDEKr3zRJBScgjZ/inKnMzB
 uL2EHfSaXqk2Me/aQNrGKo4JQHhe37I=
X-Proofpoint-Spam-Reason: safe

On Thu, Dec 10, 2026 at 05:26:20PM +0200, Lorena Tanase wrote:
> Convert the Wolfson WM8741 audio DAC bindings from txt to DT schema.
> 
> Signed-off-by: Lorena Tanase <tanaselorena3@gmail.com>
> ---

Reviewed-by: Charles Keepax <ckeepax@opensource.cirrus.com>

Thanks,
Charles
