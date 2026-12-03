Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.149.25
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796307289;
	b=UwDYOn81VXfPoW3ytn/qx7NU0JKA8BcZR8ZucgUp5djg870BV97QBZ3GZxLSxk7m+zcd
	 m3IQFr2MoQwDdfvwO4chvMF5BHHErv9w0BBGkWqWPhP4SUHb8Uie1YsF9W4+LRtb7t31e
	 D9hFLQyNoy8Fs8erM3WQK0qqKtMwGCgRFZ+3A/3LbWwQAmNrVDI5rX1ika0bGyiDQz/tY
	 T1LHmms+IpfF8VNvVFO3nMXI8qgCEaAsKWAKJBvoiaVw8fQAfVnp1QVWY9uOQ//S423WY
	 eaegvbhPll0iq547NC9jc9ppSU85DsHaK+HluJb6DHys8vI5W0X5A2H6rIPJ/ArruQQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796307289;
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
	bh=R3ity6isQp1nc7bd4H1GLvc9vsm3freGT2zdYQ8kLzo=;
	b=q/ScEp43vDgny2vQZ5P9XiHt1+ndk29pHiljGwUoIfDZbXqLXAYouNh2/tKG/SDwdEBO
	 KfOFmaEyuWuLMB/vSyvYLP/X4y39nOgA2r7DncCAi6ylSFc1jkJNQ73wTssv4rOLUJuAy
	 ezaT6EwHCILajKrWwAt18PPVefIjKA5FVkfycvqHFcB+LxAJY9v2+Trj8i5ISEkwZdzYZ
	 eNZTh3a8UxnV+P+m4Z/cccJICtykHBPx3waNEYxVAiqKSw4kIxmgD5635Sirxy6Z4efk3
	 JxKH3jceceacawxVrRhNxlkyQVTZmrhgxL5SQH6lZJ0aZ3FDhq4+B7jada5La0YD2Sg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=opensource.cirrus.com;
	spf=pass smtp.mailfrom=opensource.cirrus.com;
	dkim=pass header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b="G/tn9ngW";
	dkim=pass header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=MpW8Keea;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.149.25
Received: from mx0b-001ae601.pphosted.com (mx0a-001ae601.pphosted.com [67.231.149.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69FF5606A6B0;
	Thu,  3 Dec 2026 14:14:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69FF5606A6B0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=G/tn9ngW;
	dkim=pass (1024-bit key) header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=MpW8Keea
Received: from pps.filterd (m0077473.ppops.net [127.0.0.1])
	by mx0a-001ae601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3BrAmn3580815;
	Thu, 3 Dec 2026 08:14:27 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cirrus.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	PODMain02222019; bh=R3ity6isQp1nc7bd4H1GLvc9vsm3freGT2zdYQ8kLzo=; b=
	G/tn9ngWQdflOt1nPRmc/jNrb7DHcAZdkOe/VecjuuGs419UXAGk708E6iztRhgi
	Du3OUcXEUImrY08ntowyV39igvsx1i8X9v2t+DZdsrSVKRSl4deuj/ojiok4dLqU
	ZglrlsTLObFB3hn6kvIJ6issLnyygwIcYdeNXq/KpqJZnreli8xR04xVePgGDRmP
	PQTGXS1OJY1kSUuE4Spdx/mYxCOlNZqkjOdkMDnYCV74i2hgqnlAkvsbN97OUvti
	EU+dtVmtZrXL1xQL2Wx51UmqeJ2YMJz/ASdrC9PEPITbtjwxy8J4+MJOTy2omBsT
	ZZNZNjegjbrzQPAIals5Qg==
Received: from sn4pr2101cu001.outbound.protection.outlook.com (mail-southcentralusazon11022137.outbound.protection.outlook.com [40.93.195.137])
	by mx0a-001ae601.pphosted.com (PPS) with ESMTPS id 4ja81vjgsx-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 08:14:26 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=kskZajvs0x0KctiN6CmSnfxg1oRrXKi7lKr/cC52aZQoXGGOet7X7a6216B1ItFmeK4M1SGFmu9usYu1NYYXs6Jmfmeqj0GO8jDd5yaaM3I5xlN2KUC5W37MIEKpuUWFYTJM4RA+yaaLin0BFc4S7CrkKA6n0/yUTQ1dt2nR7H8WiiXq3qZY7VeRO9GzuKvw/E7WKcZJi4hyu2fHJofsDEMuoWNrXyRph0vPhEDzHd/+vKRv6MuGlSfzgoFiHKF5RiMfMR1yxMHAGu8WcWWFoWhIDYSpMrTA3/tYLmPp1TlGSKlcYNkG8GG2cuhID5ZEf3ovpGyFTUCVPwPhw+kTEg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=R3ity6isQp1nc7bd4H1GLvc9vsm3freGT2zdYQ8kLzo=;
 b=Huzma9qF/C5Y2gW9MOgGTrNhssfaxuomu9LCe0Jw0iWOe257zPh50VGHxL0h0Ek3RgSt/7ZQ5wqEQ2URTcoz/9hx7MbI6Sie6UoluTgpq9wKy38nrTw+1HMOJGPFC4aNIHAoocUgybPRoX/x5vDCGjqb+tjjT5xjOZBdxPOwmSS1vD2RLeeq5oRQsbO/qHi6nxbangDao2V03EIUdiCdCpqrEJAWvmR1H6+8gONgoImraxr5uu+CnBmAG1bZOSfUjnQBRD2CizW+I6NKaixSmbdk26Dc1h++u8C4FKfxOYQe1TKrrcODHygxmgRDN3lNULxzNtTzRglShSG9t5LmnQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=softfail (sender ip
 is 84.19.233.75) smtp.rcpttodomain=cirrus.com
 smtp.mailfrom=opensource.cirrus.com; dmarc=fail (p=reject sp=reject pct=100)
 action=oreject header.from=opensource.cirrus.com; dkim=none (message not
 signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=cirrus4.onmicrosoft.com; s=selector2-cirrus4-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=R3ity6isQp1nc7bd4H1GLvc9vsm3freGT2zdYQ8kLzo=;
 b=MpW8KeeamLvr0WTRa++eywZU1utrz0dUyTheO6XxCnbut9nEspVjgvZNvumAPf9i4dPQ3CgL68D9jtz1RZ6Ip0Ld2CvHys/0c3e7o24d3rLJCrx8grtOxaPDfQ8f1uZp9UZMAroW8qYyKYYQq6nY0jNrKOXzLJ06STl9Tf8ZowA=
Received: from BY3PR05CA0011.namprd05.prod.outlook.com (2603:10b6:a03:254::16)
 by DS0PR19MB7348.namprd19.prod.outlook.com (2603:10b6:8:152::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 14:14:18 +0000
Received: from MWH0EPF000C618F.namprd02.prod.outlook.com
 (2603:10b6:a03:254:cafe::92) by BY3PR05CA0011.outlook.office365.com
 (2603:10b6:a03:254::16) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.5 via Frontend Transport; Thu, 3
 Dec 2026 14:14:18 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=softfail (sender
 IP is 84.19.233.75) smtp.mailfrom=opensource.cirrus.com; dkim=none (message
 not signed) header.d=none;dmarc=fail action=oreject
 header.from=opensource.cirrus.com;
Received-SPF: SoftFail (protection.outlook.com: domain of transitioning
 opensource.cirrus.com discourages use of 84.19.233.75 as permitted sender)
Received: from edirelay1.ad.cirrus.com (84.19.233.75) by
 MWH0EPF000C618F.mail.protection.outlook.com (10.167.249.103) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6
 via Frontend Transport; Thu, 3 Dec 2026 14:14:17 +0000
Received: from ediswmail9.ad.cirrus.com (ediswmail9.ad.cirrus.com [198.61.86.93])
	by edirelay1.ad.cirrus.com (Postfix) with ESMTPS id 917DA406553;
	Thu,  3 Dec 2026 14:14:13 +0000 (UTC)
Received: from lonswws02.ad.cirrus.com (lonswws02.ad.cirrus.com [198.90.188.42])
	by ediswmail9.ad.cirrus.com (Postfix) with ESMTPSA id 61274822560;
	Thu,  3 Dec 2026 14:14:13 +0000 (UTC)
From: Stefan Binding <sbinding@opensource.cirrus.com>
To: Mark Brown <broonie@kernel.org>, Jaroslav Kysela <perex@perex.cz>,
        Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org,
        patches@opensource.cirrus.com,
        Stefan Binding <sbinding@opensource.cirrus.com>
Subject: [PATCH v3 5/8] ALSA: hda/cs35l41: Remove support for alternative firmware types
Date: Thu,  3 Dec 2026 14:13:07 +0000
Message-ID: <20261203141359.150688-6-sbinding@opensource.cirrus.com>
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
X-MS-TrafficTypeDiagnostic: MWH0EPF000C618F:EE_|DS0PR19MB7348:EE_
Content-Type: text/plain
X-MS-Office365-Filtering-Correlation-Id: a85602f6-eb14-4254-f5e2-08df5147b819
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|82310400026|36860700016|61400799027|376014|11063799006|18002099003|261009223027099003|3023799007|22082099003|16102099003|56012099006|261026140227099003|261026121527099003|261021121427099003|261021123027099003|261102123227099003|261028144727099003|10067099003|261022075727099003|261022105027099003;
X-Microsoft-Antispam-Message-Info:
	xOoUOQmhGArUIQrNweS84+VeP695kuLKu8I+KNfXg+vJep9Sgjauo3MSyINUMpeinzq+BC43TiKPYeCkKMuNNnsMlLEzhpWEUWhZM10xFSirYu+ME8koz2zghbTS7yrG7wowvaJ3FYibtW0K3A688y3ELF5yg4pjS4HCj2ijZvLQmdiBS2pN4RvgPl95lvihqebMv0UMH+qhOOsg07HZ3rVR6Tz6czpJrrYTFi14N1NxAxb5P5/1QiAxmNFMq5WSGt10UVL8Axf9CauhKC35PqwuWezETEf7q44vPrAPkEaNoKEP5QSZN4IEjOoKE2xI+A1usVO1G2+qkSC1WqH4Z7FTOaBhW5hSCaujbkzCfg4YSMDEzWcJAuoqzH5kSaBIUNX0NEuuYqO30NsBFEmInpdYAqUU1oMML0v9CZi3KaYD7blPOwvfFdtNCRmaxfqOKa4o7aQ4PZkjs+8jt7X7FtavMQJjTrCuivgAYH6dUrZoYA/vCyJ9Egb693ACj7GlxLW0SvAu/al9vme4voE/jWchVFSoPj6C0pbyUATxy4UfTW6HIFZmArRFCIPK9Y7UWzBUB11joiRS8q+X/YkrCpwRRZ7oMWtQ71mstYYt+/D4w9jZEbpQdcVqFAdHtI6edHV1Zl/saGoszSYxm7kafN49OdefXCssUL2JekySLDnHOJ6pntAoc7SsuNovF5RCuwCECtxV7uUrRFbkdhcfLA==
X-Forefront-Antispam-Report:
	CIP:84.19.233.75;CTRY:GB;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:edirelay1.ad.cirrus.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(82310400026)(36860700016)(61400799027)(376014)(11063799006)(18002099003)(261009223027099003)(3023799007)(22082099003)(16102099003)(56012099006)(261026140227099003)(261026121527099003)(261021121427099003)(261021123027099003)(261102123227099003)(261028144727099003)(10067099003)(261022075727099003)(261022105027099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	nNYdB1b7orJbuQyPDM99cZUfXMMvv9YVGxzv3lIRq6ScWNtMZHm9BC+HlMEcofgS1eZpUmkoMSA7T6Q7kXChBh6JM3YJHpCZsH+lVMsyNQ+UlMe4ULZRPGDspQDJTHB7Ed9Ed0OkaVApJPQEhMInw1AhL2Asinijz3uE/AEc0naGTqSc5mEhzTxLBSX2HhB/SCIBJhNlOqnr6y33JlRTGCbZe5w/flf4gyWiRvPxLXfziTct++0dVorkkdl1TleqWz5d52+cEMbUM4oZAh+gRm4/bgMHWZrsfck9fyalt183mCVTHpHkZpAsTcVvf+aUub9V8+rE3km9PaqiWxXYluCQL134bLzxKxLVNRXeWxDMOqolzkVaUVBfQeH2S6Q9oL92Y8OHnA/j3d+J/aUsOPnCGS2RSPmlsft6ynfuL2+6qUx5oV61scDLRp9gptdi
X-Exchange-RoutingPolicyChecked:
	Di3Uqfh9Il51hhOVXo/EV7CA3XVgSIImDAmDjiwg1WINVooovWMBfBRLEgYk5VYXHpdtVRt+Z+WxFfT3hL496d1hRx0RPAb29tsz+AneRnZgkalicZhsQ1pxxkPYw6Nx4hmAAOXAY+0fW9ECkio2c4o1J0fWLm005ZlugtjG34mO0U0Xaka/InSg98R37MrcRjUpxKytthrLry4fZ9XR+MRU5ihiwpuA3F3ETpw8A64KDosIdER6PnN4oh2F7iuiqSOKAoM1Ir7EYD9O2udkfewOv85zulyvBVYkCPwPF0PtVVOGkarKM0einipnb6cmLZNUUam9mYZ2MyoMy05V2g==
X-OriginatorOrg: opensource.cirrus.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 14:14:17.9876
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: a85602f6-eb14-4254-f5e2-08df5147b819
X-MS-Exchange-CrossTenant-Id: bec09025-e5bc-40d1-a355-8e955c307de8
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=bec09025-e5bc-40d1-a355-8e955c307de8;Ip=[84.19.233.75];Helo=[edirelay1.ad.cirrus.com]
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TreatMessagesAsInternal-MWH0EPF000C618F.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR19MB7348
X-Proofpoint-GUID: BjGovvke7V1tkQ7lDOnvLLnDkH16Dgnm
X-Proofpoint-ORIG-GUID: BjGovvke7V1tkQ7lDOnvLLnDkH16Dgnm
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA1NiBTYWx0ZWRfX2VQMJGDJWJoV
 sFnADpI+sJHMlYmI/4J0HA27hluU4PJT5QnX5B6fLDAOTJuz1RAZFyKyeQFzSSp/9CoqacKtpeN
 QRU+v7yAOzZXlL3equPQdKdyp5mznwI=
X-Authority-Analysis: v=2.4 cv=L7+I0OT8 c=1 sm=1 tr=0 ts=6b117942 cx=c_pps
 a=LmFNP1q1N8XVogtwAr/bmQ==:117 a=h1hSm8JtM9GN1ddwPAif2w==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10 a=RWc_ulEos4gA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=iX4cTi3TZMoOKdANLEfx:22 a=Dj2-6B8FqX4mGL0U3gbX:22
 a=w1d2syhTAAAA:8 a=pVWxiN6LJ3DPxKXD4osA:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA1NiBTYWx0ZWRfX9tKRf/HBmQl2
 2q5elvr4BxEnRW9QhqP2Nfbtn84htMFNUsdtO4beLrN2TBzjuUhPl9DUm3sBlkmRv1SZ5GV24ap
 WU0XsiYPS1zAkvo71FY22YCJffalZab6c/udqmz4fVfGdq95oXFNqUNPSSaFXStyTZ/+2zD40Eg
 hdl0m+eNT5kUe7J5PfDpgBE5MaOxTCPHiUMF779tRGMpnE0haOMkAcMe0bRcUg5pcSrWoX+ZhxF
 juGUgVKE+BgrWyZl1f02Z14/BiyMq0j3Gq2nuc/nUIXnx1DYk5KXpCo1X0LV4L4a799EQf89y9C
 496fug1tpDo7eL/06SlGMLPCtvFPx39wmGpMrai9KMTC3yxWyN3zIkofv5YPdBMOi9bpeAOIPp9
 xn6U5z2a1bMxf81X/Q/Ko5G2iI0mHLr9p+bIEMrURy23WifMAemtpSCBrTXTZhRAHM5ICN5+jZC
 R3oJAo+tzAiBFL9x/gg==
X-Proofpoint-Spam-Reason: safe

Originally the driver has support for loading alternative firmware
types. However, whilst it could load alternative types, only speaker
protection was ever actually supported in the driver.

Remove this support to ensure that the firmware type is fixed.
This is preparing the driver to make proper use of firmware caching in
later commits.

Signed-off-by: Stefan Binding <sbinding@opensource.cirrus.com>
---
 sound/hda/codecs/side-codecs/cs35l41_hda.c | 86 ++--------------------
 sound/hda/codecs/side-codecs/cs35l41_hda.h |  2 -
 2 files changed, 8 insertions(+), 80 deletions(-)

diff --git a/sound/hda/codecs/side-codecs/cs35l41_hda.c b/sound/hda/codecs/side-codecs/cs35l41_hda.c
index b30f000dab71..2c6efd07df80 100644
--- a/sound/hda/codecs/side-codecs/cs35l41_hda.c
+++ b/sound/hda/codecs/side-codecs/cs35l41_hda.c
@@ -37,6 +37,7 @@
 #define CS35L41_DSM_GET_MUTE		5
 #define CS35L41_NOTIFY_EVENT		0x91
 #define CS35L41_TUNING_SIG		0x109A4A35
+#define CS35L41_HDA_FW_ID		"spk-prot"
 
 enum cs35l41_tuning_param_types {
 	TUNING_PARAM_GAIN,
@@ -73,21 +74,6 @@ static const struct cirrus_amp_cal_controls cs35l41_calibration_controls = {
 	.checksum =	CAL_CHECKSUM_DSP_CTL_NAME,
 };
 
-enum cs35l41_hda_fw_id {
-	CS35L41_HDA_FW_SPK_PROT,
-	CS35L41_HDA_FW_SPK_CALI,
-	CS35L41_HDA_FW_SPK_DIAG,
-	CS35L41_HDA_FW_MISC,
-	CS35L41_HDA_NUM_FW
-};
-
-static const char * const cs35l41_hda_fw_ids[CS35L41_HDA_NUM_FW] = {
-	[CS35L41_HDA_FW_SPK_PROT] = "spk-prot",
-	[CS35L41_HDA_FW_SPK_CALI] = "spk-cali",
-	[CS35L41_HDA_FW_SPK_DIAG] = "spk-diag",
-	[CS35L41_HDA_FW_MISC] =     "misc",
-};
-
 static bool firmware_autostart = 1;
 module_param(firmware_autostart, bool, 0444);
 MODULE_PARM_DESC(firmware_autostart, "Allow automatic firmware download on boot"
@@ -173,24 +159,19 @@ static int cs35l41_request_firmware_file(struct cs35l41_hda *cs35l41,
 	*firmware = NULL;
 	if (spkid > -1 && ssid && amp_name)
 		*filename = kasprintf(GFP_KERNEL, "cirrus/%s-%s-%s-%s-spkid%d-%s.%s", CS35L41_PART,
-				      dsp_name, cs35l41_hda_fw_ids[cs35l41->firmware_type],
-				      ssid, spkid, amp_name, filetype);
+				      dsp_name, CS35L41_HDA_FW_ID, ssid, spkid, amp_name, filetype);
 	else if (spkid > -1 && ssid)
 		*filename = kasprintf(GFP_KERNEL, "cirrus/%s-%s-%s-%s-spkid%d.%s", CS35L41_PART,
-				      dsp_name, cs35l41_hda_fw_ids[cs35l41->firmware_type],
-				      ssid, spkid, filetype);
+				      dsp_name, CS35L41_HDA_FW_ID, ssid, spkid, filetype);
 	else if (ssid && amp_name)
 		*filename = kasprintf(GFP_KERNEL, "cirrus/%s-%s-%s-%s-%s.%s", CS35L41_PART,
-				      dsp_name, cs35l41_hda_fw_ids[cs35l41->firmware_type],
-				      ssid, amp_name, filetype);
+				      dsp_name, CS35L41_HDA_FW_ID, ssid, amp_name, filetype);
 	else if (ssid)
 		*filename = kasprintf(GFP_KERNEL, "cirrus/%s-%s-%s-%s.%s", CS35L41_PART,
-				      dsp_name, cs35l41_hda_fw_ids[cs35l41->firmware_type],
-				      ssid, filetype);
+				      dsp_name, CS35L41_HDA_FW_ID, ssid, filetype);
 	else
 		*filename = kasprintf(GFP_KERNEL, "cirrus/%s-%s-%s.%s", CS35L41_PART,
-				      dsp_name, cs35l41_hda_fw_ids[cs35l41->firmware_type],
-				      filetype);
+				      dsp_name, CS35L41_HDA_FW_ID, filetype);
 
 	if (*filename == NULL)
 		return -ENOMEM;
@@ -589,7 +570,7 @@ static int cs35l41_init_dsp(struct cs35l41_hda *cs35l41)
 	}
 
 	ret = cs_dsp_power_up(dsp, wmfw_firmware, wmfw_filename, coeff_firmware, coeff_filename,
-			      cs35l41_hda_fw_ids[cs35l41->firmware_type]);
+			      CS35L41_HDA_FW_ID);
 	if (ret) {
 		cs35l41_set_default_tuning_params(cs35l41);
 		return ret;
@@ -1248,7 +1229,7 @@ static int cs35l41_smart_amp(struct cs35l41_hda *cs35l41)
 	}
 
 	dev_info(cs35l41->dev, "Firmware Loaded - Type: %s, Gain: %d\n",
-		 cs35l41_hda_fw_ids[cs35l41->firmware_type], cs35l41->tuning_gain);
+		 CS35L41_HDA_FW_ID, cs35l41->tuning_gain);
 
 	return 0;
 
@@ -1330,38 +1311,6 @@ static int cs35l41_fw_load_ctl_put(struct snd_kcontrol *kcontrol,
 	return 1;
 }
 
-static int cs35l41_fw_type_ctl_get(struct snd_kcontrol *kcontrol,
-				   struct snd_ctl_elem_value *ucontrol)
-{
-	struct cs35l41_hda *cs35l41 = snd_kcontrol_chip(kcontrol);
-
-	ucontrol->value.enumerated.item[0] = cs35l41->firmware_type;
-
-	return 0;
-}
-
-static int cs35l41_fw_type_ctl_put(struct snd_kcontrol *kcontrol,
-				   struct snd_ctl_elem_value *ucontrol)
-{
-	struct cs35l41_hda *cs35l41 = snd_kcontrol_chip(kcontrol);
-
-	if (ucontrol->value.enumerated.item[0] < CS35L41_HDA_NUM_FW) {
-		if (cs35l41->firmware_type != ucontrol->value.enumerated.item[0]) {
-			cs35l41->firmware_type = ucontrol->value.enumerated.item[0];
-			return 1;
-		} else {
-			return 0;
-		}
-	}
-
-	return -EINVAL;
-}
-
-static int cs35l41_fw_type_ctl_info(struct snd_kcontrol *kcontrol, struct snd_ctl_elem_info *uinfo)
-{
-	return snd_ctl_enum_info(uinfo, 1, ARRAY_SIZE(cs35l41_hda_fw_ids), cs35l41_hda_fw_ids);
-}
-
 static void cs35l41_remove_controls(struct cs35l41_hda *cs35l41)
 {
 	if (!cs35l41->codec)
@@ -1372,9 +1321,6 @@ static void cs35l41_remove_controls(struct cs35l41_hda *cs35l41)
 
 	snd_ctl_remove(cs35l41->codec->card, cs35l41->fw_load_ctl);
 	cs35l41->fw_load_ctl = NULL;
-
-	snd_ctl_remove(cs35l41->codec->card, cs35l41->fw_type_ctl);
-	cs35l41->fw_type_ctl = NULL;
 }
 
 static int cs35l41_add_control(struct cs35l41_hda *cs35l41,
@@ -1401,16 +1347,8 @@ static int cs35l41_add_control(struct cs35l41_hda *cs35l41,
 
 static int cs35l41_create_controls(struct cs35l41_hda *cs35l41)
 {
-	char fw_type_ctl_name[SNDRV_CTL_ELEM_ID_NAME_MAXLEN];
 	char fw_load_ctl_name[SNDRV_CTL_ELEM_ID_NAME_MAXLEN];
 	char mute_override_ctl_name[SNDRV_CTL_ELEM_ID_NAME_MAXLEN];
-	struct snd_kcontrol_new fw_type_ctl = {
-		.name = fw_type_ctl_name,
-		.iface = SNDRV_CTL_ELEM_IFACE_CARD,
-		.info = cs35l41_fw_type_ctl_info,
-		.get = cs35l41_fw_type_ctl_get,
-		.put = cs35l41_fw_type_ctl_put,
-	};
 	struct snd_kcontrol_new fw_load_ctl = {
 		.name = fw_load_ctl_name,
 		.iface = SNDRV_CTL_ELEM_IFACE_CARD,
@@ -1427,17 +1365,11 @@ static int cs35l41_create_controls(struct cs35l41_hda *cs35l41)
 	};
 	int ret;
 
-	scnprintf(fw_type_ctl_name, SNDRV_CTL_ELEM_ID_NAME_MAXLEN, "%s DSP1 Firmware Type",
-		  cs35l41->amp_name);
 	scnprintf(fw_load_ctl_name, SNDRV_CTL_ELEM_ID_NAME_MAXLEN, "%s DSP1 Firmware Load",
 		  cs35l41->amp_name);
 	scnprintf(mute_override_ctl_name, SNDRV_CTL_ELEM_ID_NAME_MAXLEN, "%s Forced Mute Status",
 		  cs35l41->amp_name);
 
-	ret = cs35l41_add_control(cs35l41, &fw_type_ctl, &cs35l41->fw_type_ctl);
-	if (ret)
-		goto err;
-
 	ret = cs35l41_add_control(cs35l41, &fw_load_ctl, &cs35l41->fw_load_ctl);
 	if (ret)
 		goto err;
@@ -1537,8 +1469,6 @@ static int cs35l41_hda_bind(struct device *dev, struct device *master, void *mas
 
 	strscpy(comp->name, dev_name(dev), sizeof(comp->name));
 
-	cs35l41->firmware_type = CS35L41_HDA_FW_SPK_PROT;
-
 	if (firmware_autostart) {
 		dev_dbg(cs35l41->dev, "Firmware Autostart.\n");
 		cs35l41->request_fw_load = true;
diff --git a/sound/hda/codecs/side-codecs/cs35l41_hda.h b/sound/hda/codecs/side-codecs/cs35l41_hda.h
index 56ec07c0bb74..6fea4b2ad0ac 100644
--- a/sound/hda/codecs/side-codecs/cs35l41_hda.h
+++ b/sound/hda/codecs/side-codecs/cs35l41_hda.h
@@ -73,11 +73,9 @@ struct cs35l41_hda {
 	unsigned volatile long irq_errors;
 	const char *amp_name;
 	const char *acpi_subsystem_id;
-	int firmware_type;
 	int speaker_id;
 	struct mutex fw_mutex;
 	struct work_struct fw_load_work;
-	struct snd_kcontrol *fw_type_ctl;
 	struct snd_kcontrol *fw_load_ctl;
 	struct snd_kcontrol *mute_override_ctl;
 
-- 
2.43.0

