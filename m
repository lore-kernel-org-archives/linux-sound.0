Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.149.25
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796034535;
	b=1eeJnQasnnIyQaN0SHX0uxH0b/+WkpAt4txFwPYpuI6yWDT3ZgxL14/xe2NW+fuFS1yE
	 rN1s+boeUbuZ6tfp6wxAdA8aYC6BQdbiI28Aim9n7MXbZWAFySPIyENAhMyNyWcZlHQ1P
	 1lNoZ0Gunbj63UKlt5TMqpvrGZrso+YMZusvi2FYR0ybC2jyRlsZclFhGJ1a5AR9Cfz0F
	 15uOtrnO+6trl6sNKlfoEPepPRV9f5cDfaCr4jj06QXm/eYTMsMJJ1SW4ekTVA3gTWPy+
	 IpfxNMuPbhaIxs/pxLm/RO0wPje2FqrrDg+KQH5PHkbSgxqw3XqYqhTYEQ3+OiPBeLQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796034535;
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
	bh=VSWvAgJFV4QaiKhUXrSX2fDABmFecABnrx0Tdp/uPj8=;
	b=e2op/RZND/6QU7U8/peln59jyTSnWu9WcG5dqINMV2jNviGS4n12I4lhVf9yv2efVNtX
	 hiZ3tjAi4aNV0hCK5BZ4oDuPC3svaBObkDgOWfrS5W0MugCnwb43CUKIvxlYJyjFTIknM
	 YzEC1r+1b530/3XOvHD3F8HanLRXWWejdBQWqwgbm9Wvr8N4anV1yROFaI0yVfWxv9ARx
	 s/NpaBy158zUOUc+re05aRVHXdRyPupcKprqY013QIz6eJ+K3ZwYjhd876g2aou205HCO
	 1c1a/YUdHZ/fHsMCuGXw2yjoxGUjtAjXfB4p67Myu4LYX/skITfYCPGpP1pjgjiXeVA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=opensource.cirrus.com;
	spf=pass smtp.mailfrom=opensource.cirrus.com;
	dkim=pass header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=TtePFAdo;
	dkim=pass header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=OBNcv5Bm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.149.25
Received: from mx0b-001ae601.pphosted.com (mx0a-001ae601.pphosted.com [67.231.149.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4B29606A320
	for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 10:28:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4B29606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=TtePFAdo;
	dkim=pass (1024-bit key) header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=OBNcv5Bm
Received: from pps.filterd (m0077473.ppops.net [127.0.0.1])
	by mx0a-001ae601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU7qlZK394389;
	Mon, 30 Nov 2026 04:28:40 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cirrus.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=PODMain02222019; bh=VSWvAgJFV4QaiKhUXr
	SX2fDABmFecABnrx0Tdp/uPj8=; b=TtePFAdofnzOe91+ERDS/S6hHwl3WGRaZs
	SJ0bNcHEPKX5YQT5LYaChVN7g4KAhH9auZv+lK6pjB/u+VWMZKbEj2YCxnGqeIZx
	MiWj82/lpK3sAzu8iVyymNiqbzT0xq5uk1XI54HMlRIWmLH5hVozasaquL80gyIA
	WJT35pXhheddnwLWOpqv3XQD2iWzl4QJuCOAI0RipLNfNFhicvylV0IdCYWE1J60
	rQxUwi9C51pHduw997i4aEeVD4iGYnulXWAcu0eE16EC3aKzFWpDty+6I5r38sSb
	d9Z+7TxMdqEf3Ovr7Ok06fDYgNrBaOfIzs/Y5Rs2/PY1vbCsNjnw==
Received: from sn4pr0501cu005.outbound.protection.outlook.com (mail-southcentralusazon11021121.outbound.protection.outlook.com [40.93.194.121])
	by mx0a-001ae601.pphosted.com (PPS) with ESMTPS id 4j7w8csx1g-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 30 Nov 2026 04:28:40 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=E0kFJ2vT1+XEyyTlkZNYicjqJQ36+qU9GiJiSVJXSgAwdh46BEKi29UOM56O8TpvvvfXT0chl+Y0LZv0GFIk3PPEZRdb40eNjWEsbrTXKIYeW5A+m+MgU6033nR71+U3d8sneK0wfk6dtu6BtoEYJ/MQJ/gNlDo0o2hzTUJZihmEIi341uoD/QJ6qJtB+WNvHLjCSopDf0ld9grcuGwNR5ga3T72ed1lX7KaEmIXHeqBkzs2OWWHssd+FefM4tGqSYD0qBJ3UZe9kvRZaRpGFCGTYYGAL2yMEEnj/o8QMkJHSzmzvFjgKkKb68mPqJc5IR05dlBpNnyqwuoEl8JfiA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=VSWvAgJFV4QaiKhUXrSX2fDABmFecABnrx0Tdp/uPj8=;
 b=KBwruQFXHa39peILjAG2Zf08fgZzkl8jK+XRvhgdd5d9yckF95LHlmHagMVvzuBGtdeFWXc90qbGckhV3zeOQHChx8T/XabRFbM8tITBaSDFr/lbRoayixMKa2D5hQylz50xHJMsizW/W7b0iH5dIen/kyvqJabTwY+XX875vwaSdaDCvx9cAQJYCZ6poyb5gGak2eyEM6mfkBuakBEUg0h/akaCHSbzcHCr+uSn41MNwTpojGwmhpfLyAdaSgPmJ1Xu/QCE6P6Hp53oD0ufMgKmEV7Ja0eELaObOWR3x/xtmn4/9MitXhM9J5lB1g3yVG3P18cwK58p9M5P5AYLBQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=softfail (sender ip
 is 84.19.233.75) smtp.rcpttodomain=cirrus.com
 smtp.mailfrom=opensource.cirrus.com; dmarc=fail (p=reject sp=reject pct=100)
 action=oreject header.from=opensource.cirrus.com; dkim=none (message not
 signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=cirrus4.onmicrosoft.com; s=selector2-cirrus4-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=VSWvAgJFV4QaiKhUXrSX2fDABmFecABnrx0Tdp/uPj8=;
 b=OBNcv5Bm47uxYHBp072XiUjC24XcY/9bOTdnWqYLn0nznp+qAiNsXUmGTS8+JRnffOdrZboAG+FHDvTF03oX4lEmpUPYJ2kYHUAi96rttgsFi3zVM2ao504B6+7lTTJJH7mnG0YNO+166bhlVStO/G4FpDMvcIF8eMCGdkha2a8=
Received: from MN2PR16CA0062.namprd16.prod.outlook.com (2603:10b6:208:234::31)
 by DS7PR19MB6048.namprd19.prod.outlook.com (2603:10b6:8:83::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 10:28:33 +0000
Received: from IA0PEPF0000003F.namprd04.prod.outlook.com
 (2603:10b6:208:234:cafe::9e) by MN2PR16CA0062.outlook.office365.com
 (2603:10b6:208:234::31) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.13 via Frontend Transport; Mon,
 30 Nov 2026 10:28:33 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=softfail (sender
 IP is 84.19.233.75) smtp.mailfrom=opensource.cirrus.com; dkim=none (message
 not signed) header.d=none;dmarc=fail action=oreject
 header.from=opensource.cirrus.com;
Received-SPF: SoftFail (protection.outlook.com: domain of transitioning
 opensource.cirrus.com discourages use of 84.19.233.75 as permitted sender)
Received: from edirelay1.ad.cirrus.com (84.19.233.75) by
 IA0PEPF0000003F.mail.protection.outlook.com (10.167.249.166) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.5
 via Frontend Transport; Mon, 30 Nov 2026 10:28:32 +0000
Received: from ediswmail9.ad.cirrus.com (ediswmail9.ad.cirrus.com [198.61.86.93])
	by edirelay1.ad.cirrus.com (Postfix) with ESMTPS id 2937A406542;
	Mon, 30 Nov 2026 10:28:32 +0000 (UTC)
Received: from opensource.cirrus.com (ediswmail9.ad.cirrus.com [198.61.86.93])
	by ediswmail9.ad.cirrus.com (Postfix) with ESMTPSA id 1125082024C;
	Mon, 30 Nov 2026 10:28:32 +0000 (UTC)
Date: Mon, 30 Nov 2026 10:28:30 +0000
From: Charles Keepax <ckeepax@opensource.cirrus.com>
To: Rafael Diniz <rafael@riseup.net>
Cc: Mark Brown <broonie@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>,
        Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
        patches@opensource.cirrus.com, linux-sound@vger.kernel.org
Subject: Re: [PATCH v3 1/2] ASoC: wm8731: activate the interface after the
 converters, before the outputs
Message-ID: <aw1PzssG7zIoJ0dy@opensource.cirrus.com>
References: <20261128092306.1566199-1-rafael@riseup.net>
 <20261128092306.1566199-2-rafael@riseup.net>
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
In-Reply-To: <20261128092306.1566199-2-rafael@riseup.net>
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA0PEPF0000003F:EE_|DS7PR19MB6048:EE_
X-MS-Office365-Filtering-Correlation-Id: dde7f81e-63e2-4e1f-afa2-08df4eccaf4b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|376014|23010399003|36860700016|61400799027|11063799006|4143699003|261009223027099003|16102099003|18002099003|22082099003|3023799007|10067099003|56012099006|261102123227099003|261021121427099003|261026121527099003;
X-Microsoft-Antispam-Message-Info:
	xKiO5VFKn0/BYd3Csxc+vXNBo5gQpAfJMLYPPOGYWv0wLUOeOdaulCUbeUmzbq87bxxdMDRq1Dr1IERqIw1BpnE0PqS/nRp/Hg42VNShZzuGM8qmy2GwG8gb8eSoEMjtQH2slX5QNK50VmoUfVtBgvoH1jlxR7x2+GpDmOSQxKJ+QeNu5xcqfBjIiIQW1u/ZvA2j6vNY/hWOMzkxaNEuIRZYZ9H8E9Ef57U68YXxPDhS293aVBNz1nNci47zSE9nEhzu/8lEfzlavY8OD4fLjs1NiiI2EtDF3OFSD8Qq1+AUGxZDqRw9EYBaQJXOo0COkT8xl0jw2gy35jbL9thcyuSJVlAvrDIeWUOyuuCa/MjncwAzvmXWzhG10cjhnOZzrDtKWUiEtF94Kozu+quasFHinAm0nfzp5WBaU0Ht1qaUjW1hxhiEuJKeCOAIb0QFrq6ONvMthgun/MPBayGatUeo2P46ewRqBuIK53nW8Cd0u62o/XOU1DSyXJrGa/5zoXWrVhphIodKWfc094J+kazCDV8rjksHVqI4MFSFXJXVSKKTu00X38K3YljOK75QkKza+9g14sEYmEz0IUFIFnjRNJ2DtPO5ETPVGDHBmRjuMSHSHCQVdQ8qbMDSE50U1yNi655Gcoe21Zy7UXDpS7wRFPv+VQSeWtwZ0twFvZ/3iC0yQCBMY0kMFl/bl5cWYbcevAM22R5RUHp341ykIg==
X-Forefront-Antispam-Report:
	CIP:84.19.233.75;CTRY:GB;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:edirelay1.ad.cirrus.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(376014)(23010399003)(36860700016)(61400799027)(11063799006)(4143699003)(261009223027099003)(16102099003)(18002099003)(22082099003)(3023799007)(10067099003)(56012099006)(261102123227099003)(261021121427099003)(261026121527099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	r985xwcG7d+WoA9vKNvkZqrkr6TyAAJAyTJPQ9FvH3NrO9niFYeOJr41tj6xqeh8c1j93JH23dbkOEYijyuFsWO1a9ZfOHfgCkOhd/HsGS00hGBTsBbEBFjEnuKlVlo1STiB/5ccbJLXFJcp8HtnoNdQd466l4RvpiKtMilcujKF6XqluUg7Y0bhkSF2HLDPpJuCrOIBChGG2GNIY08J0y3Wxx/sKiTndQdfcJVzPqaVCfH2wYmW8y7WdVGxxQhZtsukHQIqNDpbpkJq/4+3IFnBypIafzJgOGo7B5rJ0nVDBJz7JG+XIiPisWpd/Y0DjVSJEMVjzHs5K/c5FYCr4k1o1Ez3zKgrz/aiJMV7MHBv2I5MUuiSieU98IxXRmQ1csRNhH9eYct8LGYVm/9xmWyHLcjDjitcC+PeoIKE595+NcpFtdsY9EDmSsePqsj/
X-Exchange-RoutingPolicyChecked:
	Z0yiPSj9ci+CGCcycEK3dyzkaSLWo3gAhKdc/EJLKFHukTtdtv8sZ/Nhg1ad91BdhY/ysC4OPNPHzgy/7JDoantNpVRFQMZKyshhmDQRs2iuWFXEmmrUGGHrTICF2jAAytKXNyjUv+HyUT5azh5cN4OQz7+haD7D7Nh1EEq1t1/bx3pvpxtQcO2Kt6Q3uQHiODcYd9c+Vuamdbu3pZ3a/Ejl8G3xj+4ruLLjUD5lWaw1Swlyo0bIgH4wh0R3C6VNBg5Dd6XFhx6GrxgNSfDm/gf7PmKZBRgzE2L8pdT3clkpxRcCN6dqfDTVBXLCWJoA/eHddvpMYKUaST+gqycc5g==
X-OriginatorOrg: opensource.cirrus.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 10:28:32.9116
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: dde7f81e-63e2-4e1f-afa2-08df4eccaf4b
X-MS-Exchange-CrossTenant-Id: bec09025-e5bc-40d1-a355-8e955c307de8
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=bec09025-e5bc-40d1-a355-8e955c307de8;Ip=[84.19.233.75];Helo=[edirelay1.ad.cirrus.com]
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TreatMessagesAsInternal-IA0PEPF0000003F.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR19MB6048
X-Proofpoint-ORIG-GUID: O8rPPUNMSwa5TFnRpmTD5jMrdFATR6UQ
X-Authority-Analysis: v=2.4 cv=HtvjiETS c=1 sm=1 tr=0 ts=6b0d4fd8 cx=c_pps
 a=GRNSBXvNJw0HWouCR8jgEQ==:117 a=h1hSm8JtM9GN1ddwPAif2w==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=kj9zAlcOel0A:10 a=zJRp6_cAMcgA:10 a=s63m1ICgrNkA:10 a=RWc_ulEos4gA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=iX4cTi3TZMoOKdANLEfx:22 a=Dj2-6B8FqX4mGL0U3gbX:22
 a=0GE5_UY1H0yZTcNbTBIA:9 a=CjuIK1q_8ugA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA0MSBTYWx0ZWRfXzIT3tJRttrbG
 NhJHbURc6Hve2ysCnTc/M0cT35nIBn/m4Kr9AZGzPXI9tupay+n9+I1MaWuCYJecL81ujLiJ0W3
 +MtpRyky6mjc0PxaXnm5Rdej3MPYBEc=
X-Proofpoint-GUID: O8rPPUNMSwa5TFnRpmTD5jMrdFATR6UQ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA0MSBTYWx0ZWRfXx3KTdeNCnMDp
 bPopRUIwaBjsMSlD7I+7qQ7urxwqrr+mXnnutRn5Ku0qgPImfZLRljUJOuCEpLGw/yr1omik7s8
 L9CmOk90o9/3hN3+udMDmRizMgX350Tour59GOWBt45tUN5lrk03TvyX+PkObjYcBCAyAIQ6Vav
 zfYuqf9Mn2dVkZtdzbZAZZ5S91RKs4DUmxYQnv6Tu31D9r7qJm2+l2eU9WZATgbmx1sunVVgOb8
 1FrqQr5HoEeUDi7LSx7W8c4cn2BA7W6O4SevOj6B/7+Bq2wbmOm31X7zM4LzUUE1jSmsq4Qt4pB
 EBAFO/MrJTcucV6HDPtZHLErbPAdYTKpJBa3f22g+Qc78CV7NgIqur5e0JNzcxIcbGpT8dtcaDz
 jmghPbR94VOzlmhH8/mOOhiK7l74vPSDW2oOnoS4gYUe6Y0h3FSFbhcPQSbQ4mRF8fDfcRJNm33
 4YBFLLrgVb5QLHx7T/w==
X-Proofpoint-Spam-Reason: safe

On Sat, Nov 28, 2026 at 09:23:04AM +0000, Rafael Diniz wrote:
> +#define WM8731_PWR_CONVERTERS	(WM8731_PWR_ADCPD | WM8731_PWR_DACPD)
> +
> +static int wm8731_converters_event(struct snd_soc_dapm_widget *w,
> +				   struct snd_kcontrol *kcontrol, int event)
> +{
> +	struct snd_soc_component *component = snd_soc_dapm_to_component(w->dapm);
> +
> +	switch (event) {
> +	case SND_SOC_DAPM_PRE_PMU:
> +		snd_soc_component_update_bits(component, WM8731_PWR,
> +					      WM8731_PWR_CONVERTERS, 0);
> +		break;
> +	case SND_SOC_DAPM_POST_PMU:
> +		snd_soc_component_update_bits(component, WM8731_ACTIVE,
> +					      WM8731_ACTIVE_ACTIVE,
> +					      WM8731_ACTIVE_ACTIVE);
> +		break;
> +	case SND_SOC_DAPM_PRE_PMD:
> +		snd_soc_component_update_bits(component, WM8731_ACTIVE,
> +					      WM8731_ACTIVE_ACTIVE, 0);
> +		break;
> +	case SND_SOC_DAPM_POST_PMD:
> +		snd_soc_component_update_bits(component, WM8731_PWR,
> +					      WM8731_PWR_CONVERTERS,
> +					      WM8731_PWR_CONVERTERS);
> +		break;
> +	}
> +	return 0;
> +}
> +
>  static const struct snd_soc_dapm_widget wm8731_dapm_widgets[] = {
> -SND_SOC_DAPM_SUPPLY("ACTIVE",WM8731_ACTIVE, 0, 0, NULL, 0),
>  SND_SOC_DAPM_SUPPLY("OSC", WM8731_PWR, 5, 1, NULL, 0),
> +SND_SOC_DAPM_SUPPLY_S("Converters", 1, SND_SOC_NOPM, 0, 0,
> +		      wm8731_converters_event,
> +		      SND_SOC_DAPM_PRE_PMU | SND_SOC_DAPM_POST_PMU |
> +		      SND_SOC_DAPM_PRE_PMD | SND_SOC_DAPM_POST_PMD),
>  SND_SOC_DAPM_MIXER("Output Mixer", WM8731_PWR, 4, 1,
>  	&wm8731_output_mixer_controls[0],
>  	ARRAY_SIZE(wm8731_output_mixer_controls)),
> -SND_SOC_DAPM_DAC("DAC", "HiFi Playback", WM8731_PWR, 3, 1),
> +SND_SOC_DAPM_DAC("DAC", "HiFi Playback", SND_SOC_NOPM, 0, 0),
>  SND_SOC_DAPM_OUTPUT("LOUT"),
>  SND_SOC_DAPM_OUTPUT("LHPOUT"),
>  SND_SOC_DAPM_OUTPUT("ROUT"),
>  SND_SOC_DAPM_OUTPUT("RHPOUT"),
> -SND_SOC_DAPM_ADC("ADC", "HiFi Capture", WM8731_PWR, 2, 1),
> +SND_SOC_DAPM_ADC("ADC", "HiFi Capture", SND_SOC_NOPM, 0, 0),
>  SND_SOC_DAPM_MUX("Input Mux", SND_SOC_NOPM, 0, 0, &wm8731_input_mux_controls),
>  SND_SOC_DAPM_PGA("Line Input", WM8731_PWR, 0, 1, NULL, 0),
>  SND_SOC_DAPM_MICBIAS("Mic Bias", WM8731_PWR, 1, 1),

Don't you still have a different sequence from the datasheet
here. Assuming everything powers up and I didn't make a mistake,
you have:

 1) Power OSCPD
 2) Power ADCPD/DACPD
 3) Set ACTIVE
 4) Power MICPD
 5) Power OUTPD
 6) Power LINEINPD

And I think following the section of the datasheet Mark linked
you want:

 1) Power OSCPD
 2) Power ADCPD/DACPD
 3) Power MICPD
 4) Power LINEINPD
 5) Set ACTIVE
 6) Power OUTPD

Although doubt the order of 2-4 matter in there.

Thanks,
Charles
