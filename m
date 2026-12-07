Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.152.168
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796643451;
	b=DemXbY+WazJcf8e2uFXKhoKw68tPKSFKXKSP76Rjn5mZn7e8MP3gPjDbkEjv/jf+axfa
	 motaqKMFxGNpAZI/cmhgzFC69/Z54vkHQYMDv61TLOqi3uKDqBqfMUB29RhO45NHs6owd
	 HcsCqTsFC7H2n7oIZyWJerkKq+IWb4v5GWbA9D2r2zPmpKi1JgcK+M/EtduumPHNEP5K0
	 NlP7OfGrx1HGZmrVyHTtOgWdJeOOkjkCAJ2R4RWE52OI90rvzNgoH+dbUN/hlTk4Z5iVB
	 T4wvOlK7wTtU0Uy0nkGKTZ5Z1DoLIz5NPB0yPYT3/w4NmYDmX3y33LF4k8pL36J5sZg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796643451;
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
	bh=mAz6eQwQgMxIR6fIrgq8yZzrbX9JGuzc5mv8UWtpAEs=;
	b=IszQjbQScq3Jkq6uKSdCjRq2iL6wJulhcSBOT/HFcf1dqOn8tB0bdsbLrC38cBP19zYs
	 LkAjrx0jzknrNS2O61TyL+QKl3c5Y2GpDz9nJSEfF9LM77gXXJuI6dcSNu9dCgD/5G+ia
	 vUxnl0uscTt8tLkFkcVqblk+YJWqf3/j+mb6Yj0TUocVkTu4Y+3N88BmGChdhFQswJO21
	 +0ob2uZAB01QtAJrvOJCIoY7NrLI63lI7bSt+NdyR4Th9vz0VyPMo8kimdlHLwlRta2IJ
	 SvMx6dozBD6yQSH0VaNPKSjyQjHti/OiTEXlhDeoLXRwxWXaN7DEvY5WUfVXCYY4FMg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=opensource.cirrus.com;
	spf=pass smtp.mailfrom=opensource.cirrus.com;
	dkim=pass header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=k+yEDzTB;
	dkim=pass header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=mXotrQ9f;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.152.168
Received: from mx0b-001ae601.pphosted.com (mx0b-001ae601.pphosted.com [67.231.152.168])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B30B6606A31F;
	Mon,  7 Dec 2026 11:37:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B30B6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=k+yEDzTB;
	dkim=pass (1024-bit key, unprotected) header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=mXotrQ9f
Received: from pps.filterd (m0077474.ppops.net [127.0.0.1])
	by mx0b-001ae601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7BZRhT151077;
	Mon, 7 Dec 2026 05:37:17 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cirrus.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=PODMain02222019; bh=mAz6eQwQgMxIR6fIrg
	q8yZzrbX9JGuzc5mv8UWtpAEs=; b=k+yEDzTBrdwt1mVQ23yE5QnAsNAvFUWOii
	GWH3HAoURhQ5zU7uVw3Zy4joVcfWIopHX5kgE62BaJLkYaGIurNyQkInVb0NC6xU
	4d+r+P0fgEhR0Zv7jzoETDf9AaueRNXRTXwsGv3cDhJfpjeYOkgsEXno4ZVmM0GU
	D3XqNN6rNVimC60veXj7kjCjQJc2seejTI1SYQUtwoJ5fgeUDpM/j1GDzqpX+U5M
	wXBCSkEp7qiVQAYmrbcPNVj6MUL0SmkQA8AqqvtSc4LrfBldCMKDWyWhaey5vmdJ
	3b9NkKbrMHQTw/zvz34TbWxwJm+yo7NzD21y6If3gjosZYoJhz1A==
Received: from sn4pr0501cu005.outbound.protection.outlook.com (mail-southcentralusazon11021139.outbound.protection.outlook.com [40.93.194.139])
	by mx0b-001ae601.pphosted.com (PPS) with ESMTPS id 4jcfx1t5p4-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 05:37:16 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=tWbHYU7yhY513w8yXxbd/EkfhbZ87QH50CyG/Gc0mSP86j99Ve81Nj8tzZFH6X5ri2dncz3DE0p4e8l/NNWQHjq3Bi8FXx3H49eg9xA0LDk1fP9ffOZ16lRN9QCdRWECtsrj4VXXD8vvDffDz7hyGg3qGeAd16/Q46cqxmRpvJiAcZUqaqfY5+z+hSmcQu3y8bMLeKBBERPf/xDSS7JsSSJlST3bycjG3P8OEkhyyn2KFMK8IPE+lo+4C/B5KKgMUB8oy34uccsNfTC4K6lrPYvw2/x6SHj8OPwr8DzvSt2U/KzvANZlwMnJnZ3oxeTJPBm/9kel5lg0CnfbaXJvMg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=mAz6eQwQgMxIR6fIrgq8yZzrbX9JGuzc5mv8UWtpAEs=;
 b=zBMWtymeA1k7TLYeEmv1hsLXjttYNunTKqfkuR7+su2ojttqPWXBt56RX1Y4SKOvpxm8w2zPZV01k07H6WAVxFo1HId5Rz+qXoNJutWnEWZkxbPiG5LyveT6b0DSl8PjKdCqe8hfCg8sF2dYl36NlzR2Qzwuaqg33eAWZ2LjwlUmnGa74YYPWyyTz77H+5JFejMsH/uKFC7cSbAl2hBRc56lwhcSh8IhAa3KZCZfyE3rct5szR5kD2+Neoo833pXS1V9PIbo3FvvojbaT4ACBOhWo1ZY4K3bCEzo+rwbss2jMzjEGNNErPGUtOVilvpprwuLQNrt6bIMtJpuMXFrXw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=softfail (sender ip
 is 84.19.233.75) smtp.rcpttodomain=cirrus.com
 smtp.mailfrom=opensource.cirrus.com; dmarc=fail (p=reject sp=reject pct=100)
 action=oreject header.from=opensource.cirrus.com; dkim=none (message not
 signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=cirrus4.onmicrosoft.com; s=selector2-cirrus4-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=mAz6eQwQgMxIR6fIrgq8yZzrbX9JGuzc5mv8UWtpAEs=;
 b=mXotrQ9fBfyhPKXYoIKExbOLBRKQ2yXJHDVCQ9W6dPsqxEoR/9RkqoWBirRdOuMGaEZGlgh1wio5qeFkzR7F1n4MUrd8Lpq1UexB4SpcK3qKeGvciZKr8IiK+sRjjpD5IUrRyzijNoz4eU+VMDNpc4fS7I0wA/oBCkQI/ugrk8I=
Received: from CH2PR11CA0023.namprd11.prod.outlook.com (2603:10b6:610:54::33)
 by DS4PR19MB896947.namprd19.prod.outlook.com (2603:10b6:8:509::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 11:37:11 +0000
Received: from DS2PEPF00007107.namprd05.prod.outlook.com
 (2603:10b6:610:54:cafe::f) by CH2PR11CA0023.outlook.office365.com
 (2603:10b6:610:54::33) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Mon, 7
 Dec 2026 11:37:11 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=softfail (sender
 IP is 84.19.233.75) smtp.mailfrom=opensource.cirrus.com; dkim=none (message
 not signed) header.d=none;dmarc=fail action=oreject
 header.from=opensource.cirrus.com;
Received-SPF: SoftFail (protection.outlook.com: domain of transitioning
 opensource.cirrus.com discourages use of 84.19.233.75 as permitted sender)
Received: from edirelay1.ad.cirrus.com (84.19.233.75) by
 DS2PEPF00007107.mail.protection.outlook.com (10.167.23.70) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6
 via Frontend Transport; Mon, 7 Dec 2026 11:37:10 +0000
Received: from ediswmail9.ad.cirrus.com (ediswmail9.ad.cirrus.com [198.61.86.93])
	by edirelay1.ad.cirrus.com (Postfix) with ESMTPS id DC043406540;
	Mon,  7 Dec 2026 11:37:09 +0000 (UTC)
Received: from opensource.cirrus.com (ediswmail9.ad.cirrus.com [198.61.86.93])
	by ediswmail9.ad.cirrus.com (Postfix) with ESMTPSA id B93BA82255C;
	Mon,  7 Dec 2026 11:37:09 +0000 (UTC)
Date: Mon, 7 Dec 2026 11:37:08 +0000
From: Charles Keepax <ckeepax@opensource.cirrus.com>
To: Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>
Cc: Gopi Chandra Sekhar Reddy Kanala <gopi.kanala@oss.qualcomm.com>,
        Maciej Strozek <mstrozek@opensource.cirrus.com>,
        Bard Liao <yung-chuan.liao@linux.intel.com>,
        Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Srinivas Kandagatla <srini@kernel.org>, linux-sound@vger.kernel.org,
        patches@opensource.cirrus.com, linux-arm-msm@vger.kernel.org
Subject: Re: [PATCH 1/2] ASoC: SDCA: add jack ops hooks
Message-ID: <axaaZCaM9Fsj8YSB@opensource.cirrus.com>
References: <20261205-b4-sdca-wcd9378-jack-v1-0-60ec9bff39ea@oss.qualcomm.com>
 <20261205-b4-sdca-wcd9378-jack-v1-1-60ec9bff39ea@oss.qualcomm.com>
 <7bf65f1d-be4e-49da-b90b-ad9896900642@linux.dev>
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
In-Reply-To: <7bf65f1d-be4e-49da-b90b-ad9896900642@linux.dev>
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS2PEPF00007107:EE_|DS4PR19MB896947:EE_
X-MS-Office365-Filtering-Correlation-Id: d0aea674-e835-4c24-913e-08df54566ec0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|36860700016|7416014|376014|61400799027|23010399003|11063799006|4143699003|6133799003|18002099003|22082099003|16102099003|10067099003|56012099006|261026121527099003|261021121427099003|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	U39HvrjYYtpYCDQjJaR0hor0TSGlXzyH3vH37U6hD86xkBRoybCJFcyRejhR0bs4hm0U/B6KpkBcQB+jJEMpi6nRko1pivA7ouH8g1ykKExhBDxcOB424jWks5w+HtxIZNQpDAxv04mbQ84oOTHOc0e5EZzPB+Aeg/aKi0NTTMzX7Jmay+cZDzVRPjIS0idwLnysFDA9VMOuJVklgkvM7t4cPjR2PXuWfpIfnuyW9KzWl/8l4AxEZHVrhqZCwrEu3J6awUcosMePrJ2Wu3jZyx8DfPoE/WhWLazJXFr6gL8E+1RKhPQv954UlPs4NZwdWXCBQPgrAY7tOC7jPe7TgI6Ocldg+wtQRZ+YCKj8TO5nbthbNwbp4fC9Pl2oQdlXQ7rRPiiAfb/zocpNwBnHF97U6Tdn7SR3wF2+sJ5aQmZKAv6TPHS3GfIhCYy75TpVoaH+OZWxX8AS2GaHpzplS1WKAy4AulveJO9CCUCBbVrMIriZw7IjmOUJ2NhfygFG8279xLMqiGNppUhaBQrVIt8XhiN4x0IKi7LfpZmVnMIetfIYBYaFk55JGXrcJe3G2g8Ad8x/+I3SERggB9ueAMXoZTwL5Cq4EJAlQcmz+IrzIx2i99EPdLyjPCTFjFzhKkGjSluyJMj2LZ/kFdyUgWJDeULJXHqeNC1FjFmohqHJaGkgVh/IcSvUCYrI1vCnAhl//elaloYZudBgRV5GDQ==
X-Forefront-Antispam-Report:
	CIP:84.19.233.75;CTRY:GB;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:edirelay1.ad.cirrus.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(36860700016)(7416014)(376014)(61400799027)(23010399003)(11063799006)(4143699003)(6133799003)(18002099003)(22082099003)(16102099003)(10067099003)(56012099006)(261026121527099003)(261021121427099003)(261102123227099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	TD8OAfrlHxetiEGAWYpdiFw1OybRLW2TVzIcsi9SuXWIemCTo04AIDDupmuO4COplLzGHeC7HRDB5OSo3S9X2FF+1KR2V/Ldj+SiSY46QtAp/FvFkRmDNn43Vl1Bhi3CREId5wZzXxk30ObW/8NUyX2g550+T2fD0XSqeKknRvh3F6JTHC7H0RonOkjzcGNGE7lALvGKD0yOdPaZ7RIa8Vt5YooQcN51ANlkbEfqDmMabuWKCRnvZGSaeOor/L5k0QZhXgUxKQ7j8L5LDsGlQ/nzVvqr1RTUW5krJefDt+iE/xX6XXbHojrFeZIZKEsTchmpnzfr91u1wTGBi/Yie7miwOEMvAQFGnqG8J3pDVbx6kOVBk0Mi8oB7gmE48hbKcmYR66TBiwovyYKzzOZvlnVzJ2PaZaphl18OimRZtGBFwcclZLmk3yXiIV4PvBi
X-Exchange-RoutingPolicyChecked:
	FvHozk1+ydkCJud17QfgJmdCkpg+YTfCyJO1Jqo96R2WAA1btQs0qW+dUkxZVkXZscH5BJBLqd7YRSdm7rnZN8JRU92c3yWwTL0vjHCqD0eKf0tSdMv5LBX6O4rlHWiKLZson6GxYFVVohLcroMks7dU3Kcjq9nhPpvV2CdzEvL4P3QS3dHe1vQjpa9ySanvJIt5UCmc6An49x1ByoVAdEIPzborss0ev4r4R98zp+qTMy6r56ahdaHK8OUrNfXUfrgEHPpWRNy5p56czjxKQdW4k0sVvhzKyuBcTTFjYVJqHoBLiOypqXx9++QS7CojRzFAC+XX7ACGLn2C2u0tGw==
X-OriginatorOrg: opensource.cirrus.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 11:37:10.9507
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: d0aea674-e835-4c24-913e-08df54566ec0
X-MS-Exchange-CrossTenant-Id: bec09025-e5bc-40d1-a355-8e955c307de8
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=bec09025-e5bc-40d1-a355-8e955c307de8;Ip=[84.19.233.75];Helo=[edirelay1.ad.cirrus.com]
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TreatMessagesAsInternal-DS2PEPF00007107.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS4PR19MB896947
X-Proofpoint-GUID: yBGR3E2Xkhw_EuuNRD_0O09nAje7LafZ
X-Proofpoint-ORIG-GUID: yBGR3E2Xkhw_EuuNRD_0O09nAje7LafZ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzNSBTYWx0ZWRfXwJ6cNRtQfBNC
 /pC3/NMCaJeEeUSrZAjOYLkjCxacRQ140/Piv7uM0qig2aObzDado0sDkuEe8bu1u/PLF0yFnyp
 93PAMUUMTxc5+DoKUhg1Q8v4Qa1a3yk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzNSBTYWx0ZWRfX85fRmuTC4OL5
 jOX7uPbYxAATndTnjMY8r7IHRUoIZbehZzVCX8dMnURmmyMHrHnGh1wlqZvxlsJadUrP6bpvkfn
 +YN0YPZRCTOn2NnybAFGwcXAQxF+IotzPCEutxjGWttwvfPw5TSxCZ7jlQqTeqLHJKPASkEz6RB
 A5SbSh4X/pWwYRrCqUmakK2F7GAr7Bl0u2FJrl4h7DGFVKFgi2N1KO1YU1n/FubWb8o5UmIMbSG
 NB+vvNgEk8Acp7peXaOIxkoQ6mmpCAO1D0BJBuRDqf8+V9jnoWBdriKH2y0OIfEEYBFo99ppC1r
 WJ6Riqp3yFNQXsY8T4mZ/KHc/4GLh0sxBR6XyQr06DjBCjMQ2Nip+0U/nVN8tLSZU24vQmfcYyM
 rSum+nRj88JUEuf6c+Oqia8kjmsUK3RXsRTJ/s1Bp0N6vaHBMKMskzd/i40imzTdcWHH7cb8qJy
 nK0pSGJ9xsStdjrxFzw==
X-Authority-Analysis: v=2.4 cv=CeCdd7rl c=1 sm=1 tr=0 ts=6b169a6c cx=c_pps
 a=pIYMM0/gwuUbaZnCr0OhEQ==:117 a=h1hSm8JtM9GN1ddwPAif2w==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10 a=RWc_ulEos4gA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=iX4cTi3TZMoOKdANLEfx:22 a=KfkQE9S9VqCBgivYGm0O:22
 a=YD2Az-Eu_G2xr3Pgh9gA:9 a=CjuIK1q_8ugA:10
X-Proofpoint-Spam-Reason: safe

On Mon, Dec 07, 2026 at 11:08:58AM +0100, Pierre-Louis Bossart wrote:
> On 12/5/26 16:59, Gopi Chandra Sekhar Reddy Kanala wrote:
> > sdca_jack_process() runs at Function level and has no typed route to
> > the device-level sdca_class_drv. drvdata on the SoundWire device
> > belongs to the codec driver, which embeds sdca_class_drv in its own
> > larger private struct, so reading drvdata back as an sdca_class_drv
> > only works while that member happens to sit first. Add a core
> > back-pointer to sdca_interrupt_info, and an info back-pointer on each
> > sdca_interrupt, so Function-level handlers can reach the owning
> > device's ops without touching drvdata at all.
> 
> I thought the regmap was already global and accessible by all functions?
> same for interrupts.

No, we eventually settled on a split regmap architecture. One for
each function, and a top level device regmap.

> Do we really need this blurring of layers with back pointers?

Yeah agree we really want to avoid bluring the layers. Especially
pointing back to the class driver stuff from the more generic
library stuff.

Thanks,
Charles
