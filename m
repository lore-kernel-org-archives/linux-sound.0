Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.149.25
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796978632;
	b=S1reNx4wd2GTHI5SBGQprdbiHqSbtn/8YZGgHrzHqelkG+ssiKmhQsyhM5WcIvyBRDaU
	 yx/S2H1eW9Qzs2Hyu3mOzm/l5N2OwXO12X2L5Ezf5XS3It0nJBodrT1YqHnfMWuxevDDB
	 ZYqv5v+EPHYltuicGSX6+g+M8Cw8s1SZSnbZ9tFCoDdnqEdx/QymOgu2SCypnHuVVFsDN
	 WsYp6Q7XjtJQ8CoWHvfNX2x/4prz1Uh8biFD7GYAyX2eaqlEQwiKWtgmrwpYsxy4nfarz
	 2Gv25wLDC2338MhjRLJk710cHilKIjstCyRl/eLK/bQfdXjqP3oBOXrEFT5oRFMrhAQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796978632;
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
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Reason;
	bh=PArI+N7gM9iubUi9Pazms5Uof906rUOQAab9hKvh7sQ=;
	b=He67F8473MPrcZhbxvmAkpDojR0OQ49jau6KFPZxNSUN6NlksD2tK1qTjv21VfJI4A35
	 66kyiD9eWixnUtcR9agH8TTwF8tWaXABG+UkkNX6Nncq837+XDMYLFGHIghaXg0Z4TNlQ
	 DNoPkOt7xG0zBgniD4pdgBbSLz5/mCZnWqOZjw8RqDce+9Urb515eWVTainuqSVwPcjZj
	 lGDlEiiN9s5K6MocsrIcq9dV6hxEZuRxwXOFmpkGYFt1djzB9si0yLAg4DcfUFH78Us0G
	 Rz+b+KW8JLiDoVHBpM2nMcDFTa7XeS1iqH/FABndj5w18u4mMHM+IU0/lfijfGDcdJQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=opensource.cirrus.com;
	spf=pass smtp.mailfrom=opensource.cirrus.com;
	dkim=pass header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=MaTki7Gy;
	dkim=pass header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=Q1Gm9XUl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.149.25
Received: from mx0b-001ae601.pphosted.com (mx0a-001ae601.pphosted.com [67.231.149.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8989606A32E;
	Fri, 11 Dec 2026 08:43:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8989606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=MaTki7Gy;
	dkim=pass (1024-bit key, unprotected) header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=Q1Gm9XUl
Received: from pps.filterd (m0077473.ppops.net [127.0.0.1])
	by mx0a-001ae601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8QWoD604248;
	Fri, 11 Dec 2026 02:43:33 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cirrus.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	PODMain02222019; bh=PArI+N7gM9iubUi9Pazms5Uof906rUOQAab9hKvh7sQ=; b=
	MaTki7Gy/GSW6T08XuIqeO4J55nl7bQzJh1256Gx7tpozyScwY4thJsVDH35hXYq
	vX3a9oipXXlKwPLVdQHZK2anN3pmvIZ1UnbK3s1qTvqiK6cQ1W5iRVuCN9vv9qkN
	+2For7K1eU0Qel3REH95d/vsGdpQtikFy/Rfvm2PCH872k+ltS5Y4va8jELhrg/D
	XjJuSFq23Tz2Fze9yfyA6fMJyiO6JBfJPfs+ko5PoEyiQ0y5+sWblpv2n5P4C2el
	TTBU7UWL3vcGBopOuKhcz2xC5FSq8nSMTVdwQ64gr5+eW2JauK7bi9Kgug22hTfO
	xbNpEagi2KDXJk/BUy2uPQ==
Received: from sn4pr0501cu005.outbound.protection.outlook.com (mail-southcentralusazon11021078.outbound.protection.outlook.com [40.93.194.78])
	by mx0a-001ae601.pphosted.com (PPS) with ESMTPS id 4jg9a287aq-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 11 Dec 2026 02:40:34 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=lVHCwZdGnbSGMaR7l+qMUdML+wyZHr/m88TjVOKdCyFZ0hoboyXPqJdww9SzQNwJ//IgNt5QtKHJg4SoV/OQuUE59N9kT3FbvdKGlJpOG5i2qjm7vhyDZgjM1YbpqLSOqH0Yzec9QlG48XLm1PcSZpBjkMNAphS427v9inANJtTd+Xf/wXSlr0hU79vBxYgqIHYJxpQ3g4okKb2+qwyUlhG/eaPqNDHspjOm7tfni1Al5HWAjtWTosKl4MeEqAKV61+I8YQDV3PMbw8jE6V/dY78ehVJHg/ux0EXivF8i4Z2WtBD/t71aV34IsjqRopBmbDr7juSq3VKENosd1m9Iw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=PArI+N7gM9iubUi9Pazms5Uof906rUOQAab9hKvh7sQ=;
 b=btQvyZfDt31/OM3x4Vc3wrg5hyM0lUGDk1puMlC10Yyrd5axnPZfBuGSTyto2P4ZeZKjUN3kRyk84k9qZjEPAsce67OEmAJVawCtv5mtiDgJ8W8JPuD2g44jO/e+7HkhAtDfMAAXnbIlASVl80EVqzsIBOiaTp69ux/sPoTlU17KinAHGSTa3mXfFcAZxIhZ73wMcHadlAxb1lK7MwMqP6O/LjA/MrtShIepsEpT9U7tBUifUE1RKlGAG1hDTDh89BUt+Ns0jthd1IWi2+JlLplMzGINkPDH8WgLKPo22YtHCz8tMR2J3X3Qacd9WczMYQ77iRZE7YJRYfWL8fo3Tg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=softfail (sender ip
 is 84.19.233.75) smtp.rcpttodomain=cirrus.com
 smtp.mailfrom=opensource.cirrus.com; dmarc=fail (p=reject sp=reject pct=100)
 action=oreject header.from=opensource.cirrus.com; dkim=none (message not
 signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=cirrus4.onmicrosoft.com; s=selector2-cirrus4-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=PArI+N7gM9iubUi9Pazms5Uof906rUOQAab9hKvh7sQ=;
 b=Q1Gm9XUl4Aei+l0nnS9E0VzMGICFsFlhrSz/Xrq3Y0QyPxHWzdyM04Leu/o1dzzOwMkTatS48fc1UDEc1X7veXFOsGIJiIwpEaG0zYEwPNCTWJ6UyQZ+SJJiI+DzR7e+2jYhGWRk1lBLLqBFlClbF/Q6z8Yl7b7obrUaTvjrLqY=
Received: from PH7PR13CA0017.namprd13.prod.outlook.com (2603:10b6:510:174::13)
 by SJ0PR19MB5432.namprd19.prod.outlook.com (2603:10b6:a03:3e1::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Fri, 11 Dec
 2026 08:39:43 +0000
Received: from CY4PEPF000392DC.namprd03.prod.outlook.com
 (2603:10b6:510:174:cafe::5c) by PH7PR13CA0017.outlook.office365.com
 (2603:10b6:510:174::13) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.2 via Frontend Transport; Fri, 11
 Dec 2026 08:39:43 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=softfail (sender
 IP is 84.19.233.75) smtp.mailfrom=opensource.cirrus.com; dkim=none (message
 not signed) header.d=none;dmarc=fail action=oreject
 header.from=opensource.cirrus.com;
Received-SPF: SoftFail (protection.outlook.com: domain of transitioning
 opensource.cirrus.com discourages use of 84.19.233.75 as permitted sender)
Received: from edirelay1.ad.cirrus.com (84.19.233.75) by
 CY4PEPF000392DC.mail.protection.outlook.com (10.167.247.122) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6
 via Frontend Transport; Fri, 11 Dec 2026 08:39:42 +0000
Received: from ediswmail9.ad.cirrus.com (ediswmail9.ad.cirrus.com [198.61.86.93])
	by edirelay1.ad.cirrus.com (Postfix) with ESMTPS id 6FEA5406554;
	Fri, 11 Dec 2026 08:39:41 +0000 (UTC)
Received: from [198.61.69.100] (unknown [198.61.69.100])
	by ediswmail9.ad.cirrus.com (Postfix) with ESMTPSA id F232D820273;
	Fri, 11 Dec 2026 08:39:40 +0000 (UTC)
Message-ID: <32699a15-6988-43ec-9854-8b1264b59ed1@opensource.cirrus.com>
Date: Fri, 11 Dec 2026 08:39:40 +0000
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
Subject: Re: [PATCH 2/2] ASoC: sdw_utils: cs42l43: Limit headphone volume on
 ASUS UX5406AA
To: Mark Brown <broonie@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>,
        Takashi Iwai <tiwai@suse.com>,
        Bard Liao <yung-chuan.liao@linux.intel.com>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
        Srinivas Kandagatla <srini@kernel.org>,
        Johan Hovold <johan+linaro@kernel.org>, patches@opensource.cirrus.com,
        linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261210142820.1907103-1-mstrozek@opensource.cirrus.com>
 <20261210142820.1907103-3-mstrozek@opensource.cirrus.com>
 <179692827016.176092.1905669436725775735.b4-review@b4>
Content-Language: en-GB
From: Maciej Strozek <mstrozek@opensource.cirrus.com>
In-Reply-To: <179692827016.176092.1905669436725775735.b4-review@b4>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY4PEPF000392DC:EE_|SJ0PR19MB5432:EE_
X-MS-Office365-Filtering-Correlation-Id: a727fce7-a802-472d-31cb-08df57624d9b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|61400799027|376014|7416014|36860700016|82310400026|23010399003|4143699003|11063799006|9063799003|261009223027099003|16102099003|22082099003|18002099003|10067099003|261026121527099003|261022115727099003|261022075727099003|56012099006|4076005;
X-Microsoft-Antispam-Message-Info:
	oQwsaJDs9nUInd7eQBODVPYtP4nVKfDXokRm32I8BZtfM2D1DG95XXShqzTEETGoTuLGw4YbutVhqXu91atiBAko2ppP5MGBb7U8xenZyjpbqc2hibY+R8yuCi5uZVlNSNdTeGfFAEV7Nn8ZRSe1dQw4Z8ZXTU1yJv+SCSK6NQB2mZ+cY8qvCsX7lG5MgxptNp/OQUywxOJ5UI8/GBlCk4910qG6W1WnA5i4YYUVLpH689xPYYKcb45cRGpfLOJGArolZPIZhb3WogvlUEpD7/gFVm8DW9r/kerhE+elGAsBibOzkdcRP7FVsYhTk75rNhcgxIKCEM04Cp4gzm7o/2a45ZbNhBnw5bScCnI/w9cwafegYiO/1ERww3MOsW33loxSFgVSRk3fZMF6jZZzjlqNlt3oXBmLw2+CYWoaNQWbWYA+47a75XK3jksEiFkZ5j8CRJ0UtG5qhF0bM/BJ5lb2oU6O/Qx3ZTqGyP96/ScilVaYNEo2hqrSAYmFbwgHjE3cNdTyaWXyBXD+stxmTgkfECAY7tDOrDzbd63Cc+ApO6p5ygou1bcn+zvnczeXMZv5Sluy4+uWUW9iBYWkXWbDHO0oycj+7eu6tq8/1j3KSUF/1ggfUJDjZ0g+GXIkw9dP3FN8SWVeyLz2+7W4ZFbpcDs5Ms1jJt2SMq5jUgiiHFvh52f1XWPbQ3anZhdvUuldfm+RKmmy5p20qm2wM+OP1XlsKufWLEIaao+wjk/Vspic2EBeD8X82GHHwjxv
X-Forefront-Antispam-Report:
	CIP:84.19.233.75;CTRY:GB;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:edirelay1.ad.cirrus.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(61400799027)(376014)(7416014)(36860700016)(82310400026)(23010399003)(4143699003)(11063799006)(9063799003)(261009223027099003)(16102099003)(22082099003)(18002099003)(10067099003)(261026121527099003)(261022115727099003)(261022075727099003)(56012099006)(4076005);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	icloekpDoaJLT9gwJuosiMtvS8EzNMhnzKAP0e++nAWeAOALBaokCXcL6Dyj5fe3wTObDXetZNF24mJlOy+jsEZsUCMHEj4WfQC3b9eIr6Mlfg9kwczkXkAX1hKMaCPHeeyzOPxf/ARVnGiyGnK71jQw1Y4U7Y1qYRebWlW+8z2E3M3ppenbKg99s8ryEluPr7+hf8pRhjVKitzRWhUEtU6pbMFuwPOL9H4sDICdbswgTkHxlQPlxwpjYYAUrhDEFKuGQ3fA/FuSTVmAXnzLBgNY1MTG8cllfw5tuPtmr0MZAPimaxjIkz0JbnYGE26VoE8tZgtsTzEMefInI9xYc6yNqEheuuKkPjgiNifz1PWUDcOlhVGJTYkSAJTVERrDVuNJNf+DKDyK263HcibttD10cazfXsHpHq9CCMC7sQx2zgby/AxaYho2KVXcKfEW
X-Exchange-RoutingPolicyChecked:
	WKLCWmH9HupdjPt5QRd1cnF0e7lo4nyX49hzFeOLzdHJoiDZ9FLU9zKCE35kzbYYXgQVF/1Dj5dflqB5GIQr69s4H5WWyWU73mYUBYDhmi2wvlLyVVMdVcvBeho9t8KuWehzxbgRpnRWVS16vps7304Rw0PHKP2nLhgm2Dx82+ZW2P+qm5eMBiCjzAyQ+OmdUgRKbN9JIvhT00PRtzp8HP5bptXQfp0l1Et22OTwiBMy68ATCYLZdFhrM4IyJNxxQOG5gBf9dxTd+D0dPZWl4mxKR/x6dc94U3Lrwff0UZFjhqfmocSsmKdA72G3IM9a37vQTuxB/+mpGOJ+cU++Jg==
X-OriginatorOrg: opensource.cirrus.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 08:39:42.7358
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: a727fce7-a802-472d-31cb-08df57624d9b
X-MS-Exchange-CrossTenant-Id: bec09025-e5bc-40d1-a355-8e955c307de8
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=bec09025-e5bc-40d1-a355-8e955c307de8;Ip=[84.19.233.75];Helo=[edirelay1.ad.cirrus.com]
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TreatMessagesAsInternal-CY4PEPF000392DC.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR19MB5432
X-Authority-Analysis: v=2.4 cv=UbLE26SN c=1 sm=1 tr=0 ts=6b1bb702 cx=c_pps
 a=XqXlOjMxTw5Mth5+b1Cu5Q==:117 a=h1hSm8JtM9GN1ddwPAif2w==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10 a=RWc_ulEos4gA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=iX4cTi3TZMoOKdANLEfx:22 a=Dj2-6B8FqX4mGL0U3gbX:22
 a=9Dsvtt92oDzyWG4A7SEA:9 a=QEXdDO2ut3YA:10 a=zgiPjhLxNE0A:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAzNCBTYWx0ZWRfX038sjG7VcYdW
 hx2f/Mv/Go6C+vgqpeSAaAjONuelPrkj4TJraWXCvcKEAOxXhy/srs23cj+WaLm6KNwQrjGuxzi
 ERpcubWkUiMXl4PkgUEluDkALddsEVM=
X-Proofpoint-GUID: i1KfZLyrni1wGcig29HAPJBF6JHbQInq
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAzNCBTYWx0ZWRfXx5cVuqhobCv2
 ABcyWKElKh+VVauCIrSXiDmArXwI+Hq++yEJ0BFuAKEM+9k0XUCk1QySPLkX7xI0/+EQr2zBJCw
 01JsuB67sCKXh+sHPbOPECv4jovnSNsgL/N2k/MNmvi+7Q7gAi+PNx4t1ZiuzMKPynYP2QE7r/F
 pW2a8gap3Shu/eAGFCb2FjCDTG86ssycVCy1zxTJ4vWJqu8n/h/shsjAPt84LJWCS9qNcrzbx4j
 8tHRQQkYvw1SAmXhi4KQ2AkbO0uv0KP5/N/uuzHDWKAnhHH4HcLsU20yRWcdzVOXqm5NVo/lYEP
 eqxTYr9E4SPwyubSou0GNmNeKzOboBEpHkOfpvs0fbwJtMORuWlZA28xf2r2QfS2Yl8Ngcdc6fm
 /zfD4/S0Lky4oT+0ejuMvORcv4FKAKUzymDypCG2+hTolRdTAqa2fA2z5uDOfKOlwb10v2uQjXD
 sSktV+Ie1ljerLindAw==
X-Proofpoint-ORIG-GUID: i1KfZLyrni1wGcig29HAPJBF6JHbQInq
X-Proofpoint-Spam-Reason: safe



On 10/12/2026 18:44, Mark Brown wrote:

>> +	if (!snd_soc_card_get_pci_ssid(card, &vendor, &device) &&
>> +	    vendor == PCI_VENDOR_ID_ASUSTEK && device == 0x1464) {
>> +
> 
> This feels like it should be looking a value in a table, I can't imagine
> this is the only system that needs a limit.
> 

Due to a specific hardware issue on this particular laptop it is likely 
this is the only one that will ever need it, so thought it might be an 
overkill to do a table for now. Was planning to add a table only if/when 
there is another one - are you OK with that?

Regards,
Maciej
