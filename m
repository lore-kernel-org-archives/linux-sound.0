Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.152.168
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796821279;
	b=xinMaZq/q54NfebgGuKbEPlvb6Etx5TgNUxstbHcuBumpRrXwAl+kh6S70px2ittkjKG
	 g7wvyGJQQMjR8rsz/xu4WkBXVVhHhayGoJdCn+L4Cljetj8d7dLevUih5yPRjT/r8WvOR
	 cnXDOkZV9OBjitHoF2M9WLUTDvOk1TwlKFFugLu4KDGfDBFwxWzCJ3i3q2hYD/zF4yy9E
	 uKqK/GBbx0FedEuPHxOs7JyQ/rvUjCn7Lg3Wg4Kdtyx49/5knrslonvFCntV3XB5mhN5I
	 +JMqEBPXDI0w8FA1VbtBWaNBoqXzNkx+Jt9vvbGXyOdD4EtTWvNyiHF+fEkuRJuKEfg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796821279;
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
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Reason;
	bh=vUHv0FVxLaEWgBm1ElywCPJNJGl8pHeg4hd9V1nyMsA=;
	b=BalTisDa12rzCJoScpbUfaGW0Ja3Hhy+2zqK7QHJx9VQ+sTwp1nCt6it+7YoPIIGR9XF
	 Oj/0P4cS2b4+4x4GD6wICdDmyhYRKiigEaAggHA2aIDX1X+sChFekFjntyKnjqhfcCEYL
	 07A8WXIg9pA19Ugj6OX4MeMPmFZ3HXSFn1cYq7hYqQJu8NxGC4EDa6Tor9ajNEacIEEsM
	 RzN0UpsUk3NLHs28CGJ6/2za7Ca+GCqytskK1a6GsN/ndCbHGajve4f9gpOE3TrURzBBf
	 U21ytAmDh8qfmgjGHPIGG5rePcltBWTEW/Z0lbjEKF4GFwN7FTiSUl0LVH45fAUkvGw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=opensource.cirrus.com;
	spf=pass smtp.mailfrom=opensource.cirrus.com;
	dkim=pass header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=QGONGVBy;
	dkim=pass header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b="qtD/Lh23";
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.152.168
Received: from mx0b-001ae601.pphosted.com (mx0b-001ae601.pphosted.com [67.231.152.168])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF96C606A31D;
	Wed,  9 Dec 2026 13:01:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF96C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=QGONGVBy;
	dkim=pass (1024-bit key, unprotected) header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=qtD/Lh23
Received: from pps.filterd (m0077474.ppops.net [127.0.0.1])
	by mx0b-001ae601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9BvZjk947770;
	Wed, 9 Dec 2026 07:00:46 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cirrus.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=PODMain02222019; bh=vUHv0FVxLaEWgBm1El
	ywCPJNJGl8pHeg4hd9V1nyMsA=; b=QGONGVByNOHQLT7h+rzaIY2maYfYQPVBzb
	yl2DPGzHydpSupU8rPNoa0kmY1JBk71V8IusG8i9DoBCgvpr6hGztjLNLoaaljkT
	m1g294r05Kt5P5BdMGgnaRUcXHzT9wBWtzojcyrz4L1XJIaA76XcN28AU0II9jqQ
	gUPHG5WsfVGftzRbKLwdIfIIxLIds/T0dfMPpy6u6PEMT9NzXhOROrFb77WzLTC7
	qdBH3utPcuBbk7fhldfvbeL6n/+idecHN3kVaLQzgwxW85qRntPWF1uPkujB5+Ul
	O7NJN7XUmLeeqTIXi4nTo+9jCFObQXzPalYqJ52rdCMvStT7tOxQ==
Received: from ph7pr06cu001.outbound.protection.outlook.com (mail-westus3azon11020076.outbound.protection.outlook.com [52.101.201.76])
	by mx0b-001ae601.pphosted.com (PPS) with ESMTPS id 4jcfx1x5h9-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 09 Dec 2026 07:00:45 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NjSh2wOslLLjNzYhlvdyHemjXTvPAl8gYe1XBOiU7rgshgD+1vOzNmT+SFZJOYK2HNl+oQorh9JbOKPklHeFB6lhogmX3Uk+sbwmXj1jfoKaTaVI4JgJKTIuTNhO45fDmk6xnpxId7iEMi9IyWv7emgAQdvDsA+zB+MeqCYbAdpzRlmX3+LmNyJIXGK9WX6++2aRvGNE/JuHATQObjAGLZ4M+YBaYFi0bnJolFy4lqSU5q8KKcDuNyQzosx3m2lWTAbwpuxFmWhPoeNojHBbmMwq3iGXkvs+Hw09PkMgFGsGScPQvUALojRgb/mr9jS3HtbkaZOgvxnf1lYCC/l+IA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=vUHv0FVxLaEWgBm1ElywCPJNJGl8pHeg4hd9V1nyMsA=;
 b=VvRiHEiCAYE7s5jKltJtTAiaGHcNVWa5FtIq0cEcOre5XYk3MqNEEscZZlGkKszJKPzRy929bPsUGXybK0fUOIvRHySkAjWks/dUdqVrys+HFpL2AtzIzNT6Lh3+In+vYFaiZqUlzTAT9tXIL8XFmhUpOpqHZTAFhPCCrz5UF0ySzTNdDniLu2F1A4at9H/G/ngmu6Tr/hgNXh57TTUzrTJI+wVK1qO40xqqKBbnowj9DAhpLDDLPJDCiT/B9U6a6BHug/xfFZOC8nJfBpSABX4RTJ2QjfEAMfqEJVpN+XZzG3QW1d5N/q4mXKMfOyOGYiHvYZ3Vk7O/h/aVsZHWvg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=softfail (sender ip
 is 84.19.233.75) smtp.rcpttodomain=cirrus.com
 smtp.mailfrom=opensource.cirrus.com; dmarc=fail (p=reject sp=reject pct=100)
 action=oreject header.from=opensource.cirrus.com; dkim=none (message not
 signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=cirrus4.onmicrosoft.com; s=selector2-cirrus4-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=vUHv0FVxLaEWgBm1ElywCPJNJGl8pHeg4hd9V1nyMsA=;
 b=qtD/Lh23Y8DKOMsyzU2he8FlhdgPMAaKUvYwdQqY+fyRwQqxT5GoaPOLNRKuUnhvEYkzCGV4SDNJsC8XOKEIEJP5EAiPLuODM2e31Fhrj/6gIs8DWMAnhpb+dffGB7e+j0LBqVy+nCkFA2+ObOw3ol68UnmunKdmKG0wSFCHxpU=
Received: from CH2PR08CA0010.namprd08.prod.outlook.com (2603:10b6:610:5a::20)
 by SJ2PR19MB8203.namprd19.prod.outlook.com (2603:10b6:a03:557::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 9 Dec 2026
 13:00:43 +0000
Received: from BN7PEPF000000A6.namprd05.prod.outlook.com
 (2603:10b6:610:5a:cafe::60) by CH2PR08CA0010.outlook.office365.com
 (2603:10b6:610:5a::20) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Wed, 9
 Dec 2026 13:00:42 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=softfail (sender
 IP is 84.19.233.75) smtp.mailfrom=opensource.cirrus.com; dkim=none (message
 not signed) header.d=none;dmarc=fail action=oreject
 header.from=opensource.cirrus.com;
Received-SPF: SoftFail (protection.outlook.com: domain of transitioning
 opensource.cirrus.com discourages use of 84.19.233.75 as permitted sender)
Received: from edirelay1.ad.cirrus.com (84.19.233.75) by
 BN7PEPF000000A6.mail.protection.outlook.com (10.167.245.230) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6
 via Frontend Transport; Wed, 9 Dec 2026 13:00:41 +0000
Received: from ediswmail9.ad.cirrus.com (ediswmail9.ad.cirrus.com [198.61.86.93])
	by edirelay1.ad.cirrus.com (Postfix) with ESMTPS id AC519406543;
	Wed,  9 Dec 2026 13:00:39 +0000 (UTC)
Received: from opensource.cirrus.com (ediswmail9.ad.cirrus.com [198.61.86.93])
	by ediswmail9.ad.cirrus.com (Postfix) with ESMTPSA id 9313A820273;
	Wed,  9 Dec 2026 13:00:39 +0000 (UTC)
Date: Wed, 9 Dec 2026 13:00:38 +0000
From: Charles Keepax <ckeepax@opensource.cirrus.com>
To: shyckless@gmail.com
Cc: broonie@kernel.org, hansg@kernel.org, lgirdwood@gmail.com,
        linux-kernel@vger.kernel.org, perex@perex.cz,
        patches@opensource.cirrus.com, linux-sound@vger.kernel.org,
        peter.ujfalusi@linux.intel.com, tiwai@suse.com,
        kai.vehmanen@linux.intel.com, yung-chuan.liao@linux.intel.com,
        pierre-louis.bossart@linux.dev, cezary.rojewski@intel.com
Subject: Re: [PATCH v4 1/5] ASoC: arizona-jack: Finish HPDET and reset state
 when disabling jack detection
Message-ID: <axlQ9uOXsRD11vhV@opensource.cirrus.com>
References: <20261209-arizona-jack-remove-v4-0-a4873503303d@gmail.com>
 <20261209-arizona-jack-remove-v4-1-a4873503303d@gmail.com>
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
In-Reply-To: <20261209-arizona-jack-remove-v4-1-a4873503303d@gmail.com>
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN7PEPF000000A6:EE_|SJ2PR19MB8203:EE_
X-MS-Office365-Filtering-Correlation-Id: 4974d93d-9be8-4f1a-5aa2-08df55f46de8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|36860700016|61400799027|376014|7416014|82310400026|18002099003|22082099003|16102099003|10067099003|261102123227099003|261026140227099003|261022075727099003|261026121527099003|261022105027099003|261009223027099003|261021121427099003|261028144727099003|11063799006|4143699003|56012099006|6133799003;
X-Microsoft-Antispam-Message-Info:
	rA4tuOJ9hGRlBSUjoFdW9kydPNTFzD8ZS6KYIe8+ffncp2BwPKFQzficMV46YBxWHEw1YNGpuTnQKdrhN93Zc4Dk5SHn4BvubKoJzbj1ftWnFIcHALLQrV3qzOl+CGkEwEN3sjTn3SDsDGzz0bj5x2yZleMSmFrLaKLQGL+bx2I1AX5OOHzGulgI3LfMYj9whJXAeR40kTroubjJezGpqaNsm6YT5H7aAkkxoyHqxGvAEDP1KlfcM5qChoVJ3m/nfE2s44i/ySb3U9a7KVG2kjHFJ4dV65N1s0UKq0wxCvwyz/KZUi+LIr+w0whtrN+TG1sYM6RGXH8cofSrKk45qDdDGC2V/j5dt6NPOdB1Lnj6c18NW6/XBmpeJPSE6EmrL30AO3AYGIwKBln9ajBrIdp7LfAfZZHIp9mM4dKAFuU1+XW9HMqLj7tmiFX2Eiudl+Kepm0AjXQoux6rUfkhC5NUucYQsyN72Pc7hKX3d4ff7qaUWWy0MgOCgRndciFDUrvXOBT9HqqouEpK/4GG9YCy8mYewJQ+4jtsWmdsagrv1gujMlxsm8KekY0dbB7loP8/tKiLaMQ8Y9PocICp2iBu1crbb/7tJGvcdxWYYK8ruUiq5wSHvTB+3qeXwjBOMRjoB2WXeYRQ13grxWSLLwSmEZD987MhNPaHDojWQ4v5oFsBQ8TFbJw37YSpy0+bInwhhSLbn4pWa2l3bXuLRQ==
X-Forefront-Antispam-Report:
	CIP:84.19.233.75;CTRY:GB;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:edirelay1.ad.cirrus.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(23010399003)(36860700016)(61400799027)(376014)(7416014)(82310400026)(18002099003)(22082099003)(16102099003)(10067099003)(261102123227099003)(261026140227099003)(261022075727099003)(261026121527099003)(261022105027099003)(261009223027099003)(261021121427099003)(261028144727099003)(11063799006)(4143699003)(56012099006)(6133799003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	pZhl2ofPu5XUvhsR5kX9YZFpqJi+gBOfw5rXvRThxCancCxggcC6nkn9qjqhPJxZRWV+7zuFjuq5WAn1rYigmcubPJ+7YRdBjTL7M5OIVinPGhSl2x19mN6CIE2QdNpS9+4GVmfuFgQypKGfxs7CZBT1DbUFu5rw2GW1iN2TI6wFvXVV98nrBgrFMLIkPZYBrwWlLo/xwMFX2oR1hbAAaYlBVpVTcZt+THQCZeCsCaBuHyLISHoE4LAvm+8oVN/ztyaorK6MnKJC6VuYxX45qcaiY2uxyf1FfUXlKmh+v7Tv7gBrfIPEMCi+nyN2wBWl56HCXVajGXemFJAGeXvUlbtIgTa5m5w3yCRNqOIXALPmr/hUBWGcwS8oqQ6SlI0/Fx4+7DSGEBr7+x0qu+fGmyLiFPJ6dFAJ1zG4nNjAxqLPWhtEwAyZrlPCEOfzyXdV
X-Exchange-RoutingPolicyChecked:
	AMzYIZ8wgfL0V1WKRqAkMyFXC3Ox4RF75O4QC7JqSXj+xDWUg8iqLIZIl7f+kMta6HrtOpao2v3/twYCsodPGxZr6rKeIFm1Ht043XS/1aXPRZHuhqu0kGbBtyXyMrNd73U0ju9MkxQ6+gw/92qoMsRtv9CruulLxcMDPyM6+yVbKb8RcZOiAqSFyXQKjHebpmLvY5ROdV9Dc6CSB0aHAlHdQDiHa4M5EsZl2AmwKlKnuyjEQnWVBXxcmFia8aZqdkV2PhMI4UFbyx12bKyVrhyyFRJ8G6hImz6TT+ZaoB+uqc60cpJJ7BH7CJFBbh2kceEwWPBmCh17oaoxpRLw3Q==
X-OriginatorOrg: opensource.cirrus.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 13:00:41.1941
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 4974d93d-9be8-4f1a-5aa2-08df55f46de8
X-MS-Exchange-CrossTenant-Id: bec09025-e5bc-40d1-a355-8e955c307de8
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=bec09025-e5bc-40d1-a355-8e955c307de8;Ip=[84.19.233.75];Helo=[edirelay1.ad.cirrus.com]
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TreatMessagesAsInternal-BN7PEPF000000A6.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR19MB8203
X-Proofpoint-GUID: dPbmGtCcmFtSLSivQsWzFDXJEQev30md
X-Proofpoint-ORIG-GUID: dPbmGtCcmFtSLSivQsWzFDXJEQev30md
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA0OCBTYWx0ZWRfX38mDlyKILKLk
 XJKjIstAwM0/TCaAb+ygifpVPNcxgbzsmxu0b4N2evpzTtlxzt87/8S74jNaSWrb7w4tlixmyk4
 /LSatYlUXfyhlAGhRYYyO+vYdp771Ho=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA0OCBTYWx0ZWRfXwp5eloE3P3au
 9VJZMwK/KtRG0askb/9lSPlgst3MQZuSgViUG38PbiIdPqJkiOVbd1Ufwmd5uzK597iMUqTpO3i
 C1z8bkS3x4m/zdsMUArth3Cb2wu/yMynPzKlTQ51YheYymHEf4vXMRyQekGs3momJsoYoZlO+xh
 mE5bCHqcvYmonLqkgjzR89luQPXOQ68RAIsyMkbd4N4NT4qFL9rrFBK44RyvM2Qn3VITQEkTsSt
 dJfjucOe91MMYtkKg8c3UZM5No+k/ciX4g9Wi/s3THWDkmmaKz+f84Gwz6ecOehcgcllIHnNnaj
 Pp6Awp9+ciGVtSNCz2kJvqJU/9d+eDnfkgE//koZDOka7e6iEcdGeaf9dhxG/5UUqPwCd7eP1Te
 Kat49a6ZdM7KAhUHXWEciVyDHyoF3+vHaEmroWALxIHV5HQqKrL1/BYa9zbj8085Z14N+wGATSh
 7XkGQgqCx1cDmcTfFFg==
X-Authority-Analysis: v=2.4 cv=CeCdd7rl c=1 sm=1 tr=0 ts=6b1950fd cx=c_pps
 a=wcWRxBclbL8OLrndhT266g==:117 a=h1hSm8JtM9GN1ddwPAif2w==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=RWc_ulEos4gA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=iX4cTi3TZMoOKdANLEfx:22 a=KfkQE9S9VqCBgivYGm0O:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=w1d2syhTAAAA:8 a=owd_n5tEfcY0H3cGAUEA:9
 a=CjuIK1q_8ugA:10
X-Proofpoint-Spam-Reason: safe

On Wed, Dec 09, 2026 at 12:36:31PM +0000, Suyuan Wang via B4 Relay wrote:
> From: Suyuan Wang <stevewong@hust.edu.cn>
> 
> arizona_jack_disable_jack_detect() frees the jack interrupts and cancels
> the detection works, but leaves two things behind.
> 
> If a headphone measurement is running, arizona_hpdet_irq() would end it:
> it clears the HP clamp and drops the runtime PM reference taken by
> arizona_identify_headphone(). With the HPDET interrupt freed, neither
> happens, so the clamp stays set and the PM reference is leaked.
> 
> The detection state is also kept. If jack detection is enabled again,
> for example when the card is bound again, last_jackdet still holds the
> old jack state, so arizona_jackdet() suppresses the first event as a
> duplicate and an inserted jack is not reported. hpdet_done is still set,
> so headphone detection is skipped.
> 
> Free the HPDET interrupt last, after the other interrupts are freed and
> the works are cancelled, so that no new measurement can start. Then wait
> for a running measurement and undo its setup, as the jack removal path
> in arizona_jackdet() also waits for it. The measurement completes while
> the interrupt is masked, so also clear the HPDET status bit, otherwise
> it can fire as soon as the interrupt is requested again. Finally reset the
> detection state to what arizona_jack_codec_dev_probe() sets up.
> 
> Fixes: ffcc84b9e814 ("ASoC: arizona-jack: convert into a helper library for codec drivers")
> Cc: stable@vger.kernel.org
> Reviewed-by: Hans de Goede <johannes.goede@oss.qualcomm.com>
> Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
> Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
> Signed-off-by: Suyuan Wang <stevewong@hust.edu.cn>
> ---

Reviewed-by: Charles Keepax <ckeepax@opensource.cirrus.com>

Thanks,
Charles
