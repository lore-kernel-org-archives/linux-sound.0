Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.135.77
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796211246;
	b=qUFXGGLI5JM6g8WyOyEy6zhpgrwVVLD9f1YpaubwdYtb5dXBoWGwgTKoj59MBK6llGBI
	 o/p1b9KzXRfmYhhkt18WDXlrL4IJ/S3VjskKRRANmigHPY/Mo7uhBaeWkRB87vugJKfV5
	 sOZsH2+QRmiYrIDeZVUmGdYcPEtEVW3jm+96VilDx7ab3f353vPXIMoFzpoPBdTg5skAE
	 NZVXi5eGPiuOT+caYZ9yxFlzj/Gxm0EbCjaVxXUvDNuFZzR7cRYpc5T2/eHcLCZvLYLGC
	 7Boe7tpUsZvEHWk7ccXH2p7MnbW5urFf+xZYPLf8aOgOLKj0CRYPWTeEOa2oznk+4Ew==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796211246;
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
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ptuOWyj6if4sRSvt1JCXCARXg5tI30EPgoPIzSEHDIs=;
	b=hP522oVzVuZsCG0IXff8FqTEO0kUyNZVITi16KKy1fS8DdPMm53QZqEnF3/VRXd6tyn/
	 1JXK9UGbzcx2f5J32AEJdtAuTcJfAelsJtJW7iKWHbFu87Nf4F9ZRkbGJ3YSxvDgP/kRx
	 ht5bc7JsWM53A+ZjQL7ooKwkQ0pP53qJ9TCN9ZaM4BmFSp12JvKiEO3Ps0870nhv6nxJ0
	 BqCZ0+4YlTku0yetgOO/O1JQoy8RWBOmxoqTEaM+4doup8HF0VcEHDPPqwJeiTTIUf90Y
	 BZ44AciV1ypDF6BvhJsTy4mAAEtVCcmBIbZA3p8X5C6fbxZJQz7PmXjH+crGANDdnEw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=QT++4YOM;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=AhH6SRTD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.135.77
Received: from mx0b-00128a01.pphosted.com (mx0a-00128a01.pphosted.com [148.163.135.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DAA9606A31A
	for <linux-sound@vger.kernel.org>; Wed,  2 Dec 2026 11:34:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DAA9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=QT++4YOM;
	dkim=pass (2048-bit key, unprotected) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=AhH6SRTD
Received: from pps.filterd (m0375855.ppops.net [127.0.0.1])
	by mx0b-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B27lRbY1904594;
	Wed, 2 Dec 2026 06:33:32 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=ptuOWyj6if4sRSvt1JCXCARXg5tI30EPgoPIzSEHDIs=; b=QT++4YO
	MtTfsSdkUBJUQGCDkR3WKuruw0B2zI+XOBIfQL5DZu6Z8J2OmvAjqApEQLORty/d
	8Bp2qAQj+M2NWAINESQcryFwaVQ6AN3HSJxW1IK0JvW6jxSoiD7jFQuU91jResVS
	7XpT8MolcWOrVXC7E9CtE1S89Vec9r90feyiYUEGBtfVcE/+1rhQ7+j4WWpfoyIU
	SAvolgPxryXXKYxhpDdfxwNXJ4Pz8mvTsMMCVQV8xSUevBccasOPDBWAuN0TQFNs
	Z6S/KlPZvJfA4qWV6irwvtmRlB/u1LMfp2oYDKrhZ0VOAjpWnSC616ru1PQD3WiU
	KmrXlxciUtdJhdA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=ptuOW
	yj6if4sRSvt1JCXCARXg5tI30EPgoPIzSEHDIs=; b=AhH6SRTDvGhpEC0aadaJo
	hVWVEHPSXGoqV5+vGoIJacwM5PSJ/+BjP0vw2NBr+xg2bQ8+YaEkI8aJ/NHvZMgx
	svi0wFDBaHAim32lKlXJVfcuS2cMHO5nXhDPtadL7bzlpYlbpGozrwUyv0zSDE3X
	Kfq533PzdzXnDzzweypqJOEm+z4NYNR0cYcq9mjaBT2xiHxcLkSGv/MqVuvuUcFl
	7Nbnh0wGrNfzTuL+70F1fCs/vDn9dupnxSatMolCHcg1msOsiHlEUTglCXk103MW
	nj7V093JCcNjTFx6A/pAe4lsivhjGECv6fkqlDU5fCfXqfxKo4hdbcaPpK0idVsU
	w==
Received: from ch1pr05cu001.outbound.protection.outlook.com (mail-northcentralusazon11010006.outbound.protection.outlook.com [52.101.193.6])
	by mx0b-00128a01.pphosted.com (PPS) with ESMTPS id 4j9ypxp0xp-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 02 Dec 2026 06:33:31 -0500 (EST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=afa5BYUSVB3zMgKP/COq8EqLuV70J+9ZEhtQcYwDaJDj0JV+Qri8y/ARNVt/3IW4HlUqn2ayHNBvmEPENzCcqfuyuVD4mA66vv+BJhrsp3o7xR7ZMwUoVf1dqyDCLDd0ap/iggr7S0UA215GmSkwE10yWbpBN4Wkd1XG9Y32SdECorgd8I1asL0zIHfw3X2pzMPj6FS5D72DGcD1mpE/yMyADkepArr8EXSsT/9+W2tuWBdVirTrduy7upGpMVC8HBB8EAuULSvLt0seIVZdBKEu6mnIVrBRregVzLYUjE+NenctgN4VdECR786FK4DopMZh5OuJGgNpWD6f+1dBOQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ptuOWyj6if4sRSvt1JCXCARXg5tI30EPgoPIzSEHDIs=;
 b=vveYeVQ3huqYkvfJxcUcyrXnx/J1YpHNUzQozpkxEA6Qe5lFZapVVRumPx4zoyR7xiCMBMn9a0ZdbeZ6mc7tLCgNQvPjYNLlQHIiD5aWuBnF0aoK2SmyFcKI0SbuQUfdaqi/TWtQdE5Jl8nplWLm3eyeEWSdeSBHAB/EnBl6fMfjpk9kEP5hAujEGVYO/dtsw1zAoWVpCaBDB53mdY0Y2u9ZVpn4ntVRX3qHwxv+jkyskCtOtMDDoExWlq/xti/Q8cHjX1jTMKI1oSyCaLpQLswqA5Rud9Tr2GNxFOLyJfTihWGjtTpSaZHfLFTya1G6LIh4VJ5XcwWokCobI9a0Gw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=analog.com; dmarc=pass action=none header.from=analog.com;
 dkim=pass header.d=analog.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=analog.com;
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com (2603:10b6:a03:28a::17)
 by SJ2PR03MB7404.namprd03.prod.outlook.com (2603:10b6:a03:559::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 11:33:29 +0000
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a]) by SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a%5]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 11:33:28 +0000
Date: Wed, 2 Dec 2026 11:33:25 +0000
From: Nuno =?utf-8?B?U8Oh?= <nuno.sa@analog.com>
To: Li Jun <lijun01@kylinos.cn>
Cc: lars@metafoo.de, lgirdwood@gmail.com, broonie@kernel.org, perex@perex.cz,
        tiwai@suse.com, linux-sound@vger.kernel.org
Subject: Re: [PATCH] ASoC: adau-utils: Fix divide-by-zero when freq_in is zero
Message-ID: <axAB4wmUQI1q95Cw@nsa>
References: <20261202092812.2283516-1-lijun01@kylinos.cn>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261202092812.2283516-1-lijun01@kylinos.cn>
X-ClientProxiedBy: MR1P264CA0013.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:501:2e::18) To SJ0PR03MB5469.namprd03.prod.outlook.com
 (2603:10b6:a03:28a::17)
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
X-MS-TrafficTypeDiagnostic: SJ0PR03MB5469:EE_|SJ2PR03MB7404:EE_
X-MS-Office365-Filtering-Correlation-Id: 231b2985-e46f-4dc9-086d-08df506815fc
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|11063799006|18002099003|6133799003|261009223027099003|22082099003|10067099003|56012099006|261022075727099003|261102123227099003|261021121427099003;
X-Microsoft-Antispam-Message-Info:
	Y1EIHcme6mkEvaZQKOv4OBtiNALe2z2WnV1tvHXkv+DXgXMHnS7pS1/j0286iLcFQCxK9qrb817JMD00WRDskdjRU/6XoVP2npnHmjBchBj6d0KzVliFyWJsIU7Cnexr95TpjuAvjYxAIua429rs1Xm1ljsRvcdMk04tt0IWCy4utCZJxpUKlHP9z6bnyR5jqE6TbPoTxd0vMwg7RSnZlx+CPRejhdk567zg0neJwuBvmCO2ddRDUBTtA+ck+iRbRjhx6s4g53rcdE0FmRg8y6Sf0hQU1xAueBtah01HkQF524tjypRJ55Rr4K3nmSkCdG3jdM4/e5jeT5PznLATR5HNTPnDqfKvpZr82yCbxlbf1pvcj347zfguVDVZyNLC/AOluQTj6vGIaWANyxTfK29ScWoMENKyXF1+37blaptOl7Yk2+0yl5aAem/Cuty9ZBxMF6j/woGaH1WFwUubMIXWhbBSeNww69JcJcrdWF6vEC7rEkpTj3EUIInncDjdOJRRA5FoTg5OY6j5rVDavWzp0ZS5D2ZVVNiOGJFQav7s64uQT7WCLslPdtU07r5xFO3Bz5QHo4kpcmM6gePRTPm1yuzr6AjNcUb9+b9LiXJJCg7pixG6l8teOlWf/PSesoYgPOBEou/xTO0wwrPf3OTPh/ceOWH7kOgo4zf+1W0=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR03MB5469.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(11063799006)(18002099003)(6133799003)(261009223027099003)(22082099003)(10067099003)(56012099006)(261022075727099003)(261102123227099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?MWowNWpaOWZBOHp3OXMzNVpTQlhVMEhCazhGRjdwdmhheUwxb2tMUU1neSts?=
 =?utf-8?B?WHo3MEhURU5STmhrOENORmEzNEt3T1NJeGFQVkUzMDJzVlVySEJnSEsrV1V1?=
 =?utf-8?B?emRKT2xGbWU5d3JNcFlRNnFoOHhFOGRBdzJWWmJQRzYzZzRkU1BubzZqT0ti?=
 =?utf-8?B?MXlMMG51bHkwbmozaUc2VkhXdU5RSzQ4ZGE3c3lQNHVkK2xTRzlkM1hFK3N4?=
 =?utf-8?B?S09jeW40amZWMUljNlplVERpQkdIMW92U2tBdVgwenpoMnlWeWx4K2ZvMTNu?=
 =?utf-8?B?N1VuLzFudGd5Zm5tcnBVOWhTay9CNXBEakw1c3FxM0x0VXdsaStsMVd1L09K?=
 =?utf-8?B?MStZeE9na2UvZjJybDZmSk5oNXFrVlZCUHRpNURXaUcwMEp1VHZsWXRZaXFE?=
 =?utf-8?B?NVJzS1NwS0xFOElGZU9vUmNRT3grQ3lBbGlCVTRidEJtSUpyaFJIcVVRNXJI?=
 =?utf-8?B?ck9uL2pkZ3dUeUo1N0JsaENteTNNdjdRN1dMc3FPVFUwTHpmQlMxdktiTGF4?=
 =?utf-8?B?L1JDNXlwSVJCL1lEK2JUdm5FWmx1RVIwb3RFd25vanhOdW1ZNytFU1o4cEFk?=
 =?utf-8?B?d0xMeGJodnFHcmsrZHZMamxRM0JTSk5kaGx3REhGU2dpSE5pd3BUWS9KeUVX?=
 =?utf-8?B?RjhmMk9EN1Q0QTlTWUdEbzU5Uk5UczFnODZydC91ZU9ubDJTOS9FdXR2NXIx?=
 =?utf-8?B?OUF6dTVNZlZ1bHZ4Vmw3bVA5Z3RlZE9GUUJnaDJpZDZ5OHh2VXBWWFMxZ0Z6?=
 =?utf-8?B?YjBVamdJNk5VYmQ0bGdQd09EcDhkRld3SEw2Ump5YmlkbU4raTd0anZGbXlN?=
 =?utf-8?B?anZUTnRoZ0MyYXhCelVROHJpczk2RThLUFk5Y3Z0ZjRlMUFPa2lLSnFLWC9t?=
 =?utf-8?B?ZzJUQVgwWTBaa3Arem5TN0dvbVhkenM1R0I0MWpQVzJxNXQ0TDY5eE95MFcr?=
 =?utf-8?B?Nnd2YUhtbUFNZkRCbkZ1eE9aRlcxY1ZmK2NFaVZJQUdDTWZhQWg5WHJFSUFJ?=
 =?utf-8?B?c1hoUXpxbHFTUXJrYVhrVlVnNW5VKzdiRmRuMWZSUDRUODVXUE5HY29VMzAx?=
 =?utf-8?B?M2x0MlE1aVZ6ZFZGcTYwUUxSbUhUdm1VOFV6RW8xS01LUE1NcXBPc21rT3Nu?=
 =?utf-8?B?V1RMd0VRQXV0Y1U1Q0dsYnJIeElra1ZWTTBpMk9ibTcrYkcwSktEeVlHajNk?=
 =?utf-8?B?ZURWSXc0NkxPUWQza2s4NnVBY2ZJYmxQR3A4bFlidk9nMExVdVRZaEh3RlNM?=
 =?utf-8?B?b09xTGtDVDdMcEM3MmZZbHp4ZzhTWmd3NHBWN2JzUDZHb0FVRUlzWkYzNUFI?=
 =?utf-8?B?WFNDVnN5bDlSTzdVak5NQzloaWNEQXVXQVZaRW9wQWx6SExDZFhGNThKUzkr?=
 =?utf-8?B?SzBkaGV6T0RYTllya29XMWJJWHNFMUd0VXRDYmIxb0Qza20waFB0QzdveVVv?=
 =?utf-8?B?RWpzVGxhUkcrTkpsT1JVZG1EMk1waTFZMmJua3hRZFhkOXFzWHlJZXF2NHNy?=
 =?utf-8?B?cm80dXZVdSt5MHFsM0VJa1dkZGk2YmExN1gwRWlEVUFqZElVKzJCaG5vQUxJ?=
 =?utf-8?B?VUFWaERkeTFBMjl5VS9BeHVHNkVCZTlNZ2Ryd2dFbFdrSmV3YXZTVXVKSTcw?=
 =?utf-8?B?VDRxSnVUbHlweFVwSE9nRU1YUWREMGc1V2lrSjRKcXNvMy9MK3pJWVBGa3ZV?=
 =?utf-8?B?ZmYyZ2M1QklMMjNmemdwZkxncWpuWG5RRCtINEZvQXZsRDJ2K0tUZlk4RDIx?=
 =?utf-8?B?MFJWazhKK01jaFVaVi9Cd25jbFo0Q3ZpMzBKL29YVDlXQlFhMlQwV0dqMzcy?=
 =?utf-8?B?cnZtS25SSUtWK215OGFsZ3o1ZEUyVTJEeGkwNERXS3dtVU1BZEQ0SzNielFr?=
 =?utf-8?B?a1U4KzBRVTY1MUlqK2VxbE52ajlLenRRY3VmVjh0amdrd1hnZ3BLREh1eTZp?=
 =?utf-8?B?cUpHQlNWZXBTZ2pOK3RJdWFGNS9TaXg5WkdpZ3lING5JV2p1OWtZOFZBOGw5?=
 =?utf-8?B?NG9zVG5ibXZiTnFvNTZHUm5PRUozbE9WOGZjN094dnBRc1ZxZUJjQW5hYVY1?=
 =?utf-8?B?OVNRdzh6Uld5S3pkelo1UktsLytYc01HMzE3UWYrRCtOYlRtNnNrMzdLRzZ2?=
 =?utf-8?B?ZHBEUjFIdkV4WXJiTnBtUFE1QkQ0b0MwQm04czBqZzNhSXE4UTdESTAvVlFB?=
 =?utf-8?B?YXl2dnR3amdlWmEyQUF2QjJhamZ2Q2I2ZWNXR2JKRjdwaSs3QlRVS2RNbnp6?=
 =?utf-8?B?eGhXamN6VzJ6d2Z5SVlnMkJtbVdKVTBZZlJEZnpZR0pZTnBlZlJ1dVJMa3Nn?=
 =?utf-8?B?WVVRajZCZ0ZQTjczK0ZRQ3VoZ3puZ2VkMUY2U0V6RmNtQ01VeG5nZz09?=
X-Exchange-RoutingPolicyChecked:
	a471B+yE+y65Qd5G0I4MX4XNijiGhrUQUTk0flzjGfcJ0r37YUXgup+K7aUL5SOFu3FLvr91n386KgXB7IhTl1qoaHQVjJjmYgzH0ghfiyNew6D5g+cwKa54u97sX/fEhlFoU9absReitRfhmxtUVI0zVZHlNWIhcPQXU2/CV1s2+lFck474xaL2w5HW5bxvDpHqRRgs10X1ZAr7TQNDxh8sfbHbg4zeDYvZamQ6LRQLBIEJLVNvRhloJA/pcZ3yCzADclN8udhEHVlZaehzWCwwZ5xuyK5Of187gHpz8NXeo85nCpKKA3I70XF5zGESWPSSf9F2XN9DQlvWyucBsA==
X-OriginatorOrg: analog.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 231b2985-e46f-4dc9-086d-08df506815fc
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR03MB5469.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 11:33:28.7556
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: eaa689b4-8f87-40e0-9c6f-7228de4d754a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: NHU+XaQxBFD1S77UtuF1JKRDBbHoVH1TZQb8mVz+Vpc9818Wtep1Hxc5ZbWkfLqLMz8W/CqSJ3M8eZDdptZ5PA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR03MB7404
X-Proofpoint-ORIG-GUID: QB8pDfD4Mbgs3uV4mfVNsFiyn-qT0aF1
X-Authority-Analysis: v=2.4 cv=ZfKIpcVA c=1 sm=1 tr=0 ts=6b10020b cx=c_pps
 a=HyGa0dTC3wHuVH0UnibSIw==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=0sLvza09kfJOxVLZPwjg:22 a=N--XFCr6TIEc_64PeIT2:22
 a=gAnH3GRIAAAA:8 a=OA4DD_fPS8EVP32FmZQA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA0NSBTYWx0ZWRfX91CwpUQvHLfb
 TN90dpdrWnWbtK9/YCNIzeJrZgKwJYEqGICNJPk0YdUyW4uy7BJf0R8hsksctObtFrfJtPg/vtv
 ujDXQ5r4u2iEsSPcEf6Hg8FAV3y8mqLAEvqrlNmnpwVZL6DG7+OG
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA0NSBTYWx0ZWRfXx8UyUedgPEgN
 yLhz/RxFLd1gqGOTb2/phG2T6M5IEDMdoOIsMZIzrhf2S/kRc+vYx73X37QLsI351WPoRphmhHK
 rNhH7Lkxv65c+UfAHvjGmNcJPYIXxOHrwfs5ztQyFB8gfaD17757bKyZEEJKpyvtc3ko6n2DE2f
 vK7l4iSLqYb8rSHhFsCN2Oemmqyc1HcAipWuZaStv99b+HSQxTdbzYgGdUkW+R7aOg6GSHyUK1g
 g7rSN3nY8iikr4HvKB1Zo6xuoqjIUezJ3DfgEDo73+h52SGtR5ZigLhFHJUJt+MvdEUshFrLix2
 csynejE4f0sniAG78p+Unc+z3ymHinU1aOX0RRAqswu7PjqgJm0Tsq0C9ZDOnxAsZA+v32pcMMV
 ePxKAM3npBCZHw4JBJcllpFUO86VYoFyeMq/E4aM2BBAQZLeZEJs8Xi2Mjyz+q69GlC3bFeQYcJ
 6+x5KJwKp9xjJF1ABIw==
X-Proofpoint-GUID: QB8pDfD4Mbgs3uV4mfVNsFiyn-qT0aF1
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 lowpriorityscore=0 spamscore=0 malwarescore=0 impostorscore=0
 clxscore=1011 adultscore=0 phishscore=0 priorityscore=1501 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020045

On Wed, Dec 02, 2026 at 05:28:12PM +0800, Li Jun wrote:
> adau_calc_pll_cfg() uses freq_in as a divisor without validating it.
> With a non-zero freq_out and freq_in = 0, freq_out % freq_in causes a
> divide-by-zero exception.
> Both adau17x1 and adau1372 call the helper at probe time with the rate
> returned by clk_get_rate(), in clk_get_rate():
> 	 if (!clk)
>     		return 0;
> if the rate returned by clk_get_rate() is 0, call adau_calc_pll_cfg in
> adau17x1_probe and adau1372_setup_pll causes a divide-by-zero.
> 
> Fixes: 0eadaa9ce2aa ("ASoC: adau: Factor out shared PLL configuration code")
> Signed-off-by: Li Jun <lijun01@kylinos.cn>
> ---

Ok, seems like a valid improvement:

Reviewed-by: Nuno Sá <nuno.sa@analog.com>

>  sound/soc/codecs/adau-utils.c | 3 +++
>  1 file changed, 3 insertions(+)
> 
> diff --git a/sound/soc/codecs/adau-utils.c b/sound/soc/codecs/adau-utils.c
> index 836940f2ab92..875dea223ee5 100644
> --- a/sound/soc/codecs/adau-utils.c
> +++ b/sound/soc/codecs/adau-utils.c
> @@ -24,6 +24,9 @@ int adau_calc_pll_cfg(unsigned int freq_in, unsigned int freq_out,
>  		m = 0;
>  		div = 0;
>  	} else {
> +		if (!freq_in)
> +			return -EINVAL;
> +
>  		if (freq_out % freq_in != 0) {
>  			div = DIV_ROUND_UP(freq_in, 13500000);
>  			freq_in /= div;
> -- 
> 2.25.1
> 
