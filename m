Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.73.6
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798290729;
	b=ACjc5AOZdCU0IjBNlCjOrRHOiaj68Rdyr3/yOrf18JmwRXn74pfaJprAyfqiVUqDJZTA
	 y4YPFlk7exEhcCbDSu38if98BhMxQ//6feeQIHdLR4r3UOl8FHKoXbpFihDOYS4Uq0TN3
	 F7t/mNDaq2gIjx/HxeJG3biru74tEZSuL3/Kxt71w4bffp1WL7e3UtYKW5uA1Jm4nPcMl
	 FsOcIN6Swl56SKeH/DibOZC3QNa2DldcfYBvcZihEl/AlFhK8JfWvhVcaTRhk93m1VLsh
	 hBD516J+Z2/JfRwvYciOSrwLCOLpZ0qLdUqdfif0X6VyZG1A2McqGMlvtfknulrxQug==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798290729;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:Content-Type:X-Mailer:
	 Content-Transfer-Encoding:X-ClientProxiedBy:
	 X-Microsoft-Original-Message-ID:MIME-Version:
	 X-MS-Exchange-MessageSentRepresentingType:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=n4gmUxEohMN4/etBqUIqlEVy9qxNz+9Chp43iLnN4P4=;
	b=OBky3HksJA5VYU9bb9Dr/Me5jDB7UUdP+cv5jn9yGkL6GNWKju6Lt5BegguZuqN3X/rh
	 ylEkMxRXh7ZQ0kMqNVH+eqCHYb3R1zti+3ij3/1r/EXRhM81Awa2+eQU7OExixUKY4A9n
	 JR97p/h1E1FxeKAgc4Lpps2svve6Q4046+GoVSq4P+cbumvnF8nJRVxytQglFHnFe1tUZ
	 4276CGyL3Iy8ZckA3SCK9ZcKL73kvaIqXW5ITznJpIckZDRBM1yKaOylwU3n5eCDLlSyF
	 Rr8k6qmdFHLyCGHjVrNJu0sM0YNGuUFXfHNkKV0Lco2q5pxYRaJE6ydmV151Yt5L23Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hotmail.com;
	spf=pass smtp.mailfrom=hotmail.com;
	dkim=pass header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=bqLDGA4w;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.73.6
Received: from MEUPR01CU001.outbound.protection.outlook.com (mail-australiasoutheastazolkn19010006.outbound.protection.outlook.com [52.103.73.6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52E64606A322
	for <linux-sound@vger.kernel.org>; Sat, 26 Dec 2026 13:12:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52E64606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hotmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=bqLDGA4w
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ZE0YADs6LVJQfUJMI6ujTOBKwOpXe+tBR+b+p4q+5NT9RFej+5MqoDQ8d54Rrk4ctquDaDh8Hs1ASU0Ct07phIBaW0hWeaoask08a6S/JwvwwxdW0YhIMhVR/nXPBuNfDZpy59lNB0r1UM2PZKFGX+7W9PjZwjrSxh657igT9NY1IT4R5CcorKMi3TVNNsvdVFt7P9GTs18beTCS9BWvWqvLOCN7vW4+k2HLheA1BVF79BrpjqA1vcZkc8d4zSUSSEoWFOtDk63uJLmykclGbFGQxxn+MyLBriOzGVxEbt7lZsuAbyguEBiC6bvRVkH97AjrWToQ6V6VZxSh6JNCPw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=n4gmUxEohMN4/etBqUIqlEVy9qxNz+9Chp43iLnN4P4=;
 b=F2VOqsuXnMSHcjfclrZKr0ZZCyY/sys56NPu+yGOG7Z3NnHdhMLwS7cM/Le8OI2rEbtC8zhbXkag/aleKSZK/4FvSwpDeS+SqsMijUeupNzXI0nQj9e3CFCZD92BizTtN8AbfAtj09MybdpRdTTFW/LS7HVdqSN8NmXGVqSpKDO/W97dL5xz87xrzoJYu8aUeb1khjEmPyK8lckuGwBN/UZawmheWlEYuNJ1ivnDAX8AzGJWYqDeB9gRnidNjnzn4sOZkTpFQxfMzHubFi4P5tg3zUFKBaNvexqJK8BHbmVquJvcltBnHQV+N4gJPc3oc2frlkZnQ9JB059O6Yvtsg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hotmail.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=n4gmUxEohMN4/etBqUIqlEVy9qxNz+9Chp43iLnN4P4=;
 b=bqLDGA4wMckEfEI/VxjCRqabXYa7G34g26JtOJuIsGzF9M848jThs1pCVKYyjAFT4cIKU5T55JCtIbHYOeX0eNBEKDFhJRX7apeeG5xoB2PmQLDcM0+RMfhZsjGY9ihiocDX5R6Vjb4yUxxp2cviariT32atuTd/V/s4KGy5fGyWg7GKLjEE6y2JN4WLKnrKe6TgTU1OgVxm6WCrqPxYejBRuK4xwaGqjeola22U13fql4weHX/2v5k59ppd1L4/h4SVBvl0DKNpaCvBofzaNWkXT0KuPHzKR3NKDaj4YSCiBz+svSdG9aduB3mghh/i/mgNbLL+3sftR0oidyNADA==
Received: from SYYP282MB1743.AUSP282.PROD.OUTLOOK.COM (2603:10c6:10:79::15) by
 SY4P282MB1436.AUSP282.PROD.OUTLOOK.COM (2603:10c6:10:d3::7) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.755.14; Sat, 26 Dec 2026 13:12:03 +0000
Received: from SYYP282MB1743.AUSP282.PROD.OUTLOOK.COM
 ([fe80::e599:b4b5:aad4:b5df]) by SYYP282MB1743.AUSP282.PROD.OUTLOOK.COM
 ([fe80::e599:b4b5:aad4:b5df%6]) with mapi id 15.21.0755.013; Sat, 26 Dec 2026
 13:12:03 +0000
From: Jasper Firth <jasper.m.f@hotmail.com>
To: Cezary Rojewski <cezary.rojewski@intel.com>,
	Liam Girdwood <liam.r.girdwood@linux.intel.com>,
	Peter Ujfalusi <peter.ujfalusi@linux.intel.com>,
	Bard Liao <yung-chuan.liao@linux.intel.com>,
	Kai Vehmanen <kai.vehmanen@linux.intel.com>,
	Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
	Mark Brown <broonie@kernel.org>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org,
	Jasper Firth <jasper.m.f@hotmail.com>
Subject: [PATCH 2/2] ASoC: Intel: atom: Set SNDRV_PCM_INFO_BATCH
Date: Sun, 27 Dec 2026 00:11:39 +1100
Message-ID:
 <SYYP282MB17439A21BD1B0E44BD2185B0DB24A@SYYP282MB1743.AUSP282.PROD.OUTLOOK.COM>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <SYYP282MB1743BAB45E64AF0E07857435DB24A@SYYP282MB1743.AUSP282.PROD.OUTLOOK.COM>
References: <SYYP282MB1743BAB45E64AF0E07857435DB24A@SYYP282MB1743.AUSP282.PROD.OUTLOOK.COM>
Content-Type: text/plain; charset="utf-8"
X-Mailer: b4 0.15.2
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MEWP282CA0104.AUSP282.PROD.OUTLOOK.COM
 (2603:10c6:220:1cf::14) To SYYP282MB1743.AUSP282.PROD.OUTLOOK.COM
 (2603:10c6:10:79::15)
X-Microsoft-Original-Message-ID:
 <20261226131139.869150-3-jasper.m.f@hotmail.com>
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SYYP282MB1743:EE_|SY4P282MB1436:EE_
X-MS-Office365-Filtering-Correlation-Id: e6e24ea4-3562-43d0-faae-08df6351d521
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|55001999006|15080799012|12121999013|24021099003|25031999004|23021999003|25010399006|260925184616899003|8060799015|5072599009|19110799012|41001999006|6090799003|261223233016899003|51005399006|40105399003|30101999006|3412199025|440099028|1710799026;
X-Microsoft-Antispam-Message-Info:
	=?utf-8?B?NmppTXBLV0Ftczh0aUVtVnJ6Z1g3ZXUyWmt1eFhDTlgzMXVLbzFaSVV5eWl6?=
 =?utf-8?B?SzNPVS9jSVhBYVlzcVpHS2FMMlNpRUR2Si9pYUR2ckJvQm91SkFNcTloUVVm?=
 =?utf-8?B?d2NNaEl5ZStDRzdZeTgyQm4xblFCUG9YMzBnTVlYMnJ1TUd3cTc5NFI4Sld4?=
 =?utf-8?B?MXBDYnJoVGxlOWFBNkhVUnZpMWYrOUV1dXJzK0E1aWhpbncvdVU1cXRNVi9H?=
 =?utf-8?B?RExONXJyc2NzazVWZDVpY3M3T1A5STgxdEhKdG5WekJ2dG9RakY3NVRNY2ZJ?=
 =?utf-8?B?dGFMVFJHOVJhUUJGK0dsQ3QxL2J0OVlPMHM4NDg5NkVaY1phSHZrdWtJNHpv?=
 =?utf-8?B?cStIMDFETFpidFBLaHNqUzI2NUt0aCtPd2pyQi9OMks3NVJHU2JuVlQrdEdZ?=
 =?utf-8?B?eUJsZDNTNlE1Z2o5dk1yOHJBbGtaS1VYelZtOERoUmlSZXN2aHMrVXQzN2x4?=
 =?utf-8?B?YVlCaHc1RkpWckVDbmNoMnlkK0REa0M5Y210WitNMUpPNnlyZUIxTmJ6Mk00?=
 =?utf-8?B?R2wzaTE5SnhyRVRpbTE5bmwwSWkvc0tmc1ZpY001QjBMem5rdkhhRloyMmNR?=
 =?utf-8?B?RERyT1U1eUdxSkJ1T2VTOWhPRjI0YkRDVUFObVJxK1VhRXRDTXhuQitRWDl1?=
 =?utf-8?B?QjBrQ3ZJamVOeVBOZFlJV002Z2tFc1pKZjBKR3Y3STQ5a0dxdTBMcERIWDky?=
 =?utf-8?B?Q1RMd0hlSXA2NjZ4dGZJWS8vNWJzaCsrdWhWd25GeVlpY0RpSytyQnJaUlVP?=
 =?utf-8?B?Vk5pR012MU9ZeEN1anlSMmRvajI4QlIxZ2VOUjc5NmZoT1JDWVRtQTFwU1JG?=
 =?utf-8?B?eVdqb3dTeld3cDB1bFJPbGVDVEw4ZmxKNDV6azNYQWxmUUg3RzhzeGg5V1Jh?=
 =?utf-8?B?Ykc0NXpvQVBuSlFhYjc2d1UyUmhOMlMxQThQTitYMi9SQmtqaGV3TG5BR1pv?=
 =?utf-8?B?aWNaTjY2Z0JFK3dLT3h4UkN6MjFPWEp3a2l4WnpkRlZ5SS9Fb1BHcEJHSm5h?=
 =?utf-8?B?TmsyOENtYlEvbmxXU3g2Y3REa2xDOGlaWXlDdlE3cGFkeStYREt2MnVRNzN1?=
 =?utf-8?B?a3ZkRGRMbDFJaU1UcllxYnFvdnpxSGJFdXpjZ0E3dG53ZG15L2NOSlg3b01T?=
 =?utf-8?B?QTJRM1U3cWFUUzMzNFhWMUlMdWdydXI5V0xMOWpZdE9mcVFYenJqVnErb2E3?=
 =?utf-8?B?bWVxNERmNHlndWlIT3ZGdEgxRWk1U1B5Nkt5b0s5dk12NStWMVZGTnBMeFNP?=
 =?utf-8?B?eEhzK1Y1U3NTUXJjSzRwYUo4N0Z2Njc5TEFJeUUybzdFYUlZR1AxTXd6djI2?=
 =?utf-8?B?Q21PV3NFSFRjdXJId3dQYzJpUkNWOWtUOG9uSUhVVmpUaTRsVU5ZUXRTTFhF?=
 =?utf-8?B?RUdVU1hRVTE5ZDByOEE4ZXN6akRCWDNMdmR6Z21vMTZYeHREcmVLT2N4VFFh?=
 =?utf-8?B?aTVmcUxmUVRybnRCK0N2bDlRT1FkWXk0NVFmaTVBdklwYnA1THdnOW9Delht?=
 =?utf-8?B?TnpuR1JFZVpLbzM2VGxVbVhzT2NvNUMzTmNLRVM0L1kzVHRpdkFVM0VSTWVz?=
 =?utf-8?B?bit1UT09?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?Yjc5L2xFcnZuWGs3TjBKT2RwNUpMVVdCdm1ka2pDYmVibGlGQlpIN1hqN3Zu?=
 =?utf-8?B?UEg3VENnSE1Ha0x0eFFZOGtzN1h3c2cvT3RKcGgrUUoyVTNJNHpxeU1zb292?=
 =?utf-8?B?UHc0NDVTelN4eVAwbktrTEIrVG9HK3dnMThQMFIraVpOa0FUenVUZFdnSUY4?=
 =?utf-8?B?SDdPNG9zRDludVV6Wkg1RTQxdzlGUGNENEtSSk93WGtDVXF5YktSSXcxRmNP?=
 =?utf-8?B?R3RoUURudVlqZE1pVnZ1RWZZRHhPQ3d2dlZpRDRwcHVzaVYxTWZsZEdtTGVC?=
 =?utf-8?B?YmlEVnVDcWVBVkYwcXFueGZmOGdUTTBSRFR2TUYyZnFVOXBHSHZicmh4S2ll?=
 =?utf-8?B?UUp0QlBBYjBNcktMYjdxeTdlaTltMUFjTGVkOGJuWVJsODcxMFlaTGZoazZv?=
 =?utf-8?B?SWU0NEpWN3lUaU9nT0RYU3gzdk5pcjdLQmhlblNXWktydU1WWGRUc3ErSWZw?=
 =?utf-8?B?VDA0ZDQydy83cnRPTmpEQ01GUmFPRjdBWmwvZ01veHZYUkYxSWt2UDVxaDFm?=
 =?utf-8?B?UTMyWm1RWG5EUGNmbFFzWVVqdklwRlJGb0NuQkNqbXJ0akRCSXBUTDNJVzNE?=
 =?utf-8?B?cDIydGtUOExRZFlhZ1F3NjNFUnh3YUlnYVVHMXM5a05OTHJOWkliblZNNE8r?=
 =?utf-8?B?MENnWEFwMHA5RnB2WWVzR2JRT2lNOUdwQzRucXRlTEdLWEt5S2hiYWdYTmZq?=
 =?utf-8?B?a0Z5T2ZKd2FqS0ErREFDUGw3b1p1djhrWmFJM2tSRi84b3kxTFgrdmFRS0Rw?=
 =?utf-8?B?NnBlVHdhSm52RDhOOWdwRUowbjkzRlh3ME8wb3FCbHV1ak5BM3dFa0NQWndQ?=
 =?utf-8?B?Y0Y3UFFxamJGOW96VGh1YzBvY1lQSkxZMzNZVEdCTDVXVkFjRmRJdmQ0UVJi?=
 =?utf-8?B?aUwxc3c4ZWVlVnJnTzF1VXRyTlkzYUtqUFVYOUhMWHhUeU9iSmpRbzUrczZV?=
 =?utf-8?B?cHFMMitoeUhrUzVvNDdrcit0Z1BQdmxXTGlxcmMwT2Vta0RxL1FucTJqRjY3?=
 =?utf-8?B?L2tWcm1jSERSeDcwVWJKd1JUOGxERmdITHVWa1NlZTBsSWE3bmFxdm4rb2lW?=
 =?utf-8?B?Q3lBcndkaE5USXdueEY0SWwrQW9jdmhFNVBxRXIwUktMUnNHaXZ3TjVOR2th?=
 =?utf-8?B?WDdXdlM1VUNFYlZEV3h6YzZMVGVXOG1UQTV2d3MvU2lXVEx6V2dib1RwbVEz?=
 =?utf-8?B?eWdGQ3F2eWV4ZmxiQjdpRHBqOVdXWmVMSHZCL0hoVDlhQ0h0Uk9zUmJSc1lt?=
 =?utf-8?B?THM3TVliSlZoTTZpTlZySkVmMld5d0hEaVBSQmpEV1F0QU1SckhoTDFXdUEv?=
 =?utf-8?B?UERXQ1k2WUNBMFZuN3JDVGM2bUFLSWwrS3JYeWpFdjZ2akQyWmJ1S1RhWi8w?=
 =?utf-8?B?OFRTRjJhclZTQ0NVMjVGOG1lN25oTnJCTEdCWitPSW1KaG83d2EyQmQ1TlZ0?=
 =?utf-8?B?NGtTMzJ0cVFhREFyQ2hSYTNRT1g0VmZsTHZWTE9CYXBQSytsODNHZ0pGOC84?=
 =?utf-8?B?Q1NNR1FjbGZwWElRb2RoaEhjRWIrSFRBY1RyR3ZubHNoUDVUcS9mRzRWZ2hz?=
 =?utf-8?B?d0JjOEV6ZzdZaC9sOEwrVDlsQnVFS25MSjhTc2ErZ29MdWFPZlcrTHJnU0Fy?=
 =?utf-8?B?c0V5RG5TK3NpNlZRR1dIU0R2T1phWTU1T00vcDIvemdRTks2NFVUYnRKU3J5?=
 =?utf-8?B?WkR5MnA0a0JhZWY2eU15V1ZxaTM2K0ZHUEQxdGVwUnhjQ3I2RURBQUZhY1lh?=
 =?utf-8?B?NXNHUHZvbmhiQ0xnYlUzbnZ6aXEvelZTampwOTEyZTVCZ0dIcmF3UEtnMFhz?=
 =?utf-8?B?K2kyRjAwcVRzaWRVa2NKSWNidWtRd28yUzBZcjYwNUJ3dDdscWJoMm1jeVlk?=
 =?utf-8?Q?kOBUwcYu/sWWi?=
X-OriginatorOrg: sct-15-20-9412-4-msonline-outlook-e00fd.templateTenant
X-MS-Exchange-CrossTenant-Network-Message-Id: e6e24ea4-3562-43d0-faae-08df6351d521
X-MS-Exchange-CrossTenant-AuthSource: SYYP282MB1743.AUSP282.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 26 Dec 2026 13:12:03.1275
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SY4P282MB1436

The position reported for a stream only moves forward once per period:
the DSP updates it when it signals the end of one. User space cannot
tell, because the driver does not set SNDRV_PCM_INFO_BATCH.

PipeWire and PulseAudio check that flag to keep more data queued. Without
it a client asking for low latency makes PipeWire underrun continuously.
On a Chuwi Hi8 (Cherry Trail, rt5651), "pw-play --latency 256" gave 621
errors in about 15 seconds.

Set the flag. sst_media_prepare() overwrites the info field, so set it
there as well, or it is gone when the parameters are set a second time.

Tested on that tablet with both patches built for 6.18.70: the same test
gives no errors, and playback and capture run at the right speed.

Signed-off-by: Jasper Firth <jasper.m.f@hotmail.com>
---
 sound/soc/intel/atom/sst-mfld-platform-pcm.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/sound/soc/intel/atom/sst-mfld-platform-pcm.c b/sound/soc/intel/atom/sst-mfld-platform-pcm.c
index bf70159af..c8c8a8e7f 100644
--- a/sound/soc/intel/atom/sst-mfld-platform-pcm.c
+++ b/sound/soc/intel/atom/sst-mfld-platform-pcm.c
@@ -74,6 +74,7 @@ static const struct snd_pcm_hardware sst_platform_pcm_hw = {
 			SNDRV_PCM_INFO_MMAP|
 			SNDRV_PCM_INFO_MMAP_VALID |
 			SNDRV_PCM_INFO_BLOCK_TRANSFER |
+			SNDRV_PCM_INFO_BATCH |
 			SNDRV_PCM_INFO_SYNC_START),
 	.buffer_bytes_max = SST_MAX_BUFFER,
 	.period_bytes_min = SST_MIN_PERIOD_BYTES,
@@ -394,7 +395,8 @@ static int sst_media_prepare(struct snd_pcm_substream *substream,
 	ret_val = sst_platform_init_stream(substream);
 	if (ret_val)
 		return ret_val;
-	substream->runtime->hw.info = SNDRV_PCM_INFO_BLOCK_TRANSFER;
+	substream->runtime->hw.info = SNDRV_PCM_INFO_BLOCK_TRANSFER |
+					SNDRV_PCM_INFO_BATCH;
 	return 0;
 }
 

-- 
2.56.0

