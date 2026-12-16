Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.139.77
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797422510;
	b=nHE1+/8E4o20HGd79+ecGdZg4Wm8ZHOdmJ36UE0pBMmtv6zG5rGYPzfP53CSJaKMT9Wi
	 7lCvja310p+KjDryaMWbG4Dd00LepmEabLeVEGN0l9IbBMA3/uJgsqoLo1wjjf5dshRe6
	 rH9PRjuJRFN58r6waFoQvqDQkViuutR11q12sODPb1ekxtjxvQsvLqu9KYCBD8WUX6r15
	 u74q03qKvz1Zg1YtMxoJXxJnsKrlj5sYpQ3X1DWBJDCtB0Srj5+RQntZ1cajBYFMmfE48
	 +DyhFP69gK8obWCAvCujS8YcUTMBn1wH0uIDeZahR1ffvYY+2lE+E1xxQlog2cTazJw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797422510;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-OriginatorOrg:X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=OsvPXpps1R5qc/6ocD9tenaWec981GuoASbkHfuNprI=;
	b=slmy2t1L3EQkxGUgX33L3zU5iHKinf8l9fhTxqjb0sn67YfPdJCCt3nkSNjN3zh+7rxJ
	 OGKnrGQmLmWg7nSBHhO12A5i+TeVBGx7KwqufETp/J8K0ddgHvAOzK8CzcB3SDJ8Udf0J
	 RFSPT8N9J5/VlURwUlaS7TZGu1Y1B9RtZBX9y625WM44dTPC7TLOa2IGGnjWxF7mfzaK2
	 tuXbN/1D2J57PrOjmwm17MZzNgpTVG6LGFfz7WiMAYnZKgqViLclDD1Qy+q0gtc2Q7/IV
	 Ifsc1Odsc04vmBFgGWz5DRxIRr1odg+meQTgBqAk1cdG5mIW5s+NGeoFcu7ussAvZRg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=jGR9MOlG;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=qsx2cMvy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.139.77
Received: from mx0b-00128a01.pphosted.com (mx0b-00128a01.pphosted.com [148.163.139.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 105EF606A31D
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 12:01:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 105EF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=jGR9MOlG;
	dkim=pass (2048-bit key) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=qsx2cMvy
Received: from pps.filterd (m0375854.ppops.net [127.0.0.1])
	by mx0b-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBd4EA1092764;
	Wed, 16 Dec 2026 07:01:44 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=OsvPXpps1R5qc/6ocD9tenaWec981GuoASbkHfuNprI=; b=jGR9MOl
	GnaF8quDtnDWOOVAWGm57v6j2mfSCiikSA250qKv6px3p26BHWq6eTunnXIp2KG/
	taL1+d7fE7ZB9qyxOTPdTO62Os8w81SGZRW4WsBIp2YzO6nLn+CFae+wyMFoiu0r
	3hrwr4ufW7fbcQ7XkPpOCUM+d5UROWNeO/fzZzdik6dEZ1vmzAPLY9dToF6bm8hE
	5vXpFy2l0lvc3dDlv1Yeb0EcHffdxj2cBXvpKBdoGq0/14RacweWqRGVxqMmuWkt
	GUxOOFtTOK7IePhscruAHajI4UV/+NrLZ9dd7YsraR2fjI3MAwhuFmhVUlv86PRR
	bqPUsH9xLgwWKUQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=OsvPX
	pps1R5qc/6ocD9tenaWec981GuoASbkHfuNprI=; b=qsx2cMvyCsK1kWz0HYfrk
	k6Izr48bFjUndOlA7Nx5lkh5z5FcPrDthIBt8ul+3979q37FKtuHe0PNUUd2+rly
	SwmyhtgklKUvdjjYP9KV25vBvYdI+S77zgFefWNKXCK5tD1dzqsnuvkJFu8GbEaR
	Ljbo4Tq2ILY5837S8m0Kgcap4JhmMDuMQoi5v4XUvPm33LR4cdgYF0dwPzqAZjUX
	M6Mh156UDn21+0HVnDhPILdWNQaSsgiTo9/NK46T7Nec2HkBnFXzvbsOXd3U6Gxa
	V3E88X1IA6Ma2Dh3usavr66t3qi5Phm2NdlPbiWNZDydf6YL8ZqelreXsHHqCTwI
	Q==
Received: from bl2pr02cu003.outbound.protection.outlook.com (mail-eastusazon11011050.outbound.protection.outlook.com [52.101.52.50])
	by mx0b-00128a01.pphosted.com (PPS) with ESMTPS id 4jk95c48sb-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 07:01:44 -0500 (EST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=bB++nzgWJhBSxxeQ9oGePMNvvH9ZGPuu2f4zwRWdphe/I233w7KM6ufEX047DoV2HsydOAbmBlmmQnlJRZv3TdmomWqh5+FR3jKWx263lwMzM41OrW39HzBxmBuplqW5LA/AbH6guO7/CJPRikiBBT6jS+LZ3bZR3TUH7I3Wt0R1QqLesPHm0rJ5SwY1s5k5ht9oCT85aJkI/oLx6+JUmEXfnU5y4nW13P4nKTLhKEzOxfEO5pdKcKVeNaClWCfulkuf5Yt3jkgOM3TWSgmyL2q9YWqZ3Xq2LogiKhfhoinNJQeDHLfzfxTdruHr91LG1M9yQ2sR8p1igoJfpYbw8w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=OsvPXpps1R5qc/6ocD9tenaWec981GuoASbkHfuNprI=;
 b=I3P6BSTKW3ClAZKOg8VB+nlZRh5et/RpTnDrvk+p1HZIaCQspAJuC1t9cMoJDdo1BgWTtu82HbrxLTlB9z3EdhPI0PM5jrLZo442OfMI9JR1yYRYAcbMzTeB2bKznBW9U2KDQeFOfnKrw/paaE36y/osZBZnHRzv1qXCpUM/j2tn+MvkakwDKDeCF3+ormMUzcdEHHKw5IexaTkdRmkla4/XLA7FfV6DR/+ndhu5Oi5r5/s5oG/6AyoIH3Z13RQMbIfIac8j8C69zIbxEKxpbXPf4vJv5no3cjm6Yn1wQMroqNuFVyrxwqXKkI+z7DKqfq/kYkkSSS1khNuziNd8DA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=analog.com; dmarc=pass action=none header.from=analog.com;
 dkim=pass header.d=analog.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=analog.com;
Received: from BN9PR03MB5977.namprd03.prod.outlook.com (2603:10b6:408:132::11)
 by SA1PR03MB6468.namprd03.prod.outlook.com (2603:10b6:806:1c3::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.11; Wed, 16 Dec
 2026 12:01:42 +0000
Received: from BN9PR03MB5977.namprd03.prod.outlook.com
 ([fe80::9687:b756:5de3:28f3]) by BN9PR03MB5977.namprd03.prod.outlook.com
 ([fe80::9687:b756:5de3:28f3%6]) with mapi id 15.21.0731.005; Wed, 16 Dec 2026
 12:01:42 +0000
Date: Wed, 16 Dec 2026 13:01:39 +0100
From: Alvin =?utf-8?Q?=C5=A0ipraga?= <alvin.sipraga@analog.com>
To: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
Cc: Mark Brown <broonie@kernel.org>, linux-sound@vger.kernel.org
Subject: Re: [PATCH 10/26] ASoC: soc-card: add snd_soc_card_{set_}{xxx_name}()
Message-ID: <ayJ9m34iPZJ1XbJk@analog.com>
References: <87v74tzwjs.wl-kuninori.morimoto.gx@renesas.com>
 <87h5gdzwi5.wl-kuninori.morimoto.gx@renesas.com>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <87h5gdzwi5.wl-kuninori.morimoto.gx@renesas.com>
X-ClientProxiedBy: FR2P281CA0042.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:92::15) To BN9PR03MB5977.namprd03.prod.outlook.com
 (2603:10b6:408:132::11)
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN9PR03MB5977:EE_|SA1PR03MB6468:EE_
X-MS-Office365-Filtering-Correlation-Id: 4399f7ef-110f-44a4-d794-08df5b6c5939
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|23010399003|1800799024|366016|11063799006|4143699003|261009223027099003|18002099003|22082099003|56012099006|261102123227099003|261021123027099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	JdkEp/emEJhlr3ScLLTq92pXHeIaEC048CiCe/NjfV3dD/7OJ587lG4UACeAqg4SQJLkwadGknW8RKg0vPzmcCWYAMdFwV9MWEG8g2Lur7/tRnZh+QfWZwDdMuTx2NM2QsD8GVJFT+L+UjT2VEGnEaKpFKOLyJ1WBc1JsIogVOUCrNC0K3c7Dy+Yiu5QmZKqCcbfIA9tiaF99lwP3eDoKN4+e6TOs2W//oAHjhzfHByBhASXyS+m1ZUSCC6alCf+bPXDDCIpG2g+t9jpcvVtE2LRix5E4Kd453kG5jTqWOyC6FoqHK7ECeSUS1x2JB1dn4TO0SyNfUiUzvXgDzQelum441zge4mb5G5uiGa6f4BXlG7ZYf3E/guK0hsQa9kam5RHrEhu7zam6BoWdWP2Yvra/9vpqYXFDF8mLJMeTIaLjJVa3spdE+7ETS8V5BlRkiDPMxLAeWaM7Y8cbmbLe4LBE6Mqghq1g9FtYCjQAsbaDwcSMncdKQzUf2r0Vq9M2qGrUnzSVqGlUlQvxYIoxVSE4D9OQ5lZjQuHYrxWttwKUhkHUHK8tDPrg9DGSwYKDF/+2zO7Pq/XtF86MNldivq+u7+3zLx5HMVHVjM9SnzrKB5ZJeVYbZVc5Di73CiGkMLaW6PdIxKt0wzyU5Ri04KwR/xnIyOYD78JHxaEbdQ=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BN9PR03MB5977.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(23010399003)(1800799024)(366016)(11063799006)(4143699003)(261009223027099003)(18002099003)(22082099003)(56012099006)(261102123227099003)(261021123027099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?eGJ2MitUWjVQL3BLWEJvYjg0a3RJajFsQXFPZi9GOC9qQmZRaHVOR2lvdHJE?=
 =?utf-8?B?Szhxd2QxUnBBdm9raVgyRldnRnErczBQYzB5Q3MxSkVmd1BQa1FodVZOSDBT?=
 =?utf-8?B?a0R2Uk1ObEJVK2crRjErQ0VJQTZIaEhENXhPVUZqeklZUXdVOUlKRmRQdEF6?=
 =?utf-8?B?c3J4MGlwcjhxS3JtZWJ1MkVuZ0lHcnpYbEo1QVpzUTZCSXdEcVczVlhCUTIw?=
 =?utf-8?B?YWtneXpWdjFlb2dKd3gwR0F2WGh2QkhkTlc2Rm02M3huM1Y3Tmg5cWRMZVpj?=
 =?utf-8?B?SUVGZXFubVFxYWpDaG9Wc3RJVFNjaDd5WkliTU1YWmRseFZLNHVHYTVzYXlI?=
 =?utf-8?B?ZDU1NklxaDRTRFRqaDYzWXdoZE1KUDhMbmFCUndrWHNLTlYrb1puRDA4cEVK?=
 =?utf-8?B?dHd3QkIzc1RMS2VKaCtjdzhjNEJGTUNGWHNiUjR5NjFNelVCRTRYWlY5Yzdp?=
 =?utf-8?B?cWk3ei9jZ1R2Q1R5b1lsZGRpMysyeW5EVHFDTkI0enBIWUpUZDgreng2Zmo4?=
 =?utf-8?B?a0RJNXo5cTJjaFJTa2owK3ZPNCtBOHE3WnAzK2hGT0lzc1Z4d3Z2TFI0akJH?=
 =?utf-8?B?Sy92UkYwTG05bE94T0o5b2RlRXZ5b2pnMDBHK3RRUWhZMEs5ak4xdDZTNlFE?=
 =?utf-8?B?am8rSDMzNVc2WXpuVEFUSFpSLzdJUUdjZGVjU3dsTHV4a21KZGV6bjdSbmU2?=
 =?utf-8?B?SDh2QnhNdWlhSWMxMmxVS2hBb3pHcFIramUyNGQ2Z3poUTdCUVlSdXBuNjNJ?=
 =?utf-8?B?ZmdmZGFLU2RaZElpbSt5RlBlQnJqbXpSMWdScmpzZ3RTQmFveWp1eUFDZHVE?=
 =?utf-8?B?YVBZcTZCVGRtRytIZ1NhVHhZdmJadzF3SGFESi9XeUd4RXNzWEhDdkg2cFVO?=
 =?utf-8?B?MUZBTEdTU0dONVl5N2VJdEhPbW43YW11cWZhMXFOem5NQVhnOGRTcmtWZVV2?=
 =?utf-8?B?Nzdna0NmVW5ZSTRXWVpwUlRqMFJ2dS8wVG51QkRDaDU4cXY0c0lXNGYxSS8v?=
 =?utf-8?B?TU5WTm5hcUVGenlaVE83TFJOUW0wZHdxOTV5V0x0MnlXK20xL01STnZJYVdi?=
 =?utf-8?B?bVF5TGZXMUd5Ri8ydkN4Y3N3d0Y4bnJONVNpNFErZHZ4ZldkUzhWWjA2V0cv?=
 =?utf-8?B?RENiM1lFWS8zSzlqOWFwKzZUNUN2K3BVOXIyTUdvaEtVN0Y1ZlNPa3JVK0cr?=
 =?utf-8?B?YTJUbGlyV1FZcnowdU83NXJNV084K3E2dTRIOGM0U2cvTHhDNGorZDNpOXY2?=
 =?utf-8?B?c1BWZWozT3RaZXV1NzhHYmhvaDNhWGwzTDRrMTBYdlpaNFhIZHpVYTVCanMw?=
 =?utf-8?B?cDlqaitBc2lVSytNdnpCWUpSTmpSODU1RzJSMVQySWdrVDUzS1U5bml2OGx5?=
 =?utf-8?B?YUQ0WVMvd1Jtb0FER1o0dHE3ZGlkWVFBV3BRaERtaVN2eFdrYjRzbjhKb2xV?=
 =?utf-8?B?NEhmcVlhNmdLUXlsWmFzaGRBU2EzcTVWUnlXNTJYdXVCNUlxSUU3Tjg4d1pL?=
 =?utf-8?B?Ri90STBCTW96bTRJL2E4bjBrcDM3dFFuZ2xwOStSSHUvUzE5a3RvS2VIVkNq?=
 =?utf-8?B?VDNXdGNaWWwyUit0UWE1SVR4WE13dmludDhWdlNWYmFsM08xWXhEYzNEaG9Y?=
 =?utf-8?B?SHRtdHg4OFhsdlg3N053Zk9OdFkvK0UyMlJVQ1BwcmFaK3N0aVg5VUkzQ1d0?=
 =?utf-8?B?VUVuWXBEZ0NybG0xSUFiYmdpcERzMlF5SzJSQ0MvY1dhc25saFJiUkVJQnNS?=
 =?utf-8?B?anJUUXEzN1RST3ZTT2xSd1VHSVZ4VmlVYTZHbkRzejF0OWtTc0JsRzNQa09x?=
 =?utf-8?B?K0lIYjhQaDRYUGNxR2xmcjVxQXdudVg5RC83Tm8xMThVUGRvN293SUJVL1RZ?=
 =?utf-8?B?cERHREdWdHNIczBnY2c5K05ZckRWUkZEUXBzSzVLK2k4VGxiUWV1TmNUekVs?=
 =?utf-8?B?S0JuTDZ4RWNxMVJyU0N4ZXFyV0hNZDNYNXp2elV2ZTNja1J6ejJXY3Jzd2ZT?=
 =?utf-8?B?ZUtSUzIyZVU1R2QyOWl5OVBXN2NDcDcvNmFCdWxNRkQ2ZTZDK2pIUGRld1g1?=
 =?utf-8?B?RzFxU0lJdFVrNk5JM0ZDZ09TL2N3Tk1nNU9vNmpHeFVzVEIveE1zMU85YWx4?=
 =?utf-8?B?Tm9BZUJaZWFnQm5OVklQejVTQ3F0TVpxZGFIRm1MOE9lYVVpY0lJako4UFFZ?=
 =?utf-8?B?dWl3dk9WVzM4QTZwWXBjRXl2bm9qY1ZBQ1FiTVdndjJ1TFdqbTJ4VXNhT3Jk?=
 =?utf-8?B?Y21CSHhUM0xDenZCVXBmWHNiY3M4dW5BS3ZpVkV1SkQ3elUxVnVuN2ZlOGhH?=
 =?utf-8?B?Ynp1SWNrUzR1a1FtTmdjc1AxREV1c1dnR3U0RC9RRVBOWC9hT3RSdz09?=
X-Exchange-RoutingPolicyChecked:
	FB3SDKCJfjmrMn26CEC8WfZMDq08Dp6YMm9xSceZtwAT6aLgCJAHFK9w5re2q7xSTzFPs4S4OgM4QodKu/+qQLZMI6ABMKsTAnR+TpxhMVWGHKDwGu1nDS9VLWhoZwDX6WUlHQEg0iNx4jpaCPMvFrHz/LkIQVZPnfNUSavt+IcA/gSoh8Tw/JbTtKi3Z4NTGFddJ99mMq7I9MtZF4M6vpsuRWRHhj6ybeGeFcW11kn/HaQFhL1h2o2kYtigIcu2dO30FA7OZ9Y3anG85f/Ns8baOy1jMEX2sGpeD6u+OgAA+oEa3Nr4pDiO6bECVS33jOnWn7yM2Yj2jOP8jMiiEg==
X-OriginatorOrg: analog.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4399f7ef-110f-44a4-d794-08df5b6c5939
X-MS-Exchange-CrossTenant-AuthSource: BN9PR03MB5977.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 12:01:42.2191
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: eaa689b4-8f87-40e0-9c6f-7228de4d754a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ECCZhuZY7A6NpikRBrR0+jwRk+L7mfOxmoSrltP9j97sQxmwIXN6ujVlVTtekn+MK75VfIq8b1h51FxOOCTItXo8mZ7AXM0llutPdg2Bq5U=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR03MB6468
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0NyBTYWx0ZWRfXxWELnJ/dhVrR
 7pk8/HuuOd8yGPnYv076R8L6X52namfAt0MoupKeX5J7JZCaCpDzgFGlL59fbYWVt4qplpVX7p1
 BziwDFAB6sgP0rosB7GyHoYhRRKLDZtqSXRq06ZclFWqgy9hqM2kHcEap8DVwkEQ0r8XvApJCdV
 8UVwTWEKtuEUohHVKUCitnWtUMvpU/OX2Y3BHyVrq/4ikx+Bda6jTZMNlRc1sK0ut8U4GjXHWCp
 XBl7i7xz5AOx7ALtxJqRc49hIPG3Mp12LE30FcTpf4mz9kIuLPMzplS9cE3r06H/oNvId+R8QRA
 qrdF2/3IQccBuTEsOeCWznnU14L8ZUkTD8o7aTX3EtVfRBREUJMV0Q0MASmlgzpzmT1Brx0jZW3
 LJPmxU2b+5LrooZfowJtvXAvdy+loLiyZV6QSuG04391p6cE2OhtzLTp9blyNRabfkkWBA0b0Zd
 mUxqFJkH3dAVrk816cA==
X-Authority-Analysis: v=2.4 cv=Cqsq4X4D c=1 sm=1 tr=0 ts=6b227da8 cx=c_pps
 a=Vy3FhvgG8Thl4oebyZnGOA==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=0sLvza09kfJOxVLZPwjg:22 a=iZSIUCweCk2Oy3QsdGPA:22
 a=yC-0_ovQAAAA:8 a=gAnH3GRIAAAA:8 a=R2k9OHqH0UuRpqo2sUUA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=zgiPjhLxNE0A:10 a=zZCYzV9kfG8A:10
X-Proofpoint-ORIG-GUID: t-IZiN8Z6Qk5pvVKne7fy2F5PFWPm-D0
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0NyBTYWx0ZWRfX3u6z5TQHbkZ3
 QYlBCSzeFcK5fOEP58MUp7VUcjrVD3rmbccN26Pcxfp2EeluEEBCuBt1PEOZuBsQRfWD2V8CY1W
 JeQnG+y/4mSpMdv4U8OLEk1pwcjtBt32iItq1AWIqi85I+otSI84
X-Proofpoint-GUID: t-IZiN8Z6Qk5pvVKne7fy2F5PFWPm-D0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 adultscore=0 suspectscore=0 malwarescore=0
 impostorscore=0 clxscore=1015 lowpriorityscore=0 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160047

On Wed, Dec 16, 2026 at 04:21:06AM +0000, Kuninori Morimoto wrote:
> struct snd_soc_card will be capsuled soon, its member will not be
> able to access from non soc-card.c.
> 
> Add snd_soc_card_{set_}{name/long_name/components/topology_shortname}()
> 
> Current "topology_shortname" is not const. Let's makes it const.
> 
> Signed-off-by: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>

Reviewed-by: Alvin Šipraga <alvin.sipraga@analog.com>

> ---
>  include/sound/soc-card.h |  9 +++++++++
>  include/sound/soc.h      |  3 +--
>  sound/soc/soc-card.c     | 25 +++++++++++++++++++++++++
>  3 files changed, 35 insertions(+), 2 deletions(-)
