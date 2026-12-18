Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.69
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797593681;
	b=Z6cleKx3fQmTXsjct6ogewb5GrWfixwuFZ2+sghTlFT7Xr0N9QrxLFtqrgtO8dLb13ht
	 Llv66aM+0qCPYU6shCG5DIN5QyGizxgnrBnbZrU9qnlR9t1fhkZWrpdwwzmzTlIrKg6KT
	 wgoe4sANhaQFTamSXKrMczR6VMoKN4vTB3tQkOckoDzMP1zBrrL38Du4J+/n77TtIPWDv
	 2LjNX+/FEwgPRBWwKWq4GivL9YXH/DWoNiBRR5RIKgrm+rIlbZw++tLxeqrU2VtsW7pcG
	 k+dgUgIFOaekfV6nHax6elUK9Eg57NUiTDPunR3h2e4ljKDrc94sGmF+wyQoYa9W+aQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797593681;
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
	bh=KS9JtZgwETKFLX797h/iwsSzWWspzl2HDQ/2rWx64MA=;
	b=4JdEoEoRYXcCgwD7EOgCCKLs7wSHJAPpEYT1ZyqQeiJ/YwVxHLaXodxVIoQ5DPQ05kSf
	 q8KPpX9Fbzj8P5jSExJdeCwbtzBnFan1noIuuKZEb4YAVX5tvdbRxo3zq1gZPeGyBS37I
	 zkqTZTYm7SuLTXHHnQqS/nTe8NQFFRS3Gz+jRqiCHmm5UZwS5nkt4fFDUk9y5pb5X6PYF
	 2lQPXRZA3aVsqy3PvTLNvZBPV9+BVl4OAIlvhNR3bzawjdYOaldIHOpMBKe7MZZdPvLbX
	 nWE50tHy/Tev6/mD0wRIdVJI/UMa9h8f9W+lywMLiSAFX7sn6Re/H3wHVwg/HITn7FA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=3u0ixC+c;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.69
Received: from CH4PR04CU002.outbound.protection.outlook.com (mail-northcentralusazon11013069.outbound.protection.outlook.com [40.107.201.69])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8286606A32D;
	Fri, 18 Dec 2026 11:34:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8286606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=3u0ixC+c
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=cbF3SKEJAEagi3XkfmzmbAsjHjSaIg+tz793XuS/o7/UYTxhKTeKalza6RHLsnhXUksrjrUtJWAVO49tyo3iZPKiD6KDfhT/sc7iMQUf8Lks8cZ187I2VwruXYmejW0OzZFbo5OnYfY0/r7r952GE/mrGuMc+B8PCyAFDUmWsjgZE5pJ1gg7G43y2eXdb4DNINfZCfsd1ek3BlxHLhStPupdz9OeclqsIGhr4syNjlycddR5iuaUEc/AyWnhL1J8ho4xMiZDp9D98H4NhBVBG2RgqtEs4f1NlI9OQMZONKSHk/6I6MPCFSsDSUzMhiPWX4ZzWHiJh/dFSJ7EIMhDyA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=KS9JtZgwETKFLX797h/iwsSzWWspzl2HDQ/2rWx64MA=;
 b=l5TgnVCQzCyaQJjINl232UMoKtV1KgqDWL21N6+gSkTZEgKlgfZXyWnP3GSIwX1wI3nbG/X8BvMy4WxIK/UzRLmV3OSrmsakg0wItvib1vu1/dLy5TpLK0t8TXB/OzqdtKvghxGEb9i36c4Q+34zsHZv4zatl/6vZukkyIEg9P0O0B7Sg3fX6ZDqM3+mYl1o0AKRzdQjeWkfw/7AbZePw89IYVZtfr6nHTd2D8UCtrvgv40OIQrAIWo2vhQaFq5fUtH1WaoUm8kzKznEl9UWqrRkSvXOC4cshJnqeT+VBk3/DSE83/f478iAk6JgPAy8PnBBA/8OvTjoGuPp6ZytOg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=KS9JtZgwETKFLX797h/iwsSzWWspzl2HDQ/2rWx64MA=;
 b=3u0ixC+ceP3w0QT1aH0yko8qF8/iXmriGeDl2lpk2xM4aMVTF5fYcqwsxwn6dGM3Nqhnbdc7gC5dU6lDVRfuvsHNsAU4tP+vg+f+bVlKvhygjoyPar9PxaqWnHSUpO2L6KCzAmMcOJmyJoFWLKP+CffBqrDOzyaBtB8oWNFh/oY=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from DM4PR12MB8450.namprd12.prod.outlook.com (2603:10b6:8:188::16)
 by DS4PR12MB9561.namprd12.prod.outlook.com (2603:10b6:8:282::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Fri, 18 Dec
 2026 11:34:37 +0000
Received: from DM4PR12MB8450.namprd12.prod.outlook.com
 ([fe80::74ed:8531:324c:bb3a]) by DM4PR12MB8450.namprd12.prod.outlook.com
 ([fe80::74ed:8531:324c:bb3a%5]) with mapi id 15.21.0709.014; Fri, 18 Dec 2026
 11:34:37 +0000
Message-ID: <f3741775-d4e0-4add-a8c4-32fe2781b638@amd.com>
Date: Fri, 18 Dec 2026 17:04:27 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 2/2] ASoC: amd: acp: select RT721 SDCA codec for SOF
 SoundWire machine
To: Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>, broonie@kernel.org
Cc: alsa-devel@alsa-project.org, lgirdwood@gmail.com, perex@perex.cz,
 tiwai@suse.com, yung-chuan.liao@linux.intel.com,
 Basavaraj.Hiregoudar@amd.com, Sunil-kumar.Dommati@amd.com,
 venkataprasad.potturu@amd.com, Syed.SabaKareem@amd.com,
 Mario.Limonciello@amd.com, Richard.Gong@amd.com, Vijendar.Mukunda@amd.com,
 linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org,
 sound-open-firmware@alsa-project.org
References: <20261218083903.776845-1-sravisar@amd.com>
 <20261218083903.776845-3-sravisar@amd.com>
 <2a9838af-892d-4564-86c3-17fb8e047237@linux.dev>
Content-Language: en-US
From: "Ravi Saravanan, Siva Subramanian" <sravisar@amd.com>
In-Reply-To: <2a9838af-892d-4564-86c3-17fb8e047237@linux.dev>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5P287CA0004.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:176::16) To DM4PR12MB8450.namprd12.prod.outlook.com
 (2603:10b6:8:188::16)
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
X-MS-TrafficTypeDiagnostic: DM4PR12MB8450:EE_|DS4PR12MB9561:EE_
X-MS-Office365-Filtering-Correlation-Id: 16474297-257f-4ca0-ba3a-08df5cfae538
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|1800799024|366016|23010399003|22082099003|18002099003|10067099003|261021121427099003|261022105027099003|261022075727099003|261009223027099003|261028144727099003|261026140227099003|261102123227099003|261026121527099003|6133799003|11063799006|4143699003|56012099006;
X-Microsoft-Antispam-Message-Info:
	28M/vjRh4UvfjlzdemgrVupboVAbkupe8cJMaKjI0r5KtgPqRvwS7Zh/FxJ8YCqfts/90EiPafTOMetRpD1VJzJcIGlXAj1cdClFWQUfRy5zBHFQtoaFqqj2SMY7nV6G2sE8WoNYtP57SVUBpHFjy7sVwHez7UYZPJA6l1x2z2eVxMnLWETAOs7R/si4JkGwGteucgvGdmKqAb2TQTTvPeHiBeiI8wbLxLRFS7PvotjWjF658hW7EajB9oWsDUT2WCeacOOCGvNLY8zn1VCR8VUv252pjOhAvcaaxStLe1yTbLZPta0LV4BAXv1jmyL2dICN2grl0/mJlHUmaiYK9NWb4TEK+3ogiTF50eTfkCQDvSmaUr6E/PN0uabkgfYJkO1CL86bHm8FJsz61bNVTIACSVSucExEvj4P5KgbWhogv4yd13BIdiKNFnDS0PXIGAD79kAZpa88bmBoILrTv2NovbjhwERea4mRUyXqr9pAIpv5SlNFBPE2KjRFT9dX/LRxafJl1PuSaMxpB87VBm2qBu9i60pbOc9nfn8KI0Qtp8DkBO2AfPeiJ7PjvidxUFRdLQu53rTWbhczCesn54UChXfWHXEx8243No1GRka91MAaEus05BDcTCGjjr11KctK7rPeswQwj8EkVd/vU+WmGauX/zQc1fVhparYgVU=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM4PR12MB8450.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(1800799024)(366016)(23010399003)(22082099003)(18002099003)(10067099003)(261021121427099003)(261022105027099003)(261022075727099003)(261009223027099003)(261028144727099003)(261026140227099003)(261102123227099003)(261026121527099003)(6133799003)(11063799006)(4143699003)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?empFZHgwVnhyM21FbFV5UUFlTWxzMWFYMW5KcW0yUS93K2VXQ0J6ZHkzeTRn?=
 =?utf-8?B?d1RxY3VhSmYyZVBVK24zUVVDRWhYQTVvUFdKUmo2YXoxWU5iWDAySjhKQkNN?=
 =?utf-8?B?R0k3UUdHVk1yM3FockNnK21SSTZOSDkzWGJNaU9VR2xoTHE2aGMvQXZhVmdG?=
 =?utf-8?B?eSs4dEJnZ2FQdFFpNG8rTUtVME0xSnhxMXp6RGo0aVh5TEVuNzdVcCs0WmR1?=
 =?utf-8?B?UkQ3QWR4NnlOYUdXY0lRMC8rU1VkeHc2ZTg3Z3JaZlJFT3VtMG1lVnJsc0k2?=
 =?utf-8?B?Z3JKaHpMeTFaUkpUVHgxeXBoUVdOK05sMWtvUWh4VXc2RjlYTysvMmNsWDRL?=
 =?utf-8?B?RDRqaWFEYlBkcHVyamN4dnFFYWxoakNmM0VjdUlPNzBVbEppQTNXdXg2Z25p?=
 =?utf-8?B?R1oza2FQaTNvcHpnTzRPMzkyRjF0MVl1TkZsK2sreWFSK2pRNm5qSjJqZndS?=
 =?utf-8?B?Q0RmNzBUa1paRXNCVXNzTUJsYlZIcVZ3aytXMzFUdFhGUW5Mc0VpeWNSWjhM?=
 =?utf-8?B?ZXFPZnVORzJXK2tzMS9Ecm9YUFR3QlB0a3J2cmRYMW5IVVhsNkR3bDBOYk1H?=
 =?utf-8?B?V0JPZk1SM05zTzhjbEp0MG9lVnVJVGZyNzNUS0JKVGhXdE1VL0kyTWpBN00z?=
 =?utf-8?B?VEZKYWpoalJXODZJNU1sendtVTNQNjkyYUJXMHpBOWJqM1NyUThqSHFzeS91?=
 =?utf-8?B?clpLaE5oN1c2VW96TGYxNUtwQWdGRTl4blVGN0ErcDUvc1NnNnFJVWJPZnpG?=
 =?utf-8?B?cEVqTWl3NDNYV1hzRSt1eUFNc3JsVUs2N1JuZG1OU2RtbnRwcit6YVB3clFj?=
 =?utf-8?B?dDZlUGFHUXVmUXNtMGMrRm1TeUlhVG1ERjY1SVV1d1VGVzQ3U0MzNXpTU0ts?=
 =?utf-8?B?d3lzRUU3cFVBam9ueGZ4QkdrQXJLcTNEVGQxcUZJMnlVMG4weklZeWpQeVd0?=
 =?utf-8?B?Q3BhUGZVY1QydjYxckEzRnRkVHJPbTQxMFJZUmUzZjI5UWVZTW1za2E0QUsx?=
 =?utf-8?B?b3JzTW9hUUFSTUFWS3hNWHdEaGNLTnluTU9hSU5ST2Nwekxjem9SNk45MlBL?=
 =?utf-8?B?S3BIeTRHV0dHTkZKSmhOWVA5bUl2bnJ4UGdrZ012cXVPd3ZXMkNIUmJwbkw4?=
 =?utf-8?B?bFdza1l0OVFPNWwyQWl3ek1TV3E5MjZWNGozWnVZcFRDZ3NvYzRYN1RSajU5?=
 =?utf-8?B?OTNqVmVtRjZHdThtYm5ZQkRjMGxNOFRPVGhmSlJHK2dQajBaM0RlbXBXVlhF?=
 =?utf-8?B?SUZUYThPbEx3L0ora1ZoZitMQlZEKzZKdkViY2lvV3JXWHYrMjB4aVEvNTNm?=
 =?utf-8?B?NHVmS1lWZlVYODVVNzVkMjRDdUIyRWdpaE1ubDR4eWNtZW5jdTNHWVd6Uyt1?=
 =?utf-8?B?WGtiUDllYW5ScG5sNnFBWTZyaldwUjNOK1RtM09lTXo1R2NjZW5EbWdyQ0tG?=
 =?utf-8?B?VTBxUndRYit5ZTdHR1pUa3QvVW5kVFBtTnQzQ2ZLNVFvcVpNa3lwOVlveit2?=
 =?utf-8?B?VVB1a1YwWCswZ0JqbE1DME5mSExadHQ3OVpIOTNYd2srTDE5c29SdVkyUHZj?=
 =?utf-8?B?ZzluMUFhOHdHa2cvUENsRER6YjdHUTY1dkdiNkcyTTNzQ2NEMmJHN1dYTTFE?=
 =?utf-8?B?RmszRWZpZUJ6RG1PRnZHVE0wS25ZaFZRNzRJa21qR1ZYZjdEN0x3eXBWWmgz?=
 =?utf-8?B?VnZVMGpzeEZNVjZ5MnAxbjgzMTJuWTZoRzJzTHZISzVqNmhFSHI3Um9XK3NX?=
 =?utf-8?B?RFFwRGp1emNRMklLWFRhUElyWXlqb0U1KzdnTDlFcWlwVzRVeEJDbEhkODV4?=
 =?utf-8?B?V09teXVWWmllNmpnVWJZWXgraWVjUTdRQlM1bzJwRUtNSnlFU2c0c2xPbXps?=
 =?utf-8?B?OStqa1BiN0w3Z3oyQXl3clBwYnFRRENrKzlXSE92QVoydHpidmZNaDcwMTFn?=
 =?utf-8?B?a3k1WDRkeXpZOHpOWVNQUk5EZ2dKaVREWXBVc2lzR1BNRlNzWHNrM25ZWWVz?=
 =?utf-8?B?WjM4Q3pIajlHN3FYVjhleGhpZTZUM2lqL3lQSS8xOUFSeVlMeFQvZkdXdk5I?=
 =?utf-8?B?ZWcrZVN2a0xiSVhxNzAwV1VyWm5TNXZYMXpEaGZkbW5keS9JREFiLzNMR3pS?=
 =?utf-8?B?bXZUZ3pzdEVYeHIzaE9rTkNSY3BYSHFHNXdIazlYYUFaZ0VXamRYRDU0UlFw?=
 =?utf-8?B?QUozTWZ1M2JLTHdUOHlrUVB5M2R1MzJsZ2dnd2UwWndXb3dIdnh3TGVZUFo4?=
 =?utf-8?B?Zjk0b081aEVMWjVxRkZSaVEyNU9GUUQxblBRYmQ4UzZNMnhQdWpJL2I0b21Q?=
 =?utf-8?B?VFRvRjhOMGFEMUV2NEFZN2Q0VERZVGNRZFd3YnV3Wm91RHBJSzdkUT09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 16474297-257f-4ca0-ba3a-08df5cfae538
X-MS-Exchange-CrossTenant-AuthSource: DM4PR12MB8450.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 11:34:37.2970
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 9QQSxo89oO+JJGT8v6X9R7rS7rrzbLETftVBLyNXN1Q8bk4XSDX1O5+BUW8Rvtex54uI8O6sUnz1HosqDf9BTg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS4PR12MB9561


On 12/18/2026 2:57 PM, Pierre-Louis Bossart wrote:
> [You don't often get email from pierre-louis.bossart@linux.dev. Learn why this is important at https://aka.ms/LearnAboutSenderIdentification ]
>
> Caution: This message originated from an External Source. Use proper caution when opening attachments, clicking links, or responding.
>
>
> On 12/18/26 09:38, sravisar@amd.com wrote:
>> From: Siva Subramanian Ravi Saravanan <sravisar@amd.com>
>>
>> The SOF SoundWire machine driver supports platforms with an RT721 SDCA
>> codec, but the codec driver is not selected and has to be enabled
>> separately in the kernel configuration.
>>
>> Select the RT721 SDCA codec driver so that it is always built along
>> with the SOF SoundWire machine driver, as is done for the other
>> codecs it supports.
>>
>> Signed-off-by: Siva Subramanian Ravi Saravanan <sravisar@amd.com>
>> ---
>>  sound/soc/amd/acp/Kconfig | 1 +
>>  1 file changed, 1 insertion(+)
>>
>> diff --git a/sound/soc/amd/acp/Kconfig b/sound/soc/amd/acp/Kconfig
>> index 08577dfaae9f2..a3bff14026826 100644
>> --- a/sound/soc/amd/acp/Kconfig
>> +++ b/sound/soc/amd/acp/Kconfig
>> @@ -158,6 +158,7 @@ config SND_SOC_AMD_SOF_SDW_MACH
>>       select SND_SOC_RT715_SDW
>>       select SND_SOC_RT715_SDCA_SDW
>>       select SND_SOC_RT722_SDCA_SDW
>> +     select SND_SOC_RT721_SDCA_SDW if SND_SOC_SDCA
> nit-pick: can you keep the list sorted by increasing part numbers?
Agreed, I'll make the required change in v3.
>
>>       select SND_SOC_RT766_SDCA_SDW if SND_SOC_SDCA_CLASS
>>       help
>>         This option enables SOF sound card support for SoundWire enabled
