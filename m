Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.152.168
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796653523;
	b=yfI2Dh4n55HHJgE4dCxsNEerJJm1SyxEc4MHRafnjcW+RpuXMmIwDBsRxpXS3bC5OlII
	 b2GzfIcdnVkL7n4MmxCczteDhLT6Dn4uCSH76z04yo/8zQqkoMtmr0miNMiTCVwKjjA/h
	 FhV8Al2ez13BrXxjzWTXUdBQlo+yRN65aIFBE/GQ4b3fqyEM1XtzV567PHG8faDtYPh2g
	 ozko4DfJ2lmj3batF6RGLxBkuqgmy/b7xMWdJ3dURViUK29Y7pBx71b1RVvjigsJNhdSg
	 EPWTtAXUM/7BK0hf/UloYXxZhn7nCjvGoo3jKzmih/yfa9oMl8kGr+LzyyAUKYwxBnA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796653523;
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
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Reason;
	bh=Ym2F5NIMDaRIf9iS4SHf4Wm0X6ef9A198UoPjt7/ZSQ=;
	b=PY8q92tyDgevwXgQhV0QfZlzK4NXD0TAWRiufCzUGxIQuj6hz8dH+UH04IMFeQB9bQvE
	 EuFNnLpRx1ADs4W8HgAN1QUV6S66AK8flnRJR3BZeihnl2chVcFjyHuc9arUBOMZl3vpy
	 jSeMtKjHLVRV9ChFFTePRfrOX3wuyouQMq3PmfmGTz6UEao8DCas6xjPXt1jJilgfTxLE
	 cMLp0MQz8cpN7Rv5c/fzlQklkawO20d3dRN25xzoS5nLa80fPGm6NfQ+MqJGIij9wXRuj
	 wZwuXZCW6PMsvY0jiKTB1IQb+Qa0LjOQ2UKgqewftNhUJdr0z5fyBeLqqZaP01Gj9FA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=opensource.cirrus.com;
	spf=pass smtp.mailfrom=opensource.cirrus.com;
	dkim=pass header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=lHjOizto;
	dkim=pass header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=N9vLIBxr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.152.168
Received: from mx0b-001ae601.pphosted.com (mx0b-001ae601.pphosted.com [67.231.152.168])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AFDB606A31F;
	Mon,  7 Dec 2026 14:25:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7AFDB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=lHjOizto;
	dkim=pass (1024-bit key) header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=N9vLIBxr
Received: from pps.filterd (m0077474.ppops.net [127.0.0.1])
	by mx0b-001ae601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7CerxS263521;
	Mon, 7 Dec 2026 08:25:11 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cirrus.com; h=cc
	:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=PODMain02222019; bh=Ym2F5NIMDaRIf9iS
	4SHf4Wm0X6ef9A198UoPjt7/ZSQ=; b=lHjOiztozdy5lPO2WSI8DZjOkYxElmov
	zcMpuTQHp2ybjylPpvy6rShdeizWIzWqFI7kizgcxTqJKNDatgWhjcCjqCwHT//K
	PvEPV8TrODNMOKmJ/Ih1kGh51NRs4xAF3TbhT43HnUmaFhlzyvGpbprCcFX9vjdJ
	At/dUJr0ZZrlRLJfDcfyGNOPvP3d5yY/kX+D7uLB1vl8q6u3s0GxcPrbPe/w3Ppp
	18AKZCHc5QDHDrWja4C0r5TSXXURg945PzbuxwLhTQugAlyGOv3eps4VaK5dclLE
	VwqONudpDfbMPU1BrE5UXLNK8CxlAenBXk4zvCHMCr6BmEMkQ3VhEg==
Received: from co1pr03cu002.outbound.protection.outlook.com (mail-westus2azon11020084.outbound.protection.outlook.com [52.101.46.84])
	by mx0b-001ae601.pphosted.com (PPS) with ESMTPS id 4jcfx1tchr-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 08:25:10 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=yOGrKLWMdXv4Ucpmqt9Vb2shef4F3zShBMTc7zgMVF5mB/a0OGwb2spVlHeeLIbmi91FWkWMZ8FOtu4dd0YTb4pT1O2Jcc73x49B9U9jrMsB3G6KiOcHzpJfDblBfh8Y8cbB//ZUACh5guSxyv06cFS/F6G5ad4ImpKDCi//qHkjgvoPqwIe7X0j9qrWv4c+jdIIYlYfUaKjPoh0XSqzEcvng7VEZmtdN0EbcpcG/NXnXWbuKG3ZcUQPxCGqfpbY1gz2mWt38S8D9vd21nUxIvzskoGMDEXDgvvTkDYYcJrULvQBznWhHK9qUpU6s7iFlv57H8PyQgasuyWYtT7jxg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Ym2F5NIMDaRIf9iS4SHf4Wm0X6ef9A198UoPjt7/ZSQ=;
 b=PAeZUsPEvXMXiW4Z9ErbBuC5RrTKvQaUDBp78cMM/rVOOoa40/HsTKIAR2ImFE8iEnGRmhK2wOitEFKY7ry737iDDJpuW9AIglZh7j7s6z7Hcncl2SDBOgVn+bbV7b5Mevop9pURpCSch+DKcweeAi2HNhYHy5ohq6jxRjCcyLtpiYn6Lvb90dEIzJDz0/IMYjF9jRYcAbptA7B6oS11SFH9i5R7XPfuajCJ9pgjS62gZkpCboLItAqyqDnd0UmbuBbyOkfMaNDFHrKFOoP01P1QdAOI4TG8PGMR10ElPrKspbaYwpXIqrlXgwFXZxrOQbVhYJc09PFMFbsXmQrw0A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=softfail (sender ip
 is 84.19.233.75) smtp.rcpttodomain=cirrus.com
 smtp.mailfrom=opensource.cirrus.com; dmarc=fail (p=reject sp=reject pct=100)
 action=oreject header.from=opensource.cirrus.com; dkim=none (message not
 signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=cirrus4.onmicrosoft.com; s=selector2-cirrus4-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Ym2F5NIMDaRIf9iS4SHf4Wm0X6ef9A198UoPjt7/ZSQ=;
 b=N9vLIBxrJH1Efs3BcdJb038ZYJbtsTRSt9ERjNufrIuqQie6ti1zaWQVEHXuLw6ZMAmrdAYkcbWwoYROpVvNq+1s8wvL2YSzVasT86aS0HnfX91Aa15jiiSRjygpbTBb1JlU0nfLIVTMFsab9wU0xX9fvgBFExg5x+Fx99+DMmk=
Received: from PH3PEPF00004098.namprd05.prod.outlook.com (2603:10b6:518:1::44)
 by SJ1PR19MB6402.namprd19.prod.outlook.com (2603:10b6:a03:457::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Mon, 7 Dec
 2026 14:25:03 +0000
Received: from PH1PEPF00062F30.namprd03.prod.outlook.com
 (2a01:111:f403:c95d::f) by PH3PEPF00004098.outlook.office365.com
 (2603:1036:903:49::3) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Mon, 7
 Dec 2026 14:25:01 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=softfail (sender
 IP is 84.19.233.75) smtp.mailfrom=opensource.cirrus.com; dkim=none (message
 not signed) header.d=none;dmarc=fail action=oreject
 header.from=opensource.cirrus.com;
Received-SPF: SoftFail (protection.outlook.com: domain of transitioning
 opensource.cirrus.com discourages use of 84.19.233.75 as permitted sender)
Received: from edirelay1.ad.cirrus.com (84.19.233.75) by
 PH1PEPF00062F30.mail.protection.outlook.com (10.167.243.137) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6
 via Frontend Transport; Mon, 7 Dec 2026 14:24:59 +0000
Received: from ediswmail9.ad.cirrus.com (ediswmail9.ad.cirrus.com [198.61.86.93])
	by edirelay1.ad.cirrus.com (Postfix) with ESMTPS id 35854406540;
	Mon,  7 Dec 2026 14:24:58 +0000 (UTC)
Received: from ediswws07.ad.cirrus.com (ediswws07.ad.cirrus.com [198.90.208.11])
	by ediswmail9.ad.cirrus.com (Postfix) with ESMTPSA id 1A67982255C;
	Mon,  7 Dec 2026 14:24:58 +0000 (UTC)
From: Charles Keepax <ckeepax@opensource.cirrus.com>
To: vkoul@kernel.org
Cc: yung-chuan.liao@linux.intel.com, pierre-louis.bossart@linux.dev,
        linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org,
        patches@opensource.cirrus.com
Subject: [PATCH v4] soundwire: Add a helper function to indicate a device will detach
Date: Mon,  7 Dec 2026 14:24:47 +0000
Message-ID: <20261207142447.2405389-1-ckeepax@opensource.cirrus.com>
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
X-MS-TrafficTypeDiagnostic: PH1PEPF00062F30:EE_|SJ1PR19MB6402:EE_
Content-Type: text/plain
X-MS-Office365-Filtering-Correlation-Id: 6c640e6c-6318-4400-5757-08df546de065
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|61400799027|376014|23010399003|36860700016|82310400026|261102123227099003|261028144727099003|261021123027099003|56012099006|10067099003|261022105027099003|261022113327099003|261021121427099003|261022075727099003|261102124527099003|261021135927099003|261026140227099003|261026121527099003|261009223027099003|16102099003|18002099003|11063799006|6133799003|13003099007;
X-Microsoft-Antispam-Message-Info:
	DsFYVRB1FjYYCASnHWxgcAmMq77UggGf7/hP2xFE7tIvCoHkBsqquOJS7m2tk5wk46uBbc1rwYfLeR9NLAH7yYJgW3vFzSMCRGaHwLGBm7DxXiIJoG+Xd6LekGyz3ozFiFMX1Ws0hVETuNXZZnKthOOJfXKzZ87myEbKcT3NoB2D/SmBtyiGXuFSAx8jbEKH2TdAxEfopDZf/eHjEyy9nDoBFELW2WMRGAII6iAAoeSkQEtIFeieG4AWIQVZmuL9KWV69upGgna12KQXJUYIMWa3ORrta7vnf20zP1g6ItOnNcEx3+ixw9p7W+R5OaqZ4O4nKX+SwW8JRyD3vyTCjE8RGiR+eW8sLoP2K13ZxA3/rkaVwyU6pdJQ8LFVTFOGKXy5Vc8qV5uikx+SA2Bucrh73AKdYtq+Z1xBBu2go4uqXDsd+nggHm05yVIU3FEs+Cu2QYIvdX9iGEZsyTbmZnM1tKA92nyNJWnZ2NYeaU1wKjD1YATLR+/SUg1uz2mJ7LUxtwPWCD2lM5QC4Q2ul3YkF9AHmAs411UYTeRaq+uoQSuA1mKBTPlAr87qefHo0MWkxBiY3FlfYKxXIUKS1gixDwiSyEn6rUYojjjQy0MV1a5kS1gdbVp6pZHd/UsS6z7AKIluo2cplZdRxxA5hUVbRk2eMzfwxGLxylkghhI=
X-Forefront-Antispam-Report:
	CIP:84.19.233.75;CTRY:GB;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:edirelay1.ad.cirrus.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(61400799027)(376014)(23010399003)(36860700016)(82310400026)(261102123227099003)(261028144727099003)(261021123027099003)(56012099006)(10067099003)(261022105027099003)(261022113327099003)(261021121427099003)(261022075727099003)(261102124527099003)(261021135927099003)(261026140227099003)(261026121527099003)(261009223027099003)(16102099003)(18002099003)(11063799006)(6133799003)(13003099007);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	jm5Eo6Ef8HBuWv0pCRZcJXEPrVU+VfRY2ZYAcxdcL/eq9I+5UfmuW5gyL+BU0jw7F9gjb0MEvXouGDpM7jBKg9T8CrzbddYI1C+EKK4DFwd2B4XHyXlkr0+Va7A41zMe3bMA9Ez+wFnomS5QbpVaqL820oWEULQgUXE8SPUmVYZwr02cMjF0ugZNvknqhldB7elgjSEO1NvmSHtPmVgsq20KP7TOaQ8hal08TTfaK8cZPsfXhdMbn8aH29ksr/YBZLr8ukW8n7JxuLeOIMJ7qZ3wdDjo35q+qE/BiQRRD7YCevjyr1431EAIj5laDi6OePlYS7kGJWYVarisoItkoAEqHpVVd+8nt0v0r+t8BRSzJpe4+uuetLRcKk7ksJxkL7PhcBUERkG2hHZ4aGIOiKfVkMtmOugsmhhdEC7oqDfEKFqTUt53PDUJ7ljBEJYu
X-Exchange-RoutingPolicyChecked:
	EuTIgeUqDfN12syfH35U3LjesFoX93tlwxjg+GAx9pXFBLJJ4GFO/s5bwHFTLf/tuwLkQGyhHSbIFaJmu6I92bdaGokLa2SEKHfb+7/UZkTlxcEBX6PJdVlHItN6IFDzPgZpBsUUjUrzsadUujA2Yy+q3uNFXEe6g7AUvt/SWiguFw6QpadC/sJTw3NsII5Pqrh7OVjj1Fi8Aus7ji8fYPSX0AYxKLZvJ3QG7/VR10vCFSwsczabloygAmM8gd09/JMQ3cYDbPxhjJ3HPK8/ibe947ifvG6nNU6Lr9BEChnk4WXGBOCGYMz6TtWWqoaJNhMVV1Ak+cikhgBp7QL+Iw==
X-OriginatorOrg: opensource.cirrus.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 14:24:59.9669
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 6c640e6c-6318-4400-5757-08df546de065
X-MS-Exchange-CrossTenant-Id: bec09025-e5bc-40d1-a355-8e955c307de8
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=bec09025-e5bc-40d1-a355-8e955c307de8;Ip=[84.19.233.75];Helo=[edirelay1.ad.cirrus.com]
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TreatMessagesAsInternal-PH1PEPF00062F30.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ1PR19MB6402
X-Proofpoint-GUID: S8oIrwoX899WuYeFjRv86XK_UXwWDyqQ
X-Proofpoint-ORIG-GUID: S8oIrwoX899WuYeFjRv86XK_UXwWDyqQ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA0NyBTYWx0ZWRfXxScjlI9IHvPp
 PgzKeVSMizHAx460h/DWYnqJJxOBKl7O/ZZTuaHoaiuUB+Qy+pVVAL62aEO32Iy8qPJpkrpv50p
 rvViADrWPtnF4y04VyEun/sL3G1ucMM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA0NyBTYWx0ZWRfXz4flzSBuKxAQ
 dzKawe5sggdwTiqPX7haSWNO64/rVWTh7hQKq8KMX32sQ29RVylpxIKEjingjyRWecXFs6sTpAz
 3sV52iOOnSftEA2ITTQUn/EyDjEhiXyy0ZLxJdHiGMsN75fsKpgJL2OrcNCLJ36FBWD1wRPb1Y/
 Q8YHdacyxEJJ88QZm+w3sXxHFV/GPZlg8PVX5gFsSFEs1xaMmGDjXFVQjINRY8EhYRT6j/vCM6j
 UXwv+mm8tt0f6nLDKxHwduvXvJ5OoraExtoPxilFSC6NlmdTs+Cz36bXIb6onYUjHyYI6PYxZXc
 Mo8epnLl/xdVjdlBThTO5/i/7/fMkn3ELHqzlyAzsAaDmkA3HEQsoknd1ak2UNisPtqTdtBCFCB
 fjNp/lzMOx32kx5Hr/0BQ3kJutHieV37dCeLv5sRKs8nlDV/36gb6C8LKMAzPlIqwc/7pr1clTE
 SUlcnxWYTpCzoYOxdMQ==
X-Authority-Analysis: v=2.4 cv=CeCdd7rl c=1 sm=1 tr=0 ts=6b16c1c6 cx=c_pps
 a=5Kc8oJJEAov4kh6pc/+VPg==:117 a=h1hSm8JtM9GN1ddwPAif2w==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10 a=RWc_ulEos4gA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=iX4cTi3TZMoOKdANLEfx:22 a=KfkQE9S9VqCBgivYGm0O:22
 a=VwQbUJbxAAAA:8 a=w1d2syhTAAAA:8 a=8GfHkCRbLTLxf0Ih6UUA:9
X-Proofpoint-Spam-Reason: safe

SoundWire devices will sometimes need to reset themselves,
typical times might include when taking over the device to ensure
a consistent state or after downloading a firmware update to boot
into the new version. Often such a reset will also result in the
device detaching from the SoundWire bus, in this case the driver
has to be careful. Naively calling sdw_slave_wait_for_init()
after doing the reset could immediately succeed if the bus hasn't
seen the detach yet, causing the driver to proceed attempting
to communicate with the device whilst it is detached.

Add a helper function that a driver can call to indicate it is
about to initiate an action that will cause the device to detach
from the bus. This will reinit the completions in the peripheral
for device attach, ensuring that the next sdw_slave_wait_for_init()
will not complete before the detach has been seen by the core.

Reviewed-by: Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>
Signed-off-by: Charles Keepax <ckeepax@opensource.cirrus.com>
---

Changes since v3:
 - No code changes at all.
 - Pull this patch out of the chain with the MFD patch as we have had
   very little luck getting both merged together. So will fall back to
   merging the SoundWire bit then, when that hits mainline we can merge
   the MFD bit through Lee's tree. Does leave this without a user for
   now but the user can be viewed in the v3 series.

v3 series:
https://lore.kernel.org/linux-sound/20261116110913.3555209-1-ckeepax@opensource.cirrus.com/

 drivers/soundwire/bus.h       |  6 ------
 include/linux/soundwire/sdw.h | 26 ++++++++++++++++++++++++++
 2 files changed, 26 insertions(+), 6 deletions(-)

diff --git a/drivers/soundwire/bus.h b/drivers/soundwire/bus.h
index 44e4f51939176..59b6aee0ea6eb 100644
--- a/drivers/soundwire/bus.h
+++ b/drivers/soundwire/bus.h
@@ -231,12 +231,6 @@ static inline void sdw_fill_port_params(struct sdw_port_params *params,
 int sdw_bread_no_pm_unlocked(struct sdw_bus *bus, u16 dev_num, u32 addr);
 int sdw_bwrite_no_pm_unlocked(struct sdw_bus *bus, u16 dev_num, u32 addr, u8 value);
 
-/*
- * At the moment we only track Master-initiated hw_reset.
- * Additional fields can be added as needed
- */
-#define SDW_UNATTACH_REQUEST_MASTER_RESET	BIT(0)
-
 void sdw_clear_slave_status(struct sdw_bus *bus, u32 request);
 int sdw_slave_modalias(const struct sdw_slave *slave, char *buf, size_t size);
 void sdw_compute_slave_ports(struct sdw_master_runtime *m_rt,
diff --git a/include/linux/soundwire/sdw.h b/include/linux/soundwire/sdw.h
index b8f5ad39e9b37..6b220afbc1656 100644
--- a/include/linux/soundwire/sdw.h
+++ b/include/linux/soundwire/sdw.h
@@ -25,6 +25,13 @@ struct device_node;
 struct sdw_bus;
 struct sdw_slave;
 
+/*
+ * At the moment we only track Master-initiated/Slave-initiated hw_reset.
+ * Additional fields can be added as needed
+ */
+#define SDW_UNATTACH_REQUEST_MASTER_RESET	BIT(0)
+#define SDW_UNATTACH_REQUEST_SLAVE_RESET	BIT(1)
+
 /* SDW spec defines and enums, as defined by MIPI 1.1. Spec */
 
 /* SDW Broadcast Device Number */
@@ -1218,6 +1225,25 @@ static inline int sdw_update_no_pm(struct sdw_slave *slave, u32 addr, u8 mask, u
 
 #endif /* CONFIG_SOUNDWIRE */
 
+/**
+ * sdw_slave_signal_unattach - Signal that the peripheral is about to detach
+ * @slave: Pointer to the SoundWire peripheral.
+ *
+ * Inform the core that the peripheral is about to detach from the bus, this
+ * is usually due to some implementation defined reset mechanism. After this
+ * sdw_slave_wait_for_init() should be called to wait for the device to
+ * return.
+ */
+static inline void sdw_slave_signal_unattach(struct sdw_slave *slave)
+{
+	if (!slave)
+		return;
+
+	slave->unattach_request = SDW_UNATTACH_REQUEST_SLAVE_RESET;
+	reinit_completion(&slave->enumeration_complete);
+	reinit_completion(&slave->initialization_complete);
+}
+
 /**
  * sdw_slave_wait_for_init - Wait for device initialisation
  * @slave: Pointer to the SoundWire peripheral.
-- 
2.47.3

