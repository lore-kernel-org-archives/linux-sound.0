Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.149.25
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796856412;
	b=G6p4g+GvZEHMVUG3v6FrC5wj/3wg87mNq/FAZXJ3EpVHduAmYp9w+93nxi8AKqdDIDK3
	 A/InTb4TbXSUaED7TyntbPgZepXzGiH/FCzfMKtPfwmsUcSNMOXnlWx9Souby+/xii8iH
	 AOYVISi/vxmDphU/3P6/LgQW4yKRVzvG3LKhrsrvy/k50ENbaIMAfFVRMeLD7L7eCey9l
	 xkaRL3VsSAhtrGIk7vW8E0VvFMNCFnn4eOwVYerPlGGoIaWKcuSV8SFT50vq9bPEHOxAO
	 bkQJfCgDekQ5afkV2nyq+ow7WWCGz1rhcBal6QzwARds6n8k6cZ+vivHnjP/12/9Drw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796856412;
	h=DMARC-Filter:Received:DKIM-Signature:Received:DKIM-Signature:
	 Received:Received:X-MS-Exchange-Authentication-Results:Received-SPF:
	 Received:Received:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-EOPAttributedMessage:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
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
	bh=beg7NH7NxafjOl9wuteI8XnvCnj3nAZSMjQ60gecmqk=;
	b=bJR5bPKPqhQUk0U+PeaB0oAo80YT67JR2HGubVbJOWnRMqFzxl3TutgYeK7UabdB2DfA
	 KgnEg1T+Jt63P28zWlE91Z3SjQ8IUfjBH//bV5n+HIz0ZLDNd0/1WGGj/fX/rOUGy4xd1
	 XK1feRfw8YeJM2cEqvM855D2zG7PKmG1m7VJXWqVKs859vVeWjOJPU+7ArDhrQAYsUtiN
	 RggjcHn4+uDlUqxhjBt0idytWRveirHKZPVt6Kp9UiSy29AVt39NlSdBvAsN0O4Sa+78P
	 Sv5QcZ/Ngdze6s4as3pXtk6aAAaP16zzb+/dvqoMlrWh36viobTzFAmZW0wceA9HiCg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=opensource.cirrus.com;
	spf=pass smtp.mailfrom=opensource.cirrus.com;
	dkim=pass header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=Cr9mihER;
	dkim=pass header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b="cS/ynvCM";
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.149.25
Received: from mx0b-001ae601.pphosted.com (mx0a-001ae601.pphosted.com [67.231.149.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60101606A31A;
	Wed,  9 Dec 2026 22:46:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60101606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=Cr9mihER;
	dkim=pass (1024-bit key) header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=cS/ynvCM
Received: from pps.filterd (m0077473.ppops.net [127.0.0.1])
	by mx0a-001ae601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9FeAW1874799;
	Wed, 9 Dec 2026 16:46:40 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cirrus.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	PODMain02222019; bh=beg7NH7NxafjOl9wuteI8XnvCnj3nAZSMjQ60gecmqk=; b=
	Cr9mihERlYYAY/ssDSyvKJ+trmS3AnxUVM38m1PVTUt7u3BqmpMsbET5xS3VkSrR
	wpBzF91B9DIf4ZT5DjE78lZw2ZHpYSuGIyilvfCEVPLNtmw1ge/oZk8UKUiz4dPg
	BwQOPAqrjIIC8BayChk24Pwbh6RwfCyutBJIMyV2/wfSNs3p+hPEAiTAhMj3czAA
	bONFrociffRO5LyvcQLnHBC3naDJuBkYSse3MlqAK2JxcsZHlNA3LG6ixtgsQkYo
	Uey5utTZNw1iGHMh+vSxRW83kocxq5aieqB7qE9LgHq9LIB3k8venDXaVprsLTuH
	ZZDpn/1xvp21NloOTCN1GQ==
Received: from cy3pr05cu001.outbound.protection.outlook.com (mail-westcentralusazon11023140.outbound.protection.outlook.com [40.93.201.140])
	by mx0a-001ae601.pphosted.com (PPS) with ESMTPS id 4jeqvea4ke-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 09 Dec 2026 16:46:40 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ypwrT5jIx8JaaiMxLxo12tuGyRNX/RjJzX1boXv+zrl52Z1XfoszoJqXRyH6DlCH32bkBHWgokyvJF3cjHDbvowvSi7f5BEYehUh3cd8nuONJmQRboX44l6Q5yYw151ayRg1Z3nO+5QBumURfeVYdWzoOIHEL0qoJEhQC8C0cZVuVI/dmuniuZQ4RJfqvB3WYErqFcyppN29GtVFx6bW2lDUoxEuCxT4wJKtCyVQ96cjUgF/SxIJUpTKojUedrXjSxPKR3+OCZIMgZrC+MTw3uYeowNcCb79wxTPiShuh9Pv6gWr6UT+27i5xQg0ZG14kiZkbHh6kSfYojGuZFNNVQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=beg7NH7NxafjOl9wuteI8XnvCnj3nAZSMjQ60gecmqk=;
 b=TG4djuyrfZ6c4BmGoev6Q32qPojOXq9WZEVkCDwCzvjSBOd15UGmCVv4ue0/JYV/J729LZnzANCjasSKMy/CExti9eP5bBg9N2C7T+aHjuL6ngjrmTGT+sOo1zU0AllNj8uJYijtg4ITQpdpMV/wxdAoc9EcA6zmiRHU6ICRPmGnT7UJYZ+bepkMgZa0ebmRScn5ibPdCk6FW9d5W0bra1hKuG4e7ZbuFAvXoRgnbvlZHBze42CuQQxr1oO3C4cyfECmSkxtbGN8YQV5GcARFCzDgNhhAVCBpoyuxQpVKcSFI3FVWsjOc19YJGvpLQJyPzliTD/7mHhvKpfZuXik7Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=softfail (sender ip
 is 84.19.233.75) smtp.rcpttodomain=cirrus.com
 smtp.mailfrom=opensource.cirrus.com; dmarc=fail (p=reject sp=reject pct=100)
 action=oreject header.from=opensource.cirrus.com; dkim=none (message not
 signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=cirrus4.onmicrosoft.com; s=selector2-cirrus4-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=beg7NH7NxafjOl9wuteI8XnvCnj3nAZSMjQ60gecmqk=;
 b=cS/ynvCMiNCjAuHWHle/QUrPO3AYE3FvhA/FF8DTImymrTLyfFuR8CtT5Z9WuMoeGudsdvNNG3JZC3b9WGONuIeIUDEPpJiJ1V1qw73WlN2zcLRlzLR7nfUiKtLULe68qRrcWOV097mpzA6VFIBwNLAPak0jtNhe4P+lp3oDfX8=
Received: from PH8P220CA0012.NAMP220.PROD.OUTLOOK.COM (2603:10b6:510:345::19)
 by DM6PR19MB3915.namprd19.prod.outlook.com (2603:10b6:5:246::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Wed, 9 Dec
 2026 22:46:37 +0000
Received: from PH7PEPF00000011.namprd21.prod.outlook.com
 (2603:10b6:510:345:cafe::a0) by PH8P220CA0012.outlook.office365.com
 (2603:10b6:510:345::19) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Wed, 9
 Dec 2026 22:46:37 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=softfail (sender
 IP is 84.19.233.75) smtp.mailfrom=opensource.cirrus.com; dkim=none (message
 not signed) header.d=none;dmarc=fail action=oreject
 header.from=opensource.cirrus.com;
Received-SPF: SoftFail (protection.outlook.com: domain of transitioning
 opensource.cirrus.com discourages use of 84.19.233.75 as permitted sender)
Received: from edirelay1.ad.cirrus.com (84.19.233.75) by
 PH7PEPF00000011.mail.protection.outlook.com (10.167.243.104) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.2
 via Frontend Transport; Wed, 9 Dec 2026 22:46:36 +0000
Received: from ediswmail9.ad.cirrus.com (ediswmail9.ad.cirrus.com [198.61.86.93])
	by edirelay1.ad.cirrus.com (Postfix) with ESMTPS id E025C406543;
	Wed,  9 Dec 2026 22:46:34 +0000 (UTC)
Received: from [141.131.157.10] (unknown [141.131.157.10])
	by ediswmail9.ad.cirrus.com (Postfix) with ESMTPSA id 13E0182026C;
	Wed,  9 Dec 2026 22:46:32 +0000 (UTC)
Message-ID: <a0de5d7e-ecd1-4223-bbfd-8a94b503d5f0@opensource.cirrus.com>
Date: Wed, 9 Dec 2026 16:46:26 -0600
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/2] ASoC: cs35l45: Adds support for Auxiliary Noise Gate
To: Mark Brown <broonie@kernel.org>
Cc: David Rhodes <david.rhodes@cirrus.com>,
        Richard Fitzgerald <rf@opensource.cirrus.com>,
        Liam Girdwood <lgirdwood@gmail.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, Jaroslav Kysela <perex@perex.cz>,
        Takashi Iwai <tiwai@suse.com>, linux-sound@vger.kernel.org,
        patches@opensource.cirrus.com, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261209-aux-ngate-v1-0-ac1447f70f7e@opensource.cirrus.com>
 <d3eaf174-a1e8-4c17-aeb5-9df7ec1e7c09@sirena.org.uk>
Content-Language: en-US
From: Ricardo Rivera-Matos <rriveram@opensource.cirrus.com>
In-Reply-To: <d3eaf174-a1e8-4c17-aeb5-9df7ec1e7c09@sirena.org.uk>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PEPF00000011:EE_|DM6PR19MB3915:EE_
X-MS-Office365-Filtering-Correlation-Id: 2cbf5ab7-dbdf-471f-bccb-08df564647fb
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|82310400026|7416014|376014|36860700016|61400799027|56012099006|4143699003|11063799006|18002099003|22082099003|16102099003|10067099003|261028144727099003|261026140227099003|261026121527099003|261021123027099003|261022105027099003|4076005;
X-Microsoft-Antispam-Message-Info:
	ZEl0LUye3cv2nHyHdVWTj+3/nSUwAvn+hLJENqGJNlbfQgaDF9jnAHjDEQ1gCOt+OxSik8AbvyRjn3NQHTfX7dflX03zZNj6hjhX+jAJxXe34DYY1TRpHLsKxw3aJkNXbc99TmyhBOmcrk4DZ6VT5Zx9+OK/FatDbpONzxalzfKXtYYC7tpqEVCMUIc/8E3lh8/PafViYvPVvN9vxjiQ/onornRBFAD5NWMMcLrmmHz4JNeKhDwZlxs9C8QwscAdg7tuaPezjIErzgxs22YXrV+FIc6IEDy7/fKXW5BhsoKVg6aL1FBnln4c4SLek+Tgoh1BQjcv7yECREGGQexu/0OrgMP5vXQkYVUpcFxWBB7rGdr6ctxoPaTpe4e6psE+AAHl4Y1VHkZdyer2tgZaUm3O2JHC4x+sNt9bfkW7Lrk0AkNytf0nCB3KXT3zHq39R+td7GKxhI40cxg7bI9WQWHfJQ3UrODnid5pkSbPW+5pz26yumjFgtnqJHZG6ryJ4rjrXA2CBqUP8vvaIxzbrbr+QkHUG4TFLb/FJs5bycTnaRIQ7ebLzoDJOyuOsIngYrKGM2cdoLSeunaz4bmpSgjXwAGquyFwFvFpSGBlXEgXQWBuIbTpX+j77ZeZ0+SzhYcvOSRiOy1RI/1vN4yWwvGv4/uIG7Qrv2P7zo2dYJ5FgRvKowCaKSAJmX3hYcaz0SYD857qi+1ZhGo5snn8Uu3L0m3J2MOl19Of2qPgfPHZm/cXwK5CMWH3fKYrM9Qe
X-Forefront-Antispam-Report:
	CIP:84.19.233.75;CTRY:GB;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:edirelay1.ad.cirrus.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(82310400026)(7416014)(376014)(36860700016)(61400799027)(56012099006)(4143699003)(11063799006)(18002099003)(22082099003)(16102099003)(10067099003)(261028144727099003)(261026140227099003)(261026121527099003)(261021123027099003)(261022105027099003)(4076005);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	r+u5FLQNfGM3aM4lfdE3Vs/+Cncq5xA5voCFBeObJ3R2sMwWkqAAm7E5b0H4CqxqpM7WeqhyQoKx3a41V5+S6fIXJQNyBrTF+uiTsZPtw5p01bcY44pLBufkTTbX3iDOscQNWL3DUfR+94A1w70UsW9Kis+D7zQruh3Xxy5g6cMntat6ap0Ovvr2nYNKESvbXyGW2+zcPmKIICy7PlRH3Rqu1niun+ffFuDcBa5rh4xFCwznOGXBvQ4X1DAuPvdR3mQLX8kgul1z6qzve6fDNOypSiuCtZi8JmiSqcpa0jO5uBhC5Mnw+RsMxq7pVx5tAHcu2yPJ7dIAduVjF7pnPTvsR0kLyyggvv6beiOKB3sReP7r/Y2PERzUdxzIFeQUdg20F4jfvTFDrQhseqWG82lqLGAib5NEUyaSuIQTAzFM/YPj0dQHVZ0U4eYK1gSP
X-Exchange-RoutingPolicyChecked:
	OLmrHepBwkXLd7GqsSl53v9AvquPN9Edl9YDVnpNQKI7OtNke6XKPjNLAWi+MmFypJO9p8o9gozyVdIWTWckX7sHVG7xKdDECFbg5uKRbW1NSGRjVltUw42mBMaHpFOvxVeG0zu5P3q0f0i3tyw329erfXdILl/ZRDlMcNXdZig2lThQphBiTB/M0TFM+ehfFuzpz2Y79Y49uOrYY1X8APMJYH2gdIIdYSdbf4KE+T0c+RWMhYTV74WhaNNyGmnrCKI9iYwEouVfrSWTXJtGB4xyh351pfZ832hCqWwemKGLG1RO98HSnYLlijALaOiWasSH5hqrgNIaGd01/3ebRA==
X-OriginatorOrg: opensource.cirrus.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 22:46:36.2231
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 2cbf5ab7-dbdf-471f-bccb-08df564647fb
X-MS-Exchange-CrossTenant-Id: bec09025-e5bc-40d1-a355-8e955c307de8
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=bec09025-e5bc-40d1-a355-8e955c307de8;Ip=[84.19.233.75];Helo=[edirelay1.ad.cirrus.com]
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TreatMessagesAsInternal-PH7PEPF00000011.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM6PR19MB3915
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA4NiBTYWx0ZWRfXxHLuAK0Jjsgr
 yPNIOXrgrFMcm3443zmTu8bMwTb9ihsdcQVuRZswaHF8wFaDJheeiC8NZQHcGaZ5wUAKIbidPCI
 +stW/0CcXbncr+lgLGZBSeyYiyzpIHk=
X-Proofpoint-GUID: GjBwiClu_d7VWu6ymUyzrNkU8Sd6Hl2M
X-Proofpoint-ORIG-GUID: GjBwiClu_d7VWu6ymUyzrNkU8Sd6Hl2M
X-Authority-Analysis: v=2.4 cv=KJ7Pn1Fo c=1 sm=1 tr=0 ts=6b19da50 cx=c_pps
 a=Yd/70bDpgrqg65f6KmCseQ==:117 a=h1hSm8JtM9GN1ddwPAif2w==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10 a=RWc_ulEos4gA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=iX4cTi3TZMoOKdANLEfx:22 a=Dj2-6B8FqX4mGL0U3gbX:22
 a=V65JUBr6olvDj-ttxY0A:9 a=QEXdDO2ut3YA:10 a=ZXulRonScM0A:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA4NiBTYWx0ZWRfXwhSngEKqZLtZ
 GGSF6c043hi23wqzwG42NiBTjz/ZDcCum5X5XSAp5epNlAR7KkDWt7kuilsNKKip9Aptqb/OFUa
 n77Xfw8ys2/r2yJ+YnEFrqrintzA5dexwOMLHAq9Thzlyge6V3hOR0Q9YLZJYhdi4zDhzxB0zn+
 3plm6VTkGsRAbQdXCn1uiZg9nZbDLZGhmipT6czBUOvVG1HBEtL/MNgzV+Tl0wy5Br0W569MYfe
 Vd8LruFsHAVV45eZ18x1lx26jvrlVgdY8NvMPYtYtOn3yy4nItPTnTbnNkLibm3bpTj/6rY02rq
 jqHotHzGZ2wSHPUylUW4/wiMaGKLIzNiTSVGh8WEXFurN8Ykke1y7u5ozoXzA7Szi+mmW43/W0W
 DV8Uk0EiM7l2HP0NeWEmdr1DH+SgsLMBLnviMDHcA19WdNA8M4gO7BoR/+Kggyoaa+MgofYbQEg
 py6Zo+KfLGiW7448JFQ==
X-Proofpoint-Spam-Reason: safe



On 12/9/26 4:29 PM, Mark Brown wrote:
> On Wed, Dec 09, 2026 at 03:50:58PM -0600, Ricardo Rivera-Matos wrote:
>> The CS35L45 has a two-channel noise gate circuit that can issue an
>> interrupt to the DSP to enter a low power mode when engaged. The
>> auxiliary noise gate monitors the signals routed to its two input
>> channels. If both of the reference signals fall below their
>> respective configured threshold for a configured hold time, the
>> noise gate engages.
> 
> I see you have changed your signing key for patch submissions, is this
> deliberate?  The DKIM for Cirrus looks good.

Good eye, this is likely because this came from a new Linux container I 
spun up. I'm doing some end of year process improvements and am moving 
some stuff around :)

In the future I'll migrate the GPG key.

Ricardo

