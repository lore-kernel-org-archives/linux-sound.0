Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.149.25
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796307281;
	b=Vm2yQwKcocCaPbrROeXRv667OnHDR5aehZnoBz5HDbbLsSpRUg4HqTw3eisrkVrSotUO
	 +NJgE6D8o6P6ZNVBJOiybvG6J510e+SM6ZEwOJL+b4QgitQMlF5zXofUuV04zXsmAGLy6
	 44KNgY3xG3clZUhykhMb7glGpfYtkjB4FmYUIOwdizvvNCJDkyMQEhyXWgtHMTeBfJuDe
	 2H5FxW6GnobvMBOZJd1PP4GTcLy6AAjXV/gdqqGvVW1/EQrC5VH19URFNzfd+tWijQQyl
	 ppyc2Kvxyn8drdCL+f1D9+rO4rO0jN2R+E4D8TBhTlXIrzhtjhMAy4n4O+HVbenRjWg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796307281;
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
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Reason;
	bh=/KFd5MiQ60uBF3UC60eFTxmCSngWN3R/qdB8PMOamRA=;
	b=V0ItykZ8iz8RzcldaRA1CIRyFQJA7jDEozuP3QVQWqNuBs08Tr9i+MTRL6eZCTC9B+ld
	 OHwwu0nv+8CDIi0zW+1CdIE0ryl2UGHu3rBfDr1sRO4LpZ1MbCOVPSdBy15gvMdEf1OEN
	 QiY0D/cjDLI13LTJuv2MJmbkwalTlmI5exrLibgkGP6CCGC/5vUG9IPk2TKp/JghuG/Kr
	 f+06j0hvvGbchF7lJVCK1z/Kjm5TY7ltoK9ZxnyDDlW7fe2y6u8oW1qWqtuopsSbG8kUE
	 p/h/YCqNvoKJY6qR7vt3wTpRRnFVrLTp7PUY7bWsFy13OoC5FhlkGdd+54kUoxzY3Xw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=opensource.cirrus.com;
	spf=pass smtp.mailfrom=opensource.cirrus.com;
	dkim=pass header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=FqoAfKv+;
	dkim=pass header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=mflMPpRa;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.149.25
Received: from mx0b-001ae601.pphosted.com (mx0a-001ae601.pphosted.com [67.231.149.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42F13606A6B3;
	Thu,  3 Dec 2026 14:14:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42F13606A6B3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=FqoAfKv+;
	dkim=pass (1024-bit key) header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=mflMPpRa
Received: from pps.filterd (m0077473.ppops.net [127.0.0.1])
	by mx0a-001ae601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3BrAmk3580815;
	Thu, 3 Dec 2026 08:14:21 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cirrus.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	PODMain02222019; bh=/KFd5MiQ60uBF3UC60eFTxmCSngWN3R/qdB8PMOamRA=; b=
	FqoAfKv+c9r4r/HWcOd8cHGuxG8omoZ84/NggS6h4j26VDYKRtNx8SY9//fIzHJ7
	V5QHr7+MS3YQIiDznQBZjOCGU+t/xrNnPtbUDBfd9AdZ9bSyNCbUsp446Ic6NoOp
	2P93lQwY9WA+I/3+2Oh25U1sF4xz3rRDfe/pfHDPOSLZdiT6WlUgloOedo2dY8e8
	AU6nrVbnq9yoGs5Rr9iylpEzNwp2BQRyjhXPmehPlO/buOsfFT4OIdhxfkMYD+ul
	0XyDoGAJD7rpu2RkqDxuSbIxRs4B/qYBKGuyqZcQh/KdIn+iifEKxNjZQwVFoGiL
	3mu/DHf+kubVjQ3Zk7hhxQ==
Received: from co1pr03cu002.outbound.protection.outlook.com (mail-westus2azon11020077.outbound.protection.outlook.com [52.101.46.77])
	by mx0a-001ae601.pphosted.com (PPS) with ESMTPS id 4ja81vjgss-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 08:14:20 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=A0e7CqKyS5IuK/8rC3290FueX2+IeJCP2ix8kflElUf3QE/gJQvFoCDBDt8Rlka5+D6Si/ojaqIf2dbTvdI/iF/19T6vvvjjoTuER8Tp0HQ7PcY6e3bMYADIe8rTBJwrWc0iagYyTelWVOOqptkNv0ArE01j9UhvYVLxrYEKqJ0X00r3g9zutikKI1Sv9OWGsPRZOWbEu3adajwA/8jEIgM1tmXPlCXJD4Qv28WfAWLQVAd8bTNGno4fPX6oamg//BYpI//n4LLiMvvE+8yY0rg6B/H0l7an2lmzDLExhV8SYvI9Xz1lZ63BMQALvIQhl1NBnzgO4Oy2t/zOJQ8R2Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/KFd5MiQ60uBF3UC60eFTxmCSngWN3R/qdB8PMOamRA=;
 b=DBb2DTjC8LdAu7D8jY8vbm8+u1m+L8GDUALolUifdoUOCf3RKvo+fz+A65Hmq2ZH51jWczo1DcV/n5CZDLxV7Tgb41mznDAkuJAqb3lglHH7+mGFVUlkXiL04VCYXfwSxkhvjkuY/wwZOFu0vjOU5trCi1xOaNBlDYcf7Hy8RP0ZI4Q+3EMtNIuvxbBBaDbE8cyxbmoOFwctNgFs0zw8504lN6elbbXsm0wtwCbglWPux0XIdLDlrl+MF2f10uPOpCkKqSwKys8dVFdwhzWfhLEnBAGou9+nZ4jquXkBCkJDwHaOGNMSznLxvrqURxYqzT3qVg3i9uFasSvl18RkXg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=softfail (sender ip
 is 84.19.233.75) smtp.rcpttodomain=cirrus.com
 smtp.mailfrom=opensource.cirrus.com; dmarc=fail (p=reject sp=reject pct=100)
 action=oreject header.from=opensource.cirrus.com; dkim=none (message not
 signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=cirrus4.onmicrosoft.com; s=selector2-cirrus4-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=/KFd5MiQ60uBF3UC60eFTxmCSngWN3R/qdB8PMOamRA=;
 b=mflMPpRaAkP6eZHMvj2Kbd5AtoUxIdBFnJAnnGo3FJyQPK4tyWJOOXatPZfb+p1Or3mg8MxMoT0x6Im3RvpGR2QifQRxlC+0rX/XLnxlm4l/Z8FwBCJU5on+hFiSPBqUPrh+WQhLI9xAi9SKA2jX5E2FdLJ/TWh7BjDcc9ivQjQ=
Received: from BY3PR05CA0004.namprd05.prod.outlook.com (2603:10b6:a03:254::9)
 by LV2PR19MB997212.namprd19.prod.outlook.com (2603:10b6:408:37d::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Thu, 3 Dec
 2026 14:14:16 +0000
Received: from MWH0EPF000C618F.namprd02.prod.outlook.com
 (2603:10b6:a03:254:cafe::4c) by BY3PR05CA0004.outlook.office365.com
 (2603:10b6:a03:254::9) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.5 via Frontend Transport; Thu, 3
 Dec 2026 14:14:16 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=softfail (sender
 IP is 84.19.233.75) smtp.mailfrom=opensource.cirrus.com; dkim=none (message
 not signed) header.d=none;dmarc=fail action=oreject
 header.from=opensource.cirrus.com;
Received-SPF: SoftFail (protection.outlook.com: domain of transitioning
 opensource.cirrus.com discourages use of 84.19.233.75 as permitted sender)
Received: from edirelay1.ad.cirrus.com (84.19.233.75) by
 MWH0EPF000C618F.mail.protection.outlook.com (10.167.249.103) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6
 via Frontend Transport; Thu, 3 Dec 2026 14:14:14 +0000
Received: from ediswmail9.ad.cirrus.com (ediswmail9.ad.cirrus.com [198.61.86.93])
	by edirelay1.ad.cirrus.com (Postfix) with ESMTPS id AF3F4406542;
	Thu,  3 Dec 2026 14:14:12 +0000 (UTC)
Received: from lonswws02.ad.cirrus.com (lonswws02.ad.cirrus.com [198.90.188.42])
	by ediswmail9.ad.cirrus.com (Postfix) with ESMTPSA id 7FC2A822560;
	Thu,  3 Dec 2026 14:14:12 +0000 (UTC)
From: Stefan Binding <sbinding@opensource.cirrus.com>
To: Mark Brown <broonie@kernel.org>, Jaroslav Kysela <perex@perex.cz>,
        Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org,
        patches@opensource.cirrus.com,
        Stefan Binding <sbinding@opensource.cirrus.com>
Subject: [PATCH v3 1/8] ALSA: hda: cs35l41: Remove redundant lock_system_sleep() calls
Date: Thu,  3 Dec 2026 14:13:03 +0000
Message-ID: <20261203141359.150688-2-sbinding@opensource.cirrus.com>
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
X-MS-TrafficTypeDiagnostic: MWH0EPF000C618F:EE_|LV2PR19MB997212:EE_
Content-Type: text/plain
X-MS-Office365-Filtering-Correlation-Id: ce632c00-f199-429a-62d7-08df5147b60f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|376014|36860700016|61400799027|23010399003|11063799006|261009223027099003|22082099003|18002099003|16102099003|10067099003|56012099006|261021123027099003;
X-Microsoft-Antispam-Message-Info:
	0tB7MGI1yq/ngtXGwO/ho4HLdwr9pM5mnAC1Nj70EqzQPGOp3vxudxn7gsMuvfOdEmSxMm0OIzkECZCfqML1a2GbHOuF3JDO9Kj59wN59c1vz3jd7f1LcINRRRj3f7xrs9oXABwvkSBHWWnLOKhylvWQIO50V+02ePMDPex4rloIcDytr1tdFt7RP7qp/U7Ua3cEOab4d7q3hAAXoEniugEmdlncyhX/sixDtiPNIqi/8OHZxo5LvN77LmRLwX7p42XSOh5xmneKE+ixZK4DUorQFSU3PbqTotjthmKlKYQPXt85JAcfUzepSaWdXGM9Ym/8QXXmyQVmTiY2c+8TkNWIEq4OL+mr4QwrAe9rs9AU3tTUW0rRgJzmoY5DaZ6bj5qO7fxED845p3YmNfbN+2dImEWIl7zvX/g3eHGz0G6VnoTLhMgoC0PsaKvgzO5+7MVrfph9SCPyuhI2xYZ9A/zgMQMmOROdtESkRuQYZDYPDsd1UG0jF+0lDoEODKnNy4EstCsFWWw+W9btxR93BT7l61BKSIuQs0A8hqlX5/rca71302s9WbWoKysL6eoVVk/PY/YMMGEqmFBt2I57HR2Tj0LaSPe3UvF2/0d2BI8MDvLT2PzcXIug/nk9c1mED+mEHCZOj/DBkXrYkd7fsRiyIz3Dp52SL+C9bPfseToMD9wyMPc0sWQs158Dv7HADOsl6Kg9ZTYfrGle+DBM/A==
X-Forefront-Antispam-Report:
	CIP:84.19.233.75;CTRY:GB;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:edirelay1.ad.cirrus.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(376014)(36860700016)(61400799027)(23010399003)(11063799006)(261009223027099003)(22082099003)(18002099003)(16102099003)(10067099003)(56012099006)(261021123027099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	6YL5hx95eMHIO1/sZu0pdb4Gf1dYQFPmuaIURhaqCO+m1mOzfztjIYWCBJR6L3Giu6TRZrpcE8AjIVkGwVPbG/unf3Zte0tjW/WzAedieYDaiKWtOpR68IFTn9yzcU4Z8ImAlYuOPqzbuWIPa3bde6k6FXTkYZZowiI5HVjAivYlhww0iYzo35u/RVDWJgS1uwzX3+gk3/EJB3AcpeeyQ6cYR6tvZwKVTw0aRa2p8dBtxx8e1Sc9uQfOHhwPA+dY8bt7DdE5ToRdmkgnxLWheTWBJD/vtM9qpmZlPgagtC9SC/hUC+D/6RGK97Jimu1y/2depVOqhjNPUc6S3MkyqNKCDV2btL6BQ4jGYH1O8y+D8HQh36Vyx2RMKPcY/Ltn3ddp5ijQ4WO4givHn0x/BCEAOpMOq/cZBN7QC4P16J0ZGA7uBmncCvdwa/QnmWSs
X-Exchange-RoutingPolicyChecked:
	LhBm/61OyEeZXvmIt6nSI15LZBtUgm7e6/zz7Yn/VHy3z1DPgutq0Csz6kKZ3rgJ5Bln/Zwr398RVQ1QmYUqknF9n9ZXwCn8PSotmZNyyehdhlFn5IaF90SLndYZQcHdRHyNtrj7sAbLy4YObuGRqq+WgVmYF4OudOBfqiV9wKQd1jfm3tY2m7N2gwPs6+eSQkj6BDuFn+mfYfSnMbEHldopOv1yGgYRe7HAoVGtXdeSISrycww9HYg1Vmw6ciCfS3E0l73ev2aYClwI5t7cMUEIf0AGxeb+Eyyyo4CyljOXKt+qP8+ArxAJ/TfxY6DsJ8QhlT7tM8cR+WlFX11Y2g==
X-OriginatorOrg: opensource.cirrus.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 14:14:14.5628
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: ce632c00-f199-429a-62d7-08df5147b60f
X-MS-Exchange-CrossTenant-Id: bec09025-e5bc-40d1-a355-8e955c307de8
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=bec09025-e5bc-40d1-a355-8e955c307de8;Ip=[84.19.233.75];Helo=[edirelay1.ad.cirrus.com]
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TreatMessagesAsInternal-MWH0EPF000C618F.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV2PR19MB997212
X-Proofpoint-GUID: NipKsaTVDCBHo62AQT18hmj2Qzsbsn0z
X-Proofpoint-ORIG-GUID: NipKsaTVDCBHo62AQT18hmj2Qzsbsn0z
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA1NiBTYWx0ZWRfX1rcFhzhhT8dG
 tKCyEtEP6IX7GWJg58GWRsttf9zV1NvhHFxQ71X7ixhvjCo5CTamkUbi346xYrGASriafG0Iljj
 JJhz0yr/9MLuWswQWi7rz6KVouVE08A=
X-Authority-Analysis: v=2.4 cv=L7+I0OT8 c=1 sm=1 tr=0 ts=6b11793d cx=c_pps
 a=DYlabceQTmKUulxxkwl8KA==:117 a=h1hSm8JtM9GN1ddwPAif2w==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10 a=RWc_ulEos4gA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=iX4cTi3TZMoOKdANLEfx:22 a=Dj2-6B8FqX4mGL0U3gbX:22
 a=w1d2syhTAAAA:8 a=Zas6cWl2SmAYx1GdacIA:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA1NiBTYWx0ZWRfX2e6OJBvwTVFN
 f/lDRN+goxc9iCmP0zjuS3UIlKg0KqIVO07a3rUPy0aqhpaqYSgWa7X4Wf5s3TcmvIjRvE1UQxY
 R49xXdsOpp1WLy+XTRxUkH1W5201ztcaAWVp/iDKq3P7+10J/+LDxCCcpIG8yME5GV9NTUOnEhg
 wO8J9OyKM5bwSxKpV3x53s83rrTXvkEa3KOXKMckeo08TAI0JbHL+oBhWuL4NzEZvfoZKTNOAyi
 wyiNw1Y3K36LXgrss1xrnm+T3tNxuUk/08svRGG22wc4juFNQGGrG90yYnpMZ5mM2G+mJt5Dy0P
 QXZP7LjXolhQaTnEVs2lnR0LXaC2qykAwjX406ZWCytn6/KN2XCIknnUDZK2xiUr0ofl/dKY4gD
 KVm4IxCA8gkJusRsASWK8nkmKD336SzQZLdV72MKx2j1N/kevMIQJN3H1MZUdunDNf25vZGkV0p
 893iVJH312Dl9TWiFGA==
X-Proofpoint-Spam-Reason: safe

These calls are there to prevent sleep when adding or removing device
links in the bind/unbind calls. However, since these calls occur in
probe and remove calls, where sleep is blocked, this is unnecessary.

Signed-off-by: Stefan Binding <sbinding@opensource.cirrus.com>
---
 sound/hda/codecs/side-codecs/cs35l41_hda.c | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/sound/hda/codecs/side-codecs/cs35l41_hda.c b/sound/hda/codecs/side-codecs/cs35l41_hda.c
index 919630c11018..f6910916ad47 100644
--- a/sound/hda/codecs/side-codecs/cs35l41_hda.c
+++ b/sound/hda/codecs/side-codecs/cs35l41_hda.c
@@ -1443,7 +1443,6 @@ static int cs35l41_hda_bind(struct device *dev, struct device *master, void *mas
 	struct cs35l41_hda *cs35l41 = dev_get_drvdata(dev);
 	struct hda_component_parent *parent = master_data;
 	struct hda_component *comp;
-	unsigned int sleep_flags;
 	int ret = 0;
 
 	comp = hda_component_from_index(parent, cs35l41->index);
@@ -1492,10 +1491,8 @@ static int cs35l41_hda_bind(struct device *dev, struct device *master, void *mas
 
 	mutex_unlock(&cs35l41->fw_mutex);
 
-	sleep_flags = lock_system_sleep();
 	if (!device_link_add(&cs35l41->codec->core.dev, cs35l41->dev, DL_FLAG_STATELESS))
 		dev_warn(dev, "Unable to create device link\n");
-	unlock_system_sleep(sleep_flags);
 
 	dev_info(cs35l41->dev,
 		 "CS35L41 Bound - SSID: %s, BST: %d, VSPK: %d, CH: %c, FW EN: %d, SPKID: %d\n",
@@ -1512,16 +1509,13 @@ static void cs35l41_hda_unbind(struct device *dev, struct device *master, void *
 	struct cs35l41_hda *cs35l41 = dev_get_drvdata(dev);
 	struct hda_component_parent *parent = master_data;
 	struct hda_component *comp;
-	unsigned int sleep_flags;
 
 	comp = hda_component_from_index(parent, cs35l41->index);
 	if (!comp)
 		return;
 
 	if (comp->dev == dev) {
-		sleep_flags = lock_system_sleep();
 		device_link_remove(&cs35l41->codec->core.dev, cs35l41->dev);
-		unlock_system_sleep(sleep_flags);
 		memset(comp, 0, sizeof(*comp));
 
 		cs35l41_remove_controls(cs35l41);
-- 
2.43.0

