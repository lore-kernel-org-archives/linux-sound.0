Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.26
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797520156;
	b=lL/fIiNaNNSjV6CFRiRWNhSADWulfeK/AxDNuRHu9d2NJ+s5hZ+M1XpJ0jyPblJRidYK
	 oxdGUzo6nSOiHxSSl1skZIGPzzE7Xgx9f+QNxhdEh1nATFc1TU09YmrgYxzHy3wqwVuRO
	 Bi7kkiCsFkGXflJQXfvd0aSqrg73B9wOp3XTWM6ypYFqp0vPTSQgiBE4Kb342k+n2EO8U
	 bmlC4VT19E6tuZAaDuSXMDRHbvhaCm7bpoqhuZJqdkFzOxh36I+wBsJnGOJjRyp02H+RO
	 fJW2I7E5TKjugDYxPhvwj78FFwnUtwoyZ7rsUCe98LaWrdmvmNCy7DF+Xq4KSdevDhg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797520156;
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
	bh=Jpknj7uMbbgBZXDxUZpWztYFBKp+zGeIxywFzve9SSA=;
	b=4FPe9uE6DC1vQ4vyv40f8uVRe7mAJeTWasijG/BBMMC8vFwm4Mdo7riSdz1gtVPrAWD5
	 63MF6IJ+8vg0Y8E2Y/QjgvldOVP1dnYDglzzYCYrIzRjAhfKGNvwwtwPwqPC3UaNYRzCv
	 nHNvVQYOdFtj5valQ1/BWAvQV48MXIUZgo4ZKsR7HDkGRW5V5jI/8nxuj6z84l8ZBbwbu
	 75Qf6f/dhgD85/R2h+Vqs1AoZFEfY5MyK008pWDAxoPhIo5W3fDVSme0z22qIa/19cF0i
	 kfVCR3FuQVkw19aAsymWTedkH49Uaxft/jsBBZj7kzGwCk7Sw7yS9nenrWQskW6Wj3Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=vlKTbIpt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.26
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azon11010026.outbound.protection.outlook.com [52.101.56.26])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59A77606A32D
	for <linux-sound@vger.kernel.org>; Thu, 17 Dec 2026 15:09:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59A77606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=vlKTbIpt
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=FOjouxt7K+vmIgtQ7UI7hh6XX1UNAbvwZX727ykfksMGE+3EpidMp+8ofQrNAvko+dJXMF5qWjISIzMw5UypWomGjJoUaLwLCP0pdZr2s9rBN2pYd7vfeBP72EyAYCt+AzRxKwZ6pyhieFOxDQ9YHgCJBQW6m6+MufaDxARg7/lMCWI7LaFn6OdFpZgowq5ldCoz5IjiMYfH7hfAVQ+x1vF0nHX8ehZk9WkPkGFjw9dvPiMd8CAe1GOdugltyXjdudZwtN250TIm1gaZtq031Wnr7W+R5EroDdYNgU3FneW6hj7WLI5K8HOH5DeaLjg7bxldo+c34hkmtgfHsg3E8A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Jpknj7uMbbgBZXDxUZpWztYFBKp+zGeIxywFzve9SSA=;
 b=iLRJ4fcoY6KxJQwNHzGbzqAjl/DLQEzHq6qHpGxG0ArMsY+8YvgE1KxeHAg0NLkT45ZAGNcrSAElQEf19mAMw0emV9HyZ7J/rK5/05xAdA5wMZMy2iR5uGnZMx3h4D5EoAP+H+bSZs+EcSJvbay+V66wPsV6eHrvywPOF2+iO7NsiRJSz3Ga1YAi0TZHXTALh7TqYZbHOS3QKG2uuis/vrt8LT/5+LwgmAJHNYnJODXIQ0tQGqRpHROzrHpuHQouTuoZtZMaRkY0L+J2EW7hw2Makigg/5Y3lAHZnTfxjseyZb7i5BGgeQ1HvHqk4/A1N5Hh6WosC19M4IeIRtWuWg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Jpknj7uMbbgBZXDxUZpWztYFBKp+zGeIxywFzve9SSA=;
 b=vlKTbIptuu7nP2EGeIPHsoa7l5ueA8BjYiySIrKDlOP5JIB+DnSVvaZIYy15kyX0/ylMkdoPxMPtccXGCmuEpOlttcn9VEM2mxMxwutDadqlQqGC9mPbmu1rBk/JdWSiUIIt0S49OgLh2//C1TCE+UTxe0A7MjB4er83Yv5H0fs=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from CY5PR12MB6252.namprd12.prod.outlook.com (2603:10b6:930:20::17)
 by CH2PR12MB4248.namprd12.prod.outlook.com (2603:10b6:610:7a::23) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.18; Thu, 17 Dec
 2026 15:09:04 +0000
Received: from CY5PR12MB6252.namprd12.prod.outlook.com
 ([fe80::ab00:d77:6014:64a2]) by CY5PR12MB6252.namprd12.prod.outlook.com
 ([fe80::ab00:d77:6014:64a2%5]) with mapi id 15.21.0709.015; Thu, 17 Dec 2026
 15:09:04 +0000
Message-ID: <7a6cc16f-da91-4c27-bb7a-033efcc32dbe@amd.com>
Date: Thu, 17 Dec 2026 20:37:30 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v10 07/23] soundwire: amd: remove STATUS_8TO11 clear from
 amd_sdw_process_wake_event()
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
 <20261217110108.3531886-8-Vijendar.Mukunda@amd.com>
 <sashiko-outbox-275112@kernel.org>
Content-Language: en-US
From: "Mukunda,Vijendar" <vijendar.mukunda@amd.com>
In-Reply-To: <sashiko-outbox-275112@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MA5PR01CA0071.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:1b7::16) To CY5PR12MB6252.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CY5PR12MB6252:EE_|CH2PR12MB4248:EE_
X-MS-Office365-Filtering-Correlation-Id: 07aa6974-5b5e-4923-47fa-08df5c4fb07e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|376014|1800799024|23010399003|261026140227099003|261022105027099003|261022075727099003|261026121527099003|261009223027099003|261028144727099003|56012099006|4143699003|11063799006|10067099003|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info:
	47++6eqmraAM/pic+UFoiFXuzwO5BYmS1Wg0CUa7B3H/BQtuqRhZpjinPAPInHJ/uzGwXZUMkCh/infoPa4MnsFYzJ0Dy+r5ZpP65+H09FhVBVGfUWq4qwjTobhR+tJXv9XPxUCfgyiDNP4/yeIghHBMirjX8gm18BATzoGpAvhYooW/4FuT1DMkFbDKV1H8d9kXiBykstHAa8tc/D+oUGHu2yOavRttQNCp9UPQgZREOgv8kaAXjys5Bl65MErDZeyTBlSLzBBEb65VChNGu5OOY8cSZDGJGX6fzbCjebEbU7H5mGmB16wqidLyzb9+f8ywBVq9rDHSKMNjV99XY3o/NScxM0Ikfh1PCBIul4i42G8d89UivgiekJ2MI2/lBhBTikfhIMHItltOcJd6PUb7fAl1qzzudrI3t1SxZ8aic7ytuQRMSLFXDOFumwX4wtvi5xSz+BfKYDlIYUBbMnYUafJPwiZRBdc0cZmsRCgaO7ywjiOdTOYZ6BmXr5599E9aqocesE+UmPi8Ve3zd9vER4yZomVrxdWIZEScJlSI+l8sLB83N7GDD2w3HWxViwsa/OG1D5kS0O5qrbp+90rFBPa2ZV3XCcyt6SsyrFeYfljmgG/zNnd38QwIXDdDQJxe0180n1TZgIpHWxtZySUE0dXCuEJD6l6Q5bbSNR4=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CY5PR12MB6252.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(376014)(1800799024)(23010399003)(261026140227099003)(261022105027099003)(261022075727099003)(261026121527099003)(261009223027099003)(261028144727099003)(56012099006)(4143699003)(11063799006)(10067099003)(22082099003)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?RGV2NFRGVXNYYlNCZUxRb0cwcEVyYnhFbEZ2M3RGQXA5YmRlRlZTMmhLTXVr?=
 =?utf-8?B?MzVqN2psS2RlMCtOSEtpd1VpbUdObW5ZMzlJVFZlZDFnakdpZTYyWE9DVTJj?=
 =?utf-8?B?SWt2L0c1bnozaC9kV0hFWjdaWUV4RWVObC9aUUgycjVhRFpRcHF3b2t4N08x?=
 =?utf-8?B?QXdHL3NIMENzSlRpbGxRUWV0MGtwRjNJYWlWM3dMa2RkM3U5VzJubXVCNlBo?=
 =?utf-8?B?SWErNXdVVEVucndzTXlkeUsySUZwdW45NGRGcmRsWEt0N0QwOXdmNlAxVDhn?=
 =?utf-8?B?T0dJblNHQ0RtbHFCRWhVdXB2T3dwVTFVUXFzK1QweGxvcmJaN2Jxbm5wNElK?=
 =?utf-8?B?aVM4MUY3SFJIc1lQZUVsNmVrR3luS2FNTTlqdGFibjBQU3k3cVBxRGxodGx0?=
 =?utf-8?B?ZjZETDRQTTd3cWJ5bC9KREtLNXdpbno4MDdnYWpqM29pTXhIMEFWYmM5cTlX?=
 =?utf-8?B?c24xaXNKc1B3TFhSMEVScFhJbTl3OFliYmd0MlVXYnRVYVNiSFBTaHRqazF3?=
 =?utf-8?B?Ym9EQUdpUmFRcTJBcUtZRXZZbWQyOG9RdW5jWGtWc1loZTRFT0xpYkZ6TW9Q?=
 =?utf-8?B?Sk1PSmNBTmxHZ2VXbDlJbXZ5M3gzUDNpQWpieWVZbnhiWWlETXNxUjVtekdF?=
 =?utf-8?B?WXZRWkxKRWZ6SUNueWt2dFMxc1lZVGtST1FXSW9yUVRuUEJEYVdYYlpvTlB1?=
 =?utf-8?B?aUF1Wk9xeFJ5cVlEblc5bG90WHBxd2dXTzRWQUtMblhieE9PclhwWDA4UDZv?=
 =?utf-8?B?bHJ0VG1kQTJWTndGbHI5RVNmeGxhZnJPYVJlc1hXWTY2UW9BTVYwV1Qzd2tt?=
 =?utf-8?B?ajJmYnFTb0FvUVlCY0xPS0NnbHRnSWpsSnkzcjdsWHl4bVZROEt2amhLOHhC?=
 =?utf-8?B?bFRnZGNIVjJLZ3lCQ0pyK3hFR2I3cVM1M1A4RVliRXdzbHVYemljQkFONkd0?=
 =?utf-8?B?a1RSeFlqUnIxR3pLL0VVWU9pNHhnLzFwWjJvUWw4SllLTEptZnJ0U2tlT3lW?=
 =?utf-8?B?WE1aUUZQNXNpTXR4UnIxdzRqakdzZXR1SkZwWUI1ZUZMZDgvazJJa3JJaDV1?=
 =?utf-8?B?eUlqUlhpZGluUnA2amtkdDhodnkyM1JyK3ZRV1FSeW9iSXVjVHRFazFHcjFV?=
 =?utf-8?B?WGhwbVVvOW80VjJ1TnZ0bm5ORHlxNUVGTWZUTmFaYWV2UlB4NXJVdzF0TzlE?=
 =?utf-8?B?d2FJdytRbmQyWC9KU0xVYVptWlZoOVFtNUV2UFppMVhmSithT1kySHZFOE94?=
 =?utf-8?B?YllBeGZNUUNTTGRycUJad0ZhNTdVZFRXMC9QNDhyRXF0RVVndFZNN2Jvd1Nn?=
 =?utf-8?B?YVJyeDlGYjBjM3RsNFFoQTdOT0U5VngzeFlEMlEyNHBqbC8wYlZCS2FwbnEw?=
 =?utf-8?B?anQxY0NVT0VVaFhkSXBIVTJ2ckZHOGE2bHB6V0FOWmJ3N3IwRytySnJKREQy?=
 =?utf-8?B?NFpDck90TUlJajd0aU9RUHpRbmUxOUVnWFl1OFBYcU84REZhc1czUjR2T1RT?=
 =?utf-8?B?OFd3TnlxajRheFZjejg0dFVsOWlJY3hOeno4eHVMUnNlN3hEV1Q5aUc4Kytk?=
 =?utf-8?B?OEJDemYxbXhzWHhQTVRhMlYzUWZva1pVajhMYUROOVFTQXFHcDc1QmR6eUhJ?=
 =?utf-8?B?Vzg2L2d2ZEV5ZkZTTzZCc2VwazRwYlZncXIvcG5FY2JKQXFyWWYxS3NsaVgr?=
 =?utf-8?B?MkRWMFNlOFZ5aDk4VWZnV1VKSjVucStxcWhmZTU2azM5c1NITnVmU3lPd0Vu?=
 =?utf-8?B?UGRtRlJEWFhXMDRzRXpQVjYzNXFMV1hERUo2Y2o2VitXQnpqbTlxdndVT0l2?=
 =?utf-8?B?Z1Nxejd1MUp0ZHJtTndxQTJ5MUdsL0g2dkFMSWE2TlZCeHJvNXV6QVZQbEQv?=
 =?utf-8?B?RlBXSDVmNEtqWDRmRm1EMTZvYnJCVDFBZmhHQWpYQ0NRMjkxUFpHN2R5U29w?=
 =?utf-8?B?dldHd1lDMmZZQTZ4b0JUWWMrdDEwWDFwOXBIcXZ4VC8zK1BEWU84aU1Renho?=
 =?utf-8?B?TnJiOFBTaXp4OG9RMHFqbGtXaHBqNFVYQWovR2tmNGV2YUZjZXY0RDRpNG5o?=
 =?utf-8?B?akJpa2VsWnd2cGc2VVkxSFFGdzhGWjhQV3V4aWhXVEQwclhJdzROcnRQd24w?=
 =?utf-8?B?UFZkS050ZC9UTzlpMEFROTBYamJMMmRVbFF3WW1HNjBkS1JHdUtOUWVjMHlF?=
 =?utf-8?B?YVJxdkR5REJBMHBZeVNteS8xTEE5L3Q0ZEZtZEdkMWpkVnJGZHcyckdJbVZt?=
 =?utf-8?B?NlpETmx0WVZxaWFXUnRIZld4U1k1aEZqNDhaQmxaYXVreS8rb3pJSEdVZEVC?=
 =?utf-8?B?bWUvaW1ybmJhM0hxaTFyS0FHOFdJWkQwSUhLNmcyaDV1UjJ1MUxJUT09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 07aa6974-5b5e-4923-47fa-08df5c4fb07e
X-MS-Exchange-CrossTenant-AuthSource: CY5PR12MB6252.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 15:09:04.4656
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 4UAp5IuX/2qniMrM8HDcm3TX80+7ddtCQKxPi1B+GoqXEAXSzMyQbFPNvo2TwK2PbEMCViNbD3mNfO8MJa36PA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH2PR12MB4248



On 12/17/26 16:46, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [High] soundwire: amd: wake fall-through races with async
>    pm_request_resume()
> - [Medium] soundwire: amd: tail status clear in amd_sdw_irq_thread()
>    still drops events
> --
>
> commit 689584f737c09d60fe108be9e27a93f6b2ae94e5
> Author: Vijendar Mukunda <Vijendar.Mukunda@amd.com>
>
> soundwire: amd: remove STATUS_8TO11 clear from amd_sdw_process_wake_event()
>
> This commit removes the writel(0x00, ...) to ACP_SW_STATE_CHANGE_STATUS_8TO11
> from amd_sdw_process_wake_event() so the register is only cleared at the end
> of amd_sdw_irq_thread().
>
>> diff --git a/drivers/soundwire/amd_manager.c b/drivers/soundwire/amd_manager.c
>> index 2a4520b851809..429079fd0ab53 100644
>> --- a/drivers/soundwire/amd_manager.c
>> +++ b/drivers/soundwire/amd_manager.c
>> @@ -1093,7 +1093,6 @@ static void amd_sdw_process_wake_event(struct amd_sdw_manager *amd_manager)
>>   	dev_dbg(amd_manager->dev, "SoundWire Wake event reported\n");
>>   	pm_request_resume(amd_manager->dev);
> [Severity: High]
> Can the fall-through in amd_sdw_irq_thread() access the bus while the manager
> is still runtime-suspended or mid-resume?
False positive.

In CLK_STOP_MODE the peripheral simultaneously asserts the wake pin
and any PREQ or STATUS_0TO7 bits before the IRQ fires. All bits are
latched as a single atomic hardware event; amd_sdw_irq_thread() reads
a consistent snapshot and the fall-through processes already-latched
data.

pm_request_resume() queues amd_resume_runtime() on pm_wq but does not
re-enable the bus. The bus clock remains stopped until
amd_sdw_clock_stop_exit() completes on pm_wq — well after
amd_sdw_irq_thread() including its tail writes has finished. No new
STATUS bits can be asserted while the clock is stopped.

For wake + PREQ: amd_sdw_send_cmd_get_resp() times out (clock
stopped); amd_sdw_read_and_process_ping_status() returns early on
timeout without updating status[]. Dropping on timeout is correct —
no valid PING response exists with a stopped clock.

For wake + STATUS_0TO7: amd_sdw_work calls sdw_handle_slave_status()
which propagates pm_runtime_get_sync() to the manager (RPM_RESUMING)
and blocks until resume completes before any bus I/O. No race with
amd_resume_runtime().

For POWER_OFF_MODE: interrupt_enabled is false on ACP 7.x;
amd_sdw_irq_thread() returns at the guard before any fall-through.
For ACP 6.3 STATUS is cleared and wake is re-armed after
amd_deinit_sdw_manager(); no new STATUS bits can be latched before
the first post-resume PING.
>
> pm_request_resume() queues amd_resume_runtime() asynchronously on pm_wq and
> returns immediately.  When a wake interrupt coalesces with
> AMD_SDW_PREQ_INTR_STAT or peripheral status bits, amd_sdw_irq_thread() falls
> through before the manager exits clock stop or re-enables ACP_SW_EN:
>
> CPU0 (amd_sdw_irq_thread)         CPU1 (pm_wq)
> amd_sdw_process_wake_event()
>    pm_request_resume()
> amd_sdw_read_and_process_ping_status()
>    amd_sdw_send_cmd_get_resp()     amd_resume_runtime()
>      <-- bus stopped or resetting    amd_init_sdw_manager()
>
> The ping command times out, corrupting amd_manager->status[] with
> SDW_SLAVE_RESERVED (or silently dropping the update after commit "soundwire:
> amd: fix SDW command timeout return value handling").  If peripheral status
> bits are set instead, amd_sdw_work is scheduled immediately and its _no_pm
> transfers and mask writes race with amd_resume_runtime().
>
> Synchronizing the fall-through ping and amd_sdw_work with runtime resume
> would ensure the manager is active before issuing bus transfers.
>
>>   	writel(0x00, amd_manager->acp_mmio + ACP_SW_WAKE_EN(amd_manager->instance));
>> -	writel(0x00, amd_manager->mmio + ACP_SW_STATE_CHANGE_STATUS_8TO11);
>>   }
> [Severity: Medium]
> Does removing this write prevent losing status bits asserted before the tail
> clear?

False positive.

In CLK_STOP_MODE no new IRQ can be asserted until
amd_sdw_clock_stop_exit() completes on pm_wq. The bus clock is
stopped throughout amd_sdw_irq_thread() execution; a peripheral
cannot report new status without the clock running. pm_request_resume()
only queues amd_resume_runtime() — it does not re-enable the bus.
No new STATUS bits can be latched between the entry reads and the
tail writes.

In POWER_OFF_MODE amd_sdw_irq_thread() returns at the guard before
reaching the tail writes.

Removing the duplicate STATUS_8TO11 clear from
amd_sdw_process_wake_event() eliminates the window where a status bit
asserted between the two clears within the same invocation could be
silently dropped. The tail write is the single authoritative clear.
>
> amd_sdw_irq_thread() snapshots ACP_SW_STATE_CHANGE_STATUS_8TO11 and
> ACP_SW_STATE_CHANGE_STATUS_0TO7 at entry, runs amd_sdw_process_wake_event()
> and any ping or status handling, and then unconditionally writes 0x00 to both
> registers at the tail.
>
> Any status bit asserted by hardware between the entry reads and the tail
> writes, such as after pm_request_resume() re-enables the bus on pm_wq or
> while amd_sdw_read_and_process_ping_status() polls for a response, is never
> captured and is wiped before the next invocation reads the registers.
>
> Clearing both status registers immediately after reading them (and clearing
> ACP_SW_WAKE_EN before pm_request_resume()) would close this window.
>

