Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.152.168
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796737208;
	b=K+lubPG0zoCRZp/PrPn121bN7qzzseoo/kJMh2nGtd7f41/y3ZhEzSXcRGlAvz6KUqbZ
	 cD37/oMDdaeacHc+xqfLi181BAONGICZ3Pb99TrkKm+dAgRXDFSaPFjFrtTH4YZDNcYVL
	 d91na3wg1n7CDvutWRkfvB6ZV0Tr2z2s/xypET6nNt/k0Yucs/IqEJeUKsBWWHWGd5OwB
	 J6mcX7tYtkot5TUGNtGpqAEOqkCqZTlBhJNzIS8/zTQuPtGgihN8Gs1XaqmIwpgtT3SP1
	 jcCtV7qf80jDWzlzz3QHlBlP794Zqh1tZYVlHMQXfhX6aE0uB4xkFPUIVk4dbgiHtQA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796737208;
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
	bh=7o09y6VGTDOF5u1/xW2eWqeofXMf9uiBRFPP4k9K6Iw=;
	b=pvLWMtWBKZkzhw/r7BV4r3wzcqwjn7PQ6KFVqW10jTCrlZDtFraEb/wxciM+jMy/cGR/
	 4f5ig23PFfUvnsl/CYgpasnuOTBX7/pi5v/TWWFX9nMmUM5r6uwbH7+FTgMrpNB2NvPze
	 ZJq0xZ7GCUbxCj+P4CtK1RhZinP7hVJkFllOAsisv139uFC/4hCI5/8GyDrIvapjTP/b7
	 xYnXGm2s/nnVSBbG942ME7IAxtmy+8lHFLCfw/SZ7Gb0IGUPrel5JQqJvxuxKn+mJSR8U
	 tDMSN3Q+ipy6C55gyPxhE+TOtegyMR1ZaJdSUGBfyXJ/yaN92nvOFNQBVS29NjITlnA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=opensource.cirrus.com;
	spf=pass smtp.mailfrom=opensource.cirrus.com;
	dkim=pass header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b="PBAeC/uY";
	dkim=pass header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=VPe8Gz9x;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.152.168
Received: from mx0b-001ae601.pphosted.com (mx0b-001ae601.pphosted.com [67.231.152.168])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBE6D606A31D;
	Tue,  8 Dec 2026 13:40:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CBE6D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=PBAeC/uY;
	dkim=pass (1024-bit key, unprotected) header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=VPe8Gz9x
Received: from pps.filterd (m0077474.ppops.net [127.0.0.1])
	by mx0b-001ae601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8CFcIT2693942;
	Tue, 8 Dec 2026 07:39:54 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cirrus.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=PODMain02222019; bh=7o09y6VGTDOF5u1/xW
	2eWqeofXMf9uiBRFPP4k9K6Iw=; b=PBAeC/uYEj6PbJ/ZeNd8dBbMFu7i8fshnL
	9rDtZN+UQQD4gF/KtLBjprwcPslhaCXXK6xDxGPpjzVlEadD/Hdjt8rqRgikaDwM
	AQtwoMZ9CGp7wNsdH9KK6mC0Uvplh16LVOHJHw+3snSpcywAJTOZOgHnVNg62FsF
	WD81a/s/ykcHxNjf+vpcFU8e+BU8kAnuK7Ef4dUotXhmmj/s3rp6s75pcs7x6HG5
	JjkOSl5xgM/t/uLKuUZ4TEM19vPsMl9w7GZOtB6ABtXfC/1lFs0ICFvRQuIXk1VQ
	JQAyuD+S80f7JMPCYSbNeTzCHkTIa2LrlBUqqbSu8EVFMNKVMwBQ==
Received: from mw6pr02cu001.outbound.protection.outlook.com (mail-westus2azon11022083.outbound.protection.outlook.com [52.101.48.83])
	by mx0b-001ae601.pphosted.com (PPS) with ESMTPS id 4jcfx1vcx0-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 07:39:54 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=k0IsI3FJppd2SaCws51/v7W6kuB8kp9yx3Is9QWeSM7Tq2FyfQ6FUwAFZZZKj6GJbRylWPINeVV17a+POofm2YPyQkF1iSfXf4ZAWjUStaC2jZkz20cQNMb5cQVKzR6FS/Bx2iS6DUwfyg9jMkC+BJpqoY4huuQkJkyhSkOQgK+r7hJckIW0Vf6cFkkOLEnyaovYmu6xWJVmh+XC61LVK9rLbUg1uQ8eulsD8k1DOypxY5fqzunO3TpY5Db25qMu3KVzgGk8YT+68vOcLG9fujZAumnEgBO8HZMIGrqursivrLxrUNGqpJbtnm5uzHoEat60IEwALxwZ4l72IWJmxQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7o09y6VGTDOF5u1/xW2eWqeofXMf9uiBRFPP4k9K6Iw=;
 b=ciErvM3LAgKq1hVuFQlQSERXrPWpoDYzEJ5hHmPI8bMCpIGKkcHB6OjzGF84BUdIp9TfxzbTKiF2uowGWiDC3JwexP/Xwpy2DYasZW4aNhb0CUlrCb2rfS4s9sOWt822xOioDeBLntSq+dp1b4w4iCBP0YGuZ6u2t/19NQ4L0dHAbRQlPpYH3uJ4i9l5CrK+qHqzAmXeIFKS2PDMuHpAQK9BKBkFA8OifAKlpG6ON1muyhdAdiW84iAUx8qB4ru8HLWgbiYvNmjRmBuYuuFJKZHWnFPvce8o0/LGGxeQLgff0oEWm5y/AOaee+lPOQxy2bDgQPxe6cbts/pCa7j0ng==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=softfail (sender ip
 is 84.19.233.75) smtp.rcpttodomain=cirrus.com
 smtp.mailfrom=opensource.cirrus.com; dmarc=fail (p=reject sp=reject pct=100)
 action=oreject header.from=opensource.cirrus.com; dkim=none (message not
 signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=cirrus4.onmicrosoft.com; s=selector2-cirrus4-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7o09y6VGTDOF5u1/xW2eWqeofXMf9uiBRFPP4k9K6Iw=;
 b=VPe8Gz9xdWzw3Ao9L3zfxVPOS7TyDITrlh9/LtOsB8R3/q8lyIQztqWCIrFA5XAiZUiWyIBS/O/MGPM/1AsWa41iEkuBa2BjaiyAtOYRjMqgWz80aLKsCzXHtR28JV/0qE0JUU5JKRpDlEqlUlI3oXSdHKZgHEQnQ/tTw42Q400=
Received: from CY5PR20CA0023.namprd20.prod.outlook.com (2603:10b6:930:3::32)
 by CH9PR19MB9609.namprd19.prod.outlook.com (2603:10b6:610:2dc::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Tue, 8 Dec 2026
 13:39:48 +0000
Received: from PH2PEPF00048912.namprd05.prod.outlook.com
 (2603:10b6:930:3:cafe::9e) by CY5PR20CA0023.outlook.office365.com
 (2603:10b6:930:3::32) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Tue, 8
 Dec 2026 13:39:48 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=softfail (sender
 IP is 84.19.233.75) smtp.mailfrom=opensource.cirrus.com; dkim=none (message
 not signed) header.d=none;dmarc=fail action=oreject
 header.from=opensource.cirrus.com;
Received-SPF: SoftFail (protection.outlook.com: domain of transitioning
 opensource.cirrus.com discourages use of 84.19.233.75 as permitted sender)
Received: from edirelay1.ad.cirrus.com (84.19.233.75) by
 PH2PEPF00048912.mail.protection.outlook.com (10.167.243.68) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6
 via Frontend Transport; Tue, 8 Dec 2026 13:39:47 +0000
Received: from ediswmail9.ad.cirrus.com (ediswmail9.ad.cirrus.com [198.61.86.93])
	by edirelay1.ad.cirrus.com (Postfix) with ESMTPS id ED341406543;
	Tue,  8 Dec 2026 13:39:45 +0000 (UTC)
Received: from opensource.cirrus.com (ediswmail9.ad.cirrus.com [198.61.86.93])
	by ediswmail9.ad.cirrus.com (Postfix) with ESMTPSA id D4BB5820273;
	Tue,  8 Dec 2026 13:39:45 +0000 (UTC)
Date: Tue, 8 Dec 2026 13:39:44 +0000
From: Charles Keepax <ckeepax@opensource.cirrus.com>
To: Wong Steve <shyckless@gmail.com>
Cc: broonie@kernel.org, lgirdwood@gmail.com, hansg@kernel.org,
        patches@opensource.cirrus.com, perex@perex.cz, tiwai@suse.com,
        cezary.rojewski@intel.com, liam.r.girdwood@linux.intel.com,
        peter.ujfalusi@linux.intel.com, yung-chuan.liao@linux.intel.com,
        kai.vehmanen@linux.intel.com, pierre-louis.bossart@linux.dev,
        linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 2/5] ASoC: arizona-jack: Keep the device resumed while
 disabling jack detection
Message-ID: <axgIoK8jTsuJ1gzv@opensource.cirrus.com>
References: <20261208111622.1453-1-shyckless@gmail.com>
 <20261208111622.1453-3-shyckless@gmail.com>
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
In-Reply-To: <20261208111622.1453-3-shyckless@gmail.com>
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH2PEPF00048912:EE_|CH9PR19MB9609:EE_
X-MS-Office365-Filtering-Correlation-Id: a04c9cde-ceeb-4f03-241b-08df5530ba24
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|61400799027|36860700016|376014|7416014|82310400026|22082099003|16102099003|18002099003|10067099003|56012099006|261026121527099003|261026140227099003|261028144727099003|261022075727099003|261022105027099003|261009223027099003|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info:
	uvay2+8nWK1s8AafAN2ydaBKs1sxN4Ua5Bk8OiZGfWYH5Jg/gd1MkLUBz/PyN5GictA00fnaJK9zEqIs/Q4xfKzOvbRYIKw09jtkxPw9VoNEC9kwgd4p/it6OVNcLRz7II3RPBBsJiMvP+hoUMWfR0gYa5Drg1gzbQr6l9U4v6MagoDI348qhzs4XWE3XuzmBEgFE8kmZz4/eRPnVZFw0o8psot1g9Sf+Absq0GCsel639K6na4g3ovEzgAp91hUQ39MU9A7q3cyN2YHfx4AwZVep8FVPk8dd2hE7kmRcSd1a6JrJNOZfRkTG3g/g0Jjr4v9bXfEDNX0fuhC7CtRF6xupwqlLW2BKez5fc93l6JLl6fwfWjZHkJBRdAQTPUZW5sreaBGFkSbaK3vXCRImlvHSHxo92qBLyhSHmJqMN4xT7dxJC4pP7NKtpeshBQgbLmXJQrHUnwSxaV1rRu2nWoaWdZeKUB5YPoT2Jmmlf13hClkBDjvzx3IJyRrN9Xz1gMA98uVRXQ/Mcd8O96txqeFvYgJwcuyCMCoXlIpTcKEUVaG2gpW5ZicJnmUvpjCv2hHfItI/Giep944T5vzDIZS8nPUAUhog2aCWiZ2+Sao6xMgUN6RYQPUeAUO/IaTAZHippq29APV27crN/hXNb1t7Ogtj1pRJu2ny4Ezogk9uCnTwk+Of5HXun8PONk+367ncFbyQkQnKrTmX7qXqQ==
X-Forefront-Antispam-Report:
	CIP:84.19.233.75;CTRY:GB;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:edirelay1.ad.cirrus.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(61400799027)(36860700016)(376014)(7416014)(82310400026)(22082099003)(16102099003)(18002099003)(10067099003)(56012099006)(261026121527099003)(261026140227099003)(261028144727099003)(261022075727099003)(261022105027099003)(261009223027099003)(4143699003)(11063799006);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	4s7SfoRTELmzp7Co7vwm2KDVd292ojIgtoS3MDawjPND7MeMBU6spdWM3vS7a3pyMGHz9o6TkRc6ikjXOmUJTvAEAZoionfrjU4O9vC9+adC/whFXwNyd5lHtEVfd/eWZl78994d/hK5eHq2Z0cMXp2q+TpRNEAg71qyspy75WTk6U8yzUU9F//pFsIofSlCjPLI4BddhfV/meT+Hwjm2VjUqWzPxRaZ5+XwLKprCjGVlamvHwxoFEFqg3J4ujzLke5Brv2gaZe+WGH7Snz/GwjBNIKUfuj1O+L5+ebGb/SZ/ACu3TXZoBoVIgBDblr6rirxbnscrX1xpSGfu+Mh3RYodehPgegN8RPSBAvXMTOs2mgxvaM47vlxD1ECeKyCQ65o40txbaEEe9dMkRdIySaseCjRQr3v7Gzdqcy2lR7y7/MYt/i3E10Thd8pL8iS
X-Exchange-RoutingPolicyChecked:
	TQCEPjRDLRq02WYGR+L2UMWVk1FJGxxYb/SgkjbadLvitojjO70IJ7/XJur6gQa8f/ZBTKklpL0HdmodoUHZbwcCJFXm3gld1nD8d/tRT1Whp3oKoqKo5s+rJUYhgDNgKjO7PRUN07imkgKbQ3D4zQSjd9pSjo2BrNqgDdVe4GMBLSf9HgQ3evyv64wYAnmp2RUiGdDjIHLtywgFfOnAW7pqmWlcoPNgYZGWruBNyIVXPHJZICTruIJLInX11jRbA0H5jj8tJ8zaiZWYPpOMWfZMQz13O/0PiECcEA/pTPvKXdFerz2Plt570g0/JSLNZUh+WAFGtAYgdTF1wI0j+A==
X-OriginatorOrg: opensource.cirrus.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 13:39:47.6506
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: a04c9cde-ceeb-4f03-241b-08df5530ba24
X-MS-Exchange-CrossTenant-Id: bec09025-e5bc-40d1-a355-8e955c307de8
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=bec09025-e5bc-40d1-a355-8e955c307de8;Ip=[84.19.233.75];Helo=[edirelay1.ad.cirrus.com]
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TreatMessagesAsInternal-PH2PEPF00048912.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH9PR19MB9609
X-Proofpoint-GUID: ZTOsxAMdPLt9Wf5g5Rzoxz7ML5hy0hgO
X-Proofpoint-ORIG-GUID: ZTOsxAMdPLt9Wf5g5Rzoxz7ML5hy0hgO
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA0NyBTYWx0ZWRfX7uvwjGsVh+CX
 V4yrYMHBfAmt1BPOREGB1t1/nP5PAGvMZfMsAushAN9PxU8gz3XfDRMxQJJmXd8lwqWIEobiR5Z
 babBXTbUMUO1l22zM/ZrqzjYk/D5BV8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA0NyBTYWx0ZWRfX0xPwHm+v0Wn5
 HpBpa6niZ5m+Z1eRjtj/SNac2XyoguXO20f0iOXS51O0k5NF4da1r5ZFJaIHhxGFvmShI13vMGq
 jKlrBddLbxHsFkHctNpn82JhqPHUE0TAZv83jW0JpHumJJsugMARk+kGLyfSEyMKBgAh41sZHsH
 xFJaRLOl9/TLP+PzFgU+UZif8HvnGuP2jRmcD6uihNYVNhyRhvSBh+U19bTGqeXdHc2VHsOEjkn
 sZuWVscGz+WQL1bJb6Sz62A/btD/u5CxWgV0rejl2pOc7uZnKuPB9WKBl4oimesZTJVApDKqLxO
 6nQ+5dbWGHUsPxQuWhpR1gVB12klT5oBhl7oEBxouEN7jwe7XhgLNhQy0T7OVl6GiMcY7ybjtt0
 HJRcPdS7xv15Vhy1UN6sE4/SEJzc1Z0J6ASOrfJSd2fUxUBGaYiUHWhcF7uMpiGHTsTgZEWKuv+
 hfJ9ZN+znmhz2p/FpGg==
X-Authority-Analysis: v=2.4 cv=CeCdd7rl c=1 sm=1 tr=0 ts=6b1808aa cx=c_pps
 a=80uo2vwcsYp3yIYYF8sMvw==:117 a=h1hSm8JtM9GN1ddwPAif2w==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10 a=RWc_ulEos4gA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=iX4cTi3TZMoOKdANLEfx:22 a=KfkQE9S9VqCBgivYGm0O:22
 a=VwQbUJbxAAAA:8 a=w1d2syhTAAAA:8 a=W17F-XZhmg-d47Cn5-AA:9 a=CjuIK1q_8ugA:10
X-Proofpoint-Spam-Reason: safe

On Tue, Dec 08, 2026 at 07:16:19PM +0800, Wong Steve wrote:
> From: Suyuan Wang <stevewong@hust.edu.cn>
> 
> arizona_jack_enable_jack_detect() holds a runtime PM reference on
> arizona->dev while it sets up jack detection, but
> arizona_jack_disable_jack_detect() takes none. When jack detection is
> disabled while the chip is idle, arizona->dev is runtime suspended and
> its regmap is cache-only, so clearing the IRQ wakes, masking the freed
> interrupts and clearing ARIZONA_JD1_ENA and the MICD clamp only update
> the register cache. Jack detection and the AoD wake-ups stay enabled in
> the hardware, and the MICD reference is also dropped before the last
> writes.
> 
> Take a runtime PM reference for the whole function, as the enable path
> does. If runtime PM is already disabled because the MFD is going away,
> pm_runtime_get_sync() fails without resuming and the reference is still
> balanced by pm_runtime_put(). arizona_dev_exit() powers the chip down in
> that case anyway.
> 
> Sashiko pointed this out while reviewing v2.
> 
> Fixes: ffcc84b9e814 ("ASoC: arizona-jack: convert into a helper library for codec drivers")
> Cc: stable@vger.kernel.org
> Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
> Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
> Signed-off-by: Suyuan Wang <stevewong@hust.edu.cn>
> ---

Reviewed-by: Charles Keepax <ckeepax@opensource.cirrus.com>

Thanks,
Charles
