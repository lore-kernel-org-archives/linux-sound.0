Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.23
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796295200;
	b=PG6gonBCIJkRcJz9D+1FPpMcw9mH001dDkhzDL29SE39LNMiMg2OKtmTJawEwIea0rCS
	 x5/qb3Oib7cI9AsNQ+jJ1PzeVWMfaPm510MK1FOvtLRc0qUreTozo+q887DRRVifUTFb8
	 Oi5dwhXptOLOmVNxD1Uwyp0PaRLTVW3s9z0asrUWe8hdHdEuk8YAXcjcbsmaf3in/rN1r
	 DRh79wEmfe9+nJVKSOEQOPzdmV0F7sas+nvM2JEamJV329rfyrWMVN4ij2f4h3vKhMFR3
	 JcvaO8KyKWbSNlwPn0+71JHnI8TlLp6MRb7ZeLiCvTUOPdmfaQW5B7DBHWsAtGv6Dow==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796295200;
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
	bh=jRDw2+6ho680980QIzcLmZ/BzOHml7K1brAzt63tDsI=;
	b=kK6dsalF7DIkBoAxNj97nVf7DDQP/Zg0XyOnPNrMbkT4w0PgJruMCLsTyNxnMXR81RH8
	 CfWiW7d+vgCJl5AMpXtvxN267HnvISpU0uOkVkYLWVdCGsasLjdYZL0eOpx7BnbLB9lRH
	 AyV/nDUltgQuR0Mf1CDQzOUHm/eZz0rNo9XaQS6dEb5dP0M6ZClbxatPMyILmTASqbnRJ
	 V4+cXiIVHaWBgVUF57Mffb6/FIk8dGFiriVncsR1qDvJIiodr0wNAau/Lj5XsqFB8gCEA
	 sErflFOoTFUXLfrTF9gcodXfIP1yDgQC6eLfVfdgGer6QjmkVnk1ItiAMu2S1E0CAAQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=mQIPWCbY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.23
Received: from BN8PR05CU002.outbound.protection.outlook.com (mail-eastus2azon11011023.outbound.protection.outlook.com [52.101.57.23])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB2A8606A32D;
	Thu,  3 Dec 2026 10:53:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB2A8606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=mQIPWCbY
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=EQiVqCBqLMSrUEMF5gtW7Yn1tej/xr8JS3yGH7jf3HgxGvBkmzG5KG7Yi84XMIAZ6WuIzzBu+GzMxEtsXhBa6dtQMlYjtNAvDA7lBesgcNNt72a/PME7WioxwUpB1eVUiWOuo2u0kjbhlZEV22pJl7QWBgV2N1PwEX2KAtMs0NH/Twh2H0ULSQBIkwCHVEkbmfpeCM3q+oHyusr+EO9kF4btwLdqMOtRZdKyIgVs91cckObhx3h87vjm64DYVEEzLNhVzFqOQWFnIdznKcI7zHSMEqacSrxvwVWM2UAOX3vdceyWQy+b5oAkPMRALXm5e2JBpALwBvumP3EjJjWIAg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=jRDw2+6ho680980QIzcLmZ/BzOHml7K1brAzt63tDsI=;
 b=wa9x0k9oMr9y1m4n2wZpMqQVIGFGtovEHoz3dn0nGLASkncf8L57e9mqufv8VtQTX549whudOUOvc8dgryy3PkM0od+JjhD6oQbIiYSi3zuSGAC8VwhZZzpbD2jl3pZl1ndhjgO/3uloZ9yl/AtQqDVco0lAsjm73SsYTafN6p85kYl06eOtFNXaZh37qOQXgSbRgYIXE+lmne4ZWizoNHkhVFoVQl0qm7Z2OFQxYil9u+AzwuzisU3W/2/exA+kXqBafXe7rKt+q2259Kt5vPbC4JPcoUWfYnISjCalNyGgXfyN64e3EUHVqKn+qw00WK7Ysqj+mXN/cY5lXly1wg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=jRDw2+6ho680980QIzcLmZ/BzOHml7K1brAzt63tDsI=;
 b=mQIPWCbYhBmn4YybdWWzH5kpJQzV8sDR7iayDhRWYNt0NgrMQFeApnua/hieI+gw6W/ExcP8MHQznI5V3LcipYOwA1P/WGWIwIoWUnL6FFLiJiZqvRb1j5n7PHU6dKV7uLIPHigqZlj1hhIb5TEcIf6XxTWYGuT+LYr7ix4R9PQ=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from CY5PR12MB6252.namprd12.prod.outlook.com (2603:10b6:930:20::17)
 by CY5PR12MB6369.namprd12.prod.outlook.com (2603:10b6:930:21::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Thu, 3 Dec
 2026 10:53:13 +0000
Received: from CY5PR12MB6252.namprd12.prod.outlook.com
 ([fe80::ab00:d77:6014:64a2]) by CY5PR12MB6252.namprd12.prod.outlook.com
 ([fe80::ab00:d77:6014:64a2%4]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 10:53:13 +0000
Message-ID: <917be214-573d-4166-9f6a-ab52d932b59d@amd.com>
Date: Thu, 3 Dec 2026 16:21:56 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/5] ASoC: amd: Use devm_pm_runtime_enable()
To: phucduc.bui@gmail.com, Mark Brown <broonie@kernel.org>,
 Venkata Prasad Potturu <venkataprasad.potturu@amd.com>,
 Syed Saba Kareem <syed.sabakareem@amd.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>,
 Takashi Iwai <tiwai@suse.com>, Kees Cook <kees+treewide@kernel.org>,
 Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
 wangdicheng <wangdicheng@kylinos.cn>,
 Chris Bainbridge <chris.bainbridge@gmail.com>, linux-sound@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261203094558.26423-1-phucduc.bui@gmail.com>
Content-Language: en-US
From: "Mukunda,Vijendar" <vijendar.mukunda@amd.com>
In-Reply-To: <20261203094558.26423-1-phucduc.bui@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5PR01CA0286.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:21b::12) To CY5PR12MB6252.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CY5PR12MB6252:EE_|CY5PR12MB6369:EE_
X-MS-Office365-Filtering-Correlation-Id: cc00c27d-c3b5-427f-a820-08df512ba06f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|366016|376014|7416014|18002099003|22082099003|10067099003|56012099006|261028144727099003|261102123227099003|261021123027099003|261021121427099003|261026140227099003|261022075727099003|261022105027099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	wlM39KRWbuMx06B3ZQCAstNzCx7YS7bDFjsLrAxgjKFM1BIqKWjdkLd4EuEN+RJf6B7cLfZgwTsP26+nHmrAlb7lrQE9n0eZRl5EEbpcqkqS48Oysh7snBHB9QXM0TbRE7r03mn55SW1ZoHamtZhonHpeKN5KrOBgcuh8RsZX8wFe+I3qJ304Zk69guj/sBF6UakZfqwl/eDlDu9ilSC86WTPstOi1Zebdil+1SFhJMEXVm1HPUy2wvB0VPFgApBydwsM7HRN51NEweAmIYd7U6VL4VlQhZmZw/uiqG5LrXWmpvwKsVBwN6SSXFvzCfsafXtIVgGHUj7Sel4Qpdcg7D9L+FSIC7e/V2uqxvlYxdzbTGKttcfl2BnxGuPb03hKU8KdW5uaXi/Oo2El+muEz6QvpSNlHLQA5kZ5jVXbziYay71FCfHlWjJaMrDYE9KhzcnWqbvgh+ADvn/jbfsieC1zWeVSDLthHCcgeHoc2PwpzBaecC+02oP053NleqovjZ9nZQqV8qn6w9WMVeKyzFraioNDDpK1Dwjtyf7zpe3mOfLOQ9U2sckARruN3/YgnUizj7HzOQV7aAZ8fDTFuQE6LAVX3m/kcW7jxi4Wbh2pN8XqoGZgmM7mlXMHRBG8WiIWH2KrDDtc9xU2886ZJABEH5QQJp3uRH7O6qaP1U=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CY5PR12MB6252.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(7416014)(18002099003)(22082099003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261021123027099003)(261021121427099003)(261026140227099003)(261022075727099003)(261022105027099003)(261009223027099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?WW5qRTdvb0VhcGpSZWJBMmZidmcyRDBqU1F3UDRJRXo5TmJUa2N5Ync5Z21R?=
 =?utf-8?B?VEUvQTFVaG1CSEhuTFM0QU9rRno1WU1PL280ZmlsNndlQzFzVW5JVXBTUS9a?=
 =?utf-8?B?NWpYYytFVW51bUpNQjNJVENkZWdYSDF6d2VkSk0vUDcrY1pwbDBUNEhCQWla?=
 =?utf-8?B?SlY2aks3RHJqU1hRNi9kdER6SzVqQmUwNGQxSUs3OFd5aUlsWmxBd202cHJG?=
 =?utf-8?B?Ni9EWVV1WUZxV3lrRTF1SUsrVCsraWNvSTZuRUhna0Z2bVlKakJwQkZNQzhD?=
 =?utf-8?B?a1Y4UFBWd1U0NHIxdXd0SWNlRVBTckx4WHRBZ2VWU0lLeno2cmlSTElIQitu?=
 =?utf-8?B?ZW84OWprdWF3WTFDYzdDZ21BSTBTSzJna0VoVklRSDNuTWl2bnlHTjVwRGMv?=
 =?utf-8?B?b0hDZ3lndmc4eDhNZU1hRnFiKzk3WjJvVXd3dmxPK0RUQjJxM1htckIwOTAz?=
 =?utf-8?B?VXYxU0J1NUpPRmpVZmFNODZtS0dIY0E2S295dmdRSW9qSEVBYndVbXlNS2RW?=
 =?utf-8?B?a2NvMlY3bmxtZ0x1L09Mbk1KdUY0ZXdpMGVRbkhaSHY1WWk3Tm1KdEl4Z2Jx?=
 =?utf-8?B?elVRc2dBYlVLbGV1MUpoUXRsdFJvSk5PYVloTXg3bjAxSHl0RFFpS3htTnZ5?=
 =?utf-8?B?S2dvYmpERUNNTVVMOTAzcURWSDR3OTl2VXlhUTVXWWo0Ym5jOWxpei9jNGFV?=
 =?utf-8?B?cUNRRFZHQzlaUG1OdWEvYXEyOUR1ejEzVk85SDZVSGc3MlNnZG92OUpHWEJB?=
 =?utf-8?B?dzlxVi9GTXVGcFc5UmRkbmI5eGgwZ2hMbmp6b1FGVURITnlVTndVekF0WXZy?=
 =?utf-8?B?ZkFsdThvZ0grcmIyaE9WekZqSjdjTnVlMjlwVVhEUVV3YkR4V1NaWGFNZ0Mr?=
 =?utf-8?B?OWUzSEZsZjRLZi92Qk9ub1hnTThxeVFYZVloaVZuWCtqdkZvYWtlOE1nNGNK?=
 =?utf-8?B?dWg3MElUUVlqUEo5WGlOOUk4djRQZEZHRThyUVN4b1NOcG9SNGJ5ZFVxbVNS?=
 =?utf-8?B?RTB4ZG1rbGhrSFp3MG5iT1pTWTh4NS9NRE03a3lKdjBiZmtnd0M1Z283aUpS?=
 =?utf-8?B?WlArdUhMQnN4M2RUVm9oeEgzdjQ4WDhIditOVnZXUVIwYzBTMFpWa3hKMkZM?=
 =?utf-8?B?TEtBa2xja2VuYkN2K3hOZE9EUkNkbWNORGxzcVQrdk1GM0twUDZDeXRSeks2?=
 =?utf-8?B?bmZjZE9namlHd1lZTFNwdjFYN0thVXkyUXAwekczMWFSaEdrL3ExVWtkcWti?=
 =?utf-8?B?SFFnWGN4Vld2MHVxNW1SWnlvMVZpUDEzM25hMSs4VGNJWlljUWFGSFluUmdo?=
 =?utf-8?B?UnE0Y2ZyTTM4Z3YzM1dNeTBSUGd3S0M2azlUNVZGMUxEZnMzSEJEandoeWFG?=
 =?utf-8?B?N255Rm1xN1VvMTlhRlVRd3REc1BCdWxiTzZleVZhMzFHTzVGNC9DeXZNa1F0?=
 =?utf-8?B?QlV1aXZlWEhpTzl3LzNKUmNVa0I0RW9JdTE2ejcrZjBSSU9ScDdnNmljR0Qv?=
 =?utf-8?B?RnU1WGZFNDZBQU1Hdkxta3MvTEQ5YmtIOGQvZ2R2a3FIcnZ1UjNQbVRUSDNa?=
 =?utf-8?B?aUVPWmdxMzNrdDBDZDZxWlR2Tjh4SXJ4QjhEeFF6SnVMcTNYWm9NNUF0eUhN?=
 =?utf-8?B?RENXaXRZQzVQTjh0cG90TUF6bUdyU2lZTnJoVVhaU2gyd1RwVng0R0lUajFh?=
 =?utf-8?B?eGU3dTNZNmRrWTVVck15OFFTNFBUWWtFWWxENlJ6LzViQXpqK3NLZGY4Q1lp?=
 =?utf-8?B?Q1o2ZlFZTUlRNEZGaFp5czFhS1B2OW13ZjNoaEVEcHRwWG90VW1aNko0QUph?=
 =?utf-8?B?RTB4cTJHKzRoRWZkTTgyV1cwSjVwcVphMlRoemxocUFXOXBJMDVtZ0RBMUZV?=
 =?utf-8?B?ekpuV3E1SG1wZGxMMEVlMEJ5QVh0SXhkNStmZE9RMlAyVUo2MDByS2lDWjVD?=
 =?utf-8?B?WjBGV0JYdEppd0hucUNoTy9wVFlzcWI1d0d2ZVQzYnF4YkE3UUd4UlI4Uyt2?=
 =?utf-8?B?MjFJb3BLRXhUbXJSTlVDMnJMMGRTTkhhVEI1YnkwcFA0WHpWT1ZmWm1aZ0Ux?=
 =?utf-8?B?NEs3cUdUOElvWmpNOFBTOExZZmtsWmNURnpQLzZjdVEzZWRiVnZodk5pWUh0?=
 =?utf-8?B?M1BWejhzc215YWI5VERJU1Q0Szloak5tTGdSMWZoSlN5THE4N3p1Y09Yd3Jt?=
 =?utf-8?B?TUYrZG5DYXNJUVFmQUluQTc0ZVpEc3hIVndaWjN6djJLMy84WGUydFA4Y1Np?=
 =?utf-8?B?bWdHOTVQUkJRY2lDYVhuZCtvRDF1M0pZR0dyVkN5UjNraG5naEE1M1k0SlFG?=
 =?utf-8?B?eVNjdWE2dDRPWjhrMXpYSTBIUFJhYW1aU2NrZ0Q3UENNY1lSNTNDZz09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: cc00c27d-c3b5-427f-a820-08df512ba06f
X-MS-Exchange-CrossTenant-AuthSource: CY5PR12MB6252.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 10:53:13.0680
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: hRlge4QHAhxjAGS7pX/0yPvXJJAjv9VoCAz4EP4mJEF+aZ64VlS5hpUi6QlDMoz5CgFBa5xjVYffolA2ZWoGzA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY5PR12MB6369



On 12/3/26 15:15, phucduc.bui@gmail.com wrote:
> From: bui duc phuc <phucduc.bui@gmail.com>
>
> Hi all,
>
> This series converts AMD DMA drivers to use devm_pm_runtime_enable()
> instead of pm_runtime_enable(), allowing the explicit remove callbacks
> to be removed.
>
> Compile-tested only.
Use devm_pm_runtime_enable() in AMD DMA drivers to
automatically disable runtime PM when the devices are removed.

This allows removing their remove callbacks.
>
> Best regards,
> Phuc
>
> bui duc phuc (5):
>    ASoC: amd: ps: Use devm_pm_runtime_enable()
>    ASoC: amd: raven: Use devm_pm_runtime_enable()
>    ASoC: amd: renoir: Use devm_pm_runtime_enable()
>    ASoC: amd: vangogh: Use devm_pm_runtime_enable()
>    ASoC: amd: yc: Use devm_pm_runtime_enable()
>
>   sound/soc/amd/ps/ps-pdm-dma.c         | 8 +-------
>   sound/soc/amd/ps/ps-sdw-dma.c         | 8 +-------
>   sound/soc/amd/raven/acp3x-pcm-dma.c   | 8 +-------
>   sound/soc/amd/renoir/acp3x-pdm-dma.c  | 8 +-------
>   sound/soc/amd/vangogh/acp5x-pcm-dma.c | 8 +-------
>   sound/soc/amd/yc/acp6x-pdm-dma.c      | 8 +-------
>   6 files changed, 6 insertions(+), 42 deletions(-)
>

