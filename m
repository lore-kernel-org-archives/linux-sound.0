Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.152.168
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796821563;
	b=lll1JPX3pX/WRWVFPLzGNkO/VSJwPpaQ08lKYC+7KXx6D78xPqVz9ZfoNWylHoQluOIy
	 tykqvffEUz/CKVCkRJuVKQPKQO+Al1eJHuZcN7fp0mg0ijIDrMrV865qTjkO33zhrKvPk
	 bQ4HfoWiFyt2zdmMwIG/mY2c6b6y/tOazddt9jt7mh8izaVzj8c+MOjXL6U8e6TbxZ1ll
	 Ag7/MHvV5XDk+eNpKMpghUEQWpsiyfJ/rzEkOdLUkx75VZUaEDMZXGRUsL9Gw1u8c50m/
	 TL+mav7EKG9l2eOU7dKgbZjMR8tTiOdKt4wPD5VSZq3HXI/cULv51he3lhDFGQpY1pA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796821563;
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
	bh=9FW1Uf4yeHEHzQnABZPOFfTecRRqSeTVwauOInd6Wfg=;
	b=hERgwkncA+wVI1xkiJPFPc4IOLnfcopEtaS5YbATunOrQ1G8CcV5IuQY/3ujus5uioTE
	 CuRzse4NpvsLUXl654HnFmkbEOwxg3Wu1GcCGWRYJIqrghGT8hb2UPHMjypKjU90UQS92
	 RTefY0XPcajIqH2f9KGE5R9OxzaGFyoR6p9DBgD9REtBfc5/4UeXhg0EB83VTHkJJ8IKg
	 QngzZBJdezS9WoI4/2C4PWfeJ7R9RjcsZEDNTLByJRhkF6zjU8s54eaj4VwcyuHsTEjKG
	 SdRKKP3JEuiZ6GxxiOZf1BR5wA9b5lKfoWxdz5OXbfgqCHF6YpasBVFhr7/MFGGvjCg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=opensource.cirrus.com;
	spf=pass smtp.mailfrom=opensource.cirrus.com;
	dkim=pass header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b="Y/iy5D0s";
	dkim=pass header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=jvHoZVIT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.152.168
Received: from mx0b-001ae601.pphosted.com (mx0b-001ae601.pphosted.com [67.231.152.168])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBE8C606A31D;
	Wed,  9 Dec 2026 13:06:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CBE8C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=Y/iy5D0s;
	dkim=pass (1024-bit key) header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=jvHoZVIT
Received: from pps.filterd (m0077474.ppops.net [127.0.0.1])
	by mx0b-001ae601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9BvZkW947770;
	Wed, 9 Dec 2026 07:05:56 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cirrus.com; h=cc
	:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=PODMain02222019; bh=9FW1Uf4yeHEHzQnA
	BZPOFfTecRRqSeTVwauOInd6Wfg=; b=Y/iy5D0sJYa4i8UgOgr/ZKBPrmZOXVi2
	8PshYim7aS6DRTpWpr8UbIxhsq9nGlLA0x1zrJu7QoeME8O2pkAdUIbxOS7nzMxC
	zhJXfAYnmf6N9K/jKfiXMMVftkNlc/xACLOEyLANXNTnPEHToLncWooujo5lSx7T
	Ihf3XHAl2FKxFZ0d/mXHBqAlJgf8nj9rBMrpK8Uebi4Vqm6Hc2sFDlUY0bf48Gl4
	gZtbbuk/PN3acJPHQffi/L1ENpcpGFsrBNXM9Zq1NCwI666CLF1L8P6aD+wQlxHW
	PRCRV9eHeA7U/AykzpcVw2QkP4jwlveTbGAnr1scyvgKp8K8wqqFUQ==
Received: from sn4pr2101cu001.outbound.protection.outlook.com (mail-southcentralusazon11022143.outbound.protection.outlook.com [40.93.195.143])
	by mx0b-001ae601.pphosted.com (PPS) with ESMTPS id 4jcfx1x5tp-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 09 Dec 2026 07:05:55 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Q9CveH/t8QPdv7LGmhKA9/rEsUF6gUBaUvbvRSUbRgmS41ZMvV6/xpcS3aBueYCqssho5q52JKnOuA1rbrcrsLjgEI6/lmMSwcdh+j6Ls1FP1QfXMpxxn0sTOpcDANj5mREu3P1pRlsorsNELDhIhVbpjFeRem5YdFAAVhwZ+YORiYxzqWKXLBxzMcgxSc7zxGqiGGelwNfWoxCrZwnZS5buPxH3c4BV9DB+37AFxwsIozEHV5heg36tagZOeGe/EoLhJgk0j4zi+n26febdtik0BauFKuufiYFVGgrSc1CwBtfeFbNS/0U5KrjKxLytAyeIJF3CiUW3apKXdkpFdA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9FW1Uf4yeHEHzQnABZPOFfTecRRqSeTVwauOInd6Wfg=;
 b=xfWhZ+ja6VDVaSYQroXHZ7nD+1svtICwi1X1+RfHxdbarMrjpJOo70X//zezWlKOyaWUIGs9zz4QDuMBaqcjJnvtgfwBPuOtr/5xl/gQjr0CbvqCi6wPf1I0puAJbxS83mRcPhujrEU9vfzSgxVs77dzXi966gv2MF9vRg9O4eYhk+D1okgcGn9xoVJq6wXPayfNY+7f7DcHFFrJqNaKkEiiiBKvTIuzoZRxGz/zTWYyqdffFQWlJfYWMu8lG+YHlS3Ccp5Ne/rqS7zOowpFgCxXJJ5VmpNK1v+KXwxz1Z4D7R4ldvPlPBl5RW6oQdbfO0g/CChzoxQ2HQf49bFbig==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=softfail (sender ip
 is 84.19.233.75) smtp.rcpttodomain=cirrus.com
 smtp.mailfrom=opensource.cirrus.com; dmarc=fail (p=reject sp=reject pct=100)
 action=oreject header.from=opensource.cirrus.com; dkim=none (message not
 signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=cirrus4.onmicrosoft.com; s=selector2-cirrus4-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=9FW1Uf4yeHEHzQnABZPOFfTecRRqSeTVwauOInd6Wfg=;
 b=jvHoZVITXQBuWw2xHYPCfN55OssErienQbXOZUEdcYeJg1ZaRHmLCCcCxonHRqg11/8/+IQnVqZO0SI2WcA+mg8l6N2m9jh0fS3u5Ze+oAJaixMCyMNIuJk3f/DM3KgvAqykoJ/ws0Pw3qKCzWMJrPhEfHWB5NvikHWjI7fzKHM=
Received: from CY5PR13CA0035.namprd13.prod.outlook.com (2603:10b6:930:11::24)
 by PH0PR19MB5225.namprd19.prod.outlook.com (2603:10b6:510:92::24) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 9 Dec 2026
 13:05:51 +0000
Received: from MWH0EPF000D8952.namprd05.prod.outlook.com
 (2603:10b6:930:11:cafe::11) by CY5PR13CA0035.outlook.office365.com
 (2603:10b6:930:11::24) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.0 via Frontend Transport; Wed, 9
 Dec 2026 13:05:51 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=softfail (sender
 IP is 84.19.233.75) smtp.mailfrom=opensource.cirrus.com; dkim=none (message
 not signed) header.d=none;dmarc=fail action=oreject
 header.from=opensource.cirrus.com;
Received-SPF: SoftFail (protection.outlook.com: domain of transitioning
 opensource.cirrus.com discourages use of 84.19.233.75 as permitted sender)
Received: from edirelay1.ad.cirrus.com (84.19.233.75) by
 MWH0EPF000D8952.mail.protection.outlook.com (10.167.249.218) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6
 via Frontend Transport; Wed, 9 Dec 2026 13:05:50 +0000
Received: from ediswmail9.ad.cirrus.com (ediswmail9.ad.cirrus.com [198.61.86.93])
	by edirelay1.ad.cirrus.com (Postfix) with ESMTPS id 5F8D5406543;
	Wed,  9 Dec 2026 13:05:48 +0000 (UTC)
Received: from ediswws06.ad.cirrus.com (ediswws06.ad.cirrus.com [198.90.208.12])
	by ediswmail9.ad.cirrus.com (Postfix) with ESMTPSA id 476AA820273;
	Wed,  9 Dec 2026 13:05:48 +0000 (UTC)
From: Richard Fitzgerald <rf@opensource.cirrus.com>
To: broonie@kernel.org, kuninori.morimoto.gx@renesas.com
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org,
        patches@opensource.cirrus.com
Subject: [PATCH] ASoC: simple-card-utils: Fix use-after-free of c2c_params on re-bind
Date: Wed,  9 Dec 2026 13:05:48 +0000
Message-ID: <20261209130548.1398705-1-rf@opensource.cirrus.com>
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
X-MS-TrafficTypeDiagnostic: MWH0EPF000D8952:EE_|PH0PR19MB5225:EE_
Content-Type: text/plain
X-MS-Office365-Filtering-Correlation-Id: 976ef32a-3788-45ec-4904-08df55f52640
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|23010399003|61400799027|376014|82310400026|16102099003|10067099003|261021121427099003|261021123027099003|261009223027099003|261102123227099003|261026121527099003|261022105027099003|261026140227099003|261028144727099003|18002099003|56012099006|5023799004|11063799006;
X-Microsoft-Antispam-Message-Info:
	nTS7cLVGb55QIli9q5/eC/t5JJY6BZq21hMt+aHQjsJ2HvD6ChTFHcDOALuR6sGxeR4UeT1CqlfCZHW4cKR5wIZElH04OvWsshxuVE4UqabPIcDAsUG03j8oMO5XsPmZzlprRpgB1HU5aQR0pJfYhwB7XAySPpPv6JtesfzLP8DQks3esNOyLnFrWT9UtEvECWQDgx7lXTKD1kCMfNPs32sdckv8Oo8OjayeWClN/Knq14ZBiDZJahgYtgRkrigz2hnxeA+O1/kyf/hCeQqCIFYOW/TaAp3XafxGi5dD6lbEWRjcV9PtjgXy7+IIXPEcKE5rdiZe5ytvZXBilykeQgRVsv2K9Ls3XX5Y2HCUNf6HdSxIRCtmA7/QXRPExx21/ssO40dyYB5dXX8KMaP8R7Li0WBSFm1Wqb5VAe4jxDukc7s+h2WRSviVvISCPZjSiQax8xuB0MxDqWzA+fjlazSTZskXHn26TV+TXEvyJgH7v3n0p06URfNmDZS+Fc6ntOG9cdQMduCbPYYxooqOKofXjgruSkzJ6q92eg2YENrF3KGAGcLGFfeQis41qdyGU0yxsJefRrTdc9pgDg6WLJvmft+FXedr6ZfnSLRriPddE8go6Bu0M4dVKy/6tT+J978CSl0ee9vKq4nwhT6ypF8fSAMAY63+Q/N8o0b9iDszG/xfEdyI4r7+fFx7YEEP4dioEmUfyzUV8QOkakaEwA==
X-Forefront-Antispam-Report:
	CIP:84.19.233.75;CTRY:GB;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:edirelay1.ad.cirrus.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(61400799027)(376014)(82310400026)(16102099003)(10067099003)(261021121427099003)(261021123027099003)(261009223027099003)(261102123227099003)(261026121527099003)(261022105027099003)(261026140227099003)(261028144727099003)(18002099003)(56012099006)(5023799004)(11063799006);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	T+r+BUT3KNiwABReG2i0cFlwfelQMaNTjOjnvKvNCjgz9g8FwL1VlSodGWyVBx9gcZf9zVkVQO8q11f41xBvgDbjWg+ji3gvF6DO6lqNxNiGzV8Vy/rd5tj3FDrwA34pYLHKyrODH8AZpAh8mvUYh2C6PQAt4ICsqaTtRHLFogTuYcamKwWQwgnwJnMj6zN1IWf/q5eOipp83+OTRyE7GhIWwramJOKXT+5ok8AwnszkwSzgvGvR0a3Jc2nkKMJctei7HBSp9Ph5Mxk0qdWnxfGjFrAH1YPIe7AwmEk671zprUD3ETVsNnfbaH40e/shzcikL6xmYQ/TCz5JTO5iWJs0j8gSWjrqQxmm9fulmxDG08BrFBVpTBCLlOrHwPi18L1UJrEHUwmyPFMbrHVNxObn2ryoRfaxr382Sndw8baOFkCGJflV1DPlmGMwu0wv
X-Exchange-RoutingPolicyChecked:
	oiYMbCPkOTbKg4E7SIvBkWWyTQ0CMH7/X1B7yWPa6Bnih3bSFvI4yml7ExWbWiswWas5Xuj31R9lgpAbehQMcgXE+5YXSjCH0Gbu94dacLph3BdGamBM5u6eUdFL+kOiLmQrlZtip3nWTdOuO+JhUoxBFQOCQvdvmtgE/RgO05rNLC+F3dyzExk8cwrh294JJPQUWwqBekMFDkwxuQLiPJMDooRYPaHgCeD8nWmcPanP5SHCjJSXIcAsZdz2wGrLqEhi2nl3DzKBgGtTjV/+A/owEu9P3VSmANhAlVWv4Pf624QTGNPBjY866qiLBL6eYMZL9jSg93vYTxQ1N5YOfw==
X-OriginatorOrg: opensource.cirrus.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 13:05:50.3727
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 976ef32a-3788-45ec-4904-08df55f52640
X-MS-Exchange-CrossTenant-Id: bec09025-e5bc-40d1-a355-8e955c307de8
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=bec09025-e5bc-40d1-a355-8e955c307de8;Ip=[84.19.233.75];Helo=[edirelay1.ad.cirrus.com]
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TreatMessagesAsInternal-MWH0EPF000D8952.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR19MB5225
X-Proofpoint-GUID: qjsz9GEEJv_qDoab9Uuww1Jrci_AGAMy
X-Proofpoint-ORIG-GUID: qjsz9GEEJv_qDoab9Uuww1Jrci_AGAMy
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA0OCBTYWx0ZWRfX4hNxBCsdq1e5
 p8G4kqFB85ww6Cx2mudjiTEEZ2xNZqn4LPQQC6FGGDW6qeQrm+MoCuGWvwO2MY4omPVV+ABB2FG
 RNY+CVUjaBOycvg+6IEKNFE9fFNJm50=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA0OCBTYWx0ZWRfX1XSQvF/pRXB4
 y5gbRspEbN9vg3QFWEiVd8zXn5IusKop/Og2Bm9rn5joVShBz0+3ed/AMEAtwToqJtulJUaAt8O
 /UjDsnVDBa4oUJFnl9hP6bFbqB+RhXmoQ7hr5iWBJaxi2N90GCoZR0NaQjGRvs5kEEFkm/3+A+x
 XMOwyf9Qr7KtlTn6HA9FdXO+Gr9i1fFPVh2XnGSDEU5zMTutkQJGxNKs10Y89se0tGmIIaAX3U7
 U6EVny2JFK5Yh/ow0UsoJXA9EVloC9Btwp6TGc8LsiUNyK99qL97bmOeqj0xSzQng0/f3jeDKJv
 iM+tv2VdCSt3assbYxmysM7sXmET2v0eMBqKarjZnC+iATn+vb5RJWM9rpt9oVbfzvQ8dkkG4d6
 amOtpksWfa3Kb5R9cZJu2LfrQ+BZ+GnuaaZIHQ/t929XX88kL4dwf53cUF7CxMuU1hEiWFP64XO
 cm20Sr6ZZ9o5y54Gc8g==
X-Authority-Analysis: v=2.4 cv=CeCdd7rl c=1 sm=1 tr=0 ts=6b195233 cx=c_pps
 a=ZgU9I8B0O1PKiENeC86Haw==:117 a=h1hSm8JtM9GN1ddwPAif2w==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10 a=RWc_ulEos4gA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=iX4cTi3TZMoOKdANLEfx:22 a=KfkQE9S9VqCBgivYGm0O:22
 a=w1d2syhTAAAA:8 a=K15DGfHiSxWAMKj22IoA:9
X-Proofpoint-Spam-Reason: safe

Allocate codec-to-codec params memory on the card device instead of the
runtime component device to prevent a user-after-free if the card is
bound again.

The c2c params are stored in the dai_link (which has card lifetime)
but simple_init_for_codec2codec() was devm-allocating the c2c params
memory on the runtime device (which has DAI component lifetime). This
could lead to a use-after-free if a component is unbound and bound.

The failure sequence was:

1. The card binds. The link init allocates the params and stores them
   in dai_link->c2c_params.
2. A component is unbound. This unbinds the card and destroys the
   runtimes, which frees the c2c params memory, but it does not
   destroy the card or the dai_link. dai_link->c2c_params still points
   at the freed memory and dai_link->num_c2c_params is still non-zero.
3. The component is bound again and the card re-binds. The link init
   sees that c2c_params is already set and doesn't allocate new params.
4. When the c2c link powers up, DAPM reads the freed params.

The params are part of the dai link, so they should have the lifetime of
the dai link. The dai_link is allocated on the card device, so allocating
the c2c params on the card device gives them the same lifetime.

On re-bind, the existing check that skips the allocation when c2c_params
is already set now reuses the original params, so nothing is leaked.

This was found by AI (Claude Opus 5.5 and GPT-6.2-Astra) while reviewing
ASoC core code. I have checked that the AI analysis of the bug seems
correct, but I do not have hardware to test this on.

Fixes: 95cfc0a0aaf5 ("ASoC: simple-card: Add support for codec2codec DAI links")
Signed-off-by: Richard Fitzgerald <rf@opensource.cirrus.com>
---
 sound/soc/generic/simple-card-utils.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/sound/soc/generic/simple-card-utils.c b/sound/soc/generic/simple-card-utils.c
index 2316ab3e79f1..044304359fc8 100644
--- a/sound/soc/generic/simple-card-utils.c
+++ b/sound/soc/generic/simple-card-utils.c
@@ -674,7 +674,7 @@ static int simple_init_for_codec2codec(struct simple_util_priv *priv,
 	}
 
 	ret = -ENOMEM;
-	c2c_params = devm_kzalloc_obj(rtd->dev, *c2c_params);
+	c2c_params = devm_kzalloc_obj(simple_priv_to_dev(priv), *c2c_params);
 	if (!c2c_params)
 		goto end;
 
-- 
2.47.3

