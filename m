Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.149.25
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796815314;
	b=ymIb7flJODTtr3h8G16oiNX55qyDnUytr5fXNjYX0zxtj6IhogiXpGYS1oSVIdo1Ifuh
	 jZPWOcAMwUkuMb4HoTPP1G4xfqFGSrx21ySBXMGRZErFV3dWrx1KJHFmnSLmgJ6jAmjH4
	 4kWjKOpQRpbXcxhW3dOJLY+yKLblA4ZX02Ln2JNxbrjL14P0slJgu2qLHU289i1yJtFoN
	 VOsrpohKycbMJt1qzkbb9LtDceI8SXKNRs8fjcXj8YPx7q5O63OD38v7QIUA/cd2Axbg4
	 BtrdQCNLXOLbiZAxZJMLOgoXk/aX1Zv9QIV3kZPfON+gF33j+f/8pcChkSs6WgJanog==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796815314;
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
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Reason;
	bh=dyq1/S2hfILjzq3SB5ts2hgzdFjt5Av+T3PkMtbNMDs=;
	b=Tz8Yn72FOFe+O84R54Pbc/4xl4HwfbRBPx4ZGd+fJGQBo1XF5QbVswxu+kYQV4ncWzsR
	 qPwAGtCpamQyl/4v3DWn5shfgU+TeZrq6kwWTmavqT3MoL1c/9rs0iR/77BzJamcKmfYJ
	 6Oi2ctXBhHUlk5DNJUCwuw5EFXkDEFhyGGcD2bvupI62Cui1t0OdB5J/AdLu82iaUJ4bw
	 XPFJEYeu52C/jU/uwdAC40ujgds3r4wRJXSq0UE6x7p5gsF2j0FrUaA5tErERS1UatP/I
	 X7XIME7BcfN4HblSEv2v8iexDGtn+JXrGD+EScpldynBKiby+KyoTWm6O2luKZzFyvg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=opensource.cirrus.com;
	spf=pass smtp.mailfrom=opensource.cirrus.com;
	dkim=pass header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=Ix+358zG;
	dkim=pass header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b="Hu9Ln/Y9";
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.149.25
Received: from mx0b-001ae601.pphosted.com (mx0a-001ae601.pphosted.com [67.231.149.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 430CC606A32D;
	Wed,  9 Dec 2026 11:21:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 430CC606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=Ix+358zG;
	dkim=pass (1024-bit key, unprotected) header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=Hu9Ln/Y9
Received: from pps.filterd (m0077473.ppops.net [127.0.0.1])
	by mx0a-001ae601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B98TQV2186521;
	Wed, 9 Dec 2026 05:21:38 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cirrus.com; h=cc
	:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=PODMain02222019; bh=dyq1/S2hfILjzq3S
	B5ts2hgzdFjt5Av+T3PkMtbNMDs=; b=Ix+358zG2Tm2FV8WNyxS29bkyIY2hMZM
	R+3HF3qM1Cye8gjmEldZI0qGzPskvO8wZUQ4msn3ox/KXT1t8uz0j5GRAh0TI592
	ETUDZ4PW8yTDsTB5OgfIjSbwcI7+0/QOJYR3Y13vE0snduVbx9q1bEuonpbAhBx9
	DwV4qZI4cxFCksw1RmqPjAl9oqPpfkh70CQTQzj0+Vn8VlFAWpUiAXL4TvoeM3KD
	ahEg3jHPVjrpyV/lUMbusCmQXUM/iaOcu+ry/H0Df9LHL69YuS8dN4uDMvNuEpGp
	IjLwLhC/ZL6moPOeJ3Nc7vghuewnR/GXi7q6+DDQj0xsaYpY7pzDSg==
Received: from ch4pr04cu002.outbound.protection.outlook.com (mail-northcentralusazon11023094.outbound.protection.outlook.com [40.107.201.94])
	by mx0a-001ae601.pphosted.com (PPS) with ESMTPS id 4jeqve90eq-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 09 Dec 2026 05:21:37 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=nfukvMl20/IzrnvJ8IQzR8E4KXPQ5iqva6+7D7Z2JQELQQ8u5Z6DlWd422ukqLbiISWpsRz2uXJ5njfOSfwZncvvJzc94Mv2crvfiqwBM9lG7NAP1wGvRgoJf6roHCU9tjCIWFue2UxIymN/tyvYXPEeVGgGAdxKabdfKhOR3kadw8fzssuJ/Rp6//20EiywzudGu/ZjOq4CSeLEDfOqEIPWJUNoy5+iUY2daUcCS1JdYUAbpbHzvzQOG4YXZVbDYxOfgvJsGP3KF3x33acEnJFyxnKMpZVhCEbRtWHm5IIuvqhcr/74RJeI4jTz4GDAqG0/50q+jWnQY8kvMUDiFQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=dyq1/S2hfILjzq3SB5ts2hgzdFjt5Av+T3PkMtbNMDs=;
 b=Ypf/69xGIkvrvp9XdAzcEl8xmtK8xdg54rEH/W1JFxmzhsIJg3+KMHH4FXFGxhYKogl+SEP4uJzSG5gDiNn+pzaKBl93Yior1RYKKoDweRalpdpJbk4lyzJ/mXVy2OHHkoCT/lEmHSr6DYD+Mzz/zQeZk9NkdeBnsexfM8gcS0StCrb7SFnotUh8IoOxl+FCtO8ODfm1pMb2k878+60rIytOFJLE8HTDO+zdExRaFvFTLsiYTyKHlBJVSPsv0+I/77epcMkfzQ1mZsvyW0isGDTUOzpHUlWA6Uq0/TTWKl3CkbWfvwAnVt5oxr3cUJxtb+OSGinZCiOAKuv613Byjw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=softfail (sender ip
 is 84.19.233.75) smtp.rcpttodomain=cirrus.com
 smtp.mailfrom=opensource.cirrus.com; dmarc=fail (p=reject sp=reject pct=100)
 action=oreject header.from=opensource.cirrus.com; dkim=none (message not
 signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=cirrus4.onmicrosoft.com; s=selector2-cirrus4-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=dyq1/S2hfILjzq3SB5ts2hgzdFjt5Av+T3PkMtbNMDs=;
 b=Hu9Ln/Y90KqmcMs6rGwZL3oqztmMngx7oZQ6XYWSCrR/7mVPpa2Wyj7hQJLhguEkccSx6Nyu9NPyUz4/dqJjP86zB6PhKfDbpcVIjA7H7NgXaz7G5Bg5RQaY/Yh8a18sebI8tfQZ4mBQq5XwJYUld3ncaLvL/ZNInqqXJ5HCJgs=
Received: from BN9PR03CA0602.namprd03.prod.outlook.com (2603:10b6:408:106::7)
 by CH2PR19MB3784.namprd19.prod.outlook.com (2603:10b6:610:93::23) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Wed, 9 Dec
 2026 11:21:32 +0000
Received: from BN7PEPF00000094.namprd03.prod.outlook.com
 (2603:10b6:408:106:cafe::4d) by BN9PR03CA0602.outlook.office365.com
 (2603:10b6:408:106::7) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Wed, 9
 Dec 2026 11:21:32 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=softfail (sender
 IP is 84.19.233.75) smtp.mailfrom=opensource.cirrus.com; dkim=none (message
 not signed) header.d=none;dmarc=fail action=oreject
 header.from=opensource.cirrus.com;
Received-SPF: SoftFail (protection.outlook.com: domain of transitioning
 opensource.cirrus.com discourages use of 84.19.233.75 as permitted sender)
Received: from edirelay1.ad.cirrus.com (84.19.233.75) by
 BN7PEPF00000094.mail.protection.outlook.com (10.167.245.72) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6
 via Frontend Transport; Wed, 9 Dec 2026 11:21:31 +0000
Received: from ediswmail9.ad.cirrus.com (ediswmail9.ad.cirrus.com [198.61.86.93])
	by edirelay1.ad.cirrus.com (Postfix) with ESMTPS id 78973406554;
	Wed,  9 Dec 2026 11:21:30 +0000 (UTC)
Received: from ediswws07.ad.cirrus.com (ediswws07.ad.cirrus.com [198.90.208.11])
	by ediswmail9.ad.cirrus.com (Postfix) with ESMTPSA id 67079820273;
	Wed,  9 Dec 2026 11:21:30 +0000 (UTC)
From: Charles Keepax <ckeepax@opensource.cirrus.com>
To: broonie@kernel.org, rafael@riseup.net
Cc: lgirdwood@gmail.com, linux-sound@vger.kernel.org,
        linux-kernel@vger.kernel.org, patches@opensource.cirrus.com
Subject: [PATCH] ASoC: wm8731: Power blocks before ACTIVE and OUTPD
Date: Wed,  9 Dec 2026 11:21:27 +0000
Message-ID: <20261209112127.3269002-1-ckeepax@opensource.cirrus.com>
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
X-MS-TrafficTypeDiagnostic: BN7PEPF00000094:EE_|CH2PR19MB3784:EE_
Content-Type: text/plain
X-MS-Office365-Filtering-Correlation-Id: 35c213e0-2cdc-4f2a-f4ae-08df55e693c1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|82310400026|36860700016|61400799027|23010399003|11063799006|56012099006|3023799007|13003099007|16102099003|18002099003|10067099003|261026121527099003|261021121427099003|261009223027099003|261102123227099003|261021123027099003;
X-Microsoft-Antispam-Message-Info:
	KOWAWYYAkZZR5GptQ3qwYNAl3+XfQpkvytW4dg6EOwzYIALSsSfbYJLB6oOWmYB2cemA8FGbiJ/UJm3/QKASVqYVl+9MTs+1tgIAB2QQHFWJp+ZuCWr2QkjF0NW3DLrgWrvwSpEfOevtODNYGQNRySkCFWwH3zeZRoYp53uNQaNQtobNI4Q0tGOZyhxxbM1rkaBripWu+OG3BcpACeDY1L/BLeVTFfaHtD6TJltfxKG/JXxv/KT1MmZB34Xk0X8Dn7/Txg2cpXECLCxMa4GKUqjquMIiuFREjeAgk9H4LB4TvDySTRWbng2YUw/J1lflp203GYXXBc4ZzA5/slaszq5UnbwEmyBrHdHcz7SlrM0UV9qmQ+WM6k5iyLHUC5AimfJXo+CwCZ3DAHFloeKW4euC0D75Bq9lgR+lQcrV7H3q0luH6YyJSk4LAxNeTGbKc3rrTfnkB+BXGgv6lUx5B5rq01T5XKWeGgr9zZkAQq1jjwinyrWKsRuAJS5NWlpWtfgthJIuW0mXYntY7nmOsJeKH2L8J/JfQjXkEscuGjIPD706m992DlsD+Gbop9HxE0PHGuKbrYRZkLzuWb6DHsilTC7cFJSVBOPOhyIO0+q948rOk3d+mRINfTCwbVM07JkGYm1CyRL2xYJjoM3Jy6Fj2G76ifcAGr/VsusnVFo=
X-Forefront-Antispam-Report:
	CIP:84.19.233.75;CTRY:GB;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:edirelay1.ad.cirrus.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(82310400026)(36860700016)(61400799027)(23010399003)(11063799006)(56012099006)(3023799007)(13003099007)(16102099003)(18002099003)(10067099003)(261026121527099003)(261021121427099003)(261009223027099003)(261102123227099003)(261021123027099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	9Ndob/ZXtxXevO5GSbjcIMidL0Xafip3YaVhdW7bvAZYyzPQqOmtLub5x45kREyXNJRMcbfepnq8lhNzKobTLb5Ci3YXOy+ekcS67yaAy4ROcPDg8pCOo/rDt/WVLvLxbDu0QOUMOlenr3Wu/On6yXl/w+pXeFchquxzcE0EvcWiki5c4mJbZtAYZBMbETgwKPMK0dT829VfPvGRDweYfN70h+GyejAUBtj1cu7Hv+9rLzdrGmY/rdVzVhA53Hs9oa7zM9SCUcuJIBYqiyKeBqQkSDGkxy/DYgrh+QM9ZDK58cr+GN1Z0A4hifxdhycc37zf7RKV/25tag0ECUnp3nYm9GaCouEex/SauFaBFReuxf31LB2Kz/7Yb6VC7KkB5IS/itZchSU0pXFMQ1qOi6XZC2hlJoAtxEHy+TFGfUaZp4AV69efu5CCDNY6km87
X-Exchange-RoutingPolicyChecked:
	L2yVaJVwLMJkeUHwE+oY6WmkAOlEGUz/kTTdoZirKYEEL5XwqPrYsqho2TrM61YXWHpYFV8WIdRH932e0v3uHkAIs0dGwpPCkiGSn3N5GnztdThjLK2CErmrMubQ8f3DcrUeb5G1rACN2s829lK50aiIUUp3IQF4ysQ4Btalb9tk4fxdcpKQlbT2an50y+LGnt/ApgfYfn7jkwdMW2m2wg3cmBo5+1vNEJqwjnuhjfSLy8pFEWpj+MJXGnwDyvL9a2BJq95e16EQeVgrqU5BbCXbqoEswRwCohvT9p5wtdOK+7AA1kax6fIZRmTZqinBAGTaWfNBhsYPAeVp0/hFMg==
X-OriginatorOrg: opensource.cirrus.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 11:21:31.7490
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 35c213e0-2cdc-4f2a-f4ae-08df55e693c1
X-MS-Exchange-CrossTenant-Id: bec09025-e5bc-40d1-a355-8e955c307de8
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=bec09025-e5bc-40d1-a355-8e955c307de8;Ip=[84.19.233.75];Helo=[edirelay1.ad.cirrus.com]
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TreatMessagesAsInternal-BN7PEPF00000094.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH2PR19MB3784
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA0MSBTYWx0ZWRfX0f1rCaKS7Mw8
 tInVSyT/s6NRWjt8s6pE2tTx5w6Cb8G5+2wyofgIGqhcuiW+v3zBZL1xVRt7uLVJ8LCAUL2+c0Z
 W1Rj1myP+2hEHUwI2JvQTfW+mO/ePxw=
X-Proofpoint-GUID: Ro80vuSR2GLw4QMZwsPVXpG80Whi1URk
X-Proofpoint-ORIG-GUID: Ro80vuSR2GLw4QMZwsPVXpG80Whi1URk
X-Authority-Analysis: v=2.4 cv=KJ7Pn1Fo c=1 sm=1 tr=0 ts=6b1939c2 cx=c_pps
 a=8Q3VSxVeqSVE8Qz93TfAXw==:117 a=h1hSm8JtM9GN1ddwPAif2w==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10 a=RWc_ulEos4gA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=iX4cTi3TZMoOKdANLEfx:22 a=Dj2-6B8FqX4mGL0U3gbX:22
 a=NEAV23lmAAAA:8 a=VwQbUJbxAAAA:8 a=bBqXziUQAAAA:8 a=w1d2syhTAAAA:8
 a=G4VigXYg_8_01-qbQBAA:9 a=BjKv_IHbNJvPKzgot4uq:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA0MSBTYWx0ZWRfX/2TsMFB6Hqk/
 r04sMH1sougtTCgE25y4iKUtQISb9a1CKsBFQs/KNpGpXlajHBIGKC0VBTuEv58L25wdNw7kZnx
 8QlgoXhPasXLjusP3QoikZRqPOlXxyyxhAQFnO7PHnF+ci+jCT4jl2zlniUPlT76D/nlIoba+t8
 6Y006ttpW/pnaztnpHDQTdbtePNGDfVUeXEsQqweAbcuP0sGsF4NKhVAetoCP7zUOfkhSzmIFkt
 Fv/pEgzvHxwGNFKcl4iMP7pdEeGaAsgrS/rawNrsra8uKjC5txRrUxMyhHQCRvoLyBY5voDYpvT
 2X60Z0WGBjU7EkzOHsVI2hezPwtm3obTHLjumrvDMY+P/7S/ibTDRbVxAmWaQWHeAoiHXbPaIN8
 ppvprcS0QzjF3+Dp1hoITDuUxPHYTNYTdr7rb01oilnpEjtibfQYhInxEfylPJaKzBAHNNvsH58
 F3jDRXJoIdyW+JL5jmw==
X-Proofpoint-Spam-Reason: safe

According to the datasheet the power bits should be set first, then
ACTIVE enabled and finally OUTPD cleared. As ALSA treats the capture and
playback stream separately which ever is opened second will be powered
but with ACTIVE and OUTPD already enabled. This causes the stream to
deliver silence approximately 20% of the time.

To fix this issue we power both the ADC and the DAC together, whenever
one of them is required. This does have a slight power impact but
powering everything down when the second stream is enabled can
apparently cause the channels to become swapped on the active stream.

Fixes: 8a27bd9a3318 ("ASoC: Manage WM8731 ACTIVE bit as a supply widget")
Reported-by: Rafael Diniz <rafael@riseup.net>
Closes: https://github.com/raspberrypi/linux/issues/7776
Link: https://lore.kernel.org/linux-sound/20261204205446.2564033-1-rafael@riseup.net/
Signed-off-by: Charles Keepax <ckeepax@opensource.cirrus.com>
---

Would something like this work? Little nasty using supply widgets for
all the power but I think it gets the sequence right with a bit less
callback complexity.

 sound/soc/codecs/wm8731.c | 25 +++++++++++++++++++------
 1 file changed, 19 insertions(+), 6 deletions(-)

diff --git a/sound/soc/codecs/wm8731.c b/sound/soc/codecs/wm8731.c
index f22f57b05ff27..f0ef3b5a70d3c 100644
--- a/sound/soc/codecs/wm8731.c
+++ b/sound/soc/codecs/wm8731.c
@@ -168,20 +168,29 @@ static const struct snd_kcontrol_new wm8731_input_mux_controls =
 SOC_DAPM_ENUM("Input Select", wm8731_insel_enum);
 
 static const struct snd_soc_dapm_widget wm8731_dapm_widgets[] = {
-SND_SOC_DAPM_SUPPLY("ACTIVE",WM8731_ACTIVE, 0, 0, NULL, 0),
-SND_SOC_DAPM_SUPPLY("OSC", WM8731_PWR, 5, 1, NULL, 0),
+/*
+ * Power on the ADC/DAC should only be toggled whilst not ACTIVE and
+ * OUTPD is set. Handle both ADC and DAC together through a single
+ * converters widget, to allow capture/playback to be opened
+ * separately from user-space.
+ */
+SND_SOC_DAPM_SUPPLY_S("OSC", -1, WM8731_PWR, 5, 1, NULL, 0),
+SND_SOC_DAPM_REG(snd_soc_dapm_supply, "Converters Power", WM8731_PWR, 2, 3, 0, 3),
+SND_SOC_DAPM_SUPPLY("Line Input Power", WM8731_PWR, 0, 1, NULL, 0),
+SND_SOC_DAPM_SUPPLY("Mic Bias Power", WM8731_PWR, 1, 1, NULL, 0),
+SND_SOC_DAPM_SUPPLY_S("ACTIVE", 1, WM8731_ACTIVE, 0, 0, NULL, 0),
 SND_SOC_DAPM_MIXER("Output Mixer", WM8731_PWR, 4, 1,
 	&wm8731_output_mixer_controls[0],
 	ARRAY_SIZE(wm8731_output_mixer_controls)),
-SND_SOC_DAPM_DAC("DAC", "HiFi Playback", WM8731_PWR, 3, 1),
+SND_SOC_DAPM_DAC("DAC", "HiFi Playback", SND_SOC_NOPM, 0, 0),
 SND_SOC_DAPM_OUTPUT("LOUT"),
 SND_SOC_DAPM_OUTPUT("LHPOUT"),
 SND_SOC_DAPM_OUTPUT("ROUT"),
 SND_SOC_DAPM_OUTPUT("RHPOUT"),
-SND_SOC_DAPM_ADC("ADC", "HiFi Capture", WM8731_PWR, 2, 1),
+SND_SOC_DAPM_ADC("ADC", "HiFi Capture", SND_SOC_NOPM, 0, 0),
 SND_SOC_DAPM_MUX("Input Mux", SND_SOC_NOPM, 0, 0, &wm8731_input_mux_controls),
-SND_SOC_DAPM_PGA("Line Input", WM8731_PWR, 0, 1, NULL, 0),
-SND_SOC_DAPM_MICBIAS("Mic Bias", WM8731_PWR, 1, 1),
+SND_SOC_DAPM_PGA("Line Input", SND_SOC_NOPM, 0, 0, NULL, 0),
+SND_SOC_DAPM_MICBIAS("Mic Bias", SND_SOC_NOPM, 0, 0),
 SND_SOC_DAPM_INPUT("MICIN"),
 SND_SOC_DAPM_INPUT("RLINEIN"),
 SND_SOC_DAPM_INPUT("LLINEIN"),
@@ -201,6 +210,10 @@ static const struct snd_soc_dapm_route wm8731_intercon[] = {
 	{"ADC", NULL, "OSC", wm8731_check_osc},
 	{"DAC", NULL, "ACTIVE"},
 	{"ADC", NULL, "ACTIVE"},
+	{"DAC", NULL, "Converters Power"},
+	{"ADC", NULL, "Converters Power"},
+	{"Line Input", NULL, "Line Input Power"},
+	{"Mic Bias", NULL, "Mic Bias Power"},
 
 	/* output mixer */
 	{"Output Mixer", "Line Bypass Switch", "Line Input"},
-- 
2.47.3

