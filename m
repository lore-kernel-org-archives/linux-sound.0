Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.30
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796361317;
	b=kpT2GnXVlbpQf4H5I0l6lm8Z7430lXJFRSgjEp7BuMq48i/9gRDSyNPRHHId+Dy0+lWG
	 /bd956x9FV5BbBB4SY+1U9J7OdWRvJCn3/NEHfyB5E6gQi5Q+naeebRVI5ye+RKUshLXR
	 qBQelIBim0bZ1EEFc6esNf2u2av7N8atnwSB/NsN1kOrjbsa9E6DB4RFcSRQZuVyYGwvU
	 D2boUpytYhdwGLKx1eMrdbNgL3DUCY2y64D627fN6E42WpKuqnt4JYdpFKaeA1n/LePTC
	 39NWIFaEz5gXEjJXPpqru9H+u6ZYrcjvPJkeEkYN3V2XVBgMktC9pMsYx33ee3Z5mAg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796361317;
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
	bh=gLNZPfbBzcmqjq6zCYiqidhuqeQIIu2GFwgkTFapF70=;
	b=iHc6R4ab3ImEgzPNYLTbfZvAdqmd4b8QMOfU9fNROp66+U/Kl4yX7zg4M9dAECbxj2rP
	 bTDc8XnPYY+8e+qJrgV2WISoDPnv7oRVa5VjuHOgA6fZcLROe1+qHsATiyVUw2PLyPc+T
	 TSCWNNhuwRMTHTYWP7q6v1W8ufi6hrPW+yfvpKypdEnt6nTMglqPn30PxG9Gdl0q8pxNi
	 rG00BSfN35+o74hfvdrvMdaBbfUlMko/y7BS/fw4vq1E86tBIzHtaqaoEl6TKZMKm9jSK
	 Yvdtkf+AF8g3nia5tBYxSVS0bv6aDn9uNWFxZ0qsKOWJa4IiVnHkLIzffzq3nCWYViA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=ieE7eIYh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.30
Received: from SN4PR0501CU005.outbound.protection.outlook.com (mail-southcentralusazon11011030.outbound.protection.outlook.com [40.93.194.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4BEB606A322;
	Fri,  4 Dec 2026 05:15:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4BEB606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=ieE7eIYh
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Z0/ybQXnmdiMP9mDcwwLw9CpfvDiMjGFM/3qHX66WaBxdvzF8DoxRJkPkD6RNDP4q5cL8qCOguMT/CELKd2BXJrAqwF2lOZiCDkUbX/iaOgRgSdao/Vs67vOpoC3mEmoXAs9X3Biz8uhnbi3xChwtt9y5rE25iB0Orj2k2nlTkQ0eUYY165WfA89gtl3aBLt038aBq/n77HMVsSl+dhoGfRzyRT9yxp9fqdzewfb+hiGVcoFy3QyVUDR3mJ5/DiBDwghLDQM2gRXMSGZaGArWlU5w/VsxMtN9iNpR0m7xnOcxUCu3V96Cl+PCWE1jpKRDlbeFGsv5e/54/X/raV9fA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=gLNZPfbBzcmqjq6zCYiqidhuqeQIIu2GFwgkTFapF70=;
 b=g6WL0LIGtfwuzbORkeCWAgjgudOOGCRCV9/iS4T80FmYB6MOswni3swReM2aArdtx2R2M0j9ZmoBQ8nedH+YbWwBRko3mqf+mlKnAdtLDj+x/S+b0QYddj1bA3d2Lw0/qwNHiqcjELmiuqjOb8rdrUFZ7pIJGjUmGU1cOkgqA+Q+tv22XJFp9KkPMn2gvPgA9LPkjCxBIP/NdDknAdAYU9njv0sKeZMo3A1w8hYBvCV/9Lr/e5D2WGNglSZl9KWIyMB6m5TsWXSsyoLKZog5KJ0n/93moOoTO8JMNyzuv393UfdjvsdJNXSg6De26X3tMDR1EBMbOC7cDJ7QSBEiFQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=gLNZPfbBzcmqjq6zCYiqidhuqeQIIu2GFwgkTFapF70=;
 b=ieE7eIYhgp1WOpkIKL6MiSmleyTE4iUrgFfsrMIKjSGGeqVjxKgldXkje9qn+BVkkuvkjB30UTM2qCkXF8RBv4qE96/DZmmIKktoLgUIrfvPjKi7x3KIfZMOQrvONHyRb9YZGXX6Ni5uxM6ltZRKOIiDQ8qV9150ap8SpJAF8Yo=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from CY5PR12MB6252.namprd12.prod.outlook.com (2603:10b6:930:20::17)
 by MN2PR12MB4237.namprd12.prod.outlook.com (2603:10b6:208:1d6::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Fri, 4 Dec
 2026 05:15:14 +0000
Received: from CY5PR12MB6252.namprd12.prod.outlook.com
 ([fe80::ab00:d77:6014:64a2]) by CY5PR12MB6252.namprd12.prod.outlook.com
 ([fe80::ab00:d77:6014:64a2%4]) with mapi id 15.21.0688.009; Fri, 4 Dec 2026
 05:15:13 +0000
Message-ID: <db2ec08d-f9af-41d5-a361-208432c201c9@amd.com>
Date: Fri, 4 Dec 2026 10:43:56 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 1/5] ASoC: amd: yc: stop the shared IRQ before tearing
 down platform devices
To: MuXian Chen <a18165943161@gmail.com>,
 Venkata Prasad Potturu <venkataprasad.potturu@amd.com>,
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org,
 Mario Limonciello <superm1@kernel.org>
References: <CA+gYdc15PVpj_DvmnN+mEutMj=k4QXUwRZbOpk4=ioh-tdPi0A@mail.gmail.com>
 <CA+gYdc3DYp8VYtro_XTCP+C8ps_+r=Gguo5bWahj_Rpi1cmM6Q@mail.gmail.com>
Content-Language: en-US
From: "Mukunda,Vijendar" <vijendar.mukunda@amd.com>
In-Reply-To: <CA+gYdc3DYp8VYtro_XTCP+C8ps_+r=Gguo5bWahj_Rpi1cmM6Q@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MA5P287CA0175.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:1af::6) To CY5PR12MB6252.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CY5PR12MB6252:EE_|MN2PR12MB4237:EE_
X-MS-Office365-Filtering-Correlation-Id: 9e26935a-00d9-4815-a8de-08df51c59309
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|376014|23010399003|1800799024|4143699003|11063799006|6133799003|261009223027099003|22082099003|18002099003|260925021311599003|260925022911599003|10067099003|56012099006|261028144727099003|260925021911599003|261021121427099003|261022075727099003|261022105027099003|261026121527099003|261026140227099003|261102123227099003|261021123027099003;
X-Microsoft-Antispam-Message-Info:
	pkTjRbd6R3TgrqpoXMoVNzGrxjDYV0I0XGlONcHx/fHW6qBEjcnj1DBRq3H3gUSDo/ju8fGDkvDz6iT2iG8sjeQf7h6+87MAvVkDF6pGaW8KvC2ejb1j76VtbNls3powIAfcxZhG6Ce0drA6I93/98NdqSdLxYKYKfNiwn0jbWTo/LMdC+MkhJ/b7suJbbsXOZP1jDZlO7+OmKuPbHKmJxVk8HDQ5RHwmzs54VfEJvv6ZDi2jDrdat0tmvR9SR/8R3W6AvZYjLJ/1tXBJjYMKt0fntJx0lH0RvxyQAGQ16e2vfhYprQzDAdotYQwques8604R5ospD0TxzsivTVWtBey78ZC/LREtAR0QO0YY7SbQxu87dEHufXmI2eJ08Cp34AnwRIW7Ia7QXfVi88TqiIu4H2uPkHDJmfB1oxxfwoLjQ7j6Pp2TilxS1RBlhg3Erp+0tCnPeTPnLnmSslN8dj2AvV9GgjmPFZ25nZYQ7coNVnQ5dximrgaRnZcAFCfWPa+QB1G+4cKVmb267CZV7dfudEY98HOeD+vOHUBTdxEfV9SBEFl2iCUKm/EVHrxaeF53bYdB/mMRNLzqr158/h8ijZadZ/hGiDJVOtOs40CfcTGCkiVUg9J9O41QxQZFsfZe7c27Td87cPaIYSaBsbvZSTihtGHoJ1wfaMYlTU=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CY5PR12MB6252.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(376014)(23010399003)(1800799024)(4143699003)(11063799006)(6133799003)(261009223027099003)(22082099003)(18002099003)(260925021311599003)(260925022911599003)(10067099003)(56012099006)(261028144727099003)(260925021911599003)(261021121427099003)(261022075727099003)(261022105027099003)(261026121527099003)(261026140227099003)(261102123227099003)(261021123027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?eTMvOVkwWDhxUmNPUzFpNE9ZT0NvOVhaMW5mTzUxSTFuRWhlZ0hlZHA0ZlNp?=
 =?utf-8?B?SVIvaHU3bTNFbS9OdzJ5ckxQWldEQzkwK0d0WXV3c1YzL2tVVVZ0ZE03dWNl?=
 =?utf-8?B?ZU1SdEdmQlFIZ1RMSnZDbXVBMGtReEEyTmxoTVoxOE1tNUdJV0xRZUtOTktQ?=
 =?utf-8?B?djZpYkFFSUlkaGVTYlF1SzFTb0RrekxBR0NJcUxmcTVQYjZXeURFNVZsNkh1?=
 =?utf-8?B?aGIyNHZhR2Vnbm1ULzBvaWRXMkZHcU5JbkgzeCswYU5GV2NBWEwrME5tTzli?=
 =?utf-8?B?d0V5K2ROdEdCN1Zsb0VNSkx1QUM2ZVA4M0VTMHRZNE9VTVNNVG1UVmRwaVA3?=
 =?utf-8?B?ZEF3UWt2MFRzL3dwYUl5Sm50Qm5lbHovSmJXbW1zR2JJU1BRNStmL0JCRDRr?=
 =?utf-8?B?Vk5CZy81M092MlNFVnNRYnA3b0dsblB2YU5FL2tCVGh3OEpHVTV3UHVrd0F3?=
 =?utf-8?B?d3V4MURZQ3gxTUdIKzVXa0FxRGZlQTNXVXEzNm0vQTkrb1RxN1JRTHErZXp5?=
 =?utf-8?B?UmZpcVh0alZlUUpiS21QWEVFc25iMWRRMTQ4WXRPdGR6N09WYXh3Tzd4SldO?=
 =?utf-8?B?QmtXSExjZEZLazVjYzlVbzQybW9sNDNzVlhWbjhUL0pwbUZXR1V5cHdPYXVI?=
 =?utf-8?B?cHVoYTcrRGJvWkdPbDhvS3Mvd05xS1U2WmljNlFMTGVsU2tCOUxsRE44bWVi?=
 =?utf-8?B?OGhlUkxJM05Ebjh3Znd1K1BsWWdrZHBlSVFSQzI3d1NxZ1gxSHhabGpSV0hm?=
 =?utf-8?B?UzJ3QWM5azVwSnExSkFsdjJtOG80N3AyNlV0N2RDUlFGN05Sa3B6T0p3cFBF?=
 =?utf-8?B?MXRBUU51ZnplN0phditSMyswZVluSXJvRjA0bHBvRTE0ajR0c2NRdUNLdThQ?=
 =?utf-8?B?a1JiZ1U4T055YkJiM3ArMEZ4TDJuYkQ1bUcwZ0JYNjRjR0U0aFlTWk5kSysv?=
 =?utf-8?B?N0tkdUhXOUx0ODdNaWNZckFaSldRMzJLUG42b0NvNWIvRXcrU0NLajlHOVM5?=
 =?utf-8?B?VUlsK3E5MzhqKzRKWHhEVFJnbmxmMGtnK0hhMURhY01lMjBQK09sSGFzYW9T?=
 =?utf-8?B?dnBvUnFjSWpkRVFPUnJSSncrQm1YR2ZMMGdJSWpuaU4xSUI3ai94aVpXTTBp?=
 =?utf-8?B?VjF3ajFqWkIxZVBDc2NXb2JhTjc2VkduRFJpMnNNVFhPSHFHTWY2RUFvbVUz?=
 =?utf-8?B?ZFd0ckJhc0lyQUxpNVFYYmFIN2R3N2p0dzZLWVB6amphOVo0T1BsUDRuaDhV?=
 =?utf-8?B?aUdPRENaZXAxZkI5WWFqZCtzR051S3RPTlhpOTVVS2Q1UDBZTHR0emQvSFdm?=
 =?utf-8?B?Yzd2cEtYOWNKeHBOcjY2b1NUNGs1SDJEbkI1QXExVlFkUVlyanVER1JPOHM2?=
 =?utf-8?B?bWM5QU8xMGhSWDQ2ckkwZU82VmN6QmF4MUs3SVl6eTNHQlREK2JpeEZsekh2?=
 =?utf-8?B?ekJFeERSeUNLWEJoQnFlblJJOCtoQTU3bkdLOStrUFc1M0JSaG8zQ2doSXps?=
 =?utf-8?B?Rzl4RGk5VzFIUEhqWWJLU201Yld1QnhZRVhNZWg3Wk5POXFrZHQ5dW0vSTc5?=
 =?utf-8?B?MjNxckpBV2hUdkpiS29ueVE0Mk1VemNsMEk2eDlOZEJVVkozdlBnY3lqU1Jm?=
 =?utf-8?B?bVZIbkIrZ3EwKzRrd2ZxUXU1R0F3RnRWeHdMNW5HalZtbVNpR2R0L05Dd2hx?=
 =?utf-8?B?cnFYYVZCTnZmZXpYekp1QU4yMWFlNUl2Q0JSOFdwK09aektvc2NUYm1icmxp?=
 =?utf-8?B?eTFtOUZSZmtUdHBLTHRDalJXdlpVZXRManJ6cTlRc3p5MUVIenluR2U0cFBD?=
 =?utf-8?B?TzVUZjRwV1UyTGtUUFFzMVJkbEZ4TllnL00rZ29JSDF1NVp4TjREZHFITGZn?=
 =?utf-8?B?MGtrTjVKOW8yN2FKdWVBNXNIaDRpaGg0dmhyZ3hNWWtjQjYwcXh6bHRtRDRw?=
 =?utf-8?B?M1h3SmhscHBQN0FNU1p5TEMvZjNnM3pNV09BZlQ5VlM3YWhMU2dYU3NJTEgz?=
 =?utf-8?B?ZU9pREMzVnoxMVNMWkFKTGkxRGhpQldwUVNidzNyRjVVaHI4ZG5RMm10b0Vk?=
 =?utf-8?B?QmMrTjNjYjFZaENtTkhyMDB2b052eW4wWUZsaUNoaXRMWmdMclJseXRobUZY?=
 =?utf-8?B?SnlGY3lsL2ZBYk9ZTGt5cW15Vnc1OHRjcnBkNjBBUVJQa3E4YmVTNXNGbjk2?=
 =?utf-8?B?OFk5WGRkYnN5VFo2S09pbStsSGE0dXF6cVBmQktFMnlHYzdGN3RxdmFYdXJh?=
 =?utf-8?B?eVVCUDNpeU5kNzI1Q0ZzQzlzcjJVbFJSdVRvQXVrR0dzTldmcjkxUzN6Uk5E?=
 =?utf-8?B?REFQYk4wR0dReFZNWWRCSGZkMHR3aU04eDBHZjc2Q3EyR2Z5NnJQUT09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9e26935a-00d9-4815-a8de-08df51c59309
X-MS-Exchange-CrossTenant-AuthSource: CY5PR12MB6252.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 05:15:13.0771
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ut9wD/vJjaS4hOoA5bnT8m5Bu60wgbshM5lblHDAk/jY4/a9n2uyCK4ho+rYrtq/YzUCNQ8EBMWKh3Ckt30vvg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN2PR12MB4237



On 12/4/26 00:00, MuXian Chen wrote:
> [You don't often get email from a18165943161@gmail.com. Learn why this is important at https://aka.ms/LearnAboutSenderIdentification ]
>
> The IRQ handler dereferences adata->pdev[0], which is freed by
> platform_device_unregister().  The IRQ is released only afterwards via
> devres, so a spurious interrupt in that window dereferences freed
> memory:
>
>    BUG: kernel NULL pointer dereference, address: 0x10
>    RIP: acp6x_irq_handler
>
> Disable the interrupts and release the IRQ before unregistering the
> platform devices, and return IRQ_NONE if the drvdata has already been
> cleared.
>
> Signed-off-by: MuXian Chen <a18165943161@gmail.com>
> ---
>   sound/soc/amd/yc/pci-acp6x.c | 9 +++++++++
>   1 file changed, 9 insertions(+)
>
> diff --git a/sound/soc/amd/yc/pci-acp6x.c b/sound/soc/amd/yc/pci-acp6x.c
> index baf2baeb9952..a961e38c25ef 100644
> --- a/sound/soc/amd/yc/pci-acp6x.c
> +++ b/sound/soc/amd/yc/pci-acp6x.c
> @@ -133,6 +133,8 @@ static irqreturn_t acp6x_irq_handler(int irq, void *dev_id)
>          val = acp6x_readl(adata->acp6x_base + ACP_EXTERNAL_INTR_STAT);
>          if (val & BIT(PDM_DMA_STAT)) {
>                  yc_pdm_data = dev_get_drvdata(&adata->pdev[0]->dev);
> +               if (!yc_pdm_data)
> +                       return IRQ_NONE;
ACP uses line-based level-triggered interrupts. ACP_EXTERNAL_INTR_STAT
is a write-1-to-clear register; until that write happens the interrupt
line stays asserted. Returning IRQ_NONE here leaves PDM_DMA_STAT latched
in hardware, the level remains high, and the GIC re-presents the
interrupt immediately. The handler fires again, sees !yc_pdm_data again,
returns IRQ_NONE again -- this spins until the kernel detects "nobody
cared" and hard-disables the IRQ.

The fix must clear the status bit before returning, and return
IRQ_HANDLED since the interrupt did originate from this device:

         if (!yc_pdm_data) {
                 acp6x_writel(BIT(PDM_DMA_STAT),
                              adata->acp6x_base +
                              ACP_EXTERNAL_INTR_STAT);
                 return IRQ_HANDLED;
         }

>                  acp6x_writel(BIT(PDM_DMA_STAT), adata->acp6x_base + ACP_EXTERNAL_INTR_STAT);
>                  if (yc_pdm_data->capture_stream)
>                          snd_pcm_period_elapsed(yc_pdm_data->capture_stream);
> @@ -355,6 +357,13 @@ static void snd_acp6x_remove(struct pci_dev *pci)
>          int ret, index;
>
>          adata = pci_get_drvdata(pci);
> +
> +       /* Stop the shared IRQ before the platform devices it dereferences
> +        * are unregistered.
> +        */
> +       acp6x_disable_interrupts(adata->acp6x_base);
> +       devm_free_irq(&pci->dev, pci->irq, adata);
> +

With the remove reordering in place the !yc_pdm_data path in the IRQ
handler is dead code for the teardown race. The sequence is now:

   1. acp6x_disable_interrupts() -- masks HW interrupt generation
   2. devm_free_irq() -- releases the IRQ; synchronize_irq() inside
      ensures any in-flight handler has returned before this call
      returns
   3. platform_device_unregister() -- tears down pdev and clears drvdata

After step 2 no handler can run. drvdata is only cleared in step 3.
So the handler can never observe !yc_pdm_data due to this race.

If the guard is kept as a defensive check for other scenarios (e.g. a
pdev whose probe failed and left drvdata NULL), it still must clear
ACP_EXTERNAL_INTR_STAT before returning, as described in the previous
comment, otherwise a level-triggered IRQ storm results.

devm_free_irq() is not needed here. The IRQ was registered with
devm_request_irq() in snd_acp6x_probe(), so devres already holds the
release action. Calling devm_free_irq() removes that action from the
devres list prematurely and breaks the devres ownership model -- the
IRQ lifecycle should be managed entirely by devres.

acp6x_disable_interrupts() is sufficient to prevent the ACP block from
generating new interrupts before platform_device_unregister() is called.
devres will release the IRQ automatically during the normal unwind.
>          if (adata->acp6x_audio_mode == ACP6x_PDM_MODE) {
>                  for (index = 0; index < ACP6x_DEVS; index++)
>                          platform_device_unregister(adata->pdev[index]);
> --
> 2.56.1

