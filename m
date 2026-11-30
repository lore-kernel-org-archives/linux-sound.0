Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.152.168
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796053891;
	b=NPF+ZyZO2W77ZV4QAknM6MOe8+IhRVYF4ClFPNKPpyG3IHbpK86ybLTzM7XiFPThGTiz
	 mdc+WerH3X2OznxLzV7UzEIPyhGXigYMbRIHYg0M6/M/9EEvyLxlxYKxpmwmB8iKANjkL
	 eQzdStHGuEGBtcR1YfAmSxGMhHtvZZmkzdq7KQ5WdmnJJ07XLi0Sydsc+KMCKDxAufSXS
	 KJ0Cw0VtK+tx9c4VKteR4CrS+4uuVm+f4Fx72AgO/UH+/fs2xxcUV0M1OO8c3Rf906NJt
	 T9H3moG1GwswllNvNNT/7oE6qJYjC3oGQSqCv308AjNlwpDnpG0H3EVIE3/bup5DBLQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796053891;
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
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Reason;
	bh=5QmcrMl3LTOf3Zbp7Zhk2EdPj7sc+FrYlQQzZ1xZmtk=;
	b=0PVCUP8yKDdUdEy4/U2w4OKPPnvjeNu6O8cWsLUT2vyaQRrB6zRMqk6gHbmYdjR4Vv83
	 mIzRDxstZz2+ybltnxKtai89e/mkAYvpX9/GqSimkMcU1/cPxKe77SK6zaGoTOQ8EzpBN
	 gdhxiMUDjfOs5tyrcAB8h1mEhmIvR561sDo+bDvHL3kVzXLD1aOulnPs0S3nZ2cHcCZf8
	 ujAmb2XuCdrVSFayE40JmHk7kpxYz4oI9bNWiGxqq5yvw+pkKgRMxig4U3xe141+fxedx
	 QUmL2VJlAOyM6kNBKRF1IYAtJsNoxojPbGOcdNEabOdnPjRtP41Cxx+xXPWlIC5MMFg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=opensource.cirrus.com;
	spf=pass smtp.mailfrom=opensource.cirrus.com;
	dkim=pass header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=Ffoqdq3T;
	dkim=pass header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=NtGrmLyX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.152.168
Received: from mx0b-001ae601.pphosted.com (mx0b-001ae601.pphosted.com [67.231.152.168])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E160606A31C;
	Mon, 30 Nov 2026 15:51:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E160606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=Ffoqdq3T;
	dkim=pass (1024-bit key) header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=NtGrmLyX
Received: from pps.filterd (m0077474.ppops.net [127.0.0.1])
	by mx0b-001ae601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUESAH84122342;
	Mon, 30 Nov 2026 09:51:08 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cirrus.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=PODMain02222019; bh=5QmcrMl3LTOf3Zbp7Z
	hk2EdPj7sc+FrYlQQzZ1xZmtk=; b=Ffoqdq3TTTk8XTTd7UG5JmH19rTiVWnF9f
	d/MF+gP1CnjmpBoKDFMM4LN4LTVTVFi8bvHsL00ggXyQsxGousF761jzQt/x9BA8
	WsWF9J+yawwuianhMTsasiqdtRTFBDPY/WSDS4fHVS0DZeTieRuSy5C05cNKk8sm
	Af0aEXunaCZ1LxKUAZzujVo/lDdu2VqqjiCBzUszkNh4KFmUuHWX70gTzQAQESnk
	6GdqXvPVeibx9bNvs3T+JGBx2fK00aW7RH4BygLf9x3buzLMtvTjXx8XTAcvxMhb
	M2vDWn8eNOPazqXs0Ii1qcNmzxoeWzw4geeUdjquTht5qoMWw1rw==
Received: from bn1pr04cu002.outbound.protection.outlook.com (mail-eastus2azon11020100.outbound.protection.outlook.com [52.101.56.100])
	by mx0b-001ae601.pphosted.com (PPS) with ESMTPS id 4j7v91aehm-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 30 Nov 2026 09:51:07 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=llX1TIiqiFGywf2ZNAqZdHDU7nVeM/42oGEIGv9VzrigKeKCId7cDRqCd5ZhZmSaUghCteVeFx/JH49AEsOZYmt2QVfLuEMTwKxSOFGBm+DumrzCl5S2pUkU99/f4h7QXs6uc0N1PIStTc6GgsAaJAQbB6qGsjPfbMUhttlYcWQCpyVmskASOiiAT/wfAF2F3/CJUibEAMOoE021ZMedYT94Vt5b6b/3WknUzCQ8b+ns/6T75vrClTems8IMmMvzt9zJl8OBUH4y8KYIcqbvs02ZrCI9u7b3kBJAj/CsmQg1O6GB5/EPm02qAfv9ob1EhqVK3nXHEWms0I6cwG2BLA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=5QmcrMl3LTOf3Zbp7Zhk2EdPj7sc+FrYlQQzZ1xZmtk=;
 b=Yy9nmypf8aBm9kmNBfZymCJZDotDbUm7nh3FXTC/hzOwV/VUFENtqZC58Yz29D9vUUJU4c1fWXO70k9MJlRqerKnI6nrtfp6ldpUM4tlVu2uz6gkUj2Y759EUUVj0rT9FGwR97qS0vcXFoyCf0uZ/8e6vtgx+aT8ir96fLPc6d9cIpZUmjXuMel/5x4p683qo4O8eg/jDcpc3iVSKITVc92cmevPwKWOHrsqbs8vqBNYSJwH2dBnGJESpvJ9MKSiOmSHf6dHExrVlu4GQ7wq+bctR4nyrLzPfoDfXJMIqmtJgVGLTAHpfZaH5nlKQdiMcCFczsq0NKo/mFTj6A/6vQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=softfail (sender ip
 is 84.19.233.75) smtp.rcpttodomain=fqwqf.xyz
 smtp.mailfrom=opensource.cirrus.com; dmarc=fail (p=reject sp=reject pct=100)
 action=oreject header.from=opensource.cirrus.com; dkim=none (message not
 signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=cirrus4.onmicrosoft.com; s=selector2-cirrus4-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=5QmcrMl3LTOf3Zbp7Zhk2EdPj7sc+FrYlQQzZ1xZmtk=;
 b=NtGrmLyXZMOqQqoyFy9zuZfhUXqxHW4NYzP1FzbYe8RxLRRmKaQ7j37vzsN7mDkGNUI6gpjZ6FUDCIEnPfvsbnMXPB3An+L7emTnLIvdjnT2y/tmLYgizaybWk8k3tGLhvMkrPUT8Moi9mGUK14J71EQjvKdk2nvHrYxZBRN8CE=
Received: from SJ0PR03CA0096.namprd03.prod.outlook.com (2603:10b6:a03:333::11)
 by DM3PPF98F24D752.namprd19.prod.outlook.com (2603:10b6:f:fc00::74a) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.11; Mon, 30 Nov
 2026 15:51:01 +0000
Received: from BY1PEPF0002695D.namprd05.prod.outlook.com
 (2603:10b6:a03:333:cafe::2) by SJ0PR03CA0096.outlook.office365.com
 (2603:10b6:a03:333::11) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.615.14 via Frontend Transport; Mon,
 30 Nov 2026 15:50:57 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=softfail (sender
 IP is 84.19.233.75) smtp.mailfrom=opensource.cirrus.com; dkim=none (message
 not signed) header.d=none;dmarc=fail action=oreject
 header.from=opensource.cirrus.com;
Received-SPF: SoftFail (protection.outlook.com: domain of transitioning
 opensource.cirrus.com discourages use of 84.19.233.75 as permitted sender)
Received: from edirelay1.ad.cirrus.com (84.19.233.75) by
 BY1PEPF0002695D.mail.protection.outlook.com (10.167.244.166) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.5
 via Frontend Transport; Mon, 30 Nov 2026 15:50:56 +0000
Received: from ediswmail9.ad.cirrus.com (ediswmail9.ad.cirrus.com [198.61.86.93])
	by edirelay1.ad.cirrus.com (Postfix) with ESMTPS id 8008E406540;
	Mon, 30 Nov 2026 15:50:55 +0000 (UTC)
Received: from opensource.cirrus.com (ediswmail9.ad.cirrus.com [198.61.86.93])
	by ediswmail9.ad.cirrus.com (Postfix) with ESMTPSA id 620EB822554;
	Mon, 30 Nov 2026 15:50:55 +0000 (UTC)
Date: Mon, 30 Nov 2026 15:50:54 +0000
From: Charles Keepax <ckeepax@opensource.cirrus.com>
To: Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>
Cc: Jiawen Liu <1298662399@qq.com>, Vinod Koul <vkoul@kernel.org>,
        Bard Liao <yung-chuan.liao@linux.intel.com>,
        Jizhou Tong <fqwqf@fqwqf.xyz>, linux-sound@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH] soundwire: fail slave probe if IRQ cleanup cannot be
 registered
Message-ID: <aw2bXjNfmCtis7FC@opensource.cirrus.com>
References: <tencent_768BC420EF74999D8200877ECD2A1BEB0B09@qq.com>
 <fdf0167e-4068-49c4-afbf-2130267ec61d@linux.dev>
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
In-Reply-To: <fdf0167e-4068-49c4-afbf-2130267ec61d@linux.dev>
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BY1PEPF0002695D:EE_|DM3PPF98F24D752:EE_
X-MS-Office365-Filtering-Correlation-Id: cdc67a31-2477-4528-a60e-08df4ef9b949
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|82310400026|36860700016|61400799027|23010399003|4143699003|11063799006|16102099003|22082099003|18002099003|260925021911599003|260925022911599003|260925021311599003|10067099003|56012099006|261028144727099003|261026121527099003|261026140227099003|261022105027099003|261022075727099003;
X-Microsoft-Antispam-Message-Info:
	PfjU0G/x7KzNi6xqK629467I6sbnMbwI15zD1pISNL9vdiX5dt1kTeDfqy7yoUuVIbm6stuQkHvvxMwEHImY7AhxCSAge43Fudo+aLulHvBQw9d9Fsycft3iQpntpjle1Np/JvLIYeqvYTG+j02OeCyQpMKs1H8RRyidBFxWq0K+S8bWz/mr7RdHRQxFjBznX6M4HDeYleV3SJ8Z5szrhDZCzCcdwk7fmvuvCiIqUcIBh8jloxNztbWfZ27YeGuyKnFR8psU6uQFk3P8GeVNdPl8XagtbuJbOoGfGyFREug7qU1V1KleFF50l0jAJKsJL/YxZ6VFyZFVGFZdkuxn0J781gMfdtBt4ojhsz8+kb823h/bYyeZin2XLxix9CzsLr/N++MVsUXH5+ukLLYoNUQ6aromHMd8BHIVTk5jFYo0G0yNH+YGON3paOO7wriLJWwm+zTgkJ6gWZGCQVFy695dfz7AfS7YQALpK2L75UT6Fuw1G/TyzsZykpQloO63JfuLqHbgCw7u44LF4H/9YzRsLVtZhGLPsDi8JAGdy3JAmaH4QjCGOCngUOeqpZp9wZ7k53NfFX1JpP7jYvP+q+1CJfUoW1FTTWuYl6W0thycs6PTCaLMFpIMO3U+qPTpiQNt5UyytUhU2vfDTIxvopCEfLlkC1Hl/qe7mPHFQ+hQWoicYuQH9+fx4zVKNxvmYSLMgAi8HbxgNzgwXCD0jg==
X-Forefront-Antispam-Report:
	CIP:84.19.233.75;CTRY:GB;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:edirelay1.ad.cirrus.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(82310400026)(36860700016)(61400799027)(23010399003)(4143699003)(11063799006)(16102099003)(22082099003)(18002099003)(260925021911599003)(260925022911599003)(260925021311599003)(10067099003)(56012099006)(261028144727099003)(261026121527099003)(261026140227099003)(261022105027099003)(261022075727099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	Lphstl9yn7FeaVUDg0GAfrEId3xm3EyqqQ998iYK3GOGAaMUlD2l0Ckxh5AP523Ry8tHwHBDmRXQxjJpxTRJDoSiAoFOykEYJBe9pzwvbnItwYV/O0EAQ4pddgtPvCWk9HRdh3qZAI15UtLH/j/zvLaflBF6Z1yBJe4aAej4D1wbMcLLv+cJO0hFA9DJZdH4sMU7B1ZKvcrjU94vN1OFrNC3L/xFC/DcMIEFUzTr/QvJII/Z1pnlDTPL6g5Hc34xm8XrKpMhcwMIKTaGSbt/3GIUPu4bfWoilVYYMsycYg4C1IJidkXZp7APIQmhM4lDz9/rUlQn36TekmVF52dxBPPOvI1iZc5ZoJZzuv4ylRBn4OjB38WAlGgHF089VOuUHLEprBTcP26XjcXEs5y1KR0ipYRRNzNZdeccn4qfgMha15nJXOapudhhlRLMrHeB
X-Exchange-RoutingPolicyChecked:
	f3+sitsSdZb/ZVDIkBMeUd5DqL77ueGOBTHdkrkt8ItiYDph6s5hHphvH7ut82J2Kfb4uwBXfRQhGOl1pKn4zPxw7xhOB56/xCkS6j/pbkn2jQcLLc4qi3HjbDuQ/TnPD03DO1fAYE4q48Ev0ST+fmAhZl7i88S/Shx68+MKwhsax4Ix50D3btmhcbebVw4kBDCMOrWCMslGqKNHzUE9rXKO7ZALc82fyObEs+P464zvxYaAsTlY9Vt0SQTat69/dWZz9FW93s1EBaRpal1O6Sm4dTQJ8yYSurZ3pXDE4N/SdzySInY5w5/Cx3r14rr2mtddj8xmnht71uMPfRPwjw==
X-OriginatorOrg: opensource.cirrus.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 15:50:56.9099
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: cdc67a31-2477-4528-a60e-08df4ef9b949
X-MS-Exchange-CrossTenant-Id: bec09025-e5bc-40d1-a355-8e955c307de8
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=bec09025-e5bc-40d1-a355-8e955c307de8;Ip=[84.19.233.75];Helo=[edirelay1.ad.cirrus.com]
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TreatMessagesAsInternal-BY1PEPF0002695D.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM3PPF98F24D752
X-Authority-Analysis: v=2.4 cv=SvsFe/O0 c=1 sm=1 tr=0 ts=6b0d9b6b cx=c_pps
 a=lAmQlIcBCX1LX6OQrMS7ww==:117 a=h1hSm8JtM9GN1ddwPAif2w==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=kj9zAlcOel0A:10 a=zJRp6_cAMcgA:10 a=s63m1ICgrNkA:10 a=RWc_ulEos4gA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=iX4cTi3TZMoOKdANLEfx:22 a=KfkQE9S9VqCBgivYGm0O:22
 a=dZbOZ2KzAAAA:8 a=pEedQYBnhnZyUbm2yE8A:9 a=CjuIK1q_8ugA:10
X-Proofpoint-GUID: yzZMYqevBg9WlaQfO_zCEdVzlXpQ1uQ0
X-Proofpoint-ORIG-GUID: yzZMYqevBg9WlaQfO_zCEdVzlXpQ1uQ0
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA2MiBTYWx0ZWRfX7wCA/k1NPo4E
 abL4dx3oIXUi+mZif9wpu+mxuVg5ImO9hIjafEwKY5gZWYyp5rV2fd42Ejvz2VoSdEOvQg5x85f
 r1UBEcp7/4WGDs/6wnoX+n+O7B/96uU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA2MiBTYWx0ZWRfXwO1XQEWgmqcH
 1u3Uz3xe5Z+tLOGo0JZ1+FBsk6o4XKrlSHRaYcPdP2UkaE35DLfdDAAm5iItErev1UlQcxEvJAa
 SfE4q06gqUKheq0SxUd/NKfxv1uvv7qtlo32fgka9XB6ETutwXSxMjav9Tdkh88DWb3zJt5QaOm
 p91Yd6YQUV17AN8ReHyt1nTThwXf3MRhNDnJatfap86DRMboqyX7dQM+LqrtkvKV7Yo9qBsaCRU
 nZkXmYIdKNPcrPCBaqXN88cte0pRwt7nFGUoxNQeAjw+/kiNXv5Fer9pl9ifuOjhUFvNbrpl5no
 MDTlCsB0YC19d/SLEgeGZa/WmMoHBQiJR04Dq5nTXL1bsxvNkOCVkxNj6S/UmTVmshfcqomMkzr
 7VH/NhMieQyFaVEOdAahTO9gmAW1UlkubYJMbOxQ4UKuKm3Z9i8Dpi8wsCjFM1GzAFzVlnQr61f
 x7CZ7QfhW3m+icDucUw==
X-Proofpoint-Spam-Reason: safe

On Mon, Nov 30, 2026 at 11:18:42AM +0100, Pierre-Louis Bossart wrote:
> On 11/29/26 13:48, Jiawen Liu wrote:
> > sdw_irq_create_mapping() publishes the new virtual IRQ in slave->irq
> > before registering its devres cleanup action. If action registration
> > fails, the reset helper disposes the mapping but the cached IRQ remains
> > nonzero, so the peripheral driver probe receives an invalid IRQ number.
> > 
> > Keep the mapping local until cleanup registration succeeds, clear the
> > cached IRQ when the mapping is disposed, and return registration failures
> > to the bus probe path before invoking the peripheral driver.
> > 
> > Fixes: a5fef9baa87f ("soundwire: bus: Move irq mapping cleanup into devres")
> > Signed-off-by: Jiawen Liu <1298662399@qq.com>
> 
> The changes look ok to me, so here's a
> 
> Reviewed-by: Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>
> 
> The only problem is that there was already a similar submission in "[RFC
> PATCH] soundwire: protect the slave IRQ mapping during alert dispatch",
> with additional locking suggested but no answer provided to my feedback.
> Adding the initial contributor and Charles in the To: list, not sure all
> the interrupt handling problems are solved.

Yeah not really convinced the locking was necessary in the RFC
one, was waiting on the response to your questions too.

> > +	ret = devm_add_action(&slave->dev, sdw_irq_dispose_mapping, slave);
> > +	if (ret) {
> > +		irq_dispose_mapping(irq);

You don't need to free here, add_action calls the dispose if it
fails. But apart from that I think this looks ok.

Thanks,
Charles
