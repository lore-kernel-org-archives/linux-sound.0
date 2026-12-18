Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.28
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797610369;
	b=gdu0tCRozUQEYO0gVJMlKD72QysC6zGfppF9U2H9yGezGpdaD68lfYfH81WfYdMM/eYU
	 KuZT1wluoM5FBEjiVtrAW8EwnbJcnuIfGSBM4cWa8U/kGdT+O/cmd8svmwmIcpS5m7Tn1
	 2++p4gyP0Pp8SNSU3mgmH9ZsDJBtK7ZCYwaVijs7ZMvxO9Rww0p+4fOo/sHNy1gTbakAn
	 V6BfFBcFHwPWIEDfmUi9uWMW4mpIiYkkfWGokekSveGS+idlsQGWsnvUQAW9MXkdMWIA7
	 JcTS2PLDNwjKLxV7tDbtAlJaWDHp5TYJ3AQFVwB5Gve3jTeAyjV9YqxRpp0Ad4WU3Wg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797610369;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Content-Type:
	 Message-ID:Date:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:X-ClientProxiedBy:MIME-Version:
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
	bh=wIf4+0htdgjd4GtopFgcEY76lD+cDf27LKvVbYFt48M=;
	b=P/si557RMO4ujZYk35HF6VLvOUJYNB47qrFui5zb17YGbst0CX3w+nbxRaWvLMp36qZK
	 Tt2TwgfjKosIu1fJmTRcT4juADXPVDbIuG8fFlO0OxSFPPCKAOLWc8KqiOXadihqYwZa4
	 OUCt//A6167YlcFk8QP1+JBQzxI08qSFMZGQ8mvZljyRUW36VvlI8VvOmeQI4MOqv2REw
	 BXr4Hug1sa9jAcegT3X60OL6PYjd/W3V2lkCyCEsWikwc882yy25Y0qI9/OmlxSsIqKTm
	 ma+XD8h/i0RnHzB040JVJRZZ9j3Y5RnH7DlqwmZAugmLQpXodseooIdnqN2w/4wr/KA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=ihlyDvnj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.28
Received: from BYAPR05CU005.outbound.protection.outlook.com (mail-westusazon11010028.outbound.protection.outlook.com [52.101.85.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FE99606A337
	for <linux-sound@vger.kernel.org>; Fri, 18 Dec 2026 16:12:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7FE99606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=ihlyDvnj
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=IjpW1X3rPCRYgRlecNrJVQfVTCWH4C9JFsW6ZXN61vW2EuMJxyfFz+w0D44ghb/mLZOU+KRhDRgOYfX5/8d1U0HXNwZyecerm9k8dSuXReqg2Vo0/0pTsM0S4z7gNZJJf/mZF8c1k6W/l5Za9KryA5Tug/1okB+KYMsphg21QajrxpMfxYabxRVEi6Ldbz/fzlco80oy5xUBcAJcUY+E7FPqp0ywVRNZePhGBraAUWlE2u7dNc8jvFeD0Z2Y8xTtUtV+QZ2othcQC5bM12pi+r53xGFIM1u+wQw9uY8cBiG67uqN+VhY9W4nGJbzpqNvptAvzR03SHmTbW8at8X2qQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=wIf4+0htdgjd4GtopFgcEY76lD+cDf27LKvVbYFt48M=;
 b=IDaTIwUqhAMUYdtnbeF1/nAoks2zjrftblWQDGlPN0qlR5SXa6EjYUJIYrbisaV6xnjGKSbMbNVn3BYcs/d4Q7RNvNDaAzZigqVWWHiIsSImPbzHVmiL4fNafHRWmhrKH1PN/YC/AxcRcpkWNKQw55gxoDRbV0Dlz1RuX4aO073H1M62VZNRL9pURj27S06muJHqLFpbP0QVykGgy2/zN92q81+iSCgf0DLVIOCDlVLHwDyI2HdX8eZg76pADNaWS3Ka/UpL/4fgJZSG5ZxGdw4O3y/zq1ZQ6o113Vn9QUrNW11AVPH0amFp+JKTh4sTzm89hCzkJT/VVnBwbjWRug==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=wIf4+0htdgjd4GtopFgcEY76lD+cDf27LKvVbYFt48M=;
 b=ihlyDvnjafaA6JCrUUqZh4NMc9Mz3Q2I2wkffJ5FZaHnhmw17z2EJtK1NJoJmhICCIAnFtNLP6OUg0P0EAA6kLn+efjCDCgKoNr2Ad3Tw1innhYs/u93P60d2zsqT1TMWS57V5v4m4NAML5PZIaeGSL8pIirFmVuPu/81PkoRRg=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from CY5PR12MB6252.namprd12.prod.outlook.com (2603:10b6:930:20::17)
 by CY3PR12MB9556.namprd12.prod.outlook.com (2603:10b6:930:10a::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Fri, 18 Dec
 2026 16:12:45 +0000
Received: from CY5PR12MB6252.namprd12.prod.outlook.com
 ([fe80::ab00:d77:6014:64a2]) by CY5PR12MB6252.namprd12.prod.outlook.com
 ([fe80::ab00:d77:6014:64a2%5]) with mapi id 15.21.0709.015; Fri, 18 Dec 2026
 16:12:44 +0000
Content-Type: multipart/mixed; boundary="------------Rure0zTx8iqgkoqn9Hf0CGyW"
Message-ID: <4f7309d6-6eca-4e91-9180-329f7d99da0b@amd.com>
Date: Fri, 18 Dec 2026 21:41:08 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: soundwire: amd: 1 ms command-status timeout breaks TAS2783
 firmware download when amdgpu probes concurrently
To: =?UTF-8?Q?Ga=C3=ABl_Duval?= <gael@e.email>, Vinod Koul
 <vkoul@kernel.org>, Bard Liao <yung-chuan.liao@linux.intel.com>
Cc: Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
 Venkata Prasad Potturu <venkataprasad.potturu@amd.com>,
 Shenghao Ding <shenghao-ding@ti.com>, Kevin Lu <kevin-lu@ti.com>,
 Baojun Xu <baojun.xu@ti.com>, Sen Wang <sen@ti.com>,
 linux-sound@vger.kernel.org, Syed Saba Kareem <syed.sabakareem@amd.com>,
 "Prasad, Prasad" <venkataprasad.potturu@amd.com>,
 "Dommati, Sunil-kumar" <Sunil-kumar.Dommati@amd.com>,
 Mario Limonciello <Mario.Limonciello@amd.com>
References: <c34ae5f1-2e80-4987-bb66-b9a8f0cabfe5@e.email>
Content-Language: en-US
From: "Mukunda,Vijendar" <vijendar.mukunda@amd.com>
In-Reply-To: <c34ae5f1-2e80-4987-bb66-b9a8f0cabfe5@e.email>
X-ClientProxiedBy: MA5PR01CA0233.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:1f4::14) To CY5PR12MB6252.namprd12.prod.outlook.com
 (2603:10b6:930:20::17)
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
X-MS-TrafficTypeDiagnostic: CY5PR12MB6252:EE_|CY3PR12MB9556:EE_
X-MS-Office365-Filtering-Correlation-Id: ec59c7bd-1b32-4c0b-dfe0-08df5d21bf6a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|6049299003|23010399003|1800799024|366016|376014|5023799004|56012099006|11063799006|6133799003|3023799007|4053099003|18002099003|22082099003|261021135927099003|261026140227099003|261021123027099003|261022075727099003|261026121527099003|261028144727099003|261102123227099003|261021121427099003|261009223027099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	/Ex5q3xPa5TDgQmqA6zcw/nfBYOBsR1LQKa/5ko/Z2o2rMgFQfmM9R23KyYymcjqdwV8HIAT8prVHu/yV+K6HSq5UmkecYkWRbl9Qf4iodJZ1O5QunYxlY7nVXr/SNcDjxHmBDxVZDXYnj2E3BtzkHVFpzImKFI6BzjuVu73yKb0yqU3/4p4pL47NhMC4skw/FDXj9Gu857/o3CrXjds+71p/jo2GS2M63cFTsGGAe2DNO/IhWqwS45hnjkaizlHKqVbmuJZOXxZNz7W7pheO4CfC8C2AeO2rmEoFJgFT4272+vqlaB6BB6WVWia97JWt9yWPUR9V3WasC/CQcF4fVsOZo+XcAc0z1nzb8n34jNlGEZcpqU8EVQovkVtu6aHNeRdVqD4F7qCvAFhGkAuHATNrXNegd0oVJ2R5Ma08pI6g0GJ2YdkwwVx2CJePtjzFur17J2Ga+1+XFf3xE13A6KjUDwDBbPd5rH/X1YxoHNcU8PnpgMAhIkkBtN1XuG/QLkzrqUenWEdqGaJZsNQrqpeygbqGviL6YU3gseZ79mlGLzByOgBtzcZSJt6IqkQ7cFkVRx3LkpWvNhjNMLLUMv9bpfY1yXNfviUyNeR99QxebGDelIYUZMzRwIjIfBObhTb49kibXqQSbIARMazXWDYIaAWi6BhOrUMidWcugQ=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CY5PR12MB6252.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(6049299003)(23010399003)(1800799024)(366016)(376014)(5023799004)(56012099006)(11063799006)(6133799003)(3023799007)(4053099003)(18002099003)(22082099003)(261021135927099003)(261026140227099003)(261021123027099003)(261022075727099003)(261026121527099003)(261028144727099003)(261102123227099003)(261021121427099003)(261009223027099003)(261022105027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?Q2xzU3NzTGEvUnh6bnQxWkJIMEJqTEMrNE1iRUx3dXN3VlBaNWV0ZnllWjh0?=
 =?utf-8?B?N1BXbzdrRmRmNDI3UVlINlJmM1BWcGVrYWc3MEZWL2V6dk1uV2xsaEpUSTB2?=
 =?utf-8?B?M0JlenRJbElCNzN3Ynk0UTF1Qk00d0FsbkJ4dDA1dE95MUJsMVVDK1FIOHAr?=
 =?utf-8?B?S0ZvY2dnc2c3c1kxRlVJdEQ2b0pZakdDZDl5SGMrdjhsS0ZjVHJNajI5MTBk?=
 =?utf-8?B?OHJCWll5VzJ6QWlzMnJYZndBdWt1WU4wdzF5SzkraEtINHV4bXMvdFB5KzQr?=
 =?utf-8?B?TUp3MTlEakRVYUNqR1NJcDdneGJEOURMdVNBTVF3RFlvLzBKQnZPbmE3MmFX?=
 =?utf-8?B?OE44MUZSUEk3NkpsT01pREF2N2JFZ2xsM3hUekNPMDRyVEZQQlUyWTRVNFhX?=
 =?utf-8?B?UHhxaUt0bHlaUzRpZGExa0ZDUHlzVCtsL05MWGJqdjdCbGZKcUNzbDZCckN3?=
 =?utf-8?B?a1RTd3cyY0V1ZzQ4MTRjTjgxY2lnMFhGZUxBMDllVkd5RVdIZlZyQlBzNkRR?=
 =?utf-8?B?dWRGRmZIUzA5Vm1DMnZ4Wk5aNzZaZnVGYnJiZmlJdVdoZDZ1cG9GM21tajU0?=
 =?utf-8?B?c3I0ekdjZzBoaHRxcTVPcktDbGRSTERGWGlGT053Z0RPYlRqMUdNYWJBVmtL?=
 =?utf-8?B?dERnbEV4Zzk2NmE4ZWJMcElqdzlncThzTVdHbUV4dGFYTVNpMnZyRkx2bm9J?=
 =?utf-8?B?a2YycjlKWEd2UVd1aXA1bytGZXBRYk9XVUIwQUhyTG10RCs3Z00xZzVva0FP?=
 =?utf-8?B?ZlhEVkh3VEp4a0RoOVdjbnM3WVhOaWMzMWJyaVVKeExjOGVZOWFpWVJ4WXpK?=
 =?utf-8?B?emxLZXJoeUkvM2JEWW45WEd3ZjhmWms0Z3pGNk1zbjBsd2x5WjBGUi9zZDhN?=
 =?utf-8?B?b0cxRFRETzVIWUh1NVR1cE0vV2ZmaGpKZW9ZSFpnangzZFVvMVRUMHVob1Yy?=
 =?utf-8?B?WkROR2FVNVE5NC92TzNqQkdGdXY1REdXME1hMk1QNlcwVGp2QTdPcU9zK0FX?=
 =?utf-8?B?TmsyakNpaUQweHIybHlTMkYrMW5XeEVUbEhYVlJKS2dSSXJBSkNyWVNSYTNT?=
 =?utf-8?B?ZVIvRDEzd2Q2L0xJNGtDNGpjSHpqbkl5eE9KZzBHZHprNFFXc09XNkkzMUlh?=
 =?utf-8?B?MmJyL20yWlhiamJZbWl5NjBuRG9hTXpwL1NoS05DbEsyNzlGbnVGeEJWTy9s?=
 =?utf-8?B?dEcvSUowL1RZK1Z4anNKNjhjbFJScmsyVzVRNXBIN1U3VVJ2TkhuS0xJRUZi?=
 =?utf-8?B?Z1dDZjdRUnJoa1djTjV5Zk5COWJ5WXZzNW9IZmtySytseCsvT1BzWUg5VVRT?=
 =?utf-8?B?NUNHQ1BqS1hZdVZDdjU2WEk5cGo2dE0vT3RQbksxSmRSeDVOenBVRE9ZTzRU?=
 =?utf-8?B?RXRjQWUxbk1Nd1U2clR0VlN3ZzZmVGxVbmt1Z1hDMmZWN2pBdXhSOXM1SnR5?=
 =?utf-8?B?dUh0WWtQeXhhVVprM3pxNEY2QU00R1AvbkR0MDR6ZUVVV29YN1hjeWxlVlpF?=
 =?utf-8?B?b0RqcStWNitzQW55QzlnUWJCVjBZdWtmd0dZOXF0Y2pJWkRrVEluTWZRaGsx?=
 =?utf-8?B?RklGcFpyY3V2Y0k0NUNFRElLOTFUclRsUVZyd09ZajY2c2hHT1pVRlBQT1l0?=
 =?utf-8?B?ZllXWEptWHlXMTNLbWZVOFhraHBjUnkySlBzV1JKRTljTWtWWFA4b1lUZWtM?=
 =?utf-8?B?cEdEekVvM3ZncDdEVmg4Y2VSM0pzR3krb1ptQlBYM2VpdGRZajcrMUJsaStY?=
 =?utf-8?B?NHRuTnNQS2F5ZmhDYzJMbm9ja3ZxWnZtVnRjRkpxZklZNG42MFRRWGtzZEVw?=
 =?utf-8?B?Rjg2RmxiZlRlNG15WnBkNFNwSS9tTW1pUmxIVGxScXpFN004dVFuc0NOeG5P?=
 =?utf-8?B?TVBRYUZjUklndzBqMjR2Z2djZldKckFJYUljY0UvcGV4VmQzeEQ1S3QvMmNS?=
 =?utf-8?B?L3BNNTlML1NLZlFwd084SFRDb1dxUXNtdGNKMk01TUZRaUx2dEZlWjdHSEgw?=
 =?utf-8?B?T3hKN2kyN1B6eUZQMUt5NkowaWl2cGlzWWtFU21QMEdrR0dGOHZNVVZ1a3Vu?=
 =?utf-8?B?eVpXL2ZML0hmeHEyVWJMNGtEcEFPWGN5cjhwcGhjeU4zVXVSQWI0SU1jKzVN?=
 =?utf-8?B?dSt6RE1jMWZUYlp0dXN0SnJkUldLMURMRHRVRXVOSTdWaE84SVBOWERhSmtp?=
 =?utf-8?B?WjdnNG5TS0x3V25HamY5cy9vY1JsOU5IUE1NanMvbzZiVC9mUm43dGFncEFY?=
 =?utf-8?B?UWNLRXJ3ZmJnQlN1c05EZkZwRVV0VDl5bVZqdjhsMS9PUThRV05Hb0Nmc09V?=
 =?utf-8?B?WDhyc25hbTBwcjUrZVhndU1Td2RhQzFZUHZFNURQdnpHdDBPdUU2dz09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ec59c7bd-1b32-4c0b-dfe0-08df5d21bf6a
X-MS-Exchange-CrossTenant-AuthSource: CY5PR12MB6252.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 16:12:44.0803
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Cz/rI+cYBkjqsvgHtLJ5XZhVhEOotfwCcpDDKMYToyTn5KVab9tI8zEJdAf17sctZXBGZohY1KRqO7sv+z43rw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY3PR12MB9556

--------------Rure0zTx8iqgkoqn9Hf0CGyW
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



On 12/18/26 18:49, Gaël Duval wrote:
> Hello,
>
> On an ASUS ProArt PX13 (HN7306EA, BIOS HN7306EA.307), with an AMD Strix
> Halo processor and an ACP 1022:15e2 (rev 70) running the soundwire-amd
> driver, the internal speakers are silent after most cold boots. The
> kernel is Debian 7.3.4+deb13-amd64.
>
> One of the two TAS2783 amplifiers on link 1 fails its firmware download.
> It is always the amplifier at sdw:0:1:0102:0000:01:b.
>
> Failing boot (monotonic timestamps):
>
> [5.660015] snd_pci_ps 0000:c4:00.5: enabling device (0000 -> 0002)
> [7.664023] amdgpu 0000:c4:00.0: Runtime PM not available
> [7.664338] amd_sdw_manager.1: SDW1 cmd status retry failed
> [7.664481] amd_sdw_manager.1: command timeout for Slave 1
> [7.664726] 01:b: FW download failed: -110
> [7.664848] 01:b: fw with no files
> [7.664967] amd_sdw_manager.1: SDW1 manager is in bad state
> [9.688037] 01:b: error playback without fw download
>
> (Prefixes shortened to fit the mail: "amd_sdw_manager.1" stands for
> "amd_sdw_manager amd_sdw_manager.1", "01:b" for "slave-tas2783
> sdw:0:1:0102:0000:01:b". Full dmesg available on request.)
>
> The core also logs "trf on Slave 1 failed:-110" during the firmware
> write: write addr 8088 count 32632, or in some boots addr 8108 count
> 6904.
>
> Observations:
>
> - The timeout lands within 0.3 ms after amdgpu logs "Runtime PM not
>   available", the end of amdgpu_device_init(). This held on every
>   failing boot we recorded.
> - amd_manager.c polls the command status with readl_poll_timeout(),
>   using ACP_DELAY_US (10 µs) and AMD_SDW_TIMEOUT (1000 µs). Any stall
>   longer than 1 ms at the end of the amdgpu probe exceeds this
>   budget while the amplifier firmware download is still in flight on
>   link 1.
> - Frequency: 11 failures out of 13 cold boots.
> - Workaround: softdep snd_pci_ps pre: amdgpu makes the ACP probe
>   start about 20 ms after amdgpu has finished. With it, we saw 0
>   failures in 6 cold boots, and both amplifiers loaded their firmware
>   every time.
> - Rebinding the amplifiers and the ACP after boot also recovers the
>   sound.
> - We found no related fix in the history of
>   drivers/soundwire/amd_manager.c, sound/soc/codecs/tas2783-sdw.c or
>   sound/soc/amd/ps/pci-ps.c up to v7.3.
> - This is different from bugzilla 221798, which reports silent
>   speakers after s2idle on the same laptop.
>
> Would a longer command-status timeout, or a retry of the transfer after
> a timeout, be acceptable? For example, a retry in the TAS2783 firmware
> download path. We can test patches on this machine and provide full
> dmesg output.
++

Could you please file a Bugzilla report with the complete dmesg logs
and ACPI dump? Please use the attached debug configuration to capture
the logs.
Increasing the command-status timeout is not an acceptable solution.
We need the complete failure logs to investigate the root cause before
suggesting any changes.


>
> Thanks,
> Gaël Duval
>

--------------Rure0zTx8iqgkoqn9Hf0CGyW
Content-Type: text/plain; charset=UTF-8; name="soundwire.conf"
Content-Disposition: attachment; filename="soundwire.conf"
Content-Transfer-Encoding: base64

b3B0aW9ucyBzbmRfc29jX3J0NzExX3NkY2EgZHluZGJnPStwCm9wdGlvbnMgc25kX3NvY19ydDcx
Ml9zZGNhIGR5bmRiZz0rcApvcHRpb25zIHNuZF9zb2NfcnQ3MjFfc2RjYSBkeW5kYmc9K3AKb3B0
aW9ucyBzbmRfc29jX3J0NzIyX3NkY2EgZHluZGJnPStwCm9wdGlvbnMgc25kX3NvY19ydDEzMTZf
c2R3IGR5bmRiZz0rcApvcHRpb25zIHNvdW5kd2lyZV9nZW5lcmljX2FsbG9jYXRpb24gZHluZGJn
PStwCm9wdGlvbnMgc291bmR3aXJlX2J1cyBkeW5kYmc9K3AKb3B0aW9ucyByZWdtYXBfc2R3X21i
cSBkeW5kYmc9K3AKb3B0aW9ucyByZWdtYXBfc2R3IGR5bmRiZz0rcApvcHRpb25zIHNuZF9zb2Nf
cnQ3MTVfc2RjYSBkeW5kYmc9K3AKb3B0aW9ucyBzbmRfc29jX2NvcmUgZHluZGJnPStwCm9wdGlv
bnMgc25kX3NvY19zZHdfdXRpbHMgZHluZGJnPStwCm9wdGlvbnMgc25kX3BjbSBkeW5kYmc9K3AK
b3B0aW9ucyBzbmRfcGNpX3BzIGR5bmRiZz0rcApvcHRpb25zIHNuZF9wc19zZHdfZG1hIGR5bmRi
Zz0rcApvcHRpb25zIHNvdW5kd2lyZV9hbWQgZHluZGJnPStwCm9wdGlvbnMgc25kX2FjcF9zZHdf
c29mX21hY2ggZHluZGJnPStwCm9wdGlvbnMgc25kX2FjcF9zZHdfbGVnYWN5X21hY2ggZHluZGJn
PStwCm9wdGlvbnMgc25kX2FjcF9zZHdfbWFjaCBkeW5kYmc9K3AKb3B0aW9ucyBzbmRfc29mX3Bj
aSBkeW5kYmc9K3AKb3B0aW9ucyBzbmRfc29mIGR5bmRiZz0rcApvcHRpb25zIHNuZF9zb2ZfdXRp
bHMgZHluZGJnPStwCm9wdGlvbnMgc25kX3NvY19zZHdfdXRpbHMgZHluZGJnPStwCm9wdGlvbnMg
c25kX2FjcF9jb25maWcgZHluZGJnPStwCm9wdGlvbnMgc25kX3NvY19zZGNhIGR5bmRiZz0rcApv
cHRpb25zIHNuZF9zb2Nfc2RjYV9jbGFzcyBkeW5kYmc9K3AKb3B0aW9ucyBzbmRfc29jX3NkY2Ff
Y2xhc3NfZnVuY3Rpb24gZHluZGJnPStwCm9wdGlvbnMgc25kX3NvY19jczM1bDQ1IGR5bmRiZz0r
cApvcHRpb25zIHNuZF9zb2NfY3MzNWw1Nl9zZHcgZHluZGJnPStwCm9wdGlvbnMgc25kX3NvY19j
czM1bDU2IGR5bmRiZz0rcApvcHRpb25zIHNuZF9zb2NfY3MzNWw1Nl9zaGFyZWQgZHluZGJnPStw
Cm9wdGlvbnMgc25kX3NvY193bV9hZHNwIGR5bmRiZz0rcApvcHRpb25zIHNuZF9zb2NfY3NfYW1w
X2xpYiBkeW5kYmc9K3AKb3B0aW9ucyBzbmRfc29jX3RhczI3ODNfc2R3IGR5bmRiZz0rcAo=

--------------Rure0zTx8iqgkoqn9Hf0CGyW--
