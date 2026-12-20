Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797785312;
	b=Yimdyh04sEMmejQ2L/dGGuOh2w0ScsUQ/eUTi9ibUftK741BPoHybvAXRRS+8rgjAm73
	 Tyk3Clg2XT/AM1KwbdTmM8y7KqQyAi0wEjAyetKcrVob9OiuoVKQMpa04rI1ZGOAdgV3u
	 OuYSGoXcoqvnS6cevoINUTorYpGb/bf93ti920fgrWFSWARK3cCu33D6T7VqW6Nxy94Vr
	 Wgg7mrS2ivP9D59QhopPWMmeKtmaZbY/F9uqOo4QBbUd1AqaKd5qjUsLH1+NkUZnraiiN
	 rkU+WyYElAD8yoemdnR+su1DfCJu0CSZeXlxEAZXDHU3SluNNFJC/TcFaXM7fQXXqvw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797785312;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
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
	bh=FvkHLi6CZ5/B9LDjyv4ckG+t3qchyiNZkHpIUP3soD4=;
	b=gRSFpfNSlVWSLl5h3W2D137+idXIHGq0YG327n0gWHwCkznyBixjsQ/S3v4bAcrLwSOO
	 MmUye8wVdC9LhLw9D2h6TvbGD68md0YOut1MLETU6Fz55ku6dIw34mDdfCAi/X3ipb96T
	 6zpa2Zt0zpnHj4j5rQk8Vk42G2YI8u5+pwJyi6dFGwbFEOUQfgOkEDSEYHNTWaKbuK7nR
	 xXq5m/61QR+yzIWKaxPOLN+07TiDFY1W0Vzv8jR+k/ei4LgxU3GsadoJuDgrVBQojaqyl
	 DZwfOHOQUPjLZMwfhwhPkO77SNDb/MeB6t/cdOtjyqLpePq0s3f2XspOxaS2KLw4oYA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=aLvbCZWo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.41
Received: from SJ2PR03CU001.outbound.protection.outlook.com (mail-westusazon11012041.outbound.protection.outlook.com [52.101.43.41])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87A79606A31A
	for <linux-sound@vger.kernel.org>; Sun, 20 Dec 2026 16:48:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87A79606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=aLvbCZWo
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Y3iI0fcYxNeT7/t3gKbSRGh7m8eSe4yK2kQOuYxwIlzIWFlJHTs9rsfrjb7Rz+8OCS1CqGJh3hS6toOBHJSStRxgif5KV4EjFajb5BBk3cKSkjzlrqMu05GSgxq0U1ZTrNNrLca8lm9ypuXG4oKj5KozP2jrqEoqIbI+Yvg/rRDZT1IudzfXq5woYSPGNc2t0JDcByOAh9AeLfw8vXaA90eULVM29HVJTryLXrVaWkIU/uSad4fS8bZyoSTs5XoABNC6jS2i0nVEh5zDQw7F4pHFND8JL9vw0pu+vFGBmAvNc8UPk6hlzUpZKSUgEfsp34ZUjmpqhCBub73N5yn2/w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=FvkHLi6CZ5/B9LDjyv4ckG+t3qchyiNZkHpIUP3soD4=;
 b=n4zXDf/O3pwbvR7wXxZywhC90I/Rbcy6V+NFaPi3xjLxR1wUfCcTF8DpIkHepvtpJsAmSyIFQf+cP+KcGIiocirfug1SSTETxwRNcixrTRa7NOl13Bykm3fNptYNm/JBTQ5H8Mro/BfZfV7YCxtz3wYhhbaBNXkjcgWAkoRHpT3eVfoVkF82A6oiFZ070nSNLbdLKsiCOkhcT/a+jXfleYCaNLvgdDMqnp4S2Oxpde7zcyusbre4CwPjAkygGvopxs62W8DKEqqK52dLI9u4sR4tZF6Bam9gh7o+7+LfdP4ufhBHbHcPuxa6f46z+i+jfMCZ4vYghncuZeQQch5eqA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=FvkHLi6CZ5/B9LDjyv4ckG+t3qchyiNZkHpIUP3soD4=;
 b=aLvbCZWoYpduKCr8+y8/3hfDP3naPASv62jVPdnNuTUONBrDs7C3bbIVZlTCVEoIv93WM4+Euq/FZFKJhXulltb84bP8QVJRcPyYt6xNqhahFup61lPwl/twG2/OzYwxL9JJ02TR496lkLH1JmK+X78gdQUohDL1X0AggF+0tmw=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from CY5PR12MB6252.namprd12.prod.outlook.com (2603:10b6:930:20::17)
 by DM4PR12MB7623.namprd12.prod.outlook.com (2603:10b6:8:108::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.11; Sun, 20 Dec
 2026 16:48:28 +0000
Received: from CY5PR12MB6252.namprd12.prod.outlook.com
 ([fe80::ab00:d77:6014:64a2]) by CY5PR12MB6252.namprd12.prod.outlook.com
 ([fe80::ab00:d77:6014:64a2%5]) with mapi id 15.21.0731.011; Sun, 20 Dec 2026
 16:48:28 +0000
Message-ID: <0a14a6b2-a2f1-4f11-8f11-f868e482b3ad@amd.com>
Date: Sun, 20 Dec 2026 22:16:51 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v10 12/23] soundwire: amd: fix work drain ordering in
 remove path
To: sashiko-reviews@lists.linux.dev
Cc: linux-sound@vger.kernel.org, Vinod Koul <vkoul@kernel.org>,
 Bard Liao <yung-chuan.liao@linux.intel.com>,
 Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
 Mario Limonciello <Mario.Limonciello@amd.com>,
 "Dommati, Sunil-kumar" <Sunil-kumar.Dommati@amd.com>,
 "Prasad, Prasad" <venkataprasad.potturu@amd.com>,
 "N, Poojitha" <Poojitha.N@amd.com>,
 Syed Saba Kareem <syed.sabakareem@amd.com>,
 "Harsora, Deep" <Deep.Harsora@Dell.com>
References: <20261217110108.3531886-1-Vijendar.Mukunda@amd.com>
 <20261217110108.3531886-13-Vijendar.Mukunda@amd.com>
 <sashiko-outbox-275121@kernel.org>
Content-Language: en-US
From: "Mukunda,Vijendar" <vijendar.mukunda@amd.com>
In-Reply-To: <sashiko-outbox-275121@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MA5P287CA0041.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:175::15) To CY5PR12MB6252.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CY5PR12MB6252:EE_|DM4PR12MB7623:EE_
X-MS-Office365-Filtering-Correlation-Id: 67da02c9-eb84-4f3d-f7f0-08df5eb9129a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|56012099006|5023799004|4143699003|11063799006|6133799003|3023799007|18002099003|22082099003|261021123027099003|261102123227099003|261026121527099003|261026140227099003|261028144727099003|261022075727099003|261022105027099003|261009223027099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	B+f4wavCB1zZU+Up2TZTpPOzdAgzawWEcom+GkTLhZ0xTzllWPWN2+nxLKUNK1/vFpcihrTx63Of3mSvhtuW6AczPRuzU8HnuH39G9hONgvj4PbLdinrhW/Jv7oRmUx+dMPa0kS4k7luZtuosWDBy5ZkKDeNT6GtKUA2aH/csIKW9Ow+WViQk1G+/1xhBZnoXW3UWsTrbl7nXLXmQOfGsnhWpBooEvLEgSFzKicKqmXxHtC3w8KjcYUWAFZivytrBOvbHGTCjf0LHq4eKKkvzcr400F7NKixrpXao4/StM+BVHxLTVBGZB4FFZzIgvlOWG4658NKha3aG/oF8lZOgHgZHKCyRS/LcQG7m6BFdG4Wc0Nf9lpO89axQtAew8LnkxaAYzziejX00AmJIVtzpuuwjdQ9yI7NOCFL1e6/gUDD+dKNsC4ecouEIKjQ+hZ/noKhYB1YtcSHkwAObU/q0n1VYYb9z/DelNeGizH++uLz5UKWM88zDrdKrvezVFkOxAhS3dvyC5YgjxrC+GX7opeVYbm3ZEhzSdzJCo0Wyp1FI6QvzqnxUtAqxrk5UwwjsF9jne1c4zmQ7H7ZHpRReNGUrxwQXn9aRBwu2d1zd5M=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CY5PR12MB6252.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(56012099006)(5023799004)(4143699003)(11063799006)(6133799003)(3023799007)(18002099003)(22082099003)(261021123027099003)(261102123227099003)(261026121527099003)(261026140227099003)(261028144727099003)(261022075727099003)(261022105027099003)(261009223027099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?T2JDN2NZb0xWNjNvMU5VZ1QrZkVjeWxodXk3L045VEZpRGp4dm9ocVczUFR4?=
 =?utf-8?B?dWtJMVNLR0hLWmp3bEQ2WFhBN0l0Z2NHSHJlSW5VdnpRaHBLbENhL3BmQWd3?=
 =?utf-8?B?WTlBTlpUWTFINDhhME0zcW9RUVd6UTJ5MVZBd0pyMy9WeVVFUmZGSDlFdE1Y?=
 =?utf-8?B?ZXpWY0w5eDFjZTBKT0R1TmU2YmVINjFRb0hVWjVMeGNaY1lmMHRZVUZ1MTBX?=
 =?utf-8?B?RTdUNWtoRVVNQUp1dk8ySzVndmtTcTJoeXJJdTQwZEU2cUpZOWJURkQ0QllH?=
 =?utf-8?B?TGsrdjEzUVdZengzYjZhK2dtTno5Rmo3c00zS1lEOFhBUUhjMmdLajhvWWdK?=
 =?utf-8?B?VnVFSkVDOFhZWDJBbWZCNDNKN1FMb3R3Znl3OGFjRlQ2QXJLSkZua0NQVWIy?=
 =?utf-8?B?VjJFU1F6RWV6SVY4Ui9QeVc2NTZlaWFoaTBCL0UralFNcnp0RWUvTXYzT2R4?=
 =?utf-8?B?Zk93dncxSTBENGF0U2xxUnNMeG1NVFVnMUprSTVvUVkxUGtQenZqbXVDaHBM?=
 =?utf-8?B?RTVXSUoxN1hlOHhOM2RLb1oxcmZCVVpCSDk4NUhtQUVpc0wwRmU4cmNXK3RE?=
 =?utf-8?B?dUpLNHNLa2dneFpndTA5VnRzRUpSVVkrbGFNeTNTa3JXWWVBVFAzeDRVQVdG?=
 =?utf-8?B?VXRnTTNIT2VWWjJmRjJNWWgvajdSVXF6TzJwU2lkSU1YQm5wN20yUWt4Y1l3?=
 =?utf-8?B?ZE9JeVJieVgrUFI5WmpFNWhMb3ZWN3ZXWjE0VFB5Zi9QSHZMZHRzZXVVUEtv?=
 =?utf-8?B?dVlaRmNRUExEZnFyWEJLT3UxN1NYa3lPUVBwU2VUQ0Z5cFExY29sWnB3U2E4?=
 =?utf-8?B?Y2xkNXJ5QjNBVW8yWW1sQjYxOWZIY09NRlJhenhIMGt5WnNsVFptOGk3Y2xN?=
 =?utf-8?B?SHBGRGRzSVQ0WUl6OHB4RTBCamFheWU4YXV5MWlVaXpoTi94ZU1UY3BpU3dV?=
 =?utf-8?B?ZXM4T2tXRGJPR0VjZWFxMFdVVHJHaElNc3NhaXJHRUc4NW5CQW55RkZSMjF6?=
 =?utf-8?B?eXdoN2lUaTk1cXAzeG8vbmFYeEwvSWRrMFdrZDdjdUJTTWJXRGgySHJ1M1do?=
 =?utf-8?B?NFRza0dxV2MzZnQyRlJOVkNGdlZ1Nk16SFhhSlNxVzJSczQremdvbEZ3QnBv?=
 =?utf-8?B?YzYwSHZnckVsYmhCUmhVa1BOV0RCVFp6ZGFabnMyMU5Bd3p3ZFZUVDB5MWxx?=
 =?utf-8?B?Q2F4ZkZFdm9FcWxmZVRJRzBjL3pnZ0R4bXY1RzBEekN1T2hGUVNJZWttcEt0?=
 =?utf-8?B?SHVQTVBWN0toc2xyTUlNV21KeFRHUFBGV2dOR0dlamN4c1lxUW9SMWFVaVk3?=
 =?utf-8?B?VGluWnRaZHI2QkhNOTM1WThMRlFqUDA0MUZJcVZ0N3BiSDhIM0F5SjFjT3Y2?=
 =?utf-8?B?Kzkza1hoMGFXdTlENjdhdmdjOFFTS3U1T0EreHRKNy9haDIzQkxCSVpyOE0x?=
 =?utf-8?B?Qy8wR1BWeEdWYkRORSs5K1NRZUxBL25id3lHamxQRmhud3QyWWVtUjQ3QVZ0?=
 =?utf-8?B?SzQ3dW5HaE84ZTJ0dVhibDJLU3I5RlNnRFM4ZEJDVkJ2dFN3dVNWVExLNmtP?=
 =?utf-8?B?bW85MUZVMGVuVEYySmVxWTR4VDBJWnJoanBiRWUwSVU3Y045Y29hK1AwNzAx?=
 =?utf-8?B?RTBmbWtJNVhHaHNUaFZDTzhqRG5qRUhMMFVzaldKMHNqa0h3bk83cGZQQ1Np?=
 =?utf-8?B?TmdqSy9hditlQ2Q5a0l4Mkl4eUxIYVp6SDRtR0RkUm9jSmJIenl5WGdiZnMv?=
 =?utf-8?B?UXJwdEVJeW4xT0pzTUFwc3RMc2NMTzgzcjhWTUNzZHJ1T2xuSC9XRklONjVr?=
 =?utf-8?B?bnJDajRUWG5YZGdpcnEyOWx1VGVrUEQ5SGVYaXhzK1FsT2FiUE0zbi8rUDVp?=
 =?utf-8?B?d1dYeHBoRSsxSEpTTnJSOGR2M3Y2bEFQSm1Ld1dtUVJtejM0ajgrb05ZeXJV?=
 =?utf-8?B?cUlvK0hoYTMxOWRta3hUdVNWU056TzlVTE5jcVVqVkhWa3A3RzhveUZycURY?=
 =?utf-8?B?MTl3MnVodWFXaGRlNTJyTmVhcWZJWnYxUjlvZHd6R1Vvb04xb3hQL2RyZTFj?=
 =?utf-8?B?SW9ZYi96c1RYODBZdHRZYkVUQm1tUDA2VHFPOGc0VVNhS004VUJsUjk1RXlU?=
 =?utf-8?B?RWhFSjBrL1YxWW5zY3haSnBrRmxabVlQTktBc2NKUjhoM0x0WFFieUJtdG5V?=
 =?utf-8?B?eU5RTjZJQlRCMllBaEdTczUxY3BRMTYyVC9pOUVGUW1oVUFBWlpLTVNDbE56?=
 =?utf-8?B?amVFOXFSc2NQY0NRQ1RnM3hOTFNldFcrdEpkZnFNeDYrOWt3RS81RE8yTTEw?=
 =?utf-8?B?STMrbWp2SmVuZGdSMFZITkJrU1FUNDFUTzRGMnhOLzJzSGQ1SmsxZz09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 67da02c9-eb84-4f3d-f7f0-08df5eb9129a
X-MS-Exchange-CrossTenant-AuthSource: CY5PR12MB6252.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 20 Dec 2026 16:48:28.5761
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 1YjaiNUZvlAsF8i/S7kjARe0l+C0sZ0L8K2z7yym6LbhkJ/MZ4wQgbelljtAnzhKSUHDnSZ4Cu3MOD3oHey3gA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR12MB7623



On 12/17/26 16:49, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [Medium] soundwire: amd: in-flight parent IRQ UAF race in
>    amd_sdw_manager_remove()
> - [Medium] soundwire: amd: posted MMIO mask writes and missing IRQ sync
>    in remove
> - [Low] soundwire: amd: Fixes tag omits introducing commit 65f93e4096a0
> --
>
> commit b4948288c50d669c70e30d381a10340500c28006
> Author: Vijendar Mukunda <Vijendar.Mukunda@amd.com>
>
>> soundwire: amd: fix work drain ordering in remove path
>>
>> amd_sdw_manager_remove() cancelled amd_sdw_work but not
>> amd_sdw_irq_thread. Since amd_sdw_irq_thread() calls
>> schedule_work(&amd_sdw_work), an in-flight irq_thread item can
>> re-queue amd_sdw_work after its cancel returns, defeating the
>> cancellation.
>>
>> Fix by calling amd_disable_sdw_interrupts() first to quiesce the
>> hardware IRQ source, then cancel_work_sync() for amd_sdw_irq_thread,
>> then cancel_work_sync() for amd_sdw_work. The existing
>> cancel_work_sync(amd_sdw_work) is also moved to after
>> amd_disable_sdw_interrupts() so that any work item queued between the
>> old cancel position and the interrupt disable cannot escape draining.
>>
>> synchronize_irq() is deliberately not used before the
>> cancel_work_sync() calls. Once SoundWire interrupts are masked, no new
>> IRQ deliveries can occur. An IRQ handler already in flight may still
>> queue amd_sdw_irq_thread, so cancel_work_sync() is used to drain both
>> amd_sdw_irq_thread and any amd_sdw_work items it may have scheduled.
>> This fully quiesces the driver workqueues, making synchronize_irq()
>> unnecessary.
>>
>> Fixes: f93b697ed98e ("soundwire: amd: cancel pending slave status handling workqueue during remove sequence")
>> Reported-by: Lee Jones <lee@kernel.org>
>> Closes: https://sashiko.dev/#/bug/linux-9890e8dc-4b7d-44d3-bfb0-171dc421e28c
>> Tested-by: Deep Harsora <deep.harsora@dell.com>
>> Signed-off-by: Vijendar Mukunda <Vijendar.Mukunda@amd.com>
> [Severity: Low]
> Commit f93b697ed98e ("soundwire: amd: cancel pending slave status handling
> workqueue during remove sequence") was only a partial fix; both
> amd_sdw_irq_thread and amd_sdw_work were originally introduced without
> remove-path cancellation in 65f93e4096a0 ("soundwire: amd: add SoundWire
> manager interrupt handling").
>
> Citing only f93b697ed98e prevents older stable branches that lack that commit
> from picking up this fix automatically.  Should this also include:
>
>    Fixes: 65f93e4096a0 ("soundwire: amd: add SoundWire manager interrupt handling")
Acknowledged.

65f93e4096a0 is the original commit that introduced both work items
without remove-path cancellation; adding it as a second Fixes tag
would help stable maintainers backport to branches that lack
f93b697ed98e. This will be included if the series requires a respin
for any other reason; otherwise it will be addressed in a follow-on
patch.
>
>> diff --git a/drivers/soundwire/amd_manager.c b/drivers/soundwire/amd_manager.c
>> index 60980d616b094..b3ac32cfdaa17 100644
>> --- a/drivers/soundwire/amd_manager.c
>> +++ b/drivers/soundwire/amd_manager.c
>> @@ -1266,8 +1266,9 @@ static void amd_sdw_manager_remove(struct platform_device *pdev)
>>   	int ret;
>>   
>>   	pm_runtime_disable(&pdev->dev);
>> -	cancel_work_sync(&amd_manager->amd_sdw_work);
>>   	amd_disable_sdw_interrupts(amd_manager);
> [Severity: Medium]
> Can posted MMIO writes in amd_disable_sdw_interrupts() still allow a
> SoundWire interrupt to fire after this call returns?
Marked as False Positive.

ACP IP uses level-triggered, line-based interrupts. The SoundWire
status bits ACP_SDW0_STAT and ACP_SDW1_STAT are set exclusively by
the SoundWire hardware block; no other ACP IP can trigger them.
CPU MMIO writes complete at CPU/memory-bus speeds and are observed
by the hardware before any subsequent work-queue processing begins.

Once the ACP_EXTERNAL_INTR_CNTL write reaches hardware, the
SoundWire contribution to the ACP IRQ line de-asserts permanently.
No new SoundWire IRQ can be delivered to the CPU after that point.
The posted-write window described by this comment cannot be
reproduced in practice on this hardware.

amd_disable_sdw_interrupts() also issues WRITE_ONCE(interrupt_
enabled, false) as its very first operation, before any MMIO write.
Even hypothetically, amd_sdw_irq_thread() checks READ_ONCE(
interrupt_enabled) at entry and returns immediately if false,
without touching any other amd_manager field.


>
> amd_disable_sdw_interrupts() updates ACP_EXTERNAL_INTR_CNTL(instance) via
> amd_updatel() and writes zeros to ACP_SW_STATE_CHANGE_STATUS_MASK_0TO7,
> ACP_SW_STATE_CHANGE_STATUS_MASK_8TO11, and ACP_SW_ERROR_INTR_MASK with no
> trailing readl() to flush the posted PCIe writes to hardware.
>
> During a direct sysfs unbind of amd_sdw_manager (permitted because
> amd_sdw_driver does not set suppress_bind_attrs), the parent PCI IRQ handler
> remains active and can receive a late interrupt before the mask writes reach
> the ACP hardware, scheduling amd_sdw_irq_thread after cancel_work_sync()
> returns and causing a use-after-free once device_unbind_cleanup() frees
> amd_manager.
>
> Adding a trailing readl() in amd_disable_sdw_interrupts() would ensure the
> interrupt mask writes reach hardware before work draining begins.
>
>> +	cancel_work_sync(&amd_manager->amd_sdw_irq_thread);
>> +	cancel_work_sync(&amd_manager->amd_sdw_work);
> [Severity: Medium]
> Can an in-flight parent PCI IRQ handler still queue amd_sdw_irq_thread after
> cancel_work_sync() returns, causing a use-after-free on amd_manager?
Marked as False Positive.

In the production remove path, snd_acp63_remove() calls
devm_free_irq() before amd_sdw_exit(). devm_free_irq() invokes
synchronize_irq() internally, waiting for every in-flight
acp63_irq_handler() to complete before returning. By the time
amd_sdw_manager_remove() is reached via amd_sdw_exit(), no handler
is executing and no new one can be delivered. The race above cannot
occur on a normal driver unbind or module removal.

Companion ASoC patches landed in the ASoC tree add an explicit NULL
check for adata->sdw in acp63_irq_handler() before any
dev_get_drvdata() call on the SoundWire manager, providing an
additional safeguard for the sdw structure reference.

ACP IP uses level-triggered, line-based interrupts. Once
amd_disable_sdw_interrupts() clears ACP_EXTERNAL_INTR_CNTL, the
ACP hardware will not deliver any further SoundWire interrupt to
the CPU. No new acp63_irq_handler invocation for SoundWire can be
triggered after this point. The race therefore requires an IRQ that
was already in flight at the exact instant amd_disable_sdw_
interrupts() runs.

acp63_irq_handler() is registered as the primary hard-IRQ handler
via devm_request_threaded_irq(). It runs atomically on its CPU core
in a non-PREEMPT_RT kernel; the path from dev_get_drvdata() to
schedule_work() is a handful of instructions. It is not feasible
for CPU0 to complete cancel_work_sync() plus the full devres cleanup
within that window.

amd_disable_sdw_interrupts() issues WRITE_ONCE(interrupt_enabled,
false) before any MMIO write. Any work dispatched by an in-flight
handler sees interrupt_enabled=false at entry and returns immediately
without touching any other amd_manager field.

The theoretical PM circular dependency between cancel_work_sync()
and pm_runtime_get_sync() in amd_sdw_update_slave_status_work() is
addressed by the companion bus patch:

   [PATCH v4] soundwire: bus: use pm_runtime_get_if_active() in
   sdw_handle_slave_alerts()
   https://lore.kernel.org/linux-sound/20261217104236.3493427-1-\
   Vijendar.Mukunda@amd.com/

Using synchronize_irq() at the child platform-driver level for the
parent PCI IRQ is the wrong abstraction for this parent-child
architecture. The production teardown path already provides the
synchronize_irq() guarantee through devm_free_irq() in the parent
driver before amd_sdw_manager_remove() is ever called.
>
> CPU0                              CPU1
>                                    acp63_irq_handler()
>                                      amd_manager = dev_get_drvdata(...)
> amd_sdw_manager_remove()
>    amd_disable_sdw_interrupts()
>    cancel_work_sync(&amd_sdw_irq_thread)
>    cancel_work_sync(&amd_sdw_work)
>                                      schedule_work(&amd_sdw_irq_thread)
>    sdw_bus_master_delete()
> device_unbind_cleanup()
>    devres_release_all()
>    dev_set_drvdata(dev, NULL)
>                                    kworker: amd_sdw_irq_thread()
>                                      dereferences amd_manager
>                                        <-- use-after-free
>
> cancel_work_sync() only drains work already queued or running and leaves the
> work item enabled on return; it does not wait for an in-flight parent IRQ
> handler (such as acp63_irq_handler() in sound/soc/amd/ps/pci-ps.c or
> acp_irq_handler() in sound/soc/sof/amd/acp.c) that has already fetched
> amd_manager via dev_get_drvdata().
>
> Because amd_sdw_driver does not set suppress_bind_attrs, direct sysfs unbind
> can invoke amd_sdw_manager_remove() while the parent PCI IRQ handler is still
> registered, and device_unbind_cleanup() frees devm-allocated amd_manager in
> devres_release_all() before clearing drvdata.
>
> For the same reason, the commit message's statement that cancel_work_sync()
> drains an in-flight IRQ handler and makes synchronize_irq() unnecessary is
> inaccurate.  Using disable_work_sync() or synchronizing with the parent IRQ
> (or setting suppress_bind_attrs if independent unbind is not supported) would
> close this race.
>

