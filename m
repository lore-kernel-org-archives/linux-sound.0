Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.149.25
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796208053;
	b=ExQm67P4bMeK2D2Wc6ZD7e5fZVBQ72LlWxeqzstDZzu1iA3+6rZKX1/7IOsJZUmf2gx0
	 z13kVeGCH32+oxc3lea6lwWV7wravBn99xHMlas6Uai9iJ6pWfSBUhILRJomkfGm5zekw
	 aDSAbFBMz+QTq1eme900ioKUVu1ubLa9R4HgzfnraVCEiqf5baIyNbXE/twcXzH42IzeM
	 LgSaGMvXg98qe/xRQAG3qPnsiIOzyd+6FX9Y3O2JcVHCvRubWrs3DmP1ome+Wtq89eMlB
	 MSJYwnLand4VQ7fzZ6l6FLnrK8Y16QaGbhBAeXc/hgRH0hy3cglRUrpKZckXkE49ZZA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796208053;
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
	bh=0hP5bILQ0/PIEw2v+RUu/2JjDCbIuVl+51wlqyPnrO8=;
	b=gQXOlZ2iFWecmZBThzBtBs8c/8QODgokUX67K/nOmUcl13QZ5pyN/u0AwI+2uyYB3f1x
	 eXpYDA9qM6vhy1JF5EcOStJo6F1I5Gsc55GifCV4NkaqFIMhRh28SK8oQ3d60msR4G+jr
	 Wa9MdCNIxzUotf+gfGs02ihcIHl6KQ9Q8hcTGKGAGzigV3N8MvURVHjpyDO30HIvyy3zV
	 +4PRm3pu1Kfw62Ug5OfixZMdw7RqLJiGa5VOVuG73PMT44dgZMitAuzaNmlsaMZ/Clb6w
	 1smpA3DjLBKhqGikZP1WCBg790RBIuMBDXuYR1u5by0BWjLeNld5G6/oXZJwFQwmsTg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=opensource.cirrus.com;
	spf=pass smtp.mailfrom=opensource.cirrus.com;
	dkim=pass header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=f9f+oC9j;
	dkim=pass header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=DNOv58jP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.149.25
Received: from mx0b-001ae601.pphosted.com (mx0a-001ae601.pphosted.com [67.231.149.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1801606A687;
	Wed,  2 Dec 2026 10:40:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1801606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=f9f+oC9j;
	dkim=pass (1024-bit key) header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=DNOv58jP
Received: from pps.filterd (m0077473.ppops.net [127.0.0.1])
	by mx0a-001ae601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26n4Za781725;
	Wed, 2 Dec 2026 04:40:22 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cirrus.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=PODMain02222019; bh=0hP5bILQ0/PIEw2v+R
	Uu/2JjDCbIuVl+51wlqyPnrO8=; b=f9f+oC9jieXpbgR94qqLkAPZsSNSvp0mYF
	8E/A7v8yC5Y3+FzGjI1BHwrfc2qGgn7X6fhq3TT+RTxJq6JiWQcZ4VWeTk/WWhbo
	gvp6aZdfUhQyNVOdOVGeCRqkvIR4xEtanqWhHwJSFqe0/AX69K/mlxAVmhuvTS7w
	rI31y+9LGYoRMadcR88Z6wXwLvYkQdiMgOKrVxL0/NmxKBLXw+JCAbGQhm52YpFK
	783W+SFb0H3/nX12SB0oT7Gc6hp8C7VoKRktvz9hRKzezhHaVVJCAGGtFxjCXY04
	+tsHP2XAUhsQdhq/DQ9a9ejNq8VaCDoEly2pcAvbBW1dKapmmi8A==
Received: from dm1pr04cu001.outbound.protection.outlook.com (mail-centralusazon11020124.outbound.protection.outlook.com [52.101.61.124])
	by mx0a-001ae601.pphosted.com (PPS) with ESMTPS id 4ja81vgprp-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 02 Dec 2026 04:40:22 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=IwDfKvtZBqzi6ci9AE7yAO1wovQbrhNuYo744/dVZ5u66y2v3cGUII+3+6mztnLSXUjpvmUKc7txqJy/XKQSs5Zz6sHQvST+6gKBHVWgYFr2ykGVSqCUQwgdPOEylGP/8uzAr2Rx9LIU7CeFcoWFwxP74b3QBaSX6Q17Zz+S46B3uILY5ejxN8uezcqpYHlcz1483GViZNoStaRaPr/6exNfnzhkhG1xjPMAJa4AWylG6MPhoLSBD0floSiEbXWs3txdo2v3E/XWZmYrdWvQ+5P5Uau7/FwI1QN3D8p4mk8nRaxrObSpwBH6aipVmDuocYjiWo3kVO9ooIOp/mmyog==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0hP5bILQ0/PIEw2v+RUu/2JjDCbIuVl+51wlqyPnrO8=;
 b=vWBvGq4+C3Rh1wZ+CGEJp01XkI4l29Q/xjj7SVOF8JIMUGAcLOh1ov4GohAJz5YqIuiVQ8kLpLbVK/k3k/nJ2A+HiEfeahcTyAyMdWOewat4U3TTle6h76reoCpZZtv0Jkf/jmSdXerooFshKfGXGeM5AYr+lhLuBrn43zef+NB1RwtP5W+F6z9bJwW7RgG0N+Te1rM1IXJEVXzhhqSUaMtCJzjX5a0w3iPP6qc/icQK7WS70JrDszmvKEfs+cJuPyAe8y/RJCik+bO8LnPI5sXvLKww90sU8wvWJ1v9PWUCtt5kz6YXSyfXJFGGaPbXJQ9FpgS5GiMoIFinRAcSAw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=softfail (sender ip
 is 84.19.233.75) smtp.rcpttodomain=fqwqf.xyz
 smtp.mailfrom=opensource.cirrus.com; dmarc=fail (p=reject sp=reject pct=100)
 action=oreject header.from=opensource.cirrus.com; dkim=none (message not
 signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=cirrus4.onmicrosoft.com; s=selector2-cirrus4-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=0hP5bILQ0/PIEw2v+RUu/2JjDCbIuVl+51wlqyPnrO8=;
 b=DNOv58jPMDGpajIegQU/1zdeH4PtF/Q1FlGXVdMSNoEAavC0HBlw5MKsKvO9dQEpDjXq5GszcCx4v42ikFVBSqdFivFFtiH2OO+LYXoW8Uc4L5RtpNuAtyS9M3eTTMzIwo5vYpWpV8LFqsizCGwoqXB1XzAFLqzYSWMc7/yaktE=
Received: from DS7PR03CA0279.namprd03.prod.outlook.com (2603:10b6:5:3ad::14)
 by SJ2PR19MB7594.namprd19.prod.outlook.com (2603:10b6:a03:4c7::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 10:40:18 +0000
Received: from DM3PEPF000265C2.namprd03.prod.outlook.com
 (2603:10b6:5:3ad:cafe::4c) by DS7PR03CA0279.outlook.office365.com
 (2603:10b6:5:3ad::14) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.11 via Frontend Transport; Wed, 2
 Dec 2026 10:40:18 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=softfail (sender
 IP is 84.19.233.75) smtp.mailfrom=opensource.cirrus.com; dkim=none (message
 not signed) header.d=none;dmarc=fail action=oreject
 header.from=opensource.cirrus.com;
Received-SPF: SoftFail (protection.outlook.com: domain of transitioning
 opensource.cirrus.com discourages use of 84.19.233.75 as permitted sender)
Received: from edirelay1.ad.cirrus.com (84.19.233.75) by
 DM3PEPF000265C2.mail.protection.outlook.com (10.167.23.183) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.5
 via Frontend Transport; Wed, 2 Dec 2026 10:40:17 +0000
Received: from ediswmail9.ad.cirrus.com (ediswmail9.ad.cirrus.com [198.61.86.93])
	by edirelay1.ad.cirrus.com (Postfix) with ESMTPS id E8C55406540;
	Wed,  2 Dec 2026 10:40:15 +0000 (UTC)
Received: from opensource.cirrus.com (ediswmail9.ad.cirrus.com [198.61.86.93])
	by ediswmail9.ad.cirrus.com (Postfix) with ESMTPSA id CE8D782024C;
	Wed,  2 Dec 2026 10:40:15 +0000 (UTC)
Date: Wed, 2 Dec 2026 10:40:14 +0000
From: Charles Keepax <ckeepax@opensource.cirrus.com>
To: Jiawen Liu <1298662399@qq.com>
Cc: Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
        Vinod Koul <vkoul@kernel.org>,
        Bard Liao <yung-chuan.liao@linux.intel.com>,
        Jizhou Tong <fqwqf@fqwqf.xyz>, linux-sound@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH] soundwire: fail slave probe if IRQ cleanup cannot be
 registered
Message-ID: <aw/1jiHGOzi2VaJn@opensource.cirrus.com>
References: <tencent_768BC420EF74999D8200877ECD2A1BEB0B09@qq.com>
 <fdf0167e-4068-49c4-afbf-2130267ec61d@linux.dev>
 <aw2bXjNfmCtis7FC@opensource.cirrus.com>
 <tencent_9CA73AC0C75FAB4ACEFAB4A27A4823DD4C07@qq.com>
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
In-Reply-To: <tencent_9CA73AC0C75FAB4ACEFAB4A27A4823DD4C07@qq.com>
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM3PEPF000265C2:EE_|SJ2PR19MB7594:EE_
X-MS-Office365-Filtering-Correlation-Id: 9a348fa1-a0a3-4f14-e552-08df5060a819
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|82310400026|61400799027|36860700016|376014|11063799006|4143699003|18002099003|261009223027099003|22082099003|16102099003|56012099006|10067099003|261028144727099003|261026140227099003|261022105027099003;
X-Microsoft-Antispam-Message-Info:
	7jVz2Pruh5ZMta77zrlyzE+fkY9jtqZW5Hn701BTWToIuchUuVyCTH5hg/hu5rkl2E/g0RL2haIYoE9d8j8lQH/Av+A7xVr7t9NpG3OsdrbLK7h1lqnvpw3pOdoQnqdzDHigyvcMOrHLJ/FxHo6K1lOMygJLgvNo0IhhQPjU+aQCyYeUbAbaiHWPQpIv+Wec02GtS0Es9DlzutsLPfdhu8n05egG7RY6r4oLzjlqimfUMePpfXtbwATD0gM1RbMhePTpSSXTxjQa/LwXuQ+qyaXxS6UeqpKumFI9gFlkWjHCSKdkk+O15cGNHU+tjxnUKz6lcPjpjq2eJ7e9wtFu5DcE4s7eOb3pqcU5+PtCImKyfRum6g5lNYUJHMWg3kOIZPGhv17/d+n5GkOL11LbrSZ5p55XNazl9Sgg9VHTYzEOKZdOQCKyNlf3N9cLH6hNU/yDFEzlID4dd4RwBBPdpc/2JWk1a28cDbcCkKNDEL7f28iivM5gnfjgrVzK7dqSuO1SYOH7hz33cFrH+fyZJhYYyZYpVb3V9N8FEs13+iWbjkjVtHdkkX40n2BGifCgF7xvqmRzVP+nlHqPM0rqMti74xTffa4+MJSrtblc7MF6uQ0viLIL+jA+d/IsMr170XoKYBrvehhu/8OY77YI2ZHSQuqpmyYRV1DHMai9GlKG81NONAR6rLCqwQ89ew/MnBJ9MUE9ADaVsbTztr97+A==
X-Forefront-Antispam-Report:
	CIP:84.19.233.75;CTRY:GB;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:edirelay1.ad.cirrus.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(82310400026)(61400799027)(36860700016)(376014)(11063799006)(4143699003)(18002099003)(261009223027099003)(22082099003)(16102099003)(56012099006)(10067099003)(261028144727099003)(261026140227099003)(261022105027099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	crMbhs+rGldT6+utHTMqeDo+tVhhALNhu25VgcyH44S6GPqtBL7/pTzgCzYN9X0+LH1agZHAubWfAyLFFmD7Aho1eqaA+4jhBA1/rIOsLBwoiwZoz+TSRp5KSvAmYTpTwe+8ySHXit7035wCKnLqE0yzQTypWoOrFyHSGIEe2B8yD7iWkm4dzYK0vZd5jSxUojPSm8k60o+UW/E7u5hdWimFRJaYMEA8z4scHn2meoPWWfwPSnQK3UBlGDjpdWAx1J24yZbfecFbECxpa+Z1gYZmlksfjRGr285Mdne8PZzpfPj3uaSJK8Ki/TvKDp24cTWVM9rcDUdBZadSZLa0lOAOVXfjpbUZQMiqRDbHgjibPvMD2oxdDqqvy8ArlC4cmjzeQWvcaEEKbLhMkcQSIvCnOWIngrdCKH4PwrGgVYe3aAMHmvTF5qbTd5UE7ijc
X-Exchange-RoutingPolicyChecked:
	lUK1ZSfZgCTvxKwObHnwQ/jcMmpYsLN7hPbQILYnejO8+DeREXur0/w+t2s3DkAl1lgG5VmoMEbsZ6t9HuyJyx4PkmIQKuA+3ttQiPub9Jj3gKcYaYkQg/T+ZSJaJ/NYb+mTtqO6uI2MHFwHNBnwQtrUeB2L8cjkm++Ye5dWQPht3o9T+Z79qcJQ0tskR07tJM7338c7fKpcqUG41PG8m9PJcuaVmAYHYKUCqA0zg+lfDbjs2FAEdrqmbmjxFB0H0PfGNMpJxxKWiCL8j74bdkvrVNitP+DaANt0GfjLTM5CpYFLE/u6sZZ3o4bOTvFaCoIGWh4q7ehJKnuT33sdWw==
X-OriginatorOrg: opensource.cirrus.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 10:40:17.4482
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 9a348fa1-a0a3-4f14-e552-08df5060a819
X-MS-Exchange-CrossTenant-Id: bec09025-e5bc-40d1-a355-8e955c307de8
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=bec09025-e5bc-40d1-a355-8e955c307de8;Ip=[84.19.233.75];Helo=[edirelay1.ad.cirrus.com]
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TreatMessagesAsInternal-DM3PEPF000265C2.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR19MB7594
X-Proofpoint-GUID: gICDoP2dAWORY7_YpAB8LOXJzsTysqgv
X-Proofpoint-ORIG-GUID: gICDoP2dAWORY7_YpAB8LOXJzsTysqgv
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA0MiBTYWx0ZWRfX5TdczQDAJOhN
 DgiLKx1PuOgZzMsG7VaZm63jUSMH0ocHxC/jotkJa+c4flzIHav0HQMNGhOEtarWEBjRBeiF8GN
 P+InUceqqq0biue3sAWIuWz3PKBqeBs=
X-Authority-Analysis: v=2.4 cv=L7+I0OT8 c=1 sm=1 tr=0 ts=6b0ff596 cx=c_pps
 a=maKVojGk/Z2FVbpuIp3OdA==:117 a=h1hSm8JtM9GN1ddwPAif2w==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10 a=RWc_ulEos4gA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=iX4cTi3TZMoOKdANLEfx:22 a=Dj2-6B8FqX4mGL0U3gbX:22
 a=ohQCYm24g0dUd_rx-64A:9 a=CjuIK1q_8ugA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA0MiBTYWx0ZWRfXxPEgf3PT7xCU
 o2BzD5ufi6on8u7duArg55nrhWR4XHste4byzSZvGjY2J+/nMQf54Gilokf8rv56m+YXBeqUUQD
 0Looj63342h3oposf3/AN/hQQ5Qr359wamUQuk/q22AIgG2DhrM0qdJ64mGP64rSTZiayGhHNbt
 XjsjlyYV0oih6jbWsZMKCDfncSN8H5PY8oN2M16CK5lIV8Pw8d0euztFuvQrJRaqAmtPwE6yUt3
 piwl9X4zeJzfiSvcFd8gslmhhYv3ogr6wh4sWJXvcC3IwpuaTtmz8C12FJeizIcJswVLvJ5STTF
 XaN4qQW7i/q0wnxXSR8jEjxt3f3uqJaJcfpxltPgcAa1EVxo0gb3t5hr9VfJzry9l8Jjdu9Ijkm
 UQo97wRiKb0l1jyCutVW8pQa2hVyFupEpkfRBiddJ/+QOvsMXdvcdlHmagjC4B6GVs1qJfQsqQM
 qemgp2oNiUYaYOjTBsw==
X-Proofpoint-Spam-Reason: safe

On Mon, Nov 30, 2026 at 07:54:28PM +0000, Jiawen Liu wrote:
> Hi Charles,
> 
> The original code used devm_add_action_or_reset(), which calls the
> action if registration fails. This patch switches to devm_add_action().
> If the devres allocation fails, that helper returns -ENOMEM without
> calling the action.
> 
> At that point the new mapping is still in the local variable irq.
> slave->irq is only set after registration succeeds. Dropping
> irq_dispose_mapping(irq) here would leak the mapping, so I'd keep it.

Thanks, I had missed that :-)

Thanks,
Charles
