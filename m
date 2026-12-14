Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.149.25
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797249582;
	b=AjhQaUnR5s5zcNPINuEudb5Yc8OMatXDpa7JrbkztvuZ0yNdVcDa5y3sGt4f0hg6ChJV
	 7cyRDf7YbwpPpRiSDo7TFprcYy3HLNgxHPaGzVJcDOMycnhxkCV6Pg1yU6d9Z/73DPsdU
	 6tnp786NYhH5yBbMnru/IjYVm+qtwuQtkvufi0GGBwynEZKyVrqD0n5PW1EKV+sKIxpkk
	 zs1HzEDTYwtOgUV7xgW5/i/sHANebI5WDO/ZxrY/FHdF21CmRQrCbMj37K49SbYQeaYvw
	 yk5SdKBBJf2YxenlwZ1qHO7CS0uBTTtunWvIkDPil7LjvxVl3d34aF+ES2oysbqZfzw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797249582;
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
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Reason;
	bh=hmyrRwAnaONmouvj5XLVaXP0sBtsUDxEuPGqKNeb+Nw=;
	b=LYMottox3U+lNm4oKTVEaMw/3EPnUsosZIlAVyk1vCLE6ts1RUEx82qak23ok+i0VXs8
	 rhqU7oJsfjLaZxGTPOXSFuhuBnC3TSkZiEOfDFwKSFay3h8mymPhX3sDXQuOJM6urBzJ7
	 tMvSHkt8DvKnFE4dMbQG0hHO+byUawnuLzgxhiXtl4bZtOJPhONhlzdnZdTI7LQWIVTwC
	 HRpfNhfO/eipqKGUiDbAQuO4Ob0vLRXaJUWmY9i3AzA4ZRQoIL1FquPadZR+6/ENwverL
	 MM0fgs+uzkdMJNZp2+lCjUq/D/5QsjHPdJZO4jJRsNDwugmAICuCm4jRKaVhOOlc/Qw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=opensource.cirrus.com;
	spf=pass smtp.mailfrom=opensource.cirrus.com;
	dkim=pass header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=Iuw3aISu;
	dkim=pass header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=r2aDvzMN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.149.25
Received: from mx0b-001ae601.pphosted.com (mx0a-001ae601.pphosted.com [67.231.149.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34EBA606A331;
	Mon, 14 Dec 2026 11:59:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34EBA606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=Iuw3aISu;
	dkim=pass (1024-bit key) header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=r2aDvzMN
Received: from pps.filterd (m0077473.ppops.net [127.0.0.1])
	by mx0a-001ae601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBvDoV3589847;
	Mon, 14 Dec 2026 05:59:40 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cirrus.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	PODMain02222019; bh=hmyrRwAnaONmouvj5XLVaXP0sBtsUDxEuPGqKNeb+Nw=; b=
	Iuw3aISuBQSZvcRtNXNIgJj5vnIfzk7+uxPRIUwK0JtjoKs1cxURitisQd7qy49L
	bcF/I5zXVSeIBZN0SQS+eZjx27riIAV0XjH9XdKEv9RMlFr8w98eSwEsaO81bSSk
	HU0pfoC2dVIOWOibak3Duprpk07l5XUhyU0cvq9qhIbv+vKzsOtkyJdjFyUMRDel
	KSQDA+ElhrpW5kNRcezQR/vGszyP6f6NWIWri9OfhIGhAS3u5wV/C3WNvdhOd9mY
	cmMnGwdCSOW0UZ7NLXmTqT9c2cHyAZB1c7CcQo9xqJfEUVXrmo8AdDArxCy5ZWNI
	ghDFxTQinn1zbJZhCkCSpQ==
Received: from ph0pr06cu001.outbound.protection.outlook.com (mail-westus3azon11021103.outbound.protection.outlook.com [40.107.208.103])
	by mx0a-001ae601.pphosted.com (PPS) with ESMTPS id 4jh4jbt2b0-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 14 Dec 2026 05:59:36 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=nVbtqfz6DwnpRVngOXkH16v33PmdVT74WUMuhL8BrgdI2WLPO0LlCcswALGC2OuAle/sR4KLYLE/m03bLebB/tyHnwtt76dFXa3ctHIzCocN04NYrwaOorLXzUfaYljilKiVrYB4XrwumuJFHYCB0fYyLf8ESFaowldT+9ywUHpzYk6/jXh3xkaaEAH+KUpeHzSWDuCUu9FatK7zUlyyyiex02aIEZSbxqGGxJPDA/BX4By1XcCE1sSafINIXTbttJcnYDVQRKuIkHNJDalFASBkEv2UXoedxtwxfX0zhg4KhBJbSxj13uYL1iUpK9B8O8DXo81bPwtl6GthdMSoOA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=hmyrRwAnaONmouvj5XLVaXP0sBtsUDxEuPGqKNeb+Nw=;
 b=yn4/avalAMiJKXRk33JokeZfPDQlLhu7cFSkk2JgIG+sCWK6kyC7Z2nXGrERWqvco2qiC0JRMPxM+DjXlqRguoP5d9OXOaa8blnhK9tRXfh9F1BuFdAfw+hLiJNygU8PMFP/xXmPvKHFVLVkZmsywOipgY43FwAbrx5kEDZ7ehGuL7wuuzQQHjtJt7Z4ye5znWPuKtjcZwB1yQio/RDFM2VHMMutsrrzYzFvCKS2BB9LErKBLE2g77b1lr5YpUWGE0bysRi1oTE1/vUh5kcE1M4Up/pCDZZ2yRJlV07xiYSc9r/dPJMvUAElYWUTVKNqcgze/xfuUxNmNZkEyoLb2w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=softfail (sender ip
 is 84.19.233.75) smtp.rcpttodomain=cirrus.com
 smtp.mailfrom=opensource.cirrus.com; dmarc=fail (p=reject sp=reject pct=100)
 action=oreject header.from=opensource.cirrus.com; dkim=none (message not
 signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=cirrus4.onmicrosoft.com; s=selector2-cirrus4-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=hmyrRwAnaONmouvj5XLVaXP0sBtsUDxEuPGqKNeb+Nw=;
 b=r2aDvzMNxvlOENIMMxJfM0qRmlTm+RD6xmPAoGYB8haoAho7x1HNH4XTnkk73b7uWxxCFFNs/GytBbVRRe5qgR/UmTKuSgd8vkD36mDvupoBuv46er1PYrway/7OteRdrNXHLNQ8yOpZiQm8ZdIL8sxqbNb9M48dKb94rFQn2gs=
Received: from DM6PR05CA0063.namprd05.prod.outlook.com (2603:10b6:5:335::32)
 by SABPR19MB997476.namprd19.prod.outlook.com (2603:10b6:806:50e::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.11; Mon, 14 Dec
 2026 11:55:22 +0000
Received: from DS1PEPF0005344C.namprd04.prod.outlook.com
 (2603:10b6:5:335:cafe::59) by DM6PR05CA0063.outlook.office365.com
 (2603:10b6:5:335::32) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.4 via Frontend Transport; Mon, 14
 Dec 2026 11:55:22 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=softfail (sender
 IP is 84.19.233.75) smtp.mailfrom=opensource.cirrus.com; dkim=none (message
 not signed) header.d=none;dmarc=fail action=oreject
 header.from=opensource.cirrus.com;
Received-SPF: SoftFail (protection.outlook.com: domain of transitioning
 opensource.cirrus.com discourages use of 84.19.233.75 as permitted sender)
Received: from edirelay1.ad.cirrus.com (84.19.233.75) by
 DS1PEPF0005344C.mail.protection.outlook.com (10.167.23.228) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.6
 via Frontend Transport; Mon, 14 Dec 2026 11:55:20 +0000
Received: from ediswmail9.ad.cirrus.com (ediswmail9.ad.cirrus.com [198.61.86.93])
	by edirelay1.ad.cirrus.com (Postfix) with ESMTPS id 2E24B406558;
	Mon, 14 Dec 2026 11:55:19 +0000 (UTC)
Received: from ediswws06.ad.cirrus.com (ediswws06.ad.cirrus.com [198.90.208.12])
	by ediswmail9.ad.cirrus.com (Postfix) with ESMTPSA id 1CC8F822552;
	Mon, 14 Dec 2026 11:55:19 +0000 (UTC)
From: Richard Fitzgerald <rf@opensource.cirrus.com>
To: broonie@kernel.org
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org,
        patches@opensource.cirrus.com
Subject: [PATCH 4/5] ASoC: cs35l56: Rename SoundWire DP defines to their SDCA terminal names
Date: Mon, 14 Dec 2026 11:55:17 +0000
Message-ID: <20261214115518.175744-5-rf@opensource.cirrus.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261214115518.175744-1-rf@opensource.cirrus.com>
References: <20261214115518.175744-1-rf@opensource.cirrus.com>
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
X-MS-TrafficTypeDiagnostic: DS1PEPF0005344C:EE_|SABPR19MB997476:EE_
Content-Type: text/plain
X-MS-Office365-Filtering-Correlation-Id: d9f9be5c-d9d9-4d37-ceb5-08df59d920f9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|61400799027|23010399003|82310400026|376014|16102099003|18002099003|22082099003|10067099003|261021121427099003|261021123027099003|261026121527099003|261026140227099003|261022105027099003|261009223027099003|261102123227099003|261028144727099003|6133799003|56012099006|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info:
	gLUAKCC9YTa2Yc+ixS3a0Ek1lZ7EKJLsm6jDXQB4/6wp9OI0Sf7yAFvGHS0NDxVcpXRlgiYFYMA2ZlnaNv4vRm6SOeAN7dwOQR30vlgTVvEPOurSPw+LXEEVkwYqdeNfCaLHJfArM2D2CUF35R7xJuY1HOdIFrh6L9zNYNtPzbCJzIL9G9dYaLzwBkFa7pXl1+9jk39n7TcaDknD5SGe3C2mPR+dQBziDa/sTsx4baWzZq81sXiIQBvZrqCz8uWf1dIM3yb+S4b0z9O0j+lGbEm3k/D+rEgQ0UocJ7NZsQlmwB2d0Au1uedih3JdWC/29L4bL6KobEUGV35IoFProGSwh1yVboW5yXU5p7P/VtkyH2rxWVX0PXdnp0SPxjwaA2Eibc8QU2i3HL0k5ubhYazblwQmq1UtKLIvJID3mbwkXvk59oANYpP03A04HVIQTKjZZBXLxTjxE66Lbzmm8g8kI0ZH6CNpnvvQ4PjjvqoqzbNjQcVA0jD1RpL+v0FK/n+JM3n5V4O/ViNryRy1M/CV4dt/PeRpKJBLH2dYO4nMiyc6P5mJRCVxLOvASGtnXpt+7oNSOlMsmJaxm4knR6O+OQrZQ1+biEByvd/uAn4NFWhmnmiLmdZms+UjVQ3uHAb3zYjIINTvCrK5ZztcLRb5PzyLzLBLbtE3miecpB0STWyoypLjkqZwbwhBNKPC3AJAaHAFm5Z8ABkZqg8yxA==
X-Forefront-Antispam-Report:
	CIP:84.19.233.75;CTRY:GB;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:edirelay1.ad.cirrus.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(36860700016)(61400799027)(23010399003)(82310400026)(376014)(16102099003)(18002099003)(22082099003)(10067099003)(261021121427099003)(261021123027099003)(261026121527099003)(261026140227099003)(261022105027099003)(261009223027099003)(261102123227099003)(261028144727099003)(6133799003)(56012099006)(11063799006)(3023799007);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	TOztHsMS/3wrqRsYx5ahV00nWm4lrxEEbpiBRrzfbUp9xpGAnBGFPzVqXc8Hz5WX1D05+kTvrbV9izv55L4O2HgXtzLtOE61XRHwwWaeX8veo5PnA+oAqOYISLzcnRQH8yZ06VOY+6Pzm87uWy7r2yXR/ounIpNM9YDi3VsMvH0rrdtQFbXKFYBuYejI2b0mdefiZoAR/SYd1AP4vY3o/lZ/HHuFtdhIUC9JKho4qJbW7QC/I36bd3KG27GoivIpb/EjKMTg7cbnfr0Vb9bKPgghrhctmWNTlGQI72hYdQq0u19Ip5/JyLKTKu7RvdY/Q596IXAN4w04u0ulncsIDgQ3eE+eUEgJJ84D94SFcv4pGbtJJwbh8Y7j4HJDu1oZxYVR7LbQBWAFjGSF8NPZoFXBBrEWTFWGamV2hHaSq9I2HGDyJ9ezwM5xCa4eGd3o
X-Exchange-RoutingPolicyChecked:
	eWUBYXZrSGHShA3HfmQ0Gx4rZfYL+r634R+2ENVyy2F68Yhlp60PVO22SQiEl5RA0m7Bsw5T2rPvhh0FbGYp30KrdiHsMN2sVvTfc2KyJo6mTyutww4RhF6PNKg4rzn1H1TdXz8iSELiBsk6iNKPpcJNLjEKTW5vTW12J5Q8+OkYUQf7QgV0lfsoxNvS3B0P786DRAZ0yMkw8bGHmSlXr31PpcSTqRyfxMBXipHPjI3eoOlEjcPSsvBaKKwDXZx/jcsnbPFa6pkAeK8Z/EdaYSiKR+yN2Bx16SalVNUBxNRUI+p1aioeW+8wjnWt8ebJSAUSdgMe1cGgDWgAihRzMA==
X-OriginatorOrg: opensource.cirrus.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 11:55:20.3147
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: d9f9be5c-d9d9-4d37-ceb5-08df59d920f9
X-MS-Exchange-CrossTenant-Id: bec09025-e5bc-40d1-a355-8e955c307de8
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=bec09025-e5bc-40d1-a355-8e955c307de8;Ip=[84.19.233.75];Helo=[edirelay1.ad.cirrus.com]
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TreatMessagesAsInternal-DS1PEPF0005344C.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SABPR19MB997476
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0NyBTYWx0ZWRfXwrlo5EK5z/Cf
 4KSYwvS4F5EIkfs8ws9RMI1E+DJ3D4e++G2zV2U16xrLPQkzx41mLW+Ao18+PbBgJ59tKPzfG4o
 9vM3SBCj4GqrXmZSAsF84iNnRO+eLDbMiCkugkB4qk1U9Z0m4VPx8I8hIW7nPWSafVxZ7hLaIEu
 dJXPmBmlKjyOx/gWfBuaijaVh2mB/BOi605gTlyK46/ujcsNXjZziscb+jFbW9QVOHxApopxB8J
 xtVBbeTOmH5BFULSBa7g0abi1N14UmZ9a7AuzjDP/jdWmTA+4jYR/gwNbbEMKljSL1WsYA/n1eC
 bqbcn8JNpowZmIC07NGtpZz2qzBZUuuAyR7ulwlH8YIldWGRzDGt7dxA3lxWdXYNyftQ96DmJrK
 JnPUg/IVRNLOB/xmBaDhWp24mHcpWalCAh+O/OA2Dr9FYvm4FQLROjTRNsUsxP7BWreYBZQ4GM+
 /7ziuTY9cXT46nKvI6Q==
X-Proofpoint-ORIG-GUID: O4ESqhRVU7S3IxOTvYmjaVcPe6udvmiW
X-Proofpoint-GUID: O4ESqhRVU7S3IxOTvYmjaVcPe6udvmiW
X-Authority-Analysis: v=2.4 cv=VsO2kO2n c=1 sm=1 tr=0 ts=6b1fda29 cx=c_pps
 a=oz2EmwyjMC44gvVfu4wkxw==:117 a=h1hSm8JtM9GN1ddwPAif2w==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=pUM-KoujPXoA:10 a=RWc_ulEos4gA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=iX4cTi3TZMoOKdANLEfx:22 a=Dj2-6B8FqX4mGL0U3gbX:22 a=w1d2syhTAAAA:8
 a=_Sr9OOXdLhKQv0sKQpYA:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0NyBTYWx0ZWRfX4QC3F7SyvIXk
 zxnQjekHdUxYYChYR4GIAk5onUmjwF2uRtfFY+EZhOppGKX9KFUB5Dxya8BeZ03LPp5SqOhIUUO
 +u+feNxYJWsop7zCR3gjjcFUS9SBf/0=
X-Proofpoint-Spam-Reason: safe

Rename the defines for DP1 and DP3 port number to use the name of their
SDCA terminal, instead of the fictional "SDW1". The DP1 DAI name and
stream name still use "SDW1" to avoid having to change machine drivers.

DP1 and DP3 are entirely separate in the hardware and have different
functions in a system. DP1 is the SDCA IT21 render path for speaker
playback. DP3 is the OT127 companion amp output path.

The original driver paired them as a virtual bidirectional DAI, copying
the style of typical codec driver DAIs, and invented the virtual "SDW1"
name to group them. "SDW1" does not represent anything in the silicon
design.

Commit fc7de4450478 ("ASoC: cs35l56: Rename the DP3 DAI to cs35l56-ot127")
renamed the DP3 DAI to its actual SDCA function but didn't rename the
defines to match.

Signed-off-by: Richard Fitzgerald <rf@opensource.cirrus.com>
---
 include/sound/cs35l56.h        | 4 ++--
 sound/soc/codecs/cs35l56-sdw.c | 8 ++++----
 sound/soc/codecs/cs35l56.c     | 4 ++--
 3 files changed, 8 insertions(+), 8 deletions(-)

diff --git a/include/sound/cs35l56.h b/include/sound/cs35l56.h
index 362dfa2761bc..dacf1ba965fb 100644
--- a/include/sound/cs35l56.h
+++ b/include/sound/cs35l56.h
@@ -313,8 +313,8 @@ struct snd_ctl_elem_value;
 #define CS35L56_CALIBRATION_POLL_US			(100 * USEC_PER_MSEC)
 #define CS35L56_CALIBRATION_TIMEOUT_US			(5 * USEC_PER_SEC)
 
-#define CS35L56_SDW1_PLAYBACK_PORT			1
-#define CS35L56_SDW1_CAPTURE_PORT			3
+#define CS35L56_IT21_PLAYBACK_PORT			1
+#define CS35L56_OT127_CAPTURE_PORT			3
 #define CS35L56_OT25_CAPTURE_PORT			4
 
 #define CS35L56_NUM_BULK_SUPPLIES			3
diff --git a/sound/soc/codecs/cs35l56-sdw.c b/sound/soc/codecs/cs35l56-sdw.c
index f53797f89479..bcc7a19ee876 100644
--- a/sound/soc/codecs/cs35l56-sdw.c
+++ b/sound/soc/codecs/cs35l56-sdw.c
@@ -273,21 +273,21 @@ static int cs35l56_sdw_read_prop(struct sdw_slave *peripheral)
 	if (!ports)
 		return -ENOMEM;
 
-	prop->source_ports = BIT(CS35L56_SDW1_CAPTURE_PORT) | BIT(CS35L56_OT25_CAPTURE_PORT);
-	prop->sink_ports = BIT(CS35L56_SDW1_PLAYBACK_PORT);
+	prop->source_ports = BIT(CS35L56_OT127_CAPTURE_PORT) | BIT(CS35L56_OT25_CAPTURE_PORT);
+	prop->sink_ports = BIT(CS35L56_IT21_PLAYBACK_PORT);
 	prop->paging_support = true;
 	prop->use_domain_irq = true;
 	prop->quirks = SDW_SLAVE_QUIRKS_INVALID_INITIAL_PARITY;
 	prop->scp_int1_mask = SDW_SCP_INT1_BUS_CLASH | SDW_SCP_INT1_PARITY | SDW_SCP_INT1_IMPL_DEF;
 
 	/* DP1 - playback */
-	ports[0].num = CS35L56_SDW1_PLAYBACK_PORT;
+	ports[0].num = CS35L56_IT21_PLAYBACK_PORT;
 	ports[0].type = SDW_DPN_FULL;
 	ports[0].ch_prep_timeout = 10;
 	prop->sink_dpn_prop = &ports[0];
 
 	/* DP3 - capture */
-	ports[1].num = CS35L56_SDW1_CAPTURE_PORT;
+	ports[1].num = CS35L56_OT127_CAPTURE_PORT;
 	ports[1].type = SDW_DPN_FULL;
 	ports[1].ch_prep_timeout = 10;
 
diff --git a/sound/soc/codecs/cs35l56.c b/sound/soc/codecs/cs35l56.c
index 3f4d5782e6b6..1cb7f745e82f 100644
--- a/sound/soc/codecs/cs35l56.c
+++ b/sound/soc/codecs/cs35l56.c
@@ -745,7 +745,7 @@ static struct snd_soc_dai_driver cs35l56_dai[] = {
 	{
 		.name = "cs35l56-sdw1",
 		.id = 1,
-		.base = CS35L56_SDW1_PLAYBACK_PORT,
+		.base = CS35L56_IT21_PLAYBACK_PORT,
 		.playback = {
 			.stream_name = "SDW1 Playback",
 			.channels_min = 1,
@@ -759,7 +759,7 @@ static struct snd_soc_dai_driver cs35l56_dai[] = {
 	{
 		.name = "cs35l56-ot127",
 		.id = 2,
-		.base = CS35L56_SDW1_CAPTURE_PORT,
+		.base = CS35L56_OT127_CAPTURE_PORT,
 		.capture = {
 			.stream_name = "OT127",
 			.channels_min = 1,
-- 
2.47.3

