Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.198.36
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796877590;
	b=c1cGTEnTa2jEhnlN19XduJ2DvAPME1ZOeicouYaGxgUrcxz+adbYg8LupdAH9guv584U
	 Fq9fqZhNyxLXiCSyIJVYmUKCrwNj1srr9xZp/NbEOPEzMAYOb+cmoOJanFeTFNrX04S9l
	 /mE8wkpeU1JRC6vROYLuMjXy2wRo2pDqFa35QSxsKg/j4Tp3uStPL4w7Pukqybiw87F7E
	 2PXMFAOuF3N/Cy+oXNK/Yk/ye7jTCWWZ78FYcGj2mffdwtCnFslE2KtOhRYOcj03bFvir
	 uGRf3jzehkhjImIn3WQ+/tvjoa35gk7uVgFgiKiQscghvJfLKIpfZdk0/c3/6NkHeug==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796877590;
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
	bh=YP92tb1eGUX+/hit2LoAijmZt/x2X6zjjGPQCTWwjwY=;
	b=Lqs6LbXv+bTT6qQQ9uQV61FgzcaZC102FF4lOrl5qBfpxr5R1DmvGpfOPqn/Uqy2rcy0
	 7ZwycMLyZha5I6WuXhhAy+foXrOrcWMhZaS2eo558ptU00KamYYauf0TCEocFYA48X3IP
	 7IzN5U/bTxxHLdcek0EN+gdDLfTZjS0luwsIHNwKXncQhdE+aLJ8f9cM08HTbcUd5XPvr
	 joraaW3qeK0QGkH0G+qvxg2FbRHM8wDbi71TxYjXfwjGKJPl6A/kqJEWz3j0kdTU8PtTC
	 5Hz77u2rZ3yfnk65MFdjVPnnsKZs2KjKkvDET14SqDspbAek6WW3C9THOUxWajI/Jvw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=sqF4QqXo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.198.36
Received: from CY7PR03CU001.outbound.protection.outlook.com (mail-westcentralusazon11010036.outbound.protection.outlook.com [40.93.198.36])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 704A2606A31A;
	Thu, 10 Dec 2026 04:39:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 704A2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=sqF4QqXo
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=FczRavJj5hc+QZJ4UHRpOV5hF2KOusawumQw8EvbanwSq5nuJm4o/Tl1gBHq2SDcoIPTE5+fOZp8L7r1LYeJt02qba4Ux+TeZN1OBFF1F7gGGCEsTVUrSg8BTr3jI4eH2NNzLl2eMzll2gR72dnY5LgKxehEanUuipx/ClDpWt+d2tfI+poDkk0LhrcGtldYejto4vra2NctIcP6SsEAkRDNq4BYtoBeXEbkam0zg0kSZzR7ozrf5KfIoFM0Add9l8I4jmpgpOA00S0c1TrIH7zSZ5+MR8dvohGtgcJVsQViy4RKlb+jPTAkF9TA3jpJY9EaL+LgZm5g80lfyQKtQw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=YP92tb1eGUX+/hit2LoAijmZt/x2X6zjjGPQCTWwjwY=;
 b=vGYUZ3YO9b+cl3t2K20FGg3mvJlfhrGt5i/JcMC7mZQ4SVkolV2DbApnl7jJkg3sgTaZSgXIWIGOxreZr+k6anhUVaZ/v/25XD9lCb9zPxejfI0ZZE9Y4rsZMK2FGmqKmXj9Vlcw9tNj0FD4F9UjiQYlSkAN6eC1Tr4oaYAsHNLoqsO7I0Fg2f6AiuxxijXJVBp7Kr2PDRlfm/HBCInDG/FH7ywoEq5VDknnULNN4nvOdiU0CuGVdlZn65TLk79j0+/tDIerEVWQuM1KRil3YemyyJkNvc58PBAvFPgaBX/zxQn+pSRElJ8QFX6UPIG+IgurDBnUcRQNwRr9YmGneA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=YP92tb1eGUX+/hit2LoAijmZt/x2X6zjjGPQCTWwjwY=;
 b=sqF4QqXo44WoE63KjstDTPgb23DkXDWx2g86E+q4Mwm/aVwqwFo8zazWbe9hKpFCsFfBzlygFL/Js5N8pTnUwZzxxqY9DOG4VPXUq6hTphLqPf2mkqv6HcvVwN6zuGKOpXX4TXlKfcDZNan0LqC86Rds5kwi4Uzar/Q8MgtIBI8=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from CY5PR12MB6252.namprd12.prod.outlook.com (2603:10b6:930:20::17)
 by CH8PR12MB042578.namprd12.prod.outlook.com (2603:10b6:610:707::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Thu, 10 Dec
 2026 04:39:44 +0000
Received: from CY5PR12MB6252.namprd12.prod.outlook.com
 ([fe80::ab00:d77:6014:64a2]) by CY5PR12MB6252.namprd12.prod.outlook.com
 ([fe80::ab00:d77:6014:64a2%5]) with mapi id 15.21.0709.009; Thu, 10 Dec 2026
 04:39:44 +0000
Message-ID: <68b312c1-f558-42d2-9357-b00ba837a75e@amd.com>
Date: Thu, 10 Dec 2026 10:08:19 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 07/10] ASoC: amd: vangogh: Use devm_pm_runtime_enable()
To: phucduc.bui@gmail.com, Mark Brown <broonie@kernel.org>,
 Venkata Prasad Potturu <venkataprasad.potturu@amd.com>,
 Syed Saba Kareem <syed.sabakareem@amd.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>,
 Takashi Iwai <tiwai@suse.com>, Kees Cook <kees+treewide@kernel.org>,
 Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
 wangdicheng <wangdicheng@kylinos.cn>,
 Chris Bainbridge <chris.bainbridge@gmail.com>, linux-sound@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261209133619.1215-1-phucduc.bui@gmail.com>
 <20261209133619.1215-8-phucduc.bui@gmail.com>
Content-Language: en-US
From: "Mukunda,Vijendar" <vijendar.mukunda@amd.com>
In-Reply-To: <20261209133619.1215-8-phucduc.bui@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA0PR01CA0121.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:11d::11) To CY5PR12MB6252.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CY5PR12MB6252:EE_|CH8PR12MB042578:EE_
X-MS-Office365-Filtering-Correlation-Id: 47b0df6a-2762-418a-cb69-08df56779c83
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|366016|23010399003|1800799024|56012099006|11063799006|18002099003|4143699003|6133799003|22082099003|10067099003|261026140227099003|261028144727099003|261009220027099003|261021121427099003|261009221227099003|261009223327099003|261022075727099003|261022105027099003|261102123227099003|261009221727099003|261021123027099003|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	KP3J0BTANu84J/1VbNGChbLnhqtaNObaN3OSJeaPb7Y5irwgEFdUcOCnP1brBuQgfvkPN/7eBwgtRI0tiFSSriDjefcWoc63WrzsSc3b3YnprjIf3VXqjXOdu7IQlm4edkFF7x02t0pQ6U2m1+VTBc6je4lwYx4ax/04yxyQ5gaPNZyLfxgmDFKP+MLBQ+ZT+cviR/kedCVixlQ/IatU+dpqDHHJHJ/UeDXKLQZWFOWPA5ZyNZUhJlLPPiYfO8VS1p8YViZbIqLKyXoPBR9fMT/rdcgL+rT449ALI8rUSDmrIL4w+tD3y5msj8sRoptqnm9N/GGlm4GYgHWygg0bdddv65wHR3446AD/todq2PyUVmQcBUdk/sGltFO/CT9Yn0R6IrjB4ZBv3Sj2EjNiknvCxZhjUZQxqtQTunKLwX6QRC9cxBhUo8tTDNnKi4tpwwCku0QaQltto+H6EYOQiVxG1lSSbxmcLptbrlG75HUrIFiYPH1mB//VpOn5lvxq3NpmFdwKkcIphTSQXqaiU65pxcGM45T6avKirjVY3piMer1NvePwuJUHwsUtAuSvG4imFwHNhe45NRaxTCAmprVOg28yepHSIomvQbtdDU+cHhFdqAv1KaCLw9eiD/jbgSM7VcYwSZrRMrto2re18OmTDU1SRyUQDtqq8jR8JEQ=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CY5PR12MB6252.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(366016)(23010399003)(1800799024)(56012099006)(11063799006)(18002099003)(4143699003)(6133799003)(22082099003)(10067099003)(261026140227099003)(261028144727099003)(261009220027099003)(261021121427099003)(261009221227099003)(261009223327099003)(261022075727099003)(261022105027099003)(261102123227099003)(261009221727099003)(261021123027099003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?VXFPbjFiOTF2TnVYY1FkSDBwK1JUSGJFNjV3dkVrVFhVd1d2M0lUUEcxWEhD?=
 =?utf-8?B?Q0xEUUp2c1Q5ekNaNTl0L0dYcjRvd2lRYXZlQjZ4cVlGNDkwOGVaMzR2VU9N?=
 =?utf-8?B?QVU4VVFXZ1JLb1RRN1ZKci9TOVhLaVlJZ1p4MFFoUWJva1NsVFpEOXRDN05V?=
 =?utf-8?B?SnE5VXBhRFprSEc3ak1ObU12cjZFYXc1WEVudWRTQzJMNFVYb2VvRnN6Lzdq?=
 =?utf-8?B?RWVmL2kzb0NDb2J0YzViME9JRHMyejJKSFo5ZUVOdFhUUjdxT3pZYUt2bnZj?=
 =?utf-8?B?eTVZU1ozd1poK3l1amFYdE85RWo1WUgvdDlTWDBNK0xHMkRod0kxaTJHa1Ay?=
 =?utf-8?B?V1BnaHVaVHpibjA2Zm9oZG42eGZBOHkrRURVamlhcUt3SU95SzA2TkZhNHJN?=
 =?utf-8?B?TGpFRVRqUzkyODBnQ3BnaHM3elhjWjA2U0hSQzNsVk5qc0VLWkdmUWs0Mmxp?=
 =?utf-8?B?REhJd0xoSXg2d0cwOUx0TVErRFVjUXh5TnRpQ3Yzc3Y1WHRBcXhMdnovWTFs?=
 =?utf-8?B?MDhjamhhSU1aYnhFT0J1M1g4QlNjb2V2MUxQcmJobC9odXlhOXBEMDl5OWdK?=
 =?utf-8?B?Mm1TUmFCekF2K01nUit4THJZR3NSOGlHOEh5K2J3KzM1OWt5NmhsOTRvbytu?=
 =?utf-8?B?YmhjdUpqUmc4MjFxcmd6TTU4ZFRaOTdVK243UllpMVQ4L1AxRDk3cUFrNU9k?=
 =?utf-8?B?VXZXd2d0bmdmMzRXSWVJRWxvOXJXaW5zSDB3TWdrM0RsWU9sZnBHL0hZWmJY?=
 =?utf-8?B?UTRSTThDRENLckF6QmRMUEtoanAvV1Z1UFFrQVY1Z3U2VXoxZzFXdWtVekVW?=
 =?utf-8?B?aUs0Q1pSMWkzajZQZkFMMDRza0xWOUpSbHNLaWJqYXFndFNEQm5waTR3V2Zo?=
 =?utf-8?B?QnVULzRJNEFNMkt2SUFJMUVTSFhLaytwVEpHWTBiaE0yTVZaL0I3MTJhVm45?=
 =?utf-8?B?dWVSZkVNalg2dW1Cc281ZUtvU1J6Nkc3QmNoL1JnN1IyTythUzh0eHBnNzhq?=
 =?utf-8?B?Y0xzVzhLaGhCbEJKcEwvOURGSFNwOGU4ajV6UmJ3V1pYZFB3MjZjSHVYeXBq?=
 =?utf-8?B?RjBpWGNxRjd1MHFqNE5PQkZDVXM1WGhUeWRuTXBHSWlRNVFHNzBVd2htUUpY?=
 =?utf-8?B?Z0x0WmlrQWZPZU1QMC9lSGF2SVlKYVNzWWExNG9yREk2aWp2NDEza1JVLzR6?=
 =?utf-8?B?UzByWUpKTE4xRFVMRVFwelo3MTVkQWl6M3c3bnQ1d251VXJjS2lqdGFCTWxa?=
 =?utf-8?B?Z0w4bitlQ04xZkV1Znl4WmRCbUpvaFF6QVVsaFF5ZWdXcGxhNFJqMGFBeFgr?=
 =?utf-8?B?K0FyOHdRSXMvaEtGSi9qYjk1Y0NLVEFvKy9UdFh5eTVwb2ZpV1BkRkhNOENS?=
 =?utf-8?B?WTNrUnNDTE0vZHplZWo5dmpaTUtZL2pyWHM2OVY1akRRK2drVWtVTE5hSTBp?=
 =?utf-8?B?L09DUWU2Vk9FSUd0YWtIbWJvYUxrYmN1UDhyQnhHZ1EraXl0YVBaVWF3RnVr?=
 =?utf-8?B?dG9TcFhEZzN1K2VCWWVNWXo2Wk9QU2ZQaGtOemIrUXRnV3VIT2E4c2hnaWlG?=
 =?utf-8?B?SE15eC83QU1NTWJQMlR0V0REK1hlUDlrMTBNdW1WU3YrdS9ydFZJUXBQMXhR?=
 =?utf-8?B?aG5XejhNdm9kUE5JVTZ0bnNSaHFteUszMUx3Y2NpN29iZnExaWhlSHoxeXFL?=
 =?utf-8?B?d0JYYVRUUXBJU2JTMkp4RTNPc1cvdm1RejFVZFRpYm9wL1VpYkIrZG9sZjhl?=
 =?utf-8?B?dHdtK0NDbFd1cmlWeldTTytLNFVzQ1NmWHJmNk5jdGU1ZHp6Ui9zT0E5YnlP?=
 =?utf-8?B?bjJKMjZkbjZ2Tjlhc2VERUprc0VaMDUwakVBWHZUd3F5YjMwSFN3Qm5hS0h6?=
 =?utf-8?B?UVFuMHRGOVZnbVh6OHZVeG5LOGtGQW1EQy80c2tpanJUcFAwRURzZ053Z3J1?=
 =?utf-8?B?RnNjY2FLQ1h5WjJCcllSdnJrdEpyTm51Y1orNzhNVTlzVmVYY0RBVEtNSWRU?=
 =?utf-8?B?MU9KTTNyUlh5dEhEeGQyZWJ2K0xESjNMa29WSGN4L1FvWGNkZUFTdmY5cjYr?=
 =?utf-8?B?c2VxR0tISm90VDlpNk9PODVnK0hGZ2t0Q3E4dXY5T0dHMjVwTkpOckxXei9T?=
 =?utf-8?B?MVZEVFRFcW42V1RrMlYxTi8vcTFmMk5zbnJTTkZwdGNUS2REeG41eDFZOTk2?=
 =?utf-8?B?dnBYcHV2NHVEaE11V01kcXNDUllkM1BqVENxVit3d3JyckdzM2dYalZEby8y?=
 =?utf-8?B?clVCeDd6VmUvTHBlU295Rm1uQ1loUmQrNDRUNjREVDZBcHF0clBIYzNJNHVK?=
 =?utf-8?B?QmY1ZXJ6TWNpcmZxcVg1bzVKQ1J4NnhSUkdZb0pscFhHNE82L3d2UT09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 47b0df6a-2762-418a-cb69-08df56779c83
X-MS-Exchange-CrossTenant-AuthSource: CY5PR12MB6252.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 04:39:44.0449
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: w3LkjguD90FRlhTLr1qufscI0vsAPKrLpgMnLPjUbtOQSfkFWKfw34kfOwLMjJjT0jmfjSh4qxs0HOgRthrZGA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH8PR12MB042578



On 12/9/26 19:06, phucduc.bui@gmail.com wrote:
> From: bui duc phuc <phucduc.bui@gmail.com>
>
> Move runtime PM setup before component registration and use
> devm_pm_runtime_enable() to handle runtime PM cleanup
> automatically, allowing the remove callback to be removed.
>
> Disabling autosuspend during devres cleanup can runtime-suspend
> the device and clear ACP_EXTERNAL_INTR_ENB. Set it again
> before pm_runtime_set_active().
>
> Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
> ---
>
> Changes since v3:
>   - Move the ACP_EXTERNAL_INTR_ENB restore before
>     pm_runtime_set_active().
> Changes since v2:
>   - Move devm_request_irq() back after component registration.
> Changes since v1:
>   - Enable runtime PM before registering IRQs and components.
>   - Restore ACP_EXTERNAL_INTR_ENB in probe functions.
>   - Remove redundant error messages.
>
>   sound/soc/amd/vangogh/acp5x-pcm-dma.c | 23 ++++++++++++-----------
>   1 file changed, 12 insertions(+), 11 deletions(-)
>
> diff --git a/sound/soc/amd/vangogh/acp5x-pcm-dma.c b/sound/soc/amd/vangogh/acp5x-pcm-dma.c
> index 8b09e66610b5..df708da12cd5 100644
> --- a/sound/soc/amd/vangogh/acp5x-pcm-dma.c
> +++ b/sound/soc/amd/vangogh/acp5x-pcm-dma.c
> @@ -400,6 +400,17 @@ static int acp5x_audio_probe(struct platform_device *pdev)
>   	adata->i2s_irq = status;
>   
>   	dev_set_drvdata(&pdev->dev, adata);
> +
> +	acp_writel(1, adata->acp5x_base + ACP_EXTERNAL_INTR_ENB);
This register write is redundant and can be dropped.

> +
> +	pm_runtime_set_autosuspend_delay(&pdev->dev, 2000);
> +	pm_runtime_use_autosuspend(&pdev->dev);
> +	pm_runtime_mark_last_busy(&pdev->dev);
> +	pm_runtime_set_active(&pdev->dev);
> +	status = devm_pm_runtime_enable(&pdev->dev);
> +	if (status)
> +		return status;
> +
>   	status = devm_snd_soc_register_component(&pdev->dev,
>   						 &acp5x_i2s_component,
>   						 NULL, 0);
> @@ -413,17 +424,8 @@ static int acp5x_audio_probe(struct platform_device *pdev)
>   		dev_err(&pdev->dev, "ACP5x I2S IRQ request failed\n");
>   		return status;
>   	}
> -	pm_runtime_set_autosuspend_delay(&pdev->dev, 2000);
> -	pm_runtime_use_autosuspend(&pdev->dev);
> -	pm_runtime_mark_last_busy(&pdev->dev);
> -	pm_runtime_set_active(&pdev->dev);
> -	pm_runtime_enable(&pdev->dev);
> -	return 0;
> -}
>   
> -static void acp5x_audio_remove(struct platform_device *pdev)
> -{
> -	pm_runtime_disable(&pdev->dev);
> +	return 0;
>   }
>   
>   static int acp5x_pcm_resume(struct device *dev)
> @@ -504,7 +506,6 @@ static const struct dev_pm_ops acp5x_pm_ops = {
>   
>   static struct platform_driver acp5x_dma_driver = {
>   	.probe = acp5x_audio_probe,
> -	.remove = acp5x_audio_remove,
>   	.driver = {
>   		.name = "acp5x_i2s_dma",
>   		.pm = &acp5x_pm_ops,

