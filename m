Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.149.25
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796307286;
	b=Ds+kyLmSnZuCl/k8eW1UCBUgpaH4asG54oXJwjtX11tg/2HyrLPh05/E/Gf7yFdTBpPQ
	 Ffo21sc8+HkQjB1T2GZRBfnYgJMVlCppBhm8Mm4kymlbMLiRX2pKVz+TwukibOSoT9NyN
	 7qy2nvYcce+L1QwniVj6Xs/Z0CLGqnX/QIHze64bICUKlKg6fC5bqAxbtq1N+dP76y5y7
	 lBt9DwDQmuciNRhonrpUv/Qnkxo6sOCjpHJB0Us25fRAT+Mm5dcd/f0K3yrp0f6F+IbFy
	 6RWKEOC3i2icNxtKuWKazvNUiROBW2vtA0QB7vHXLeJIpYNhv1FoGJol16soqalXjSw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796307286;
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
	bh=b/yQAowAHQeXVyVNyHvQYYdojD2zKPz2tzcep2g9774=;
	b=23wxu+hEOvbx+ukuGCTPwpKoMuaRXvHZNodkXobKF8i1XvOpW8Qhim6uHg4Mw3Xx8+Li
	 q64Z+gkb7b8GpStYSmJgYpnprGR8dUbEU1wSY/kJvT+hyHFlnbKMNib4sPcXpOCsVoQz4
	 L0G3EdGow51QiIgHA7JRN09nSaFMANeqTARvT/6qN2L2IuG34FL2fr4+tOf+zVqTiHugv
	 M9A7DiM+AQ5Men5J3M8oyxiSN5VJ1gan/2KQbq/NQ1VdJKZvZKqv3CEffRa20CVBsjHVO
	 iQKlQig0BhNyGD0JwLUMftcKUd37yht3HWubTBg369RBIfOO5mTZ48VtISer6omiZMA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=opensource.cirrus.com;
	spf=pass smtp.mailfrom=opensource.cirrus.com;
	dkim=pass header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=EUOdAMcd;
	dkim=pass header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=mDkEirZt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.149.25
Received: from mx0b-001ae601.pphosted.com (mx0a-001ae601.pphosted.com [67.231.149.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A47E606A69C;
	Thu,  3 Dec 2026 14:14:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A47E606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=EUOdAMcd;
	dkim=pass (1024-bit key) header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=mDkEirZt
Received: from pps.filterd (m0077473.ppops.net [127.0.0.1])
	by mx0a-001ae601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3BrAmo3580815;
	Thu, 3 Dec 2026 08:14:28 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cirrus.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	PODMain02222019; bh=b/yQAowAHQeXVyVNyHvQYYdojD2zKPz2tzcep2g9774=; b=
	EUOdAMcdtrwpspbG9B5nFnsEZvXp7uWcGEm3hfO7SLDCdPlJq1ogBToMLc6Rs0bJ
	noNoUBGCz8nbxRf2sYD5lU+4/2tZwHznYGPR1VPngm5Weg1Y4lAZ5j+Pi1HfgJsh
	Yar5TtOndZVuIubncb3TQbkXkHdEdS6bSsUh/vAYVdt0JHi95F+iI2WYyN8UVvLR
	PBNzUsjzkCArdnTW94npGepWIH0EO1nIaOlB8J8ZYdP1+HxvK9Tph9uGb17ItAGa
	dig9us5MclvUn7JrhFdsGk7SAeRgKN4j2EKy0mHCLiv2Bi6JWLCJNBp/9WksGSjJ
	CUSnJm9SWnQOJzGjciggMA==
Received: from bl2pr02cu003.outbound.protection.outlook.com (mail-eastusazon11021139.outbound.protection.outlook.com [52.101.52.139])
	by mx0a-001ae601.pphosted.com (PPS) with ESMTPS id 4ja81vjgt1-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 08:14:27 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wvQAuB8z08VF+Onzq/WIt35OAHkLglGgW3TTSMIVargXy0Diiq0aGWv5+k22uqT8o+yjFx4ef+pOGboE0BHhcyvrjuBG+uVfAKhupI+2pe/vLNznc0+3cceu6Fsou4xcrrmqJRQSkb2ggtT8eB8fTsC2las4L29wo4N8P5BgtAQ/x6VitqOPhtkCrk67SyNHQa/U4yrRozl2C2zlvNa4YcWhkYa1r8+++5eRh5VZl6n7OxZA5IxCzzNpgxTfP10TIOpwFS9aTn8h0h3GfS6cv83A5N7bDEbNSXeY/rXvnP6pNWdqcO1IPF1/ZM6kwELd6xf6w4iD8sPSFGr9IA7rvw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=b/yQAowAHQeXVyVNyHvQYYdojD2zKPz2tzcep2g9774=;
 b=G1ltCz7fQaORUWJlzvnIQ4gW/Xgk/ds65Wjdie3cIDREBMVIdvCPv2RRaYHGaoBqxVbPg4HDPfn9agLqEPqCq1Jek8oqO+ImNmdsNVeSe2GCH0dt23D5TGnITTRdnkhW/FGLP1Z3WP7vXlJM2rNUiFibgR/D8TB8npEhsTXz9QQ0gFWwUnJpLmjx8zq9w/O1aFtHC+tYaxSpRaClDsZBOAubjrNfY6LUhrplNweifXJLcJIs7qK/mfvg6V3UcxrChISdmdyLp1O2IwiijaRC/RtNcO4/W5QZbqq7ah4bRMdTne24jAzQLHpiwzDKP2820StIYlZme63Rv8p53iN64g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=softfail (sender ip
 is 84.19.233.75) smtp.rcpttodomain=cirrus.com
 smtp.mailfrom=opensource.cirrus.com; dmarc=fail (p=reject sp=reject pct=100)
 action=oreject header.from=opensource.cirrus.com; dkim=none (message not
 signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=cirrus4.onmicrosoft.com; s=selector2-cirrus4-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=b/yQAowAHQeXVyVNyHvQYYdojD2zKPz2tzcep2g9774=;
 b=mDkEirZthQ4DUWnsqYCjpjO/r0xE/EYmWFGO7VWS0VQ9E6DxdS5Ng555ns4+aTv4rkAOtZ02gtNFVXv8PMbqUO9yxJpNeCnZJp+c+EJ93LVGjAgDWkD2tS39+ho31MAfeeJvxzvjOr7QMmSJ8R/m95aFKGrQehS2OTAhCJ3o0gU=
Received: from BY5PR04CA0017.namprd04.prod.outlook.com (2603:10b6:a03:1d0::27)
 by SJ1PR19MB6258.namprd19.prod.outlook.com (2603:10b6:a03:45b::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Thu, 3 Dec
 2026 14:14:19 +0000
Received: from SJ1PEPF000037A9.namprd03.prod.outlook.com
 (2603:10b6:a03:1d0:cafe::58) by BY5PR04CA0017.outlook.office365.com
 (2603:10b6:a03:1d0::27) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.12 via Frontend Transport; Thu, 3
 Dec 2026 14:14:19 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=softfail (sender
 IP is 84.19.233.75) smtp.mailfrom=opensource.cirrus.com; dkim=none (message
 not signed) header.d=none;dmarc=fail action=oreject
 header.from=opensource.cirrus.com;
Received-SPF: SoftFail (protection.outlook.com: domain of transitioning
 opensource.cirrus.com discourages use of 84.19.233.75 as permitted sender)
Received: from edirelay1.ad.cirrus.com (84.19.233.75) by
 SJ1PEPF000037A9.mail.protection.outlook.com (10.167.244.182) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6
 via Frontend Transport; Thu, 3 Dec 2026 14:14:18 +0000
Received: from ediswmail9.ad.cirrus.com (ediswmail9.ad.cirrus.com [198.61.86.93])
	by edirelay1.ad.cirrus.com (Postfix) with ESMTPS id 4320740655D;
	Thu,  3 Dec 2026 14:14:14 +0000 (UTC)
Received: from lonswws02.ad.cirrus.com (lonswws02.ad.cirrus.com [198.90.188.42])
	by ediswmail9.ad.cirrus.com (Postfix) with ESMTPSA id 14579823907;
	Thu,  3 Dec 2026 14:14:14 +0000 (UTC)
From: Stefan Binding <sbinding@opensource.cirrus.com>
To: Mark Brown <broonie@kernel.org>, Jaroslav Kysela <perex@perex.cz>,
        Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org,
        patches@opensource.cirrus.com,
        Stefan Binding <sbinding@opensource.cirrus.com>
Subject: [PATCH v3 8/8] ALSA: hda/cs35l41: Ensure SPI devices are always reset during system suspend
Date: Thu,  3 Dec 2026 14:13:10 +0000
Message-ID: <20261203141359.150688-9-sbinding@opensource.cirrus.com>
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
X-MS-TrafficTypeDiagnostic: SJ1PEPF000037A9:EE_|SJ1PR19MB6258:EE_
Content-Type: text/plain
X-MS-Office365-Filtering-Correlation-Id: d4545b76-6f72-462e-932f-08df5147b868
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|23010399003|376014|36860700016|30052699003|61400799027|11063799006|22082099003|18002099003|16102099003|3023799007|10067099003|56012099006|261102123227099003|261022075727099003|261021121427099003|261021123027099003|261026140227099003|261026121527099003|261022105027099003|261009223027099003|261028144727099003;
X-Microsoft-Antispam-Message-Info:
	EaQ4VwEwECYg8PbfABJ76uobhsX3h3AfFKXXd4BZbP2vmnF9qM7qXVeecAnr9cdeSSWNCvrSwHFdChooGf7lyuuUp98sQfVLHi5RyoRlRtWEN43N/IcHjBdUMthNa6JBbcqfvlx23AZtk5Pjn3j+xFIvYjB4OCA3+rZRpO24bng5AsFag3qE6nyLbPbFjVjDybn2ckZsOai2liyiNlo7pOhTWpOc3UE7kKJZhFy4+RL7vp9IIrZ+S882YXvKOdzP1HhPWWjluVtWj+dtLIFlqrKySR2M6aqDQAOaJAj3G1HVE4w6sQSokPO7v399nPJ3M3W2+mFXF4dhkes4zjvX9f15HnSRWU0EJJxvmZBh8GH02zjdzaicSw2HKZEhzL3Ya/eGJhqEC5W2/gK87h7FFxDzpoxLYkn8wWps3cjJUI8Z/L37Er5Ja4qlYejd3kAt3Oz3g5068I/39kmH8iXRmO1yLeimpjjDLQwfdmZVjFAfVdTg92Z78KRWGibgbfBulk3DCiJO49vsCD/Jw0eOPa+I25itN2ns4Rk2i7qSQAlMacJGWGwie99DHYhkGcQ7wd0KaffPTdaACQP6Dp0yEnRD6Ql8aHgMNQP1mIK0iWPZ+Em33TnVuSnVnYU8NBgjLgZNvM6K7oOebMFJbu6IWYshrOZ7Lq3ZENRWwSDjxf6NLfzZoHugzrBa2YmIGLy9XcPbuwzWz0TQ4Prng61rzQ==
X-Forefront-Antispam-Report:
	CIP:84.19.233.75;CTRY:GB;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:edirelay1.ad.cirrus.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(23010399003)(376014)(36860700016)(30052699003)(61400799027)(11063799006)(22082099003)(18002099003)(16102099003)(3023799007)(10067099003)(56012099006)(261102123227099003)(261022075727099003)(261021121427099003)(261021123027099003)(261026140227099003)(261026121527099003)(261022105027099003)(261009223027099003)(261028144727099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	fuYuzuP3aSs3ex6DyE2NnZRTm+VMkyk/0P7Xk19MkmDaOEXTc80ABSyqNtU24jzds2/7wgvso04jZOIuTy+x6djvQNgoHN6EyE2VnTLEZ8v7mdLLftuD90BY9g2JFJ4iAyesqo9QmeUPuKZRymCannyC1APD3676vTkxHxR5+919fES1hl2tUtfgCaTiN9Mnog2HkyXN00qbrti4AhG4YPkVGTZ3I6N8lVdSM05/f11xQp32TXpKnp3E0c64840kZzKdqSuiRMulICXrMawGzNRWrrCvaGNUxSyOwkLouJzahTdLQnf8GWOSKRrS1tZZg9xFORwhOLiqCLmQ6SYuMv8QmsphgimJadQVrTGbg2i16MdDix/IUphdubPbk9PdZUojqEuEcS2bjW0rQmkd7O/MlWBp20D6gw80FE/a+XL9DDaOBMRo1l57zr7ZHz+L
X-Exchange-RoutingPolicyChecked:
	dB0x8MC6J5Eu0Lvnpnz5GWbPGH8x7hDvpRPVXbG8jSZUTtv+n3xXXvBzdAb/dP88z8rvE9fwrb+vECnqirmmOggvcbPXziyQdWKq01whRm5PJK21JWmoVaeeGtgyC8ULkqrTuvW9Epef+1S3Esufk//7Q7PxKIvC7BBW6fuYvkIF/EUmy7Iz1vaGikU258dAlr2iQVZBIMm6hv0e0iIINzSInZl5fQ3KZqEIBIPd3/GA/VdWTulroiLq4wO8TgGGU/x8qaOOqTueHjvbVLPlvZ4U5Mv47t/DaSSWRuBR7iv4v4EuyhsmByKiwXOmjgejr/1Z2Wvwh09QNK5XvJZsLg==
X-OriginatorOrg: opensource.cirrus.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 14:14:18.5053
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: d4545b76-6f72-462e-932f-08df5147b868
X-MS-Exchange-CrossTenant-Id: bec09025-e5bc-40d1-a355-8e955c307de8
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=bec09025-e5bc-40d1-a355-8e955c307de8;Ip=[84.19.233.75];Helo=[edirelay1.ad.cirrus.com]
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TreatMessagesAsInternal-SJ1PEPF000037A9.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ1PR19MB6258
X-Proofpoint-GUID: N-UysAawPcNgPKko1QWuEHdWCwAYje9_
X-Proofpoint-ORIG-GUID: N-UysAawPcNgPKko1QWuEHdWCwAYje9_
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA1NiBTYWx0ZWRfX4Yeor4Ez6x8t
 dLwfEVTbmk/c+Epm/PknGLBs9KjcYJQb+GSTf7spU5Fq15696L4z/MaK5F2FeFlDuYSFQdkwRYv
 EkhukHmsbyEqrCss4U8pDkPLEKiTVKg=
X-Authority-Analysis: v=2.4 cv=L7+I0OT8 c=1 sm=1 tr=0 ts=6b117943 cx=c_pps
 a=Wom93TYtTqcYiR1jdFbvTQ==:117 a=h1hSm8JtM9GN1ddwPAif2w==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10 a=RWc_ulEos4gA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=iX4cTi3TZMoOKdANLEfx:22 a=Dj2-6B8FqX4mGL0U3gbX:22
 a=w1d2syhTAAAA:8 a=zfA4IG6VUeR-Bv3pVZYA:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA1NiBTYWx0ZWRfX2wP0eZLfx+u2
 dqPjXaJje1rtZPa5QGSmYc9dOBqnTvIUPyBeZ9GwPtr5GpudpNO+/Ei5cY21+rwbJzH/JFdAKiW
 IhPjhWOqF53fThwlvUiqlmUpt4wkaVCfFmNCKI41ZJkwVgWXbn1F1Z4mlCu4It8NQt2b7gnPozm
 /Qwd0uAqys5RKafw0R9OvjCzQl8ggGvX6YficN79NB3vy3G5v6ckPJP+9tDQhPRqeSJMKhbmq9b
 RdgE3fY2gxtFeB7NEUQqueAcDpmtoyuY45ut1xGFSIUMyWpiMX3p0arCWmkUgbByoa8tRnuTbuo
 dbrlzlAyt2Hm9ff6oypvHQaXLltDAd2PjCwgPsC+4GHy81Pj9PGI6pDWJy6VMcEKWxUNkTJGLWh
 arT9dgDWqgwi6RThCzbwk1lUfKS+lhcR5aJ1EqtoRIsSB+UfaxbyAJNaXwY4pcdFNMt6scUD0fM
 +WD3frl4qnCwqq0aIUw==
X-Proofpoint-Spam-Reason: safe

After the software reset was removed from the normal system resume for
SPI devices due to boot issues, there remains a path where one of the
amps could suspend and resume without reset. This could cause
unexpected issues.

To solve this, add a software reset for SPI devices in the suspend
callback. Whilst, in theory, the boot issue could re-occur due to the
software reset, it can only occur if reset GPIO does not get used,
such as if the suspend gets aborted before the amp which owns the
shared reset suspends. The separation between the suspend and resume
calls should also help to minimise the chance of failure.

The CS35L41 may need to be woken from hibernation before reset.

I2C devices do not need to reset on suspend, since they are safe to
reset in the system resume call.

Signed-off-by: Stefan Binding <sbinding@opensource.cirrus.com>
---
 sound/hda/codecs/side-codecs/cs35l41_hda.c | 138 +++++++++++++++++++--
 sound/hda/codecs/side-codecs/cs35l41_hda.h |   7 ++
 2 files changed, 138 insertions(+), 7 deletions(-)

diff --git a/sound/hda/codecs/side-codecs/cs35l41_hda.c b/sound/hda/codecs/side-codecs/cs35l41_hda.c
index e6ab53d5ba3a..507beea057c0 100644
--- a/sound/hda/codecs/side-codecs/cs35l41_hda.c
+++ b/sound/hda/codecs/side-codecs/cs35l41_hda.c
@@ -947,7 +947,99 @@ static int cs35l41_verify_id(struct cs35l41_hda *cs35l41, unsigned int *regid, u
 	return 0;
 }
 
-static int cs35l41_ready_for_reset(struct cs35l41_hda *cs35l41)
+#if IS_ENABLED(CONFIG_SPI)
+
+static int cs35l41_spi_issue_bus_locked_reset(struct cs35l41_hda *cs35l41, struct spi_device *spi)
+{
+	struct cs35l41_spi_payload *buf = cs35l41->spi_payload_buf;
+	struct spi_transfer t = {
+		.tx_buf = cs35l41->spi_payload_buf,
+		.len = sizeof(*cs35l41->spi_payload_buf),
+	};
+	struct spi_message m;
+	int ret;
+
+	buf->addr = cpu_to_be32(CS35L41_SFT_RESET);
+	buf->value = cpu_to_be32(CS35L41_SOFTWARE_RESET);
+	spi_message_init_with_transfers(&m, &t, 1);
+	ret = spi_sync_locked(spi, &m);
+	if (ret)
+		dev_err(cs35l41->dev, "spi_sync failed: %d\n", ret);
+
+	return ret;
+}
+
+static int cs35l41_spi_system_reset(struct cs35l41_hda *cs35l41)
+{
+	struct spi_device *spi = to_spi_device(cs35l41->dev);
+	int ret;
+
+	/*
+	 * There must not be any other SPI bus activity while the amp is
+	 * soft-resetting.
+	 */
+	ret = spi_bus_lock(spi->controller);
+	if (ret) {
+		dev_err(cs35l41->dev, "spi_bus_lock failed: %d\n", ret);
+		return ret;
+	}
+
+	dev_info(cs35l41->dev, "Issuing SPI software reset\n");
+
+	/* Force quiet interval before issuing reset */
+	fsleep(10000);
+
+	ret = cs35l41_spi_issue_bus_locked_reset(cs35l41, spi);
+
+	/* Force quiet interval after issuing reset */
+	fsleep(10000);
+
+	spi_bus_unlock(spi->controller);
+
+	return ret;
+}
+
+static int cs35l41_spi_suspend_reset(struct cs35l41_hda *cs35l41)
+{
+	int ret = 0;
+
+	if (cs35l41->control_bus != SPI)
+		return 0;
+
+	if (cs35l41->cs_dsp.running) {
+		/*
+		 * If the DSP was running, after _force_suspend() we will be in hibernation.
+		 * We need to exit hibernation, or the reset write could be ignored.
+		 */
+		regcache_cache_only(cs35l41->regmap, false);
+		ret = cs35l41_exit_hibernate(cs35l41->dev, cs35l41->regmap);
+		regcache_cache_only(cs35l41->regmap, true);
+		if (ret)
+			return ret;
+	}
+
+	ret = cs35l41_spi_system_reset(cs35l41);
+	if (ret) {
+		/* revert hibernation if reset failed */
+		if (cs35l41->cs_dsp.running) {
+			regcache_cache_only(cs35l41->regmap, false);
+			cs35l41_enter_hibernate(cs35l41->dev, cs35l41->regmap,
+						cs35l41->hw_cfg.bst_type);
+			regcache_cache_only(cs35l41->regmap, true);
+		}
+		dev_err(cs35l41->dev, "SPI System Reset Failed: %d\n", ret);
+	}
+
+	return ret;
+}
+#else
+static int cs35l41_spi_suspend_reset(struct cs35l41_hda *cs35l41)
+{
+	return 0;
+}
+#endif /* IS_ENABLED(CONFIG_SPI) */
+
+static void cs35l41_ready_for_reset(struct cs35l41_hda *cs35l41)
 {
 	guard(mutex)(&cs35l41->fw_mutex);
 	if (cs35l41->cs_dsp.running) {
@@ -955,8 +1047,6 @@ static int cs35l41_ready_for_reset(struct cs35l41_hda *cs35l41)
 		cs35l41->cs_dsp.booted = false;
 	}
 	regcache_mark_dirty(cs35l41->regmap);
-
-	return 0;
 }
 
 static void cs35l41_set_suspending(struct cs35l41_hda *cs35l41, bool suspending)
@@ -1048,15 +1138,32 @@ static int cs35l41_system_suspend(struct device *dev)
 		return ret;
 	}
 
+	/*
+	 * Ensure SPI Devices have been reset in case of abort.
+	 * All I2C devices will be reset on resume anyway, but SPI devices would only get reset on
+	 * resume by the shared reset GPIO.
+	 */
+	ret = cs35l41_spi_suspend_reset(cs35l41);
+	if (ret) {
+		/* clean up force_suspend */
+		int tmp = pm_runtime_force_resume(cs35l41->dev);
+
+		if (tmp)
+			dev_err(cs35l41->dev, "Resume failed after SPI reset failure: %d\n", tmp);
+
+		if (cs35l41->irq)
+			enable_irq(cs35l41->irq);
+
+		return ret;
+	}
+
 	/* Shutdown DSP before system suspend */
-	ret = cs35l41_ready_for_reset(cs35l41);
-	if (ret)
-		dev_err(dev, "System Suspend Failed, not ready for Reset: %d\n", ret);
+	cs35l41_ready_for_reset(cs35l41);
 
 	dev_dbg(cs35l41->dev, "System Suspended\n");
 	cs35l41_set_suspending(cs35l41, false);
 
-	return ret;
+	return 0;
 }
 
 static int cs35l41_system_suspend_late(struct device *dev)
@@ -2055,6 +2162,17 @@ static int cs35l41_hda_read_acpi(struct cs35l41_hda *cs35l41, const char *hid, i
 	return 0;
 }
 
+static int cs35l41_init_config_for_spi(struct cs35l41_hda *cs35l41, struct spi_device *spi)
+{
+	cs35l41->spi_payload_buf = devm_kzalloc_obj(&spi->dev,
+						    *cs35l41->spi_payload_buf,
+						    GFP_KERNEL | GFP_DMA);
+	if (!cs35l41->spi_payload_buf)
+		return -ENOMEM;
+
+	return 0;
+}
+
 int cs35l41_hda_probe(struct device *dev, const char *device_name, int id, int irq,
 		      struct regmap *regmap, enum control_bus control_bus)
 {
@@ -2072,6 +2190,12 @@ int cs35l41_hda_probe(struct device *dev, const char *device_name, int id, int i
 	if (!cs35l41)
 		return -ENOMEM;
 
+	if (control_bus == SPI) {
+		ret = cs35l41_init_config_for_spi(cs35l41, to_spi_device(dev));
+		if (ret)
+			return ret;
+	}
+
 	cs35l41->dev = dev;
 	cs35l41->irq = irq;
 	cs35l41->regmap = regmap;
diff --git a/sound/hda/codecs/side-codecs/cs35l41_hda.h b/sound/hda/codecs/side-codecs/cs35l41_hda.h
index b374836e8537..9329fb6834af 100644
--- a/sound/hda/codecs/side-codecs/cs35l41_hda.h
+++ b/sound/hda/codecs/side-codecs/cs35l41_hda.h
@@ -39,6 +39,12 @@ struct cs35l41_amp_efi_data {
 	struct cs35l41_amp_cal_data data[];
 } __packed;
 
+struct cs35l41_spi_payload {
+	__be32	addr;
+	__be16	pad;
+	__be32	value;
+} __packed;
+
 enum cs35l41_hda_spk_pos {
 	CS35L41_LEFT,
 	CS35L41_RIGHT,
@@ -79,6 +85,7 @@ struct cs35l41_hda {
 	struct snd_kcontrol *fw_load_ctl;
 	struct snd_kcontrol *mute_override_ctl;
 	struct notifier_block pm_notifier;
+	struct cs35l41_spi_payload *spi_payload_buf;
 	bool suspending;
 
 	struct regmap_irq_chip_data *irq_data;
-- 
2.43.0

