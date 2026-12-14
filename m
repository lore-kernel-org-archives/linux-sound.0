Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.25
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797255833;
	b=nPUNzngUtY3JCslar61/FLZAr/iB0UjU5mKKe70bXT6siPqaC//fukmv2eqrRzr1pc31
	 CQ6bsBIopSBmdS2BCdfkNoPTBYm5H3l9EJMirOlJ6lIKrFc3/t9CnUHBj9OASfOw37xyX
	 zo1w0x3R73nBJVgC7yvbXCB49b/Zbl/oQRDXfymcdz69VCKLvu0BAXVl4HQB0eAokrad2
	 P0Mb9LnL/F5MHpgbWiGP2MWWoFfGDGtuApCf8+AGZBMJQbSBj/pkq9lTbursqtORyZu8Q
	 PQ5I04UA2y5Mb2v4v5Nk3aAxHTueBFqkqa3k022xT6V4xuyo+tZxTY3S/e7E4nnKDgA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797255833;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:Content-Language:To:Cc:References:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=JCnyV+jvrkpPCRfrQ3vj/ZtlcFOBWCv7e/TaZKY4DyQ=;
	b=qrAP01Yl2s5oZ86nZt8QdPAXShEAsiBSpBIQWAt/Du2tqmWJXEiCAT336PbIrddk1Bc2
	 +fEzqvKnGuKseSRSMtKac1UxQHVPuhShXoZKCult5ebpR84czvEUJOD0lHcAtGlAZHpBJ
	 ovd9i6C3NwP9A5I5YXJYj5vzjbW+acE25ZPz60WTGT0TG79ncgwIwKFddxK5RxZ11vMJp
	 62eQSGA80l1c1YbheMmc7q18u79JHQT7XG+npOCDkd0132T4e1EDhL5H7uQK8hMPhigk3
	 T8YoNRMBr3K5rgaV8p4KtZBcmsoJEiTyosTc2zyEMj1nBOeSVwhkXZRsz5etIzGovug==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=orEkfY05;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.25
Received: from BYAPR05CU005.outbound.protection.outlook.com (mail-westusazon11010025.outbound.protection.outlook.com [52.101.85.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 524C7606A31D;
	Mon, 14 Dec 2026 13:43:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 524C7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=orEkfY05
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=T1qRk01XbnoHGm0i/U7awxLrUAJB3JzTxHKY9BqixgCn/fPUfFKcB5puq9Tm/KGT4h9mbaZw5K7g2epQ9b5hKivxgbj988F4MlSJMo0aMcFfALhe/69fAyhKZmJLpY+DICVluPoVC7hGKdVq/itVJbiXUhTEoX0jXogkqk6D8FTlgqD7AhfeNZI+8Y0PZQsKx5ZQ/0FDGysML65wanTwl8pu+6Sei5C85skC235GU2d3mz2E6vt7b1XYC409PRZmlB4JbuHLPX93Lh/DWJ3HQNBJ0G+0YQGgW5JxBqyo8Km4VVA7XN2KItoZWxI2MSLtcD8qNbtLKKzOqllP2OnmZw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=JCnyV+jvrkpPCRfrQ3vj/ZtlcFOBWCv7e/TaZKY4DyQ=;
 b=DCMfMDPSQDzIPZkjppo8FJ+b3wkr1B9iXFnwwrxbgS8/NwzI+90IZ8/k/W5Kau778WMSLTJO+0REsd6AYkYAyDOVgj0ud7rnwA7Q6eiE1q9ynwHEiFb0M6UcsE3ok/IQkKI5qye3mzXV1rOh7c8LL34JubuEsu237Kk0OGLTsog3wb87iWfFtCGowSd16V+6za0fLC9Rl0qtgfQzN2dSs/IzNOT0vp/Vp4Sbyu5JsTjBB5jEwZwUQyEa+R47dtedbZLPpRjrjvGin2YI2tm8ISbagPHf1DiB4ka9PmgJqtmcWpppzFeGtZpxJDKL1DrBHDH2ndGIOIy/Ook3qq5Siw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=JCnyV+jvrkpPCRfrQ3vj/ZtlcFOBWCv7e/TaZKY4DyQ=;
 b=orEkfY05oiDbsZ4xGA7Ao8H1CJSpHCusXUAH7+kGE7uDu5HFvB3t9UDpyn37Un7ovCSBi2it/0LRd9NjqwmgJLJyhpgmMbH5pl029FvTmpT6MzGVVdkIkAzPAgBNoopTtkpmxtBfszQEr7+FfWg5q40X8+O9XG9otyNVclyz3Eo=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from DM4PR12MB5867.namprd12.prod.outlook.com (2603:10b6:8:66::18) by
 CH8PR12MB9792.namprd12.prod.outlook.com (2603:10b6:610:2b5::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Mon, 14 Dec
 2026 13:43:51 +0000
Received: from DM4PR12MB5867.namprd12.prod.outlook.com
 ([fe80::69c8:c5a8:c781:a914]) by DM4PR12MB5867.namprd12.prod.outlook.com
 ([fe80::69c8:c5a8:c781:a914%4]) with mapi id 15.21.0709.015; Mon, 14 Dec 2026
 13:43:50 +0000
Message-ID: <3b5e655a-c6dd-4bb5-aab0-fae069d1d95a@amd.com>
Date: Mon, 14 Dec 2026 07:43:47 -0600
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 00/11] soundwire: amd: add ACP7B/7E/7F SoundWire
 manager support
Content-Language: en-US
To: "Harsora, Deep" <Deep.Harsora@Dell.com>
Cc: "yung-chuan.liao@linux.intel.com" <yung-chuan.liao@linux.intel.com>,
 "pierre-louis.bossart@linux.dev" <pierre-louis.bossart@linux.dev>,
 "Basavaraj.Hiregoudar@amd.com" <Basavaraj.Hiregoudar@amd.com>,
 "Sunil-kumar.Dommati@amd.com" <Sunil-kumar.Dommati@amd.com>,
 "Prasad, Prasad" <venkataprasad.potturu@amd.com>,
 "Saba Kareem, Syed" <syed.sabakareem@amd.com>,
 "Gong, Richard" <richgong@amd.com>, "N, Poojitha" <Poojitha.N@amd.com>,
 "linux-sound@vger.kernel.org" <linux-sound@vger.kernel.org>,
 "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
 "Mukunda, Vijendar" <vijendar.mukunda@amd.com>,
 "vkoul@kernel.org" <vkoul@kernel.org>
References: <20261117080239.918428-1-Vijendar.Mukunda@amd.com>
 <CO1PR19MB5206C4244187810DA4EF8B7CFA502@CO1PR19MB5206.namprd19.prod.outlook.com>
From: Mario Limonciello <mario.limonciello@amd.com>
In-Reply-To: <CO1PR19MB5206C4244187810DA4EF8B7CFA502@CO1PR19MB5206.namprd19.prod.outlook.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: BN9PR03CA0663.namprd03.prod.outlook.com
 (2603:10b6:408:10e::8) To DM4PR12MB5867.namprd12.prod.outlook.com
 (2603:10b6:8:66::18)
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
X-MS-TrafficTypeDiagnostic: DM4PR12MB5867:EE_|CH8PR12MB9792:EE_
X-MS-Office365-Filtering-Correlation-Id: 45acb6c8-20d1-439c-a6eb-08df59e84932
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|18002099003|22082099003|10067099003|261022113327099003|261022075727099003|261021121427099003|261021123027099003|261022105027099003|261026121527099003|261028144727099003|261102123227099003|261102130727099003|261026140227099003|261009223027099003|6133799003|56012099006|11063799006|5023799004|4143699003|3023799007;
X-Microsoft-Antispam-Message-Info:
	LHmNv7AWYE9a6LkCjk9tC2ZcaBb0pFsLMi8aUPIS1MIEG93R7ZGp1c+d9w4QnFVSIqPGV/dONAlYq7QE+XaxYnIcCkW3Uk2KaGRQct33Qy5xm4RaDpuo4ON2fRXlGbTRhgllTNa8sTuLmEWdwvQlL9kd8h2HiPXpOYV0LqTrLL0IUSb3H0gEHdVMhlrleMQFF4FckZQR05LVdkEYF9QXC/Mw4v7zxvj+xVEiKcVpVRcUcbeL5BNypzpz8wVZ1KY/v0AD3qwsuXMR31ynGTflsGW+EGXotvTAYFN/kzL7wKFtYrt4Q8Eb0AByzlljmcrac2vBn4HfzxytaVqxEBNSQx67gDK0bhQ4nFQ/tukYI41jIDCgglxN5josRZmabBMsFve9DceG74qGCrOi+LEloiSl4DCNlirlWZZA+h7psfD3L2AgXDsZnPinLk/UKfq5e70+9qxPyrmVCI8gRz+H3OSpX8Ouh89uwwSh7R85RWBl4wrijLxfnIU8dbGyP9MZCM7FPuj43i2h+EGUGYgi3NqujFc782qXG/k2Ij56nrMd1adyaYVkwGgiWMPTxHsOgRpKedkCp/600xYFRZA1sKTaHMxv/3mX2fm0Oe4QmG/wyZZAcRl/i5KIMBGFOn7v
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM4PR12MB5867.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(18002099003)(22082099003)(10067099003)(261022113327099003)(261022075727099003)(261021121427099003)(261021123027099003)(261022105027099003)(261026121527099003)(261028144727099003)(261102123227099003)(261102130727099003)(261026140227099003)(261009223027099003)(6133799003)(56012099006)(11063799006)(5023799004)(4143699003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?UHBEckM2NTFlWWExVlkreEZYS2xiNG0zUlFLbEc3UHBBa1g2OUtFUGFheFdk?=
 =?utf-8?B?WTJlVkd3cFRwTERiV0I2MlZNYTZJaU1VazhWU1pJVnl4SDRFRFludDJzdmgr?=
 =?utf-8?B?UWdBMTV0SlV0Y2dXN0VtdUxtOCtSTDRHemwyNnpXcUs2Y0JLU1RBZDNDSEdi?=
 =?utf-8?B?dldmVkdYYUIwSk9aZnhwZlI0QUM2NkFvN0EyZWhDWmVXcUhJMi9YT2lIRzhC?=
 =?utf-8?B?TFluS1Bza2crU3gxYnRDU1ZEdUhpTkdVUzBYZDB4UzU2TDhMdFU0YUJKYTV6?=
 =?utf-8?B?bk5GZm52UTRlbVh6OWlpRU9JblVqUzB5Z09zbkdwSnZJMnJiN0tBejllNm9E?=
 =?utf-8?B?bWZ0NnZ5cVM4UytvSXF4eXM3bVA3K0tyRTJGYk9jVkFEQTBoMTMvcUt2VExl?=
 =?utf-8?B?Q3RxQ1BMcDJ3Q3ZKQkVZL3lDLzJHMzZIODJNU3dRZ3NmZ0J3QWUveFliSDRD?=
 =?utf-8?B?SERPUjc3ckdtQXlNcTRBcGxnMFUwekNLaEZwbzRSYTAyVHJ4S0FYQmNOSkpJ?=
 =?utf-8?B?aDQ1YjZYb2pyVTZBRytwL3lMUCs4SVlqY1dRUHd4Vm1abzhpbGJXTTRBNDcw?=
 =?utf-8?B?THhwRno3N0JwQXJFMkJnTzFOYjBqeXZpRTFrZURVLzZ0RG9SVnc1TldOMzI5?=
 =?utf-8?B?SzU0SUk1SjRnd2IyUFAyOVlXYU45aXNjRmtMVkljYzk1cEY0TW5xaVhZT1Ru?=
 =?utf-8?B?YTdBWWJpc1RlaGtML3ZLRU1TRTQ2U0xGM3V4bk9MOExIbS9BUDNyVGIrU1BM?=
 =?utf-8?B?b2dBZ05HaDNaR0dKdlBVMW5ZVEVseG9mdVpzbk9MeSt4QWtZRG05WHN3K2Qw?=
 =?utf-8?B?Z05EM1UxcnI5RXo0TFJabEJSL3BqZlBxdXFBdHEyRlh1TU0yaEFCYXVZdjBt?=
 =?utf-8?B?WkVQUVNrVTNUR2JFZTF6Y0tvQkcwRDZqRUMxSTNpZlNIVVErWVNEOXNqdXlF?=
 =?utf-8?B?SEs0ZFhKSm5rdXpFRTR0TVV5ZC9nWFczVy8vZk9QaU52aXgvL0RocWpkWCsz?=
 =?utf-8?B?UFptM210NjFic0RxOEdiak1lc21peWpPODc3VkdyWUt3WC9wc01uakd3SGNv?=
 =?utf-8?B?RldadTJuUlN3L21lUFRTbG1heXY1UGk4TS8zZnBYMnVPdElpa3QrN25nM0cz?=
 =?utf-8?B?RnBXa04wbHI3T0VIemR4SzMycU1rUjFyOHM4S01YdTB6MjdqOHlXWFo4anlW?=
 =?utf-8?B?clFYeitldytoQ3U1bGpMNTJIYXBLS0FqNjNsRGZqL0VPM2I4anE3T0RNYWtK?=
 =?utf-8?B?VnhEU2xtMzI5TGlWUURuTm9WcUdjM2JncnlPWnpwRFMwMDVXMTlWT3hvUUY3?=
 =?utf-8?B?SFFPaUdZREw5b2ltLzBralIwbXJuZmdWU1VyKzBwZGdFdlpBTXR4YlhHSkl3?=
 =?utf-8?B?YkNsZnlpbTVKOURuR2U2b3l1K2gzN3krdURHbVpjcWhjMEYvRHVsQ29NcjZh?=
 =?utf-8?B?QTNENkhONjJ0THNvRVlZVXhRUWFqYWZjQ1V0b052N2oxQWRrMUdMR0xYUno5?=
 =?utf-8?B?Y2ZOM1BTRjZwOElIZVVpTVlJNjBtSW1rcEl0dTFhZ05VZ2NXb1lmYjNVK05H?=
 =?utf-8?B?dGFIblFSYW1OeUV0UFE4bmJLRzMrU1I0ek0wZHYvZHVRK3I3d05jSHhHL0ZD?=
 =?utf-8?B?c0lpOVFFbVI2VGg2TXhPQVo0NXlydWZPWTNQOU5hdkRiMmpiL1Y3cDl3b0tP?=
 =?utf-8?B?N1hqVEtWVW5PMTZDZjJEWlJtR0ZjSGtEYlpzSkV0RUVzRDJyM0pJZFB1K0lh?=
 =?utf-8?B?REF5eVFJUkVleDRtdHhoUVA4dDVQTmU5MkxvQlc0UlNtb3duRW50UEZkbFFm?=
 =?utf-8?B?QkE0M2hnQkJYbEc0NDhIZTMwNTRzSVNjYndhSzFWZEwxN09TVjdHVTJaM0gz?=
 =?utf-8?B?UEdFTUFLMmZEUHJveFR4QVFTcmliQ1AxV0FFQWJHZi9SZ0ZFUmVGRXZGcjlE?=
 =?utf-8?B?OG43aEVLNDAvMzdIRnBCb3V2cDJqTXdoaHpzOHZhcG8yZzhDQlpkaEhiTlQx?=
 =?utf-8?B?SzBlNVRUQlU5czY4a2EzeWN6MC9YTFpXN2c4NzB2SVUyWmRJOS9tUmZBbkNY?=
 =?utf-8?B?Yld3cmYxZFY5MUFYeXRuN2srK3ZOWUVocENYUlV3bGIvbDhmV1d0NHhpbkVW?=
 =?utf-8?B?SVZseWFQVkh0ZlFaM0JMajdpNGJvQmhOcUh0QVZkR1o5T0ZXV0pOS0x2Y2xj?=
 =?utf-8?B?UzRNSlBseTRmZThpTlFmZzZnT0VTdDB2RFZ4NmpHZG4xOWtKM1FFUW4zT3Jo?=
 =?utf-8?B?U0tEVEd3N20rVVFsK1k1Q3JLaXViZHFJd0M1QzBLYnRJTUJXaElmWUM0Yko1?=
 =?utf-8?Q?CeNHaEwmGB3kTJ8PWC?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 45acb6c8-20d1-439c-a6eb-08df59e84932
X-MS-Exchange-CrossTenant-AuthSource: DM4PR12MB5867.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 13:43:50.6980
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: fHVRAEUOFnVpoPhygv/9p55gf1i/IaiZqIfqNS8vWivQh3vhmltl21iHylm8Tc/Ur0MHzyFg2Re3NPJ9fUJULQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH8PR12MB9792



On 12/14/26 04:26, Harsora, Deep wrote:
> From: Vijendar Mukunda <Vijendar.Mukunda@amd.com>
> Sent: 17 November 2026 01:32 PM
> To: vkoul@kernel.org
> Cc: yung-chuan.liao@linux.intel.com; pierre-louis.bossart@linux.dev; Basavaraj.Hiregoudar@amd.com; Sunil-kumar.Dommati@amd.com; venkataprasad.potturu@amd.com; Syed.SabaKareem@amd.com; Mario.Limonciello@amd.com; Richard.Gong@amd.com; Poojitha.N@amd.com; linux-sound@vger.kernel.org; linux-kernel@vger.kernel.org; Vijendar Mukunda <Vijendar.Mukunda@amd.com>
> Subject: [PATCH v2 00/11] soundwire: amd: add ACP7B/7E/7F SoundWire manager support
> 
> This is v2 of the AMD ACP7B/7E/7F SoundWire manager support series.
> It incorporates review feedback from v1 and rebases on the updated fix and refactor series. These revisions represent a significant hardware evolution compared to the ACP7.0/7.1/7.2 generation:
> 
> - Up to four SoundWire manager instances (ACP_SDW0 through ACP_SDW3),
>    compared to two in earlier generations.
> - Banked registers on the manager side for clock frequency and frame
>    shape parameters, enabling seamless transitions without bus
>    re-enumeration.
> - Dynamic clock scaling with both fixed frame shape and dynamic frame
>    shape selection, enabling efficient bandwidth use across a wider
>    range of bus clock frequencies.
> - Extended sample rate and bit-depth support (48/96/192 kHz,
>    S16/S24/S32) and a broader set of supported bus clock frequencies
>    compared to ACP7.0/7.1/7.2.
> - Up to 22 DAIs per manager with 11 TX and 11 RX data ports and
>    8 TX and 8 RX DMA channels, compared to fewer ports and DMAs
>    in earlier generations.
> - SSP synchronisation tag propagation per bus transfer, required by
>    the ACP7B/7E/7F hardware and absent in older revisions.
> - Shared per-platform wake enable control across all manager instances
>    with software serialisation to prevent races between concurrent
>    managers during clock stop.
> - Separate wake and bus-event IRQ paths, giving cleaner interrupt
>    handling compared to earlier generations.
> - Per-revision IO pad pin assignments with hardware-required restore
>    order on D0 resume after power-off (ACP7B, ACP7E, and ACP7F each
>    have distinct physical SoundWire clock and data pin mappings).
> - Custom bandwidth allocation with dynamic frame-shape selection
>    across candidate clock frequencies.
> 
> The new backend amd_acp7x_manager.c plugs into the hw_ops dispatch framework introduced by the refactor series. It handles the full driver lifecycle: IRQ handling and slave status processing, port configuration, DAI PCM capability registration, host wake enable/disable, clock-stop suspend and resume, and IO pad management.
> 
> Multi-manager synchronisation (GSYNC) is planned for a future series once the required design work is complete; the existing implementation is structured to accommodate it incrementally.
> 
> Two patches to generic_bandwidth_allocation.c are included: one fixes the hwidth computation for the skipped block-offset slot (a correctness fix relevant to any user of the generic algorithm), and one exports the bandwidth helper functions needed by the new ACP7x compute_params callback.
> 
> The interrupt_enabled guard used by ACP6.3/7.0/7.1/7.2 to prevent new work from being queued during teardown is mirrored in the ACP7x enable/disable and IRQ thread paths. The corresponding ASoC-side patches that guard interrupt_enabled checks in the ACP7B/7E/7F IRQ handler are not included in this series and will be posted separately.
> 
> Changes since v1:
> - Rebase on AMD SoundWire fix series v6 (23 patches) and refactor
>    series v4 (11 patches) in place of fix v5 (25 patches) and refactor
>    v3 (11 patches); all context lines and base commit SHAs updated
>    throughout.
> - Patch 2: treat IMM status cleanup timeout as fatal: replace
>    dev_warn() (non-fatal, residual bit comment) with dev_err() and
>    return ret.
> - Patch 4: add missing return -EINVAL after dev_err() for unexpected
>    acp_rev in register_dais(); use local dev variable in the error
>    message consistently.
> - Patch 6: extend amd_sdw_clock_stop() wake_en_mask dispatch to cover
>    the full set of supported revisions (ACP63/70/71/72/7B/7E/7F) with
>    a default returning -EINVAL; required because refactor v4 simplified
>    the existing code to a plain unconditional write, so this patch must
>    rebuild the complete dispatch table.
> - Patch 7: revise pad_fully_torn_down comment to be concise and
>    accurate for the ACP7x context; rephrase interrupt_enabled comment
>    to describe what the guard prevents more precisely.
> - Patch 11: use WRITE_ONCE()/READ_ONCE() for all interrupt_enabled
>    stores and loads; move the interrupt_enabled guard to the top of
>    amd_acp7x_sdw_irq_thread() (before register reads) so the full
>    IRQ thread body is gated, not just the schedule_work() call.
> - Link to v1:
>    https://lore.kernel.org/linux-sound/20261108213520.3570680-1-Vijendar.Mukunda@amd.com/
> 
> Dependencies:
> 
> This series applies on top of the AMD SoundWire fix series (v6,
> 23 patches) and the AMD SoundWire refactor series (v4, 11 patches):
> https://lore.kernel.org/linux-sound/20261117070906.803139-1-Vijendar.Mukunda@amd.com
> https://lore.kernel.org/linux-sound/20261117071927.830373-1-Vijendar.Mukunda@amd.com
> 
> Tested-by: Deep Harsora <deep.harsora@dell.com>
> 

Deep -

I think you might have a problem with the quoting in your email client.

It took me a few skim through to realize you're adding a T-b tag.

> Vijendar Mukunda (11):
>    soundwire: amd: add ACP7B/7E/7F register definitions and revision IDs
>    soundwire: amd: add ACP7B/7E/7F hardware backend
>    soundwire: amd: extend ctl_word_prep to set SSP_TAG for ACP7B/7E/7F
>    soundwire: amd: add ACP7B/7E/7F DAI PCM capabilities in
>      register_dais()
>    soundwire: amd: enable host wake support for ACP7B/7E/7F
>    soundwire: amd: add ACP7B/7E/7F clock-stop support
>    soundwire: amd: add IO pad enable/disable for ACP7B/7E/7F D0/D3
>      sequence
>    soundwire: generic_bandwidth_allocation: fix hwidth for skipped block
>      offset
>    soundwire: generic_bandwidth_allocation: export bandwidth helper
>      functions
>    soundwire: amd: add ACP7x generic bandwidth allocation support
>    soundwire: amd: add interrupt_enabled synchronization for ACP7B/7E/7F
> 
>   drivers/soundwire/Makefile                    |    2 +-
>   drivers/soundwire/amd_acp7x_manager.c         | 1162 +++++++++++++++++
>   drivers/soundwire/amd_init.c                  |  365 +++++-
>   drivers/soundwire/amd_init.h                  |   13 +
>   drivers/soundwire/amd_manager.h               |  297 +++++
>   drivers/soundwire/amd_manager_common.c        |  146 ++-
>   drivers/soundwire/bus.h                       |   10 +
>   .../soundwire/generic_bandwidth_allocation.c  |  129 +-
>   include/linux/soundwire/sdw_amd.h             |   17 +
>   9 files changed, 2124 insertions(+), 17 deletions(-)  create mode 100644 drivers/soundwire/amd_acp7x_manager.c
> 
> --
> 2.53.0

