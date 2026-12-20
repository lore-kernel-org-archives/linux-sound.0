Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.21
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797783193;
	b=YuAy2CBIdLAfodZsHkJnw9OVQjwRXNJ82efld5vUDwrw2JyC56YF2wPvw/4c+I/vrWbt
	 XivphnqL03O6bWYp/m3mIUEQFaHQN205SEnOBQJHBGiSOcEVHBWX98BkaUthBbDBjNmWI
	 yKK/vGzOmDtEsQa1c82nG76WQY0kDMnGSaGwQ/nJpwDJEbWzJQvmf/rcW7yRvl31qMal9
	 xEaWe8z5XNaufLtuAt5G4dbr70D8TFX2W6xjkh3Pg4oLo3fy29qvjQwz85njbfiSj7gPF
	 HmGEXeCiatHRb3NBoIARtvnZ4NrcMHb/XuxFTGTeqYP4huVOsxNcCsvDN+c4SRPxOTQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797783193;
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
	bh=5Y/CmUelyLxjmZ/ggClBNBXvX7aX70s7D0MUS19qels=;
	b=RJWRkarDUdLngQtvwlNTnL9KmWM047dgd9hyY46P128TnYePD0448kpIZzv37Zs/B+Lb
	 p01pvvTq+LXb16wt88dTHWYl5FEeK00CXB4eRPkzucIC5MAhZZ0c1H7AGAv8suyUiZnCg
	 ehnWCrnEMhRG8Xv8vSZfRYFk02CWY1cha4Kl45n46TyFtQGOeYiTogNSpqCgJK2lpXIff
	 C3HuhMmKpJgpSZiiJscnKxI2N0KR6upHPw7tjDTolp4mLkvSvkDWsThniE1d6ZlEYjl32
	 gkMcpYgF9Iq7FQA5GY2orfT31hq6x565urkeAqUimR75YWNdRbnE2yv2eLq4/3CSqKg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=VOKMdN+x;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.21
Received: from CH4PR04CU002.outbound.protection.outlook.com (mail-northcentralusazon11013021.outbound.protection.outlook.com [40.107.201.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51487606A31A
	for <linux-sound@vger.kernel.org>; Sun, 20 Dec 2026 16:13:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51487606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=VOKMdN+x
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=bTv36mWVYNvO30Xj1J29raeOyj3s69T+PigB2E6W+wwq5OaVmRfntTs8Layo09sDwpAlc26+UJN1B01hEHXur2SDubMxA6iaT+IWgWS4WRGQYTOwV39UzebhedwpU3RdDWMO08TBN7MZPi/cIgkXd1P62sVT8ZWVaP9Mi9qvTcf5fDCEucJLHj4ZY9hM9rFWFsKTB9xQFtkFXydoWxvx/wP2xF/CBj0E6HlttaSa+WD36Vpk+hj5DVPeOc35XPeujnzIKbmswtucXqm1pi/73paPp2F+dyvfDkKqt7qM6Su6ycChrrGBZIKxdKaR+sRQdVzB/FH3eXUIoQpZe0SSSQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=5Y/CmUelyLxjmZ/ggClBNBXvX7aX70s7D0MUS19qels=;
 b=GyKC9rtgQc4DtZN4tOvIpuIFKeLsTj59DZdishnvdd137A8uCkirIlWzYS5Oas5Uxi83OYz3EwCkKX/TnYEQgYLnnNy7apw7mCPM/rtSnfMiHMeg5jwikJLbl1BsxtKPESsrSKL1r9S9A0RozcIaGZlet9AoBWxgpnieFY6I79Oi/e7f/+XY04m9EjRyvJ2ODSFmQ5CazJbsmd+EH8iX0b/rY79SOiHumt/NZkFsBmsNho+w7f0dMzZqz6tTHng3QOuwU1AIlk2Tf6oennTOdOPFtD/qS/InljgTlVnCuddzY5PjA/Ys5LfWDeYqK7GG4RQ1xFpj76oIUD9HNjI9CA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=5Y/CmUelyLxjmZ/ggClBNBXvX7aX70s7D0MUS19qels=;
 b=VOKMdN+xkB549Dir7/Ci2xKZY32s32zN4j4UVZeI5HRdgq9GkzWI3OsSjFtVwFonLbNSxmY7kSQ+9ZO+4JCK/BLewj3LfQg0+27ufjox5AY9uAR+BURvjTjDE68unjbDBNvt5hOb82K6mMIx8kAPkDP37tOkuaBk+GQI+CfX/8I=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from CY5PR12MB6252.namprd12.prod.outlook.com (2603:10b6:930:20::17)
 by MN0PR12MB6199.namprd12.prod.outlook.com (2603:10b6:208:3c4::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.16; Sun, 20 Dec
 2026 16:13:07 +0000
Received: from CY5PR12MB6252.namprd12.prod.outlook.com
 ([fe80::ab00:d77:6014:64a2]) by CY5PR12MB6252.namprd12.prod.outlook.com
 ([fe80::ab00:d77:6014:64a2%5]) with mapi id 15.21.0731.011; Sun, 20 Dec 2026
 16:13:06 +0000
Message-ID: <227b1114-f0b2-4037-8cbe-bcd5af1cd4d8@amd.com>
Date: Sun, 20 Dec 2026 21:41:29 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v10 14/23] soundwire: amd: pm_runtime guard in remove path
To: sashiko-reviews@lists.linux.dev
Cc: linux-sound@vger.kernel.org, Vinod Koul <vkoul@kernel.org>,
 Mario Limonciello <Mario.Limonciello@amd.com>,
 "Dommati, Sunil-kumar" <Sunil-kumar.Dommati@amd.com>,
 Bard Liao <yung-chuan.liao@linux.intel.com>,
 Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
 "Harsora, Deep" <Deep.Harsora@Dell.com>,
 "Prasad, Prasad" <venkataprasad.potturu@amd.com>,
 "N, Poojitha" <Poojitha.N@amd.com>,
 Syed Saba Kareem <syed.sabakareem@amd.com>
References: <20261217110108.3531886-1-Vijendar.Mukunda@amd.com>
 <20261217110108.3531886-15-Vijendar.Mukunda@amd.com>
 <sashiko-outbox-275127@kernel.org>
Content-Language: en-US
From: "Mukunda,Vijendar" <vijendar.mukunda@amd.com>
In-Reply-To: <sashiko-outbox-275127@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5P287CA0083.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:1d8::15) To CY5PR12MB6252.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CY5PR12MB6252:EE_|MN0PR12MB6199:EE_
X-MS-Office365-Filtering-Correlation-Id: ffbaea7f-a704-4f10-9095-08df5eb421a6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|366016|23010399003|1800799024|11063799006|4143699003|6133799003|261021123027099003|261021121427099003|261022105027099003|261022075727099003|261026121527099003|261028144727099003|261026140227099003|22082099003|18002099003|56012099006|261009223027099003|261009221227099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	nXhhvxVm2TNKRENb5yiMRorULnY5QwYLDzxYUM5+C1kesmsH5nS2fsscQv0AUrUW0EWr7v8/FaUF8q/MkrPFyCNOUFsoexp4Vh5SKQPl5qWL3GUDwrV7rm4PI08J/EI5OmuQcbpieaavu+YhmOO/ClRCC8khh3vuBD4/DkoJVF+SAVr+EzEji2BNVwe5jp2oZoFjgVncRDroe/ttzHv994Pnaqdv+4pGzTDmt2n8Bor4PFx7XCcZSLjA6Uqk5v63Z/fWxXhjRapn1vOQ/D/Gp9eBTxXtaIFls96G3Bl6fOEJM26FLXEzDkkyc4Lwf0/BzWB1GYSJ/mbs4PpW/4HMjweuoq3uImUbOX/sP72bBYQbFwn1MtjkatDeHdToa2cxRckvuShcNX2+4QCoY0FAQ3pAFazX7Ple2cYq8FejOHtda8ydkG2HuPQrZxbis/ljhRHEcKgwXlS/UGZhwLr5IynXmdTJoHldmD34HM8tZQ7rAu3cj3QoWTadj+RgX+29GGLDX6BHbyTIt63KRgQXEgzALWkp22uJ9l68VYt2gV8Q2Dxfzo163BrHFa+Dzaf2s7pYEZLxWKfxwyPAp3R9FkVv1ptsG/UfuRO9/edvj/w5fcd1UFKqK0r9HlarZNYfcqHQBRR2EyY5CBppGlkaNVUXX64lSpGVIDOUVBdZv+I=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CY5PR12MB6252.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(11063799006)(4143699003)(6133799003)(261021123027099003)(261021121427099003)(261022105027099003)(261022075727099003)(261026121527099003)(261028144727099003)(261026140227099003)(22082099003)(18002099003)(56012099006)(261009223027099003)(261009221227099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?d1JVUSs3K2tXaWxjMDRiK1c5N3ViUlNoZUl2RndNSEVvU2ZkeDVHQ3ZHZVVv?=
 =?utf-8?B?Tk5VRWZXb3EwMnVqRDJteDJCa3ZEUG1EcGhFNjBkZExLdklKSCtMUkE4OTRU?=
 =?utf-8?B?cThFL3IxN0drVlVDNEZlNTR0QjcwZ0M5TmZaeUhuSXI1VkpycDJYdjJ0TTFu?=
 =?utf-8?B?WHRkbWYvOU5DRHl1WEdVMWxtNGNuamx4NC9Tc0VmejhUN25yaElNa1BNbzUr?=
 =?utf-8?B?LyswMVdTbjNRODNYUmVtZFUzbnRhenBNa1hjZ0tmcVp0QTRuaXkvMit0RzFk?=
 =?utf-8?B?ajVhbDhObmhMU0xpYXZmNzdxNG95TUptcFYxSzdpclgrNHF3SEtuNlBLa2dE?=
 =?utf-8?B?Z1JGRkVKdHJOWU55ODFxeitlRks3Zklpell5UmFTeTRhRmVYcWp0TnBOb3F3?=
 =?utf-8?B?U29IYm80VDQxYjVQeG1yTVNoL25jc2thQ1A2S3RZcFhwaFduZUNBSHU3bThS?=
 =?utf-8?B?UXhKbXMxbWpCRGVjL1pkS1cvWktxY3ZkSFNFMUNzcGIzWCtQNS9SVTJaQUwx?=
 =?utf-8?B?Q3dkTkNYYzBuZ3hCc2I0bnVuZnRVUlRQSFFsWS9tVjVoRkN0UytpRllkd0Yz?=
 =?utf-8?B?MEZVSjdOdVFvWlM0RlJQR0VHRi9JOEJ6bjRqN28rK0o0c1JGS1RibzZ0RXpn?=
 =?utf-8?B?SDhVdWxDVWQyVlZ4R2Z2VE9DS21Wa29iR3dOZzlTVlNFb3IzYm50WEN1c2li?=
 =?utf-8?B?V3gvYTFJSGNpSTkvSERwTGxsaWVDRThXK0EzU2U5Wm9JNWNBbm1LcTE4dmx5?=
 =?utf-8?B?cWE0cEE0SG5wemFSc29IeTY4VXBkUDI3YnlOeU1seXlnek1Tb0NLaUNCOGpD?=
 =?utf-8?B?eXluZ0Fkd2tBc0tMNVZGRlh2QTVHV2QxQklYcXF2SEZKUjRCNU13WWJRd1Bq?=
 =?utf-8?B?bExIQTRXODlvc3lpbTFRNVlqNUJGVk5iUHJQVDRTVmdtSFVHRGFncmMycGtW?=
 =?utf-8?B?UnJ3TUg3bWxNWEw4WWhjSk4rbjZWUFh4L0hUaUxBZXVNaEZTUXBvQjBXZDVx?=
 =?utf-8?B?S0xESHlaMks3NW8xQlFsbUJZR3VXcXlTazJtcVdJN3pSN1ZEM05Kb0lobEtx?=
 =?utf-8?B?RzJ6cTIyeURxeUhsKzc0am5mNGhKQURybkpnbkloeVZaZmU1ZGhYYjM1WFd2?=
 =?utf-8?B?Z2FUaDhhOHB6Vis2bTkxa0NSSHNWRHEzQzVTY1NCYWJ3WVl4QzBrMlBKdldu?=
 =?utf-8?B?RFEraXM4MU5FbDZYNnR5WWdsVUxmVnJBbFJRdXBvWE4zMHV3WE92Z3JYU05m?=
 =?utf-8?B?U1ZhUFkxSksrV2h6Z3J2ZUZ4SlkzZ1M4aDFHT0N5ei9lTmhXVDRWb295blRl?=
 =?utf-8?B?TDRaYXQzZVluTGFoTWcvSUJPL08wS0JBSGpLT0lNbTMzNXhyUUUvaitkdTY4?=
 =?utf-8?B?dFEvelNCTXhVVVY0UjVCL1ZyOXNYcFpvcjhCL1huZmhzOXV2OE0wZXFmaWNm?=
 =?utf-8?B?ZXg4YkxaOWtubGF3aW5OQk9FMXp4QWxNcGtYL2RXdHpxalZvbmFEaUtpZU1T?=
 =?utf-8?B?dU5oQXFGbXBMQVViTXljN2xQdTRXS2xTYVVkNks4UDNHR3Z4Y0tHWGZyaFl0?=
 =?utf-8?B?UENyQW16L2dENFpRdkhkdzV3T2Q5elZFcDFtNWVTaDhPTWIwRXJuOEhwbzBV?=
 =?utf-8?B?dUgvSi81U0xmOGhlTmcrZ25DczI4MXBJVy9vMjRhT210c2dXSDk0aTZ1RFR4?=
 =?utf-8?B?VGJ0MTZ3TDZwL2o3SzRISlpRRkhpY1p4MVFTNHkvWWtYcFh2dlJ0eHl5TXp5?=
 =?utf-8?B?bEZ5aXdKc1NKWTRaQWorODR5WDhQbUgzcW1zWjZ2ZmVtbzhZMGw3d2ZESXBN?=
 =?utf-8?B?d0gwc3hOQnJ1b052VmhrbndnNmMvSTRQQUxKWFVpb0hxNlVVMlB0bzZXamFF?=
 =?utf-8?B?UDBoY1FnWmVjeldMeWNTbHZaK2ZqSEY5alRnZjVWaFNqdDM0eTQzWVBKSkZa?=
 =?utf-8?B?eVFrVUVOQ1lyZk93eWp3UEgxK3JHcjdrd3lUOEhGNG5YZFNqbStzc0xHbXNo?=
 =?utf-8?B?Rk5vejJCMmFSVE9SMnVzVUFqU1VjazB6QTN1VEYyRlo0MmNKNWdlRDc1OFFn?=
 =?utf-8?B?Wmp4VkNHdjMzSTNyV2lHSk02VmlYN0lqcmtaNTQxTStiajIzRDhVMHpOdWE4?=
 =?utf-8?B?eGtSSjhXZ3VnQ2tab2Y3VEU3R1djZXo0SU5hd1R5QnRwd0FFZDFLcFBqejRS?=
 =?utf-8?B?WXg5NFdjSTVQTVZCMDNmZGN6QlBxWCtaOHhhY25JQ0ViS2xEbklUZHpQK3la?=
 =?utf-8?B?aUwvdU1PdDNhZmFmaWxoSnU1a3lRTnphRXFtMHFDczBpSU5ITzBIMzdocC9O?=
 =?utf-8?B?MmdTNExpYXRtK0ZBU2NGMVNGdVZGWThEUDExMHJHOFpsb0QxQ2ZxUT09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ffbaea7f-a704-4f10-9095-08df5eb421a6
X-MS-Exchange-CrossTenant-AuthSource: CY5PR12MB6252.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 20 Dec 2026 16:13:06.5024
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: P/2NqtwXP0CV1fLPz7OEOHD4IVc5EwuVhXpdLWhE+KmYZlHOdcs3qypgXpop47gzNQG9UK9BT3bAmt80WatcFw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN0PR12MB6199



On 12/17/26 16:52, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] soundwire: amd: racy pm_runtime_enabled() check in
>    amd_sdw_manager_remove()
> - [Low] soundwire: amd: commit message misstates
>    platform_device_unregister() PM flow
> --
>
> commit a53c84b4d76d9f462fe0d5623dbe8bc7bf0a250a
> Author: Vijendar Mukunda <Vijendar.Mukunda@amd.com>
>
> soundwire: amd: pm_runtime guard in remove path
>
> This commit guards pm_runtime_disable() in amd_sdw_manager_remove() with
> pm_runtime_enabled() so runtime PM is only disabled if it was enabled.
>
>> Guard pm_runtime_disable() so it is only called when runtime PM
>> was actually enabled. amd_sdw_manager_start() calls pm_runtime_enable()
>> only at the very end, after several fallible hardware init steps. If
>> sdw_amd_startup() fails mid-loop (one manager started, the next fails
>> before pm_runtime_enable()), sdw_amd_exit() triggers
>> platform_device_unregister() for all managers. Calling
>> pm_runtime_disable() on the partially-started manager finds
>> disable_depth already at its initial value of 1, silently increments it
>> to 2 and returns without a warning, so a later pm_runtime_enable() would
>> only bring it back to 1 and leave runtime PM disabled. Use
>> pm_runtime_enabled() to skip the call when it was never paired with an
>> enable.
> [Severity: Low]
> Is the commit message accurate about how the unbalanced
> pm_runtime_disable() affects a later pm_runtime_enable()?
++

Acknowledged. The commit message describes the wrong path. In the
platform_device_unregister() path pm_runtime_remove() handles cleanup
unconditionally so no later enable can run. The scenario where
unbalanced disable_depth causes lasting harm is sysfs unbind/rebind
or CONFIG_DEBUG_TEST_DRIVER_REMOVE, where pm_runtime_reinit() is
called instead of pm_runtime_remove(). The code change is correct
for both cases. If this series requires further code changes the
commit message will be updated along with those changes.
>
> platform_device_unregister() calls platform_device_del() (which runs
> pm_runtime_remove() -> __pm_runtime_disable() unconditionally) and frees
> the device via platform_device_put().  No later pm_runtime_enable() can
> run on that struct device.
>
> Keeping disable_depth at 1 across amd_sdw_manager_remove() instead matters
> when the driver is unbound and rebound to the same struct device without
> deleting it, such as under CONFIG_DEBUG_TEST_DRIVER_REMOVE in
> really_probe() or via sysfs unbind/rebind.
>
>> diff --git a/drivers/soundwire/amd_manager.c b/drivers/soundwire/amd_manager.c
>> index 08790454a9197..40257a8d5884f 100644
>> --- a/drivers/soundwire/amd_manager.c
>> +++ b/drivers/soundwire/amd_manager.c
>> @@ -1265,7 +1265,8 @@ static void amd_sdw_manager_remove(struct platform_device *pdev)
>>   	struct amd_sdw_manager *amd_manager = dev_get_drvdata(&pdev->dev);
>>   	int ret;
>>   
>> -	pm_runtime_disable(&pdev->dev);
>> +	if (pm_runtime_enabled(&pdev->dev))
>> +		pm_runtime_disable(&pdev->dev);
>>   	amd_disable_sdw_interrupts(amd_manager);
>>   	cancel_work_sync(&amd_manager->amd_sdw_irq_thread);
>>   	cancel_work_sync(&amd_manager->amd_sdw_work);
> [Severity: Medium]
> Can this unlocked pm_runtime_enabled() check race with
> amd_sdw_manager_start() and leave an unbound device with runtime PM
> enabled?
Marked as False Positive for normal production paths.

The remove path in this series already has the correct ordering:
amd_disable_sdw_interrupts() is called first to mask the hardware
IRQ source, followed by cancel_work_sync() for amd_sdw_irq_thread
then amd_sdw_work (see commit a3747e743d7e). The interrupt_enabled
flag set in amd_disable_sdw_interrupts() ensures any work dispatched
by an in-flight IRQ handler is a no-op at entry. ACP IP uses
level-triggered interrupts; once ACP_EXTERNAL_INTR_CNTL is cleared
no new SoundWire status bits can be asserted.

The pm_runtime_enabled() race with pm_runtime_enable() in
amd_sdw_manager_start() requires a concurrent sysfs unbind in the
narrow window between pm_runtime_set_active() and pm_runtime_enable(),
which only occurs under CONFIG_DEBUG_TEST_DRIVER_REMOVE or deliberate
sysfs manipulation, not in normal production use. The driver-owned
flag approach is a valid improvement to consider as a follow-up to
eliminate the lockless disable_depth read.
>
> pm_runtime_enabled() reads dev->power.disable_depth without
> dev->power.lock, and sdw_amd_startup() calls amd_sdw_manager_start()
> without device_lock() after platform_device_register_full() has already
> exposed sysfs unbind:
>
> CPU0                                CPU1
> sdw_amd_startup()
>    amd_sdw_manager_start()
>      pm_runtime_use_autosuspend()
>      pm_runtime_set_active()
>                                      sysfs unbind
>                                        amd_sdw_manager_remove()
>                                          pm_runtime_enabled() == false
>                                          /* skips pm_runtime_disable() */
>      pm_runtime_enable()
>                                        device_unbind_cleanup()
>                                          pm_runtime_reinit()
>                                            pm_runtime_enabled() == true
>                                            return;  <-- skips reset
>
> Because sysfs unbind does not delete the platform_device, the unbound
> device stays RPM_ACTIVE with use_autosuspend set and disable_depth at 0,
> keeping the parent ACP PCI device's child_count elevated and blocking
> parent runtime suspend.
>
> The unlocked read of dev->power.disable_depth is also a data race against
> pm_runtime_enable() in amd_sdw_manager_start(), and against
> device_suspend_late() -> pm_runtime_disable() when sof_probe_work tears
> down on error during system suspend.
>
> Tracking runtime PM enablement with a driver-owned flag serialized between
> amd_sdw_manager_start() and amd_sdw_manager_remove() would avoid relying
> on pm_runtime_enabled().
>

