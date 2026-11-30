Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.152.168
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796037593;
	b=I8iasaS4Pzjqn3zdoYBGG1//9rRSIc6FcvxCMkKsMtZaYtarHp1uzoDC8N0mFjDbjxDa
	 2XEso+hduFyrwRib+T5sMagxGZPStkYz0+3alM4gT3bGD7IiyKYtLMvcSeqNH0pzZevAQ
	 pFbpnDXdzkTsQl2vvXKMnNBMbLW2/so9sOeohPV7K8GApsDXrcXknlubZ7X1WNhtuNhCU
	 IXfk8ZGhGFI/emntRNBrw8DCpqKy7qofG06kawibdmytNRSGTKvvUUYEo2K2TFmMFjhr2
	 MMl48p6sRaTspTScdl8oOt3M+5q2J3iKOGGKE3pjHdTTh4epY9U0it94l31qqDTTpVw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796037593;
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
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Reason;
	bh=Kfh4zq3KX5Gmsu8YpDvUR/bnDsATCbWlsCl7jM8C4TI=;
	b=ykLeyUFfQv2yeTy+1jyd2mSkfEPX/Vs3TXJHi0pczTfxqqGoPBR97/rysh7ocJVnybty
	 iLKpRDlLxuL1unMz8xHdBacyUrwfxSPS2dj4PENCTpO99CiKZc0syHibCYe7vQqta81Pu
	 /y1Zhg0+XhQ3cvjLUg/7eRlR94NPWBIFEsayLWHATlDzYmGgvIsqozBgJ1aB+tZpyxMym
	 PzKhFiI8k/gY476+hokW2Zvk0JSDWF0PWLhEkvdeH/glh6LHM5YK/rMXHlAtQ1gq3+jzk
	 8vaguxe05BzWbqof28JTbCWawuiIL/ERXYqTcQzSaBJFIm068Fx6O3vQw5L/p7DuqmQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=opensource.cirrus.com;
	spf=pass smtp.mailfrom=opensource.cirrus.com;
	dkim=pass header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=TKHL5FVM;
	dkim=pass header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=BKGG3k94;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.152.168
Received: from mx0b-001ae601.pphosted.com (mx0b-001ae601.pphosted.com [67.231.152.168])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50D74606A31C;
	Mon, 30 Nov 2026 11:19:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50D74606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=TKHL5FVM;
	dkim=pass (1024-bit key, unprotected) header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=BKGG3k94
Received: from pps.filterd (m0077474.ppops.net [127.0.0.1])
	by mx0b-001ae601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUAcRvh3733186;
	Mon, 30 Nov 2026 05:19:22 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cirrus.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	PODMain02222019; bh=Kfh4zq3KX5Gmsu8YpDvUR/bnDsATCbWlsCl7jM8C4TI=; b=
	TKHL5FVM3nYGQQ2HMlwV7Z3BHNedpI05XfMz8sFBrekjROtWhrNxoWiTFsj3L+XE
	fFVlp7kGLQ211qeassqQY3WKM1FBTtHNp3UKtyg6Wzb0FliFSSJtYnfG6klulfOc
	CRHLLpjCi2GuwhU8zh1VSnZytHdo7hfzsTw98USqBqm9HynCnBKIuJwx36frJ2zf
	oMdp2VErQeFZOr7D5MvjoLY4xQwaicJ2A65QxQxKT87Cywdp5ZZrkS1ATPjaydjr
	lWT99qJUYtxgiUaDL8jOTFJj4vWUzrAEL2A4Gs41T/q/+Nn2EDsKSQzJqfgkldDu
	yKimGsQKad5ovo55S34qqw==
Received: from cy3pr05cu001.outbound.protection.outlook.com (mail-westcentralusazon11023121.outbound.protection.outlook.com [40.93.201.121])
	by mx0b-001ae601.pphosted.com (PPS) with ESMTPS id 4j7v91a18h-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 30 Nov 2026 05:19:21 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=KtI+QmNpnOM3rX4je8z+8CLr8Z+p4uor5m49GPpYQz8TbCZRa1mm41b0vuitMiCwPdgbCY5rNLfA0yo7SzvgvCVZlvj7+0TUFW6r2qkb9RCH2zbSL5m9w2ynbg8rWPaabW8cCa+sj9xnrMilU7p7F6LEC5G5t0Q5W3SyuLvq3HaKvsnsZXh9ixuSciBMEbEnUO1LGak6rLIn18bgIwbl6LnUYx1QbUgQ6n3NI15ockhx+NlAQXRn8eBc0Q9+t9Cav1SxTc7EkMNhjmKcLa7kDC9iDZ+Ik7xa8pUMk5pNPJsshqjyskwWbLPX+WjTDlRk8JrXLSyiL/Q1s2/v6HOM+Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Kfh4zq3KX5Gmsu8YpDvUR/bnDsATCbWlsCl7jM8C4TI=;
 b=uz97tipacB1hdcqqRMblrR9ju3ruvp89NdaMzffYMj4eM+KhVs72n5/zqeh+D6pbsDXLc1tXfMfZANvlfkFyvkEke3E8IImUHib77Aq0wo5BsvOYA6A82gmuGb5k8kGM/7Nx1RJzyfbIRLIhIZFCLENk88qo/gx42yWEl5lGIcGgsLpPliDHj011xG/o5R4Xkn/QavkTC2Jd5XU/3QeI2GwkqCS+ZeiQl0VoX8RtBKezj9NHNvVoQZLiYt0kO0iDy1tOuipvYqY5SlGaXspDq4tDi9YNqif78B5WhqRTUdLTZjOFb8SgbkIwypFSkr8CuvbH5bl+Ox+PqZdTYr2CTQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=softfail (sender ip
 is 84.19.233.75) smtp.rcpttodomain=cirrus.com
 smtp.mailfrom=opensource.cirrus.com; dmarc=fail (p=reject sp=reject pct=100)
 action=oreject header.from=opensource.cirrus.com; dkim=none (message not
 signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=cirrus4.onmicrosoft.com; s=selector2-cirrus4-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Kfh4zq3KX5Gmsu8YpDvUR/bnDsATCbWlsCl7jM8C4TI=;
 b=BKGG3k94sl/AXglnpydiYOUW8bCw6fmvqS82E9LqFqoYc9sJqby/HJ9IC8IWAWYPlbZ8acTa7lFyqviUlkMcaJyb97+nvK2CggeiOD1bclTIO4b/+9490itwVFrN9N/4ZhvbRFSh3WUO42Qu7J56H9vQDzEU1gZjvvEgpwR0LQU=
Received: from BN1PR12CA0009.namprd12.prod.outlook.com (2603:10b6:408:e1::14)
 by CH8PR19MB825567.namprd19.prod.outlook.com (2603:10b6:610:31e::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 11:19:16 +0000
Received: from BN5PEPF0004698E.namprd02.prod.outlook.com
 (2603:10b6:408:e1:cafe::7f) by BN1PR12CA0009.outlook.office365.com
 (2603:10b6:408:e1::14) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.13 via Frontend Transport; Mon,
 30 Nov 2026 11:19:16 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=softfail (sender
 IP is 84.19.233.75) smtp.mailfrom=opensource.cirrus.com; dkim=none (message
 not signed) header.d=none;dmarc=fail action=oreject
 header.from=opensource.cirrus.com;
Received-SPF: SoftFail (protection.outlook.com: domain of transitioning
 opensource.cirrus.com discourages use of 84.19.233.75 as permitted sender)
Received: from edirelay1.ad.cirrus.com (84.19.233.75) by
 BN5PEPF0004698E.mail.protection.outlook.com (10.167.245.43) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.5
 via Frontend Transport; Mon, 30 Nov 2026 11:19:16 +0000
Received: from ediswmail9.ad.cirrus.com (ediswmail9.ad.cirrus.com [198.61.86.93])
	by edirelay1.ad.cirrus.com (Postfix) with ESMTPS id 0EF18406540;
	Mon, 30 Nov 2026 11:19:15 +0000 (UTC)
Received: from [198.90.208.12] (ediswws06.ad.cirrus.com [198.90.208.12])
	by ediswmail9.ad.cirrus.com (Postfix) with ESMTPSA id 05E7782024C;
	Mon, 30 Nov 2026 11:19:15 +0000 (UTC)
Message-ID: <04ea4610-91ba-48ad-8b70-37d2fcc81df1@opensource.cirrus.com>
Date: Mon, 30 Nov 2026 11:19:14 +0000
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
Subject: Re: [PATCH 0/2] soundwire: Suspend and resume asynchronously
To: Paul Menzel <pmenzel@molgen.mpg.de>, Vinod Koul <vkoul@kernel.org>,
        Bard Liao <yung-chuan.liao@linux.intel.com>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org,
        patches@opensource.cirrus.com
References: <20261127150101.48880-1-pmenzel@molgen.mpg.de>
Content-Language: en-GB
From: Richard Fitzgerald <rf@opensource.cirrus.com>
In-Reply-To: <20261127150101.48880-1-pmenzel@molgen.mpg.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN5PEPF0004698E:EE_|CH8PR19MB825567:EE_
X-MS-Office365-Filtering-Correlation-Id: d46d29f3-caee-4942-1cb0-08df4ed3c542
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|61400799027|36860700016|23010399003|376014|82310400026|10067099003|56012099006|11063799006|261022105027099003|261022075727099003|261026121527099003|261026140227099003|261028144727099003|261009223027099003|18002099003|22082099003|16102099003;
X-Microsoft-Antispam-Message-Info:
	SJpGag0UIMKg3H/8ce4gBKahQpwoBIgrt7f5TpefZb3l8fegoxnWvQNYvrs3Yb2kBfNnuTSapMcFDY8RpLowVpWVywHhWkuWjC0/KTybp1CwFN+8MPC8SrRWSq3nwDpnf87ZSMfefrfd5ltpU+5f0hVPcGCVfxl89PQZeQ1l7V45Z7UExBwJUAdFhRr6FvOGbqvxbHGmKlPJYMiW13hXPdkOM7ja/k7AVwBfPh8GJSUwKDUNf/WcUHIwrNDOBTTTkIlfY+EmG1bGZZ9AWfclhRRGbjOgH8y9HJtZxMpPtCedS0mjD+XApxgACHXl0GylYY4Xal7iGgR2XSgo3UuNKYnIzqhduzjZ9B64dd+0MTInlCMfWUHBn2OHdiWOW6NKUWRj8umOIJEG8f5yse1NglwkPFVJrlQBN2sJOAWhopQ7XnBc5mPSzLFGHWWLUJnFt/ALYH8DYwoWJhlp9IPRgyIWoRVmE4XBM0zxlY70jxtMF2B+SqW1KzUj/5S/18k4BHKINBIH6Tf38phsFn17LxD7PTxNilNJ9mMDu5Cp9dQanJZSA1LnP02w+5mMLkwsHBvc8sN2zFANkIvGFyjf7/pUwdcFNRt/Ou8rjIGlI60U1JOw9EQxtvPEEgMSAHVhHz6fybFoCKaW+Fl2ztmvRpUmZhzch4V+diKGX/pHCNqTUWD+0S59wsl6WlVJ2oKZCAFNPx+oXapWOjfAuQXHyw==
X-Forefront-Antispam-Report:
	CIP:84.19.233.75;CTRY:GB;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:edirelay1.ad.cirrus.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(61400799027)(36860700016)(23010399003)(376014)(82310400026)(10067099003)(56012099006)(11063799006)(261022105027099003)(261022075727099003)(261026121527099003)(261026140227099003)(261028144727099003)(261009223027099003)(18002099003)(22082099003)(16102099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	lJkkVcKRYiIRS5EcPNGPcSJyxoUqwa1m4BolUFku9uNpBllsXqN9tFs9GF1G12+dEus5BvgohQJ2UAdsSkMgp460PTBIzyp7CwLr3wpwRwKbQOn5qxOToUUrT/Y6gkXzSiqJPjEDbzFjqH/JVh/LqGiTQMzAJ5zfnKkH4Ch2rQQ/7wvhXsBefc36igFzv24R0GyAR3KgTxCxnmQ36eNm8g+5DZQ7ypi3ZIN4eZE/ZdkKfYFEgFTFcZV6gZWKz+riXpX9RJ+387UNYVDtHCO5O0eLHOjFU932Fpf7YnQAIn1kovFFuQq4HSVy4igJIptcPqWe3mNqzYU5bMnSu/5CXXHuKE3rrf8Tjs5qmUdOnTW7xXiHxAhMTJ1k49IT8lhUWt92ntT8HZxxfDiOQrL6jPcm3jXUmyKXm2A7HvmOqmIfDVrs0yvF84GWDa3zUF4E
X-Exchange-RoutingPolicyChecked:
	ZBcE4QaS20voOkMRlRnoeZrXV7KcwKUZea8Zj/QY3zG6Zjq3EPl3oN0utNMEqOoVmKFal9LmeqXwrFAP+PzbQ4bnKl0tAuP6hhdfK8A97erdTRiqSYRvEm5zIflTjQZdYYF9OIeCHJeH2kCvJXyAArQie2wj6IfMiABBDYYJN4m3s4L0Rw4YfCaqoC9g4FpbA6eGqcdy604W7E6KvsA4gCBK68spUWn3RJic47gdYjve492DW0fh+QhD1OUxIvx9df5uMChgnyTcS+TGxX01a6KbyJ+trf0jJCDN04iBrcQSai9yQVfi19iRhxhdZV/WFWAFrI1lNCaucns/EwNhOQ==
X-OriginatorOrg: opensource.cirrus.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 11:19:16.2266
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: d46d29f3-caee-4942-1cb0-08df4ed3c542
X-MS-Exchange-CrossTenant-Id: bec09025-e5bc-40d1-a355-8e955c307de8
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=bec09025-e5bc-40d1-a355-8e955c307de8;Ip=[84.19.233.75];Helo=[edirelay1.ad.cirrus.com]
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TreatMessagesAsInternal-BN5PEPF0004698E.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH8PR19MB825567
X-Authority-Analysis: v=2.4 cv=SvsFe/O0 c=1 sm=1 tr=0 ts=6b0d5bb9 cx=c_pps
 a=0rRmVCaqev1jNxcJeZKYQQ==:117 a=h1hSm8JtM9GN1ddwPAif2w==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s63m1ICgrNkA:10 a=RWc_ulEos4gA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=iX4cTi3TZMoOKdANLEfx:22 a=KfkQE9S9VqCBgivYGm0O:22
 a=kfavlcVo2oJlgY_ydtcA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: kn9AzZkeJaFXG5Qhj_rJRnrlj2iTS7HG
X-Proofpoint-ORIG-GUID: kn9AzZkeJaFXG5Qhj_rJRnrlj2iTS7HG
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA0NCBTYWx0ZWRfX8yUQ+VHlrJ+t
 svFnYCjJ36vWssjS3MQT1lrvl4XTF90c+LpjRnyypIN/wSxgKZNg40AANLv+wFa6QQ69y1lF7Im
 PqR2s7EZ0HcJoleqSEpVqnpL4bKMHGA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA0NCBTYWx0ZWRfXzmLfHJCFCiY4
 OpPoXTJu/DtH6MsTnHOf+tWcFjSnKkbCbcCqmzWtU9DkQiybm/fkijYYMZXjftnLCrUUethQNzu
 QslO5eVxYdxdd4wyz9U0RqCQe/DvN/5P2lS0KMrNEkb0Kl5PSdjLqv2j8QPlCk8SDCCysz9TRTj
 ATURUos2uFVrS1CdxVSzNmbxNDvBDtM5hzbzBM438f8sRTKooeUNHP6x+epbzn9CSSYf0NKbhTd
 6mN2gu7ICjES8Ulj5L3QpS/HLmwePAKX+/GqiYq8XjMg45qAuiPYnU7Q0flBQ+g/13uHm45TCIg
 SSd4LrWNZMib24QbBuoxRbEkE4a/S6KWj8wgWouWQ10zUUu61tXqEBXauU5T+D4aTIJSHjDbJJh
 0Zhm1KzlI8geIE68k5KQ8TYPLOJdUilCgk8Om45WZXs68r/VeSDj3JYMHQZclVBfucBI/Cu/yJt
 HPdiJ/dsKYGSKUFikVg==
X-Proofpoint-Spam-Reason: safe

On 27/11/2026 3:00 pm, Paul Menzel wrote:
...
> Their span is 28.9 ms. With both patches, the callbacks overlap, and the
> span drops to 17.1 ms (median of five s2idle cycles each, sleepgraph with
> the device callback trace events). It is on the critical path of the resume
> with the panel on, right behind SOF, which waits for i915 through its
> device link.
> 
> Patch 1 marks the generic manager and peripheral devices, patch 2 the Intel
> link devices. The SHIM registers are shared by the links; patch 2 explains
> why the multi-link SYNC arm and SYNCGO sequence in intel_start_bus()
> tolerates two links interleaving. It is the part I am least sure about, so
> please check it. The second link’s power-up waits on shim_lock, so in 49 of
> 50 traced cycles the start-up was serial anyway; in one cycle both links
> were armed before the first SYNCGO, and the bus came up fine. If you
> prefer, I can serialize intel_start_bus() across links instead; it takes
> about 0.1 ms per link.
I cherry-picked these two patches onto torvalds/master and asked Claude 
Opus-5.5 to review them. Here is Claude's review:

HEAD~1 looks safe on 7.4. HEAD carries one real risk: a cross-link race 
in the Intel arm/SYNCGO sequence. I found no codec driver whose 
suspend/resume relies on synchronous PM, and no deadlocks.

1. HEAD: arm and SYNCGO are not atomic across links (main concern)

• Where: intel_start_bus() arms at intel_bus_common.c:30 and issues 
SYNCGO at :41; intel_start_bus_after_reset() does the same at :108 and 
:135. Arm and SYNCGO take shim_lock separately, and one SYNCGO clears 
the arm bit (CMDSYNC) for every link (intel.c:525).
• Who is affected: with async links, intel_resume() starts every link 
concurrently on every resume. multi_link is on by default 
(intel_auxdevice.c:407-417), so this covers every Intel system with two 
or more links, on both cAVS and ACE2.x.
• Bad ordering: link B arms, link A's SYNCGO clears B's arm, then B 
writes the CONFIG_UPDATE that applies its sdw_cdns_init() settings, 
which turn on multi-master (MMASTER) mode (cadence_master.c:1481), 
without being armed.
• Unarmed CONFIG_UPDATEs are routine once a link is already in MMASTER 
mode: exit_reset (cadence_master.c:1182), clock stop (:1737) and clock 
restart (:1812).
• The update that first enters MMASTER mode is the one the comment 
"follow recommended programming flows to avoid timeouts when gsync is 
enabled" protects.
• The commit message says such an update is "applied right away", but 
its 50-cycle trace never produced this ordering.
• If it fails: you get "cannot start bus during resume" 
(intel_auxdevice.c:754). The link is powered down and runtime PM stays 
disabled, because intel_suspend() disabled it (:653) and the re-enable 
at :765 is skipped. Every codec on that link then times out until the 
driver is rebound.
• Runtime resume: the commit message notes runtime resume isn't 
serialized either. That's true, but it needs runtime resumes on two 
links to coincide. HEAD makes this concurrency happen on every system 
resume.
• Suggested fix: hold a mutex shared by all links of the controller from 
arm to SYNCGO in both start_bus variants. Alternatives are to get Intel 
to confirm the hardware behaviour, or to drop HEAD; only the combined 
gain of both patches was measured.
• Test coverage gaps: ACE2.x, three or more links, and streams 
aggregated across links (e.g. amps split over two links).

2. HEAD~1: ordering is preserved

• Async devices still respect parent→child order and device links, 
including stateless ones, and every PM phase ends with a barrier.
• The card suspending before its components (and resuming after them) 
depends on the card→component link at soc-core.c:1826. That link was 
added by 0f54ce994b23 in v7.2. These patches must not be backported 
without it.
• If creating that link fails, ASoC only prints a warning. Codecs could 
then suspend while streams are still running.

3. Codec drivers

• cs35l56 firmware-idle wait (cs35l56-sdw.c:394-420): still correct.
• The card link means every amp is in PS3 (and has stopped streams) 
before any amp's suspend runs.
• The first instance that needs the wait sleeps while holding the mutex, 
and the other instances block on it.
• The bus is only reset at resume, which is after the suspend-phase barrier.
• cs35l56 shared RESET: asserted in suspend_late and released in 
resume_early, so it depends only on phase barriers, which still hold.
• Other drivers: cs42l43, the SDCA class driver and wcd9378, Realtek, 
tas2783, tac5xx2, sn624x, es9356, max98373 and cs42l42 only keep 
per-device state. rt1320's BPT firmware transfer is not called from its 
PM callbacks.
• Qualcomm and AMD: effectively unaffected.

4. Already present before these commits

• The read-modify-write of the write-1-to-clear WAKESTS register clears 
other links' wake bits (intel.c:322, intel_ace2x.c:526).
• Neither platform polls SYNCGO, so the ACE2.x "SyncGO clear failed" 
message (intel_ace2x.c:651) is misleading.
• Neither commit message mentions the dependency on 0f54ce994b23.
