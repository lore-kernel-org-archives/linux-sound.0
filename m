Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.17
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796364541;
	b=JCm+smY7ksyXGPC2QEgjhorkS5UtwToSz/z3S3+Bar04nonc0Ra63tQ1JwhP6vc+jkdC
	 gT3bSuAwolO0Z2Icn0t5br4rrJWQvDOnaQJlL1CBjnu4BASOhoZ47A1IWqdBHT29wnsGc
	 I5dA3/l6tw00iL6fdo+J/Shy5l+SosvgjknnH2w5iYWhT2tUrE1d16bpFF8xFOMIVaIqE
	 TCLSGlidHvs/3tIgkZDuV3CBkgq2Cc8RwtHiGOGXXW762/6feaOgQmMY3cAEI7GaklMmz
	 +6EuN32ZtVtn00u5E2t2ami1EbmxChZ5uu2fNqT45SINxvKu5wgQzTc3kEfNxV63rUw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796364541;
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
	bh=5goXSSBgp/HeqcbPQJM6SNGnPxm94TLuidOFiaUShnk=;
	b=NU/SDesTbK+Lt/HU/jmQOl5PcjoMcrgiEFknlKxlmggDdNjojMFXWurSqBwX8A/yEUxE
	 YRMyeZNtTqDvTD5zGdi6d0XORuBpdi74VWg662z2B98hebvBF1Mpy+uw5xXFLWrvPZQH5
	 BqtQuYDS/17K1hd/Gxrd07XkOsWeM8/5TlhVi5rxv4+cI0WhZzi4B8ADNZCoAnZBvEdHP
	 yJKQVU8d0OG88phGllZo4w/ZRPsUf6KGXcbgqfu11rcYpMff5rEwNEpOVW3AtQLGXuK5Q
	 ws6/bKTDpoN/I8+vGJ6IWccqRIQOs8JZevBvk6/6JPrb/Ba6OhlxE8R0YOezlC52pIA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=iWSgT3er;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.17
Received: from SN4PR0501CU005.outbound.protection.outlook.com (mail-southcentralusazon11011017.outbound.protection.outlook.com [40.93.194.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2E0A606A322;
	Fri,  4 Dec 2026 06:09:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2E0A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=iWSgT3er
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=snO4NVcT0eF0OFoMNHcywm1qsd+cEqqx7MacqvFXufP9E3jEWqw7l3NYpYqaCIwI+oV/dWPm/PoQp/AQj6uv9U6S36E0IE9AZDpZXpdglFaPd1Qsl63ZqPOV6Anfsnriov6hPJL1aPawWX8xF+LY/DLDxQTGBCpS4HzKjOc9Q8ZlQ+UhT4XcHmOljBRN/qBIWCAbtmmoyfPdlL4GdMMNqJp4j6ZVQMqR60Idcvm6tjz7sr4XJsTfRgSk1GNKQ7ywmV4fXa6I1gEcWMSiTY0g2FP71m5paSg9SQrvFlUQouhU5IvsJWUY3fv5z/gJSnGVu49IaHHhi7e3Stu+Iv/iwA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=5goXSSBgp/HeqcbPQJM6SNGnPxm94TLuidOFiaUShnk=;
 b=m4B1/k87lIrJT1W5ZnVIHKIzUBM4a3/V3Gx5JaO9FT9/Q1Q7qiP29K5t6koWzXSjlCmggGL1qBRLn2mfJph7NEP/glytrGezGuFJUz+jcEsjgNWSjEWNAs4YA0umrwB8TBlOekYLEpaAODsjV/prRKspytICzfVLRrbjQehzC/0iYisCSVxxr7lkZbBT1aI3nDkI9o0o1RvhcEC+UjbaV7POANoz0y5BYA46nY8l3XwOTLP72WIKxvzYlzv3/XwWtAwBopglSwKud29sPCTfMCTw5kh+M9IW7S3XqryKYJZ0sNAmAG3fhOvosvekeKw6pn0e8Wk4NWOuYaNHo9PohA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=5goXSSBgp/HeqcbPQJM6SNGnPxm94TLuidOFiaUShnk=;
 b=iWSgT3erZV3kcFrm60iPhtY/J5x/tHEqXyJKoRqWKD58fB1Fj2+luXpS2KI45fJAsteV+r5RMlJdqhNu1lkmubcJehN37Kbph5YrDoTUR1gQsWAg563tGGwdnoEAuiHRvgcPF4q1imK0xWxGMJ+RWiKbWh8+r0C0TPCguUW2mZM=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from CY5PR12MB6252.namprd12.prod.outlook.com (2603:10b6:930:20::17)
 by SA5PPFE91247D15.namprd12.prod.outlook.com (2603:10b6:80f:fc04::8e8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Fri, 4 Dec
 2026 06:08:56 +0000
Received: from CY5PR12MB6252.namprd12.prod.outlook.com
 ([fe80::ab00:d77:6014:64a2]) by CY5PR12MB6252.namprd12.prod.outlook.com
 ([fe80::ab00:d77:6014:64a2%4]) with mapi id 15.21.0688.009; Fri, 4 Dec 2026
 06:08:56 +0000
Message-ID: <938c3025-deae-4fdd-a262-184052392f35@amd.com>
Date: Fri, 4 Dec 2026 11:37:39 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 2/5] ASoC: amd: yc: share the ACP6x DMIC board list
To: MuXian Chen <a18165943161@gmail.com>,
 Venkata Prasad Potturu <venkataprasad.potturu@amd.com>,
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org,
 Mario Limonciello <superm1@kernel.org>
References: <CA+gYdc15PVpj_DvmnN+mEutMj=k4QXUwRZbOpk4=ioh-tdPi0A@mail.gmail.com>
 <CA+gYdc2RMO05H7Ak_y5AD0GQi_E56xOQp=hFnuBsWokpjpF5mw@mail.gmail.com>
Content-Language: en-US
From: "Mukunda,Vijendar" <vijendar.mukunda@amd.com>
In-Reply-To: <CA+gYdc2RMO05H7Ak_y5AD0GQi_E56xOQp=hFnuBsWokpjpF5mw@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: PNYP287CA0117.INDP287.PROD.OUTLOOK.COM
 (2603:1096:c01:2b3::10) To CY5PR12MB6252.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CY5PR12MB6252:EE_|SA5PPFE91247D15:EE_
X-MS-Office365-Filtering-Correlation-Id: 6d86356f-c15e-422a-7795-08df51cd142c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|376014|1800799024|10067099003|56012099006|261028144727099003|260925021911599003|260925021311599003|4143699003|260925022911599003|5023799004|11063799006|261021121427099003|261026140227099003|261021123027099003|261022105027099003|261022075727099003|261009223027099003|261102130727099003|261102123227099003|261026121527099003|22082099003|18002099003|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info:
	kqGxDYsv+5Y/r3X3DUayE3cW+ahVpmMXklWy6DKKGsisheHljmDi6vRDZJlgAVqMpqVSCIQliPRVAPBHYXPh6tCKgmC1RCS3hLPinLZ02FPYQhVumaeHWO2ZfjwPyVULc8W4anGnpqY3VRQmmuBrqqGBOhYqJ9oXFX+Qys9Cb5zKWu4U4SzgzNELkNngGwj1WC+s91tXlEw/KiYavvvtIBXeGhc+Jas25toIwBQ+12KjJSdohRwgUy5BIoN7FYHK7DDPHs8VdejQUexuO6ipseXP2SqKZuokeOh5SJB5wW1aPGDQdCHv0I3nzW688u+azUx/JX/DQYxJoYZghY1r58Qn+5bAziKr2jmKsbNuCf3BSt2NkAYAhPG33NTsKwDiuDnwywlN3TNQf66u01BI6cSOXunr30puBtRc0uD8WN2Ko0itG5eSnJ/NqbiUv9ao3VVZjcIlj67RiJaKMIZxhYgjmX3oqGexwW8HH2Uia2qAQbbd7rT80xczPDmKouB68v3ZPCq//SDL9ANNg1vGb8OW2goZRq93iS6H+6JL942TImuOb1XMePV8mV3aV5eSN4djgmiYxvT3j7/PAtpn1EuOPNY4evakulHV0Qq7qYO7ZWc4kF7gdoYOlzdCnFm5iF/Y9aU6hokywnRQSHSjeVUonppTmL7rJBYZLr7sE/k=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CY5PR12MB6252.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(10067099003)(56012099006)(261028144727099003)(260925021911599003)(260925021311599003)(4143699003)(260925022911599003)(5023799004)(11063799006)(261021121427099003)(261026140227099003)(261021123027099003)(261022105027099003)(261022075727099003)(261009223027099003)(261102130727099003)(261102123227099003)(261026121527099003)(22082099003)(18002099003)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?Z0dQN2kyVXpqQWJmcUUwYUdHaVdnTjd3WitCSzNZK3FWSTRiWjdVcmNSL2pI?=
 =?utf-8?B?cXh5Nm9jRlNDOU40Vk5JaStkZFd6WGNISlRUdXBCMUlIcUx4bkp3SGNHQ2hy?=
 =?utf-8?B?VHM3a214bTQ4UXVROU1tSjA2QnR1WjhKOWtlQXNseFM5eC9HaXorRklxQUpO?=
 =?utf-8?B?ZFFrcEc4SlVuWUdKVlpLMGM3VmNERUt4VG94UUZVUitLQTB1TDk3bHRsZ2Y4?=
 =?utf-8?B?NSsveW5TelV3UHIrMWd3SGRCWHpYYjd0dm9hSE0xR1BDQ2swR2NJd3NYSXVt?=
 =?utf-8?B?ajhaejNLMXgxZ1V6N2RmZTlJQTMwOHJNN0V2emV2OHo5cnV2VzdDamRqRGJB?=
 =?utf-8?B?Y3hqVmc5Q2VGVjZtK3dqa1RnYzlkckgzUHVpcUd4WkxEdXFrd3lGRDBzbUpW?=
 =?utf-8?B?d0dCZVdpblovL3RtSVVPcEVUZzNtK2RMYWNCek9nOS95L0FDblFrWE1hdnpH?=
 =?utf-8?B?TlFXL05UeDN1Z0txdU1YU0EvVGMyTE9oUXVNcTZwMEtYWEUwTmhzWjZvZVcx?=
 =?utf-8?B?SytyMlpRSzV0LzhEMWw5Y3hpUGpmemFhZE8wTjJGWVl4MjBYL2txazlxYnNX?=
 =?utf-8?B?c1JRdlZmVFA3ZUNlOG1IdVVLNWY0Q1U2NzVlVWp5VUtxTnFjeUw2T2Rzemcv?=
 =?utf-8?B?eTVGaTZmMkJ2ZHVPTTZXNkJ3cjhKanRCL2ZkWVQ3VVEvY0I1RGw4RmJ6Y3Vu?=
 =?utf-8?B?V1ZiTW9pRHdoK05KaXpSSHVqZGFoQ2ZJRVdRK3Z4TVFqTFNoUnZ3TkErbVhl?=
 =?utf-8?B?NGg5UzlJTk9hZ1FBayt4Zy9hZHRCSU0yTFJrT0pZYkdVTWQ3WWc0T2hWVWlS?=
 =?utf-8?B?Rms3U1FKZUUvbUF4YkZ6WThwbWtqTVV2SHdxT1dLYXlZcHhEcEFORUQrTGM1?=
 =?utf-8?B?REsveWxMeWhtWGpCWjM1ZUNmb0o1VFR0RU40eUNudGJiNng1MXVCNEhHWUhR?=
 =?utf-8?B?U3VOZGRNTEx5dnVPbyt1SDNoclkrRzV5ZkttTFp5NzVLNis1cFlEa21VWEpO?=
 =?utf-8?B?WUFpTGtwTXJKVzNDYWQxZUx3Rm9oZzc5Z0xoWjN6Smp2a0p5UFdqcVJubTho?=
 =?utf-8?B?SU5reDBQdFRwVUZ3dnl1a3BvZllSVytWRHRQMWlWQjBmdU5RWnJQdlZNQ2Zt?=
 =?utf-8?B?WjNkdG9ra2JVZmJZaGZIOXp6bTlOblBKQlBDZmlWaE1VaW1sS2JKMEhQWW1v?=
 =?utf-8?B?Q1dUTUxHcEZENi9NRytPZGJ6eGU2U2FOU1k1R2g2MnhHRUVjZGhMTXQ2UUdn?=
 =?utf-8?B?aElQdXVKYklidFJPWGlqc0hWNGk1Tm9zWk5JcTdCcGZNRk1WdnY0b3V3di9S?=
 =?utf-8?B?dFRiOHIzSmZPYWtLNU9PZmg3U3J5bFk5SHZlSjhQSC9jOXhXZXFxeXZ4eXI5?=
 =?utf-8?B?d05tTEFXeC9NUE56ZEs4cUU1dG1lRm9SSzdZVkNraitDSlNhNE5yRWpoSHRu?=
 =?utf-8?B?TFJVdXl5SHFZUEhsU0FwekpQbXllL2kxbzdRT0padWtwRnR5QkRaRXVwN29Y?=
 =?utf-8?B?SXo3R3VvNnRBbGc2dXlLWGxyYkJZZ3FTblJ4bEdabko0djFNNDBoK3VNVlFZ?=
 =?utf-8?B?dGRXTllxc0JCeUIwN2YxREhobDZXNlIyWGNPSFJMbFJqNkMvM2MrOUp2SFAz?=
 =?utf-8?B?VDVaR1JwdUd5VmFyMFZLd3pYV21MelhjOFN2SEovcU9zRmxWRzI4Nk1Rbm45?=
 =?utf-8?B?dG5qYlpZU2V2U0NWUFkrOTgvV3pUSldCd2pGSlhHMGhKbjRFTExzajZSNExZ?=
 =?utf-8?B?cUtlUnY2S1pZUVIwK01YRTIzclUyZHZNMFc2dGswdExKeEFMMlJwUERQZzlu?=
 =?utf-8?B?ZzgzMjh1NDVRdFdwYTJrV0E1OHJ3bXZFVzl3cFhBSDlsWmhjaWsxdDlTREE3?=
 =?utf-8?B?ZnJQb1JFblkvYTRzL2tCT0w5WGQzQ1ZCcW9HeXlTSzEzVklVSmFXRGpiZ0lr?=
 =?utf-8?B?T2hTN0Q3dk5lN2ZlQ2NHdDFPUWNmcWFZVlA5NFF5Y2FzTFZOclZGV2YvUEd5?=
 =?utf-8?B?aGE0eEVCZlFtWm9FRFpTQVg1S1U2VWY1OEp3bysrdCsya3JHUWp1dGZUdVJj?=
 =?utf-8?B?SUZHWGljRTRTNVJMSmwzTVZBemdXaTYvekNwaVpNS2lkSDF6WEVmbFFJbmU3?=
 =?utf-8?B?aHNCYnZNcDZUckt5dW9MM0ZwUm1COXVJV25OQklLd3QrTnd4ZnM1bjA5aUpK?=
 =?utf-8?B?WlJCVUwvRUdRNGh0bkZaUWlYdFlmemlTKzgwSEt0QmJJUWFkQno3Q0xHaEYv?=
 =?utf-8?B?RTZkby9tTjErcVcwVlVGUjR5ZlJaY1FwR29HcmhFZDlHVXlsc3NNeDBFaW92?=
 =?utf-8?B?N09iTERyQWcxdFZCN0o4cDkvb005VjVabFBYTnNKcmMreTVzWkxzQT09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6d86356f-c15e-422a-7795-08df51cd142c
X-MS-Exchange-CrossTenant-AuthSource: CY5PR12MB6252.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 06:08:56.5266
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: bJokPswpvOjilCOYU2HfKKuO/cPV6nFQakmFTmVsYilIdP7G2E6fu7tOH+C4pwIdV3dRo7j1yBvTYg2IvjRT2Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA5PPFE91247D15



On 12/4/26 00:00, MuXian Chen wrote:
> [You don't often get email from a18165943161@gmail.com. Learn why this is important at https://aka.ms/LearnAboutSenderIdentification ]
>
> The board list in acp6x-mach.c is the only reliable indication that a
> platform actually wires the ACP DMIC path; firmware is not usable for
> that (some boards ship a _WOV template that unconditionally returns 1).
>
> Move it to a separate source file linked into snd-pci-acp6x and expose
> snd_acp6x_platform_has_dmic(), which folds in the _WOV and
> AcpDmicConnected checks with the same precedence the machine driver
> used.  The machine driver now calls the helper instead of carrying its
> own copy of the decision logic.
>
> No functional change.
>
> Signed-off-by: MuXian Chen <a18165943161@gmail.com>
> ---
>   sound/soc/amd/yc/Makefile       |    2 +-
>   sound/soc/amd/yc/acp6x-mach.c   | 1029 +------------------------------
>   sound/soc/amd/yc/acp6x-quirks.c |  884 ++++++++++++++++++++++++++
>   sound/soc/amd/yc/acp6x.h        |    1 +
>   4 files changed, 897 insertions(+), 1019 deletions(-)
>   create mode 100644 sound/soc/amd/yc/acp6x-quirks.c
>
> diff --git a/sound/soc/amd/yc/Makefile b/sound/soc/amd/yc/Makefile
> index 7a0a3a410b2d..be8ffc7bf230 100644
> --- a/sound/soc/amd/yc/Makefile
> +++ b/sound/soc/amd/yc/Makefile
> @@ -1,6 +1,6 @@
>   # SPDX-License-Identifier: GPL-2.0+
>   # Yellow Carp platform Support
> -snd-pci-acp6x-y                := pci-acp6x.o
> +snd-pci-acp6x-y                := pci-acp6x.o acp6x-quirks.o
acp6x-quirks.c carries the DMI board list and the ACPI _WOV /
AcpDmicConnected policy logic. That is machine-driver territory: the
correct place for it is snd-soc-acp6x-mach (acp6x-mach.c), where this
logic lived before the patch.

Linking it into snd-pci-acp6x creates a layering inversion: the
low-level PCI hardware driver now contains board-level policy that the
machine driver then queries via a cross-module export. The PCI driver
should expose hardware capabilities; decisions about which boards wire
the DMIC path belong in the machine driver that makes the registration
decision.

Move acp6x-quirks.c into snd-soc-acp6x-mach instead, and keep
snd_acp6x_platform_has_dmic() as a file-local helper called directly
from acp6x_probe(), removing the need for EXPORT_SYMBOL_GPL.
>   snd-acp6x-pdm-dma-y    := acp6x-pdm-dma.o
>   snd-soc-acp6x-mach-y   := acp6x-mach.o
>
> diff --git a/sound/soc/amd/yc/acp6x-mach.c b/sound/soc/amd/yc/acp6x-mach.c
> index 505d481173ce..d5dca8bc36ba 100644
> --- a/sound/soc/amd/yc/acp6x-mach.c
> +++ b/sound/soc/amd/yc/acp6x-mach.c
> @@ -11,8 +11,7 @@
>   #include <sound/pcm.h>
>   #include <sound/pcm_params.h>
>   #include <linux/io.h>
> -#include <linux/dmi.h>
> -#include <linux/acpi.h>
> +#include <linux/pci.h>
>
>   #include "acp6x.h"
>
> @@ -44,1032 +43,26 @@ static struct snd_soc_card acp6x_card = {
>          .num_links = 1,
>   };
>
> -static const struct dmi_system_id yc_acp_quirk_table[] = {
> -       {
> -               .driver_data = &acp6x_card,
> -               .matches = {
> -                       DMI_MATCH(DMI_SYS_VENDOR, "Acer"),
> -                       DMI_MATCH(DMI_PRODUCT_NAME, "Aspire AG14-22P"),
> -               }
> -       },
> -       {
> -               .driver_data = &acp6x_card,
> -               .matches = {
> -                       DMI_MATCH(DMI_BOARD_VENDOR, "Lecoo"),
> -                       DMI_MATCH(DMI_PRODUCT_NAME, "Bellator N176"),
> -               }
> -       },
> -       {
> -               .driver_data = &acp6x_card,
> -               .matches = {
> -                       DMI_MATCH(DMI_BOARD_VENDOR, "HP"),
> -                       DMI_MATCH(DMI_PRODUCT_NAME, "HP Laptop 15-fc0xxx"),
> -               }
> -       },
> -       {
> -               .driver_data = &acp6x_card,
> -               .matches = {
> -                       DMI_MATCH(DMI_BOARD_VENDOR, "HP"),
> -                       DMI_MATCH(DMI_PRODUCT_NAME, "OMEN Gaming Laptop 16-ap0xxx"),
> -               }
> -       },
> -       {
> -               .driver_data = &acp6x_card,
> -               .matches = {
> -                       DMI_MATCH(DMI_BOARD_VENDOR, "Dell Inc."),
> -                       DMI_MATCH(DMI_PRODUCT_NAME, "Dell G15 5525"),
> -               }
> -       },
> -       {
> -               .driver_data = &acp6x_card,
> -               .matches = {
> -                       DMI_MATCH(DMI_BOARD_VENDOR, "LENOVO"),
> -                       DMI_MATCH(DMI_PRODUCT_NAME, "21D0"),
> -               }
> -       },
> -       {
> -               .driver_data = &acp6x_card,
> -               .matches = {
> -                       DMI_MATCH(DMI_BOARD_VENDOR, "LENOVO"),
> -                       DMI_MATCH(DMI_PRODUCT_NAME, "21D1"),
> -               }
> -       },
> -       {
> -               .driver_data = &acp6x_card,
> -               .matches = {
> -                       DMI_MATCH(DMI_BOARD_VENDOR, "LENOVO"),
> -                       DMI_MATCH(DMI_PRODUCT_NAME, "21D2"),
> -               }
> -       },
> -       {
> -               .driver_data = &acp6x_card,
> -               .matches = {
> -                       DMI_MATCH(DMI_BOARD_VENDOR, "LENOVO"),
> -                       DMI_MATCH(DMI_PRODUCT_NAME, "21D3"),
> -               }
> -       },
> -       {
> -               .driver_data = &acp6x_card,
> -               .matches = {
> -                       DMI_MATCH(DMI_BOARD_VENDOR, "LENOVO"),
> -                       DMI_MATCH(DMI_PRODUCT_NAME, "21D4"),
> -               }
> -       },
> -       {
> -               .driver_data = &acp6x_card,
> -               .matches = {
> -                       DMI_MATCH(DMI_BOARD_VENDOR, "LENOVO"),
> -                       DMI_MATCH(DMI_PRODUCT_NAME, "21D5"),
> -               }
> -       },
> -       {
> -               .driver_data = &acp6x_card,
> -               .matches = {
> -                       DMI_MATCH(DMI_BOARD_VENDOR, "LENOVO"),
> -                       DMI_MATCH(DMI_PRODUCT_NAME, "21CF"),
> -               }
> -       },
> -       {
> -               .driver_data = &acp6x_card,
> -               .matches = {
> -                       DMI_MATCH(DMI_BOARD_VENDOR, "LENOVO"),
> -                       DMI_MATCH(DMI_PRODUCT_NAME, "21CG"),
> -               }
> -       },
> -       {
> -               .driver_data = &acp6x_card,
> -               .matches = {
> -                       DMI_MATCH(DMI_BOARD_VENDOR, "LENOVO"),
> -                       DMI_MATCH(DMI_PRODUCT_NAME, "21CQ"),
> -               }
> -       },
> -       {
> -               .driver_data = &acp6x_card,
> -               .matches = {
> -                       DMI_MATCH(DMI_BOARD_VENDOR, "LENOVO"),
> -                       DMI_MATCH(DMI_PRODUCT_NAME, "21CR"),
> -               }
> -       },
> -       {
> -               .driver_data = &acp6x_card,
> -               .matches = {
> -                       DMI_MATCH(DMI_BOARD_VENDOR, "LENOVO"),
> -                       DMI_MATCH(DMI_PRODUCT_NAME, "21CM"),
> -               }
> -       },
> -       {
> -               .driver_data = &acp6x_card,
> -               .matches = {
> -                       DMI_MATCH(DMI_BOARD_VENDOR, "LENOVO"),
> -                       DMI_MATCH(DMI_PRODUCT_NAME, "21CN"),
> -               }
> -       },
> -       {
> -               .driver_data = &acp6x_card,
> -               .matches = {
> -                       DMI_MATCH(DMI_BOARD_VENDOR, "LENOVO"),
> -                       DMI_MATCH(DMI_PRODUCT_NAME, "21CH"),
> -               }
> -       },
> -       {
> -               .driver_data = &acp6x_card,
> -               .matches = {
> -                       DMI_MATCH(DMI_BOARD_VENDOR, "LENOVO"),
> -                       DMI_MATCH(DMI_PRODUCT_NAME, "21CJ"),
> -               }
> -       },
> -       {
> -               .driver_data = &acp6x_card,
> -               .matches = {
> -                       DMI_MATCH(DMI_BOARD_VENDOR, "LENOVO"),
> -                       DMI_MATCH(DMI_PRODUCT_NAME, "21CK"),
> -               }
> -       },
> -       {
> -               .driver_data = &acp6x_card,
> -               .matches = {
> -                       DMI_MATCH(DMI_BOARD_VENDOR, "LENOVO"),
> -                       DMI_MATCH(DMI_PRODUCT_NAME, "21CL"),
> -               }
> -       },
> -       {
> -               .driver_data = &acp6x_card,
> -               .matches = {
> -                       DMI_MATCH(DMI_BOARD_VENDOR, "LENOVO"),
> -                       DMI_MATCH(DMI_PRODUCT_NAME, "21EF"),
> -               }
> -       },
> -       {
> -               .driver_data = &acp6x_card,
> -               .matches = {
> -                       DMI_MATCH(DMI_BOARD_VENDOR, "LENOVO"),
> -                       DMI_MATCH(DMI_PRODUCT_NAME, "21EM"),
> -               }
> -       },
> -       {
> -               .driver_data = &acp6x_card,
> -               .matches = {
> -                       DMI_MATCH(DMI_BOARD_VENDOR, "LENOVO"),
> -                       DMI_MATCH(DMI_PRODUCT_NAME, "21EN"),
> -               }
> -       },
> -       {
> -               .driver_data = &acp6x_card,
> -               .matches = {
> -                       DMI_MATCH(DMI_BOARD_VENDOR, "LENOVO"),
> -                       DMI_MATCH(DMI_PRODUCT_NAME, "21HY"),
> -               }
> -       },
> -       {
> -               .driver_data = &acp6x_card,
> -               .matches = {
> -                       DMI_MATCH(DMI_BOARD_VENDOR, "LENOVO"),
> -                       DMI_MATCH(DMI_PRODUCT_NAME, "21J0"),
> -               }
> -       },
> -       {
> -               .driver_data = &acp6x_card,
> -               .matches = {
> -                       DMI_MATCH(DMI_BOARD_VENDOR, "LENOVO"),
> -                       DMI_MATCH(DMI_PRODUCT_NAME, "21J5"),
> -               }
> -       },
> -       {
> -               .driver_data = &acp6x_card,
> -               .matches = {
> -                       DMI_MATCH(DMI_BOARD_VENDOR, "LENOVO"),
> -                       DMI_MATCH(DMI_PRODUCT_NAME, "21J6"),
> -               }
> -       },
> -       {
> -               .driver_data = &acp6x_card,
> -               .matches = {
> -                       DMI_MATCH(DMI_BOARD_VENDOR, "LENOVO"),
> -                       DMI_MATCH(DMI_PRODUCT_NAME, "21JN"),
> -               }
> -       },
> -       {
> -               .driver_data = &acp6x_card,
> -               .matches = {
> -                       DMI_MATCH(DMI_BOARD_VENDOR, "LENOVO"),
> -                       DMI_MATCH(DMI_PRODUCT_NAME, "21M1"),
> -               }
> -       },
> -       {
> -               .driver_data = &acp6x_card,
> -               .matches = {
> -                       DMI_MATCH(DMI_BOARD_VENDOR, "LENOVO"),
> -                       DMI_MATCH(DMI_PRODUCT_NAME, "21M3"),
> -               }
> -       },
> -       {
> -               .driver_data = &acp6x_card,
> -               .matches = {
> -                       DMI_MATCH(DMI_BOARD_VENDOR, "LENOVO"),
> -                       DMI_MATCH(DMI_PRODUCT_NAME, "21M4"),
> -               }
> -       },
> -       {
> -               .driver_data = &acp6x_card,
> -               .matches = {
> -                       DMI_MATCH(DMI_BOARD_VENDOR, "LENOVO"),
> -                       DMI_MATCH(DMI_PRODUCT_NAME, "21M5"),
> -               }
> -       },
> -       {
> -               .driver_data = &acp6x_card,
> -               .matches = {
> -                       DMI_MATCH(DMI_BOARD_VENDOR, "LENOVO"),
> -                       DMI_MATCH(DMI_PRODUCT_NAME, "21M6"),
> -               }
> -       },
> -       {
> -               .driver_data = &acp6x_card,
> -               .matches = {
> -                       DMI_MATCH(DMI_BOARD_VENDOR, "LENOVO"),
> -                       DMI_MATCH(DMI_PRODUCT_NAME, "21ME"),
> -               }
> -       },
> -       {
> -               .driver_data = &acp6x_card,
> -               .matches = {
> -                       DMI_MATCH(DMI_BOARD_VENDOR, "LENOVO"),
> -                       DMI_MATCH(DMI_PRODUCT_NAME, "82QF"),
> -               }
> -       },
> -       {
> -               .driver_data = &acp6x_card,
> -               .matches = {
> -                       DMI_MATCH(DMI_BOARD_VENDOR, "LENOVO"),
> -                       DMI_MATCH(DMI_PRODUCT_NAME, "82TL"),
> -               }
> -       },
> -       {
> -               .driver_data = &acp6x_card,
> -               .matches = {
> -                       DMI_MATCH(DMI_BOARD_VENDOR, "LENOVO"),
> -                       DMI_MATCH(DMI_PRODUCT_NAME, "82UG"),
> -               }
> -       },
> -       {
> -               .driver_data = &acp6x_card,
> -               .matches = {
> -                       DMI_MATCH(DMI_BOARD_VENDOR, "LENOVO"),
> -                       DMI_MATCH(DMI_PRODUCT_NAME, "82UU"),
> -               }
> -       },
> -       {
> -               .driver_data = &acp6x_card,
> -               .matches = {
> -                       DMI_MATCH(DMI_BOARD_VENDOR, "LENOVO"),
> -                       DMI_MATCH(DMI_PRODUCT_NAME, "82V2"),
> -               }
> -       },
> -       {
> -               .driver_data = &acp6x_card,
> -               .matches = {
> -                       DMI_MATCH(DMI_BOARD_VENDOR, "LENOVO"),
> -                       DMI_MATCH(DMI_PRODUCT_NAME, "82YM"),
> -               }
> -       },
> -       {
> -               .driver_data = &acp6x_card,
> -               .matches = {
> -                       DMI_MATCH(DMI_BOARD_VENDOR, "LENOVO"),
> -                       DMI_MATCH(DMI_PRODUCT_NAME, "83AS"),
> -               }
> -       },
> -       {
> -               .driver_data = &acp6x_card,
> -               .matches = {
> -                       DMI_MATCH(DMI_BOARD_VENDOR, "LENOVO"),
> -                       DMI_MATCH(DMI_PRODUCT_NAME, "83BS"),
> -               }
> -       },
> -       {
> -               .driver_data = &acp6x_card,
> -               .matches = {
> -                       DMI_MATCH(DMI_BOARD_VENDOR, "LENOVO"),
> -                       DMI_MATCH(DMI_PRODUCT_NAME, "83HN"),
> -               }
> -       },
> -       {
> -               .driver_data = &acp6x_card,
> -               .matches = {
> -                       DMI_MATCH(DMI_BOARD_VENDOR, "LENOVO"),
> -                       DMI_MATCH(DMI_PRODUCT_NAME, "83L3"),
> -               }
> -       },
> -       {
> -               .driver_data = &acp6x_card,
> -               .matches = {
> -                       DMI_MATCH(DMI_BOARD_VENDOR, "LENOVO"),
> -                       DMI_MATCH(DMI_PRODUCT_NAME, "83N6"),
> -               }
> -       },
> -       {
> -               .driver_data = &acp6x_card,
> -               .matches = {
> -                       DMI_MATCH(DMI_BOARD_VENDOR, "LENOVO"),
> -                       DMI_MATCH(DMI_PRODUCT_NAME, "83Q2"),
> -               }
> -       },
> -       {
> -               .driver_data = &acp6x_card,
> -               .matches = {
> -                       DMI_MATCH(DMI_BOARD_VENDOR, "LENOVO"),
> -                       DMI_MATCH(DMI_PRODUCT_NAME, "83Q3"),
> -               }
> -       },
> -       {
> -               .driver_data = &acp6x_card,
> -               .matches = {
> -                       DMI_MATCH(DMI_BOARD_VENDOR, "LENOVO"),
> -                       DMI_MATCH(DMI_PRODUCT_NAME, "83UU"),
> -               }
> -       },
> -       {
> -               .driver_data = &acp6x_card,
> -               .matches = {
> -                       DMI_MATCH(DMI_BOARD_VENDOR, "LENOVO"),
> -                       DMI_MATCH(DMI_PRODUCT_NAME, "84CS"),
> -               }
> -       },
> -       {
> -               .driver_data = &acp6x_card,
> -               .matches = {
> -                       DMI_MATCH(DMI_BOARD_VENDOR, "LENOVO"),
> -                       DMI_MATCH(DMI_PRODUCT_NAME, "83VD"),
> -               }
> -       },
> -       {
> -               .driver_data = &acp6x_card,
> -               .matches = {
> -                       DMI_MATCH(DMI_BOARD_VENDOR, "RB"),
> -                       DMI_MATCH(DMI_PRODUCT_NAME, "Nitro ANV15-41"),
> -               }
> -       },
> -       {
> -               .driver_data = &acp6x_card,
> -               .matches = {
> -                       DMI_MATCH(DMI_BOARD_VENDOR, "RB"),
> -                       DMI_MATCH(DMI_PRODUCT_NAME, "Nitro AN16-41"),
> -               }
> -       },
> -       {
> -               .driver_data = &acp6x_card,
> -               .matches = {
> -                       DMI_MATCH(DMI_BOARD_VENDOR, "RB"),
> -                       DMI_MATCH(DMI_PRODUCT_NAME, "Nitro AN17-41"),
> -               }
> -       },
> -       {
> -               .driver_data = &acp6x_card,
> -               .matches = {
> -                       DMI_MATCH(DMI_BOARD_VENDOR, "LENOVO"),
> -                       DMI_MATCH(DMI_PRODUCT_NAME, "83J2"),
> -               }
> -       },
> -       {
> -               .driver_data = &acp6x_card,
> -               .matches = {
> -                       DMI_MATCH(DMI_BOARD_VENDOR, "LENOVO"),
> -                       DMI_MATCH(DMI_PRODUCT_NAME, "83J3"),
> -               }
> -       },
> -       {
> -               .driver_data = &acp6x_card,
> -               .matches = {
> -                       DMI_MATCH(DMI_BOARD_VENDOR, "ASUSTeK COMPUTER INC."),
> -                       DMI_MATCH(DMI_PRODUCT_NAME, "UM5302TA"),
> -               }
> -       },
> -       {
> -               .driver_data = &acp6x_card,
> -               .matches = {
> -                       DMI_MATCH(DMI_BOARD_VENDOR, "ASUSTeK COMPUTER INC."),
> -                       DMI_MATCH(DMI_PRODUCT_NAME, "M5402RA"),
> -               }
> -       },
> -       {
> -               .driver_data = &acp6x_card,
> -               .matches = {
> -                       DMI_MATCH(DMI_BOARD_VENDOR, "ASUSTeK COMPUTER INC."),
> -                       DMI_MATCH(DMI_PRODUCT_NAME, "M5602RA"),
> -               }
> -       },
> -       {
> -               .driver_data = &acp6x_card,
> -               .matches = {
> -                       DMI_MATCH(DMI_BOARD_VENDOR, "ASUSTeK COMPUTER INC."),
> -                       DMI_MATCH(DMI_PRODUCT_NAME, "M6400RC"),
> -               }
> -       },
> -       {
> -               .driver_data = &acp6x_card,
> -               .matches = {
> -                       DMI_MATCH(DMI_BOARD_VENDOR, "ASUSTeK COMPUTER INC."),
> -                       DMI_MATCH(DMI_PRODUCT_NAME, "M3402RA"),
> -               }
> -       },
> -       {
> -               .driver_data = &acp6x_card,
> -               .matches = {
> -                       DMI_MATCH(DMI_BOARD_VENDOR, "ASUSTeK COMPUTER INC."),
> -                       DMI_MATCH(DMI_PRODUCT_NAME, "M6500RC"),
> -               }
> -       },
> -       {
> -               .driver_data = &acp6x_card,
> -               .matches = {
> -                       DMI_MATCH(DMI_BOARD_VENDOR, "ASUSTeK COMPUTER INC."),
> -                       DMI_MATCH(DMI_PRODUCT_NAME, "M6500RE"),
> -               }
> -       },
> -       {
> -               .driver_data = &acp6x_card,
> -               .matches = {
> -                       DMI_MATCH(DMI_BOARD_VENDOR, "ASUSTeK COMPUTER INC."),
> -                       DMI_MATCH(DMI_PRODUCT_NAME, "M6501RM"),
> -               }
> -       },
> -       {
> -               .driver_data = &acp6x_card,
> -               .matches = {
> -                       DMI_MATCH(DMI_BOARD_VENDOR, "ASUSTeK COMPUTER INC."),
> -                       DMI_MATCH(DMI_PRODUCT_NAME, "E1404FA"),
> -               }
> -       },
> -       {
> -               .driver_data = &acp6x_card,
> -               .matches = {
> -                       DMI_MATCH(DMI_BOARD_VENDOR, "ASUSTeK COMPUTER INC."),
> -                       DMI_MATCH(DMI_PRODUCT_NAME, "E1504FA"),
> -               }
> -       },
> -       {
> -               .driver_data = &acp6x_card,
> -               .matches = {
> -                       DMI_MATCH(DMI_BOARD_VENDOR, "ASUSTeK COMPUTER INC."),
> -                       DMI_MATCH(DMI_PRODUCT_NAME, "M7600RE"),
> -               }
> -       },
> -       {
> -               .driver_data = &acp6x_card,
> -               .matches = {
> -                       DMI_MATCH(DMI_BOARD_VENDOR, "ASUSTeK COMPUTER INC."),
> -                       DMI_MATCH(DMI_PRODUCT_NAME, "M3502RA"),
> -               }
> -       },
> -       {
> -               .driver_data = &acp6x_card,
> -               .matches = {
> -                       DMI_MATCH(DMI_BOARD_VENDOR, "Micro-Star International Co., Ltd."),
> -                       DMI_MATCH(DMI_PRODUCT_NAME, "Bravo 15 B7ED"),
> -               }
> -       },
> -       {
> -               .driver_data = &acp6x_card,
> -               .matches = {
> -                       DMI_MATCH(DMI_BOARD_VENDOR, "Micro-Star International Co., Ltd."),
> -                       DMI_MATCH(DMI_PRODUCT_NAME, "Crosshair A17 HX D8WFKG"),
> -               }
> -       },
> -       {
> -               .driver_data = &acp6x_card,
> -               .matches = {
> -                       DMI_MATCH(DMI_BOARD_VENDOR, "Micro-Star International Co., Ltd."),
> -                       DMI_MATCH(DMI_PRODUCT_NAME, "Bravo 15 C7VE"),
> -               }
> -       },
> -       {
> -               .driver_data = &acp6x_card,
> -               .matches = {
> -                       DMI_MATCH(DMI_BOARD_VENDOR, "Micro-Star International Co., Ltd."),
> -                       DMI_MATCH(DMI_PRODUCT_NAME, "Bravo 15 C7VF"),
> -               }
> -       },
> -       {
> -               .driver_data = &acp6x_card,
> -               .matches = {
> -                       DMI_MATCH(DMI_BOARD_VENDOR, "Micro-Star International Co., Ltd."),
> -                       DMI_MATCH(DMI_PRODUCT_NAME, "Alpha 17 C7VF"),
> -               }
> -       },
> -       {
> -               .driver_data = &acp6x_card,
> -               .matches = {
> -                       DMI_MATCH(DMI_BOARD_VENDOR, "Micro-Star International Co., Ltd."),
> -                       DMI_MATCH(DMI_PRODUCT_NAME, "Bravo 17 D7VEK"),
> -               }
> -       },
> -       {
> -               .driver_data = &acp6x_card,
> -               .matches = {
> -                       DMI_MATCH(DMI_BOARD_VENDOR, "Micro-Star International Co., Ltd."),
> -                       DMI_MATCH(DMI_PRODUCT_NAME, "Bravo 17 D7VF"),
> -               }
> -       },
> -       {
> -               .driver_data = &acp6x_card,
> -               .matches = {
> -                       DMI_MATCH(DMI_BOARD_VENDOR, "Micro-Star International Co., Ltd."),
> -                       DMI_MATCH(DMI_PRODUCT_NAME, "Vector A16 HX A8WHG"),
> -               }
> -       },
> -       {
> -               .driver_data = &acp6x_card,
> -               .matches = {
> -                       DMI_MATCH(DMI_BOARD_VENDOR, "Micro-Star International Co., Ltd."),
> -                       DMI_MATCH(DMI_PRODUCT_NAME, "Crosshair A16 HX D7WFKG"),
> -               }
> -       },
> -       {
> -               .driver_data = &acp6x_card,
> -               .matches = {
> -                       DMI_MATCH(DMI_SYS_VENDOR, "Micro-Star International Co., Ltd."),
> -                       DMI_MATCH(DMI_PRODUCT_NAME, "Crosshair A16 HX D8WGKG"),
> -               }
> -       },
> -       {
> -               .driver_data = &acp6x_card,
> -               .matches = {
> -                       DMI_EXACT_MATCH(DMI_BOARD_VENDOR, "Micro-Star International Co., Ltd."),
> -                       DMI_EXACT_MATCH(DMI_BOARD_NAME, "MS-184L"),
> -                       DMI_EXACT_MATCH(DMI_PRODUCT_NAME, "Crosshair A18 HX A8WGKG"),
> -               }
> -       },
> -       {
> -               .driver_data = &acp6x_card,
> -               .matches = {
> -                       DMI_MATCH(DMI_BOARD_VENDOR, "Micro-Star International Co., Ltd."),
> -                       DMI_MATCH(DMI_PRODUCT_NAME, "Raider A18 HX A7VHG"),
> -               }
> -       },
> -       {
> -               .driver_data = &acp6x_card,
> -               .matches = {
> -                       DMI_MATCH(DMI_BOARD_VENDOR, "Micro-Star International Co., Ltd."),
> -                       DMI_MATCH(DMI_PRODUCT_NAME, "Vector A16 HX A8WIG"),
> -               }
> -       },
> -       {
> -               .driver_data = &acp6x_card,
> -               .matches = {
> -                       DMI_MATCH(DMI_BOARD_VENDOR, "Micro-Star International Co., Ltd."),
> -                       DMI_MATCH(DMI_PRODUCT_NAME, "Raider A18 HX A9WJG"),
> -               }
> -       },
> -       {
> -               .driver_data = &acp6x_card,
> -               .matches = {
> -                       DMI_MATCH(DMI_BOARD_VENDOR, "Alienware"),
> -                       DMI_MATCH(DMI_PRODUCT_NAME, "Alienware m15 R7 AMD"),
> -               }
> -       },
> -       {
> -               .driver_data = &acp6x_card,
> -               .matches = {
> -                       DMI_MATCH(DMI_BOARD_VENDOR, "Alienware"),
> -                       DMI_MATCH(DMI_PRODUCT_NAME, "Alienware m17 R5 AMD"),
> -               }
> -       },
> -       {
> -               .driver_data = &acp6x_card,
> -               .matches = {
> -                       DMI_MATCH(DMI_BOARD_VENDOR, "Alienware"),
> -                       DMI_MATCH(DMI_PRODUCT_NAME, "Alienware m18 R1 AMD"),
> -               }
> -       },
> -       {
> -               .driver_data = &acp6x_card,
> -               .matches = {
> -                       DMI_MATCH(DMI_BOARD_VENDOR, "TIMI"),
> -                       DMI_MATCH(DMI_PRODUCT_NAME, "Redmi Book Pro 14 2022"),
> -               }
> -       },
> -       {
> -               .driver_data = &acp6x_card,
> -               .matches = {
> -                       DMI_MATCH(DMI_BOARD_VENDOR, "TIMI"),
> -                       DMI_MATCH(DMI_PRODUCT_NAME, "Redmi Book Pro 15 2022"),
> -               }
> -       },
> -       {
> -               .driver_data = &acp6x_card,
> -               .matches = {
> -                       DMI_MATCH(DMI_BOARD_VENDOR, "TIMI"),
> -                       DMI_MATCH(DMI_PRODUCT_NAME, "Xiaomi Book Pro 14 2022"),
> -               }
> -       },
> -       {
> -               .driver_data = &acp6x_card,
> -               .matches = {
> -                       DMI_MATCH(DMI_BOARD_VENDOR, "TIMI"),
> -                       DMI_MATCH(DMI_PRODUCT_NAME, "Redmi G 2022"),
> -               }
> -       },
> -       {
> -               .driver_data = &acp6x_card,
> -               .matches = {
> -                       DMI_MATCH(DMI_BOARD_VENDOR, "Razer"),
> -                       DMI_MATCH(DMI_PRODUCT_NAME, "Blade 14 (2022) - RZ09-0427"),
> -               }
> -       },
> -       {
> -               .driver_data = &acp6x_card,
> -               .matches = {
> -                       DMI_MATCH(DMI_BOARD_VENDOR, "RB"),
> -                       DMI_MATCH(DMI_PRODUCT_NAME, "Swift SFA16-41"),
> -               }
> -       },
> -       {
> -               .driver_data = &acp6x_card,
> -               .matches = {
> -                       DMI_MATCH(DMI_BOARD_VENDOR, "RB"),
> -                       DMI_MATCH(DMI_PRODUCT_NAME, "Nitro AN515-46"),
> -               }
> -       },
> -       {
> -               .driver_data = &acp6x_card,
> -               .matches = {
> -                       DMI_MATCH(DMI_BOARD_VENDOR, "IRBIS"),
> -                       DMI_MATCH(DMI_PRODUCT_NAME, "15NBC1011"),
> -               }
> -       },
> -       {
> -               .driver_data = &acp6x_card,
> -               .matches = {
> -                       DMI_MATCH(DMI_BOARD_VENDOR, "ASUSTeK COMPUTER INC."),
> -                       DMI_MATCH(DMI_PRODUCT_NAME, "ASUS EXPERTBOOK PM1503CDA"),
> -               }
> -       },
> -       {
> -               .driver_data = &acp6x_card,
> -               .matches = {
> -                       DMI_MATCH(DMI_BOARD_VENDOR, "HP"),
> -                       DMI_MATCH(DMI_PRODUCT_NAME, "OMEN by HP Gaming Laptop 16z-n000"),
> -               }
> -       },
> -       {
> -               .driver_data = &acp6x_card,
> -               .matches = {
> -                       DMI_MATCH(DMI_BOARD_VENDOR, "HP"),
> -                       DMI_MATCH(DMI_PRODUCT_NAME, "Victus by HP Gaming Laptop 15-fb1xxx"),
> -               }
> -       },
> -       {
> -               .driver_data = &acp6x_card,
> -               .matches = {
> -                       DMI_MATCH(DMI_BOARD_VENDOR, "HP"),
> -                       DMI_MATCH(DMI_PRODUCT_NAME, "Victus by HP Gaming Laptop 15-fb2xxx"),
> -               }
> -       },
> -       {
> -               .driver_data = &acp6x_card,
> -               .matches = {
> -                       DMI_MATCH(DMI_BOARD_VENDOR, "HP"),
> -                       DMI_MATCH(DMI_BOARD_NAME, "8A42"),
> -               }
> -       },
> -       {
> -               .driver_data = &acp6x_card,
> -               .matches = {
> -                       DMI_MATCH(DMI_BOARD_VENDOR, "HP"),
> -                       DMI_MATCH(DMI_BOARD_NAME, "8A43"),
> -               }
> -       },
> -       {
> -               .driver_data = &acp6x_card,
> -               .matches = {
> -                       DMI_MATCH(DMI_BOARD_VENDOR, "HP"),
> -                       DMI_MATCH(DMI_BOARD_NAME, "8A44"),
> -               }
> -       },
> -       {
> -               .driver_data = &acp6x_card,
> -               .matches = {
> -                       DMI_MATCH(DMI_BOARD_VENDOR, "HP"),
> -                       DMI_MATCH(DMI_BOARD_NAME, "8A22"),
> -               }
> -       },
> -       {
> -               .driver_data = &acp6x_card,
> -               .matches = {
> -                       DMI_MATCH(DMI_BOARD_VENDOR, "HP"),
> -                       DMI_MATCH(DMI_BOARD_NAME, "8D22"),
> -               }
> -       },
> -       {
> -               .driver_data = &acp6x_card,
> -               .matches = {
> -                       DMI_MATCH(DMI_BOARD_VENDOR, "HP"),
> -                       DMI_MATCH(DMI_BOARD_NAME, "8A3E"),
> -               }
> -       },
> -       {
> -               .driver_data = &acp6x_card,
> -               .matches = {
> -                       DMI_MATCH(DMI_BOARD_VENDOR, "HP"),
> -                       DMI_MATCH(DMI_BOARD_NAME, "8A7F"),
> -               }
> -       },
> -       {
> -               .driver_data = &acp6x_card,
> -               .matches = {
> -                       DMI_MATCH(DMI_BOARD_VENDOR, "HP"),
> -                       DMI_MATCH(DMI_BOARD_NAME, "8A81"),
> -               }
> -       },
> -       {
> -               .driver_data = &acp6x_card,
> -               .matches = {
> -                       DMI_MATCH(DMI_BOARD_VENDOR, "HP"),
> -                       DMI_MATCH(DMI_BOARD_NAME, "8B27"),
> -               }
> -       },
> -       {
> -               .driver_data = &acp6x_card,
> -               .matches = {
> -                       DMI_MATCH(DMI_BOARD_VENDOR, "HP"),
> -                       DMI_MATCH(DMI_BOARD_NAME, "8B2F"),
> -               }
> -       },
> -       {
> -               .driver_data = &acp6x_card,
> -               .matches = {
> -                       DMI_MATCH(DMI_BOARD_VENDOR, "HP"),
> -                       DMI_MATCH(DMI_BOARD_NAME, "8BD6"),
> -               }
> -       },
> -       {
> -               .driver_data = &acp6x_card,
> -               .matches = {
> -                       DMI_MATCH(DMI_BOARD_VENDOR, "HP"),
> -                       DMI_MATCH(DMI_BOARD_NAME, "8DC2"),
> -               }
> -       },
> -       {
> -               .driver_data = &acp6x_card,
> -               .matches = {
> -                       DMI_MATCH(DMI_BOARD_VENDOR, "HP"),
> -                       DMI_MATCH(DMI_BOARD_NAME, "8EE3"),
> -               }
> -       },
> -       {
> -               .driver_data = &acp6x_card,
> -               .matches = {
> -                       DMI_MATCH(DMI_BOARD_VENDOR, "HP"),
> -                       DMI_MATCH(DMI_BOARD_NAME, "8EE4"),
> -               }
> -       },
> -       {
> -               .driver_data = &acp6x_card,
> -               .matches = {
> -                       DMI_MATCH(DMI_BOARD_VENDOR, "HP"),
> -                       DMI_MATCH(DMI_BOARD_NAME, "8E35"),
> -               }
> -       },
> -       {
> -               .driver_data = &acp6x_card,
> -               .matches = {
> -                       DMI_MATCH(DMI_BOARD_VENDOR, "HP"),
> -                       DMI_MATCH(DMI_BOARD_NAME, "8F06"),
> -               }
> -       },
> -       {
> -               .driver_data = &acp6x_card,
> -               .matches = {
> -                       DMI_MATCH(DMI_BOARD_VENDOR, "HP"),
> -                       DMI_MATCH(DMI_PRODUCT_NAME, "Victus by HP Laptop 16-e1xxx"),
> -               }
> -       },
> -       {
> -               .driver_data = &acp6x_card,
> -               .matches = {
> -                       DMI_MATCH(DMI_BOARD_VENDOR, "MECHREVO"),
> -                       DMI_MATCH(DMI_BOARD_NAME, "MRID6"),
> -               }
> -       },
> -       {
> -               .driver_data = &acp6x_card,
> -               .matches = {
> -                       DMI_MATCH(DMI_BOARD_VENDOR, "MDC"),
> -                       DMI_MATCH(DMI_BOARD_NAME, "Herbag_MDU"),
> -               }
> -       },
> -       {
> -               .driver_data = &acp6x_card,
> -               .matches = {
> -                       DMI_MATCH(DMI_BOARD_VENDOR, "MDC"),
> -                       DMI_MATCH(DMI_BOARD_NAME, "Herbag2_MDU"),
> -               }
> -       },
> -       {
> -               .driver_data = &acp6x_card,
> -               .matches = {
> -                       DMI_MATCH(DMI_BOARD_VENDOR, "System76"),
> -                       DMI_MATCH(DMI_PRODUCT_VERSION, "pang12"),
> -               }
> -       },
> -       {
> -               .driver_data = &acp6x_card,
> -               .matches = {
> -                       DMI_MATCH(DMI_BOARD_VENDOR, "System76"),
> -                       DMI_MATCH(DMI_PRODUCT_VERSION, "pang13"),
> -               }
> -       },
> -       {
> -               .driver_data = &acp6x_card,
> -               .matches = {
> -                       DMI_MATCH(DMI_BOARD_VENDOR, "Micro-Star International Co., Ltd."),
> -                       DMI_MATCH(DMI_PRODUCT_NAME, "Bravo 15 C7UCX"),
> -               }
> -       },
> -       {
> -               .driver_data = &acp6x_card,
> -               .matches = {
> -                       DMI_MATCH(DMI_BOARD_VENDOR, "HONOR"),
> -                       DMI_MATCH(DMI_PRODUCT_NAME, "GOH-X"),
> -               }
> -       },
> -       {
> -               .driver_data = &acp6x_card,
> -               .matches = {
> -                       DMI_MATCH(DMI_BOARD_VENDOR, "RB"),
> -                       DMI_MATCH(DMI_BOARD_NAME, "XyloD5_RBU"),
> -               }
> -       },
> -       {
> -               .driver_data = &acp6x_card,
> -               .matches = {
> -                       DMI_MATCH(DMI_BOARD_VENDOR, "ASUSTeK COMPUTER INC."),
> -                       DMI_MATCH(DMI_PRODUCT_NAME, "Vivobook_ASUSLaptop M6501RR_M6501RR"),
> -               }
> -       },
> -       {
> -               .driver_data = &acp6x_card,
> -               .matches = {
> -                       DMI_MATCH(DMI_BOARD_VENDOR, "ASUSTeK COMPUTER INC."),
> -                       DMI_MATCH(DMI_PRODUCT_NAME, "ASUS EXPERTBOOK BM1503CDA"),
> -               }
> -       },
> -       {
> -               .driver_data = &acp6x_card,
> -               .matches = {
> -                       DMI_MATCH(DMI_BOARD_VENDOR, "ASUSTeK COMPUTER INC."),
> -                       DMI_MATCH(DMI_BOARD_NAME, "PM1503CDA"),
> -               }
> -       },
> -       {
> -               .driver_data = &acp6x_card,
> -               .matches = {
> -                       DMI_MATCH(DMI_BOARD_VENDOR, "ASUSTeK COMPUTER INC."),
> -                       DMI_MATCH(DMI_BOARD_NAME, "BM1403CDA"),
> -               }
> -       },
> -       {
> -               .driver_data = &acp6x_card,
> -               .matches = {
> -                       DMI_MATCH(DMI_BOARD_VENDOR, "Micro-Star International Co., Ltd."),
> -                       DMI_MATCH(DMI_PRODUCT_NAME, "Thin A15 B7VF"),
> -               }
> -       },
> -       {
> -               .driver_data = &acp6x_card,
> -               .matches = {
> -                       DMI_MATCH(DMI_BOARD_VENDOR, "Micro-Star International Co., Ltd."),
> -                       DMI_MATCH(DMI_PRODUCT_NAME, "Thin A15 B7VE"),
> -               }
> -       },
> -       {
> -               .driver_data = &acp6x_card,
> -               .matches = {
> -                       DMI_MATCH(DMI_BOARD_VENDOR, "Micro-Star International Co., Ltd."),
> -                       DMI_MATCH(DMI_PRODUCT_NAME, "Thin A15 B7UC"),
> -               }
> -       },
> -       {
> -               .driver_data = &acp6x_card,
> -               .matches = {
> -                       DMI_MATCH(DMI_BOARD_VENDOR, "ASUSTeK COMPUTER INC."),
> -                       DMI_MATCH(DMI_PRODUCT_NAME, "M7601RM"),
> -               }
> -       },
> -       {
> -               .driver_data = &acp6x_card,
> -               .matches = {
> -                       DMI_MATCH(DMI_BOARD_VENDOR, "Micro-Star International Co., Ltd."),
> -                       DMI_MATCH(DMI_BOARD_NAME, "MS-17LN"),
> -               }
> -       },
> -       {
> -               .driver_data = &acp6x_card,
> -               .matches = {
> -                       DMI_MATCH(DMI_BOARD_VENDOR, "ASUSTeK COMPUTER INC."),
> -                       DMI_MATCH(DMI_BOARD_NAME, "PM1403CDA"),
> -               }
> -       },
> -       {
> -               .driver_data = &acp6x_card,
> -               .matches = {
> -                       DMI_MATCH(DMI_BOARD_VENDOR, "ASUSTeK COMPUTER INC."),
> -                       DMI_MATCH(DMI_PRODUCT_NAME, "Vivobook_ASUSLaptop M6500RE_M6500RE"),
> -               }
> -       },
> -       {
> -               .driver_data = &acp6x_card,
> -               .matches = {
> -                       DMI_MATCH(DMI_BOARD_VENDOR, "XIAOMI"),
> -                       DMI_MATCH(DMI_BOARD_NAME, "TM2423"),
> -               }
> -       },
> -       {
> -               .driver_data = &acp6x_card,
> -               .matches = {
> -                       DMI_MATCH(DMI_BOARD_VENDOR, "XIAOMI"),
> -                       DMI_MATCH(DMI_BOARD_NAME, "TM2422"),
> -               }
> -       },
> -       {
> -               .driver_data = &acp6x_card,
> -               .matches = {
> -                       DMI_MATCH(DMI_BOARD_VENDOR, "Hewlett-Packard"),
> -                       DMI_MATCH(DMI_PRODUCT_NAME, "HP 255R 15.6 inch G10 Notebook PC"),
> -               }
> -       },
> -       {
> -               .driver_data = &acp6x_card,
> -               .matches = {
> -                       DMI_MATCH(DMI_BOARD_VENDOR, "ASUSTeK COMPUTER INC."),
> -                       DMI_MATCH(DMI_PRODUCT_NAME, "TUF Gaming A16 FA607NUQ"),
> -               }
> -       },
> -       {
> -               .driver_data = &acp6x_card,
> -               .matches = {
> -                       DMI_MATCH(DMI_BOARD_VENDOR, "GIGABYTE"),
> -                       DMI_MATCH(DMI_PRODUCT_NAME, "GIGABYTE EAGLE 9MJ"),
> -               }
> -       },
> -       {}
> -};
>
>   static int acp6x_probe(struct platform_device *pdev)
>   {
> -       const struct dmi_system_id *dmi_id;
> -       struct snd_soc_card *card;
> -       struct acpi_device *adev;
> -       acpi_handle handle;
> -       acpi_integer dmic_status;
> +       struct pci_dev *pci = to_pci_dev(pdev->dev.parent);
> +       struct snd_soc_card *card = &acp6x_card;
>          int ret;
> -       bool is_dmic_enable, wov_en;
> -
> -       /* IF WOV entry not found, enable dmic based on AcpDmicConnected entry*/
> -       is_dmic_enable = false;
> -       wov_en = true;
> -       /* check the parent device's firmware node has _DSD or not */
> -       adev = ACPI_COMPANION(pdev->dev.parent);
> -       if (adev) {
> -               const union acpi_object *obj;
> -
> -               if (!acpi_dev_get_property(adev, "AcpDmicConnected",
> ACPI_TYPE_INTEGER, &obj) &&
> -                   obj->integer.value == 1)
> -                       is_dmic_enable = true;
> -       }
> -
> -       handle = ACPI_HANDLE(pdev->dev.parent);
> -       ret = acpi_evaluate_integer(handle, "_WOV", NULL, &dmic_status);
> -       if (!ACPI_FAILURE(ret)) {
> -               wov_en = dmic_status;
> -               if (!wov_en)
> -                       goto check_dmi_entry;
> -       } else {
> -               /* Incase of ACPI method read failure then jump to check_dmi_entry */
> -               goto check_dmi_entry;
> -       }
>
> -       if (is_dmic_enable)
> -               platform_set_drvdata(pdev, &acp6x_card);
> -
> -check_dmi_entry:
> -       /* check for any DMI overrides */
> -       dmi_id = dmi_first_match(yc_acp_quirk_table);
> -       if (dmi_id)
> -               platform_set_drvdata(pdev, dmi_id->driver_data);
> -
> -       card = platform_get_drvdata(pdev);
> -       if (!card)
> +       if (!snd_acp6x_platform_has_dmic(pci))
>                  return -ENODEV;
> -       dev_info(&pdev->dev, "Enabling ACP DMIC support via %s", dmi_id ?
> "DMI" : "ACPI");
> +
> +       platform_set_drvdata(pdev, card);
> +       dev_info(&pdev->dev, "Enabling ACP DMIC support\n");
>          acp6x_card.dev = &pdev->dev;
>
>          ret = devm_snd_soc_register_card(&pdev->dev, card);
> -       if (ret) {
> +       if (ret)
>                  return dev_err_probe(&pdev->dev, ret,
> -                               "snd_soc_register_card(%s) failed\n",
> -                               card->name);
> -       }
> +                                    "snd_soc_register_card(%s) failed\n",
> +                                    card->name);
> +
>          return 0;
>   }
>
> diff --git a/sound/soc/amd/yc/acp6x-quirks.c b/sound/soc/amd/yc/acp6x-quirks.c
> new file mode 100644
> index 000000000000..9c551af43ad7
> --- /dev/null
> +++ b/sound/soc/amd/yc/acp6x-quirks.c
> @@ -0,0 +1,884 @@
> +// SPDX-License-Identifier: GPL-2.0+
> +/*
> + * AMD Yellow Carp (ACP6x) platform quirks.
> + *
> + * The ACP block shares the audio clock domain with the HDA controller, so it
> + * must only be initialized on boards that actually use its DMIC path.  That
> + * cannot be derived from firmware alone: some boards ship a template _WOV
> + * method that unconditionally returns 1, and others describe nothing at all.
> + * The boards that are known to wire the DMIC are listed below.
> + *
> + * The object is linked into snd-pci-acp6x, which owns the device and makes
> + * the decision; the machine driver receives the result through platform data.
> + */
> +
> +#include <linux/acpi.h>
> +#include <linux/dmi.h>
> +#include <linux/pci.h>
snd_acp6x_platform_has_dmic() takes a struct pci_dev *, so the machine
driver must now include linux/pci.h and handle a PCI object it did not
previously need. The original code used pdev->dev.parent (the platform
device's parent, which is the PCI device) without ever including
linux/pci.h or touching struct pci_dev directly.

If the helper is moved back into the machine driver as suggested above,
this include and the PCI type dependency disappear entirely.
> +
> +#include "acp6x.h"
> +
> +static const struct dmi_system_id yc_acp_quirk_table[] = {
> +       {
> +               .matches = {
> +                       DMI_MATCH(DMI_SYS_VENDOR, "Acer"),
> +                       DMI_MATCH(DMI_PRODUCT_NAME, "Aspire AG14-22P"),
> +               }
> +       },
> +       {
> +               .matches = {
> +                       DMI_MATCH(DMI_BOARD_VENDOR, "Lecoo"),
> +                       DMI_MATCH(DMI_PRODUCT_NAME, "Bellator N176"),
> +               }
> +       },
> +       {
> +               .matches = {
> +                       DMI_MATCH(DMI_BOARD_VENDOR, "HP"),
> +                       DMI_MATCH(DMI_PRODUCT_NAME, "HP Laptop 15-fc0xxx"),
> +               }
> +       },
> +       {
> +               .matches = {
> +                       DMI_MATCH(DMI_BOARD_VENDOR, "HP"),
> +                       DMI_MATCH(DMI_PRODUCT_NAME, "OMEN Gaming Laptop 16-ap0xxx"),
> +               }
> +       },
> +       {
> +               .matches = {
> +                       DMI_MATCH(DMI_BOARD_VENDOR, "Dell Inc."),
> +                       DMI_MATCH(DMI_PRODUCT_NAME, "Dell G15 5525"),
> +               }
> +       },
> +       {
> +               .matches = {
> +                       DMI_MATCH(DMI_BOARD_VENDOR, "LENOVO"),
> +                       DMI_MATCH(DMI_PRODUCT_NAME, "21D0"),
> +               }
> +       },
> +       {
> +               .matches = {
> +                       DMI_MATCH(DMI_BOARD_VENDOR, "LENOVO"),
> +                       DMI_MATCH(DMI_PRODUCT_NAME, "21D1"),
> +               }
> +       },
> +       {
> +               .matches = {
> +                       DMI_MATCH(DMI_BOARD_VENDOR, "LENOVO"),
> +                       DMI_MATCH(DMI_PRODUCT_NAME, "21D2"),
> +               }
> +       },
> +       {
> +               .matches = {
> +                       DMI_MATCH(DMI_BOARD_VENDOR, "LENOVO"),
> +                       DMI_MATCH(DMI_PRODUCT_NAME, "21D3"),
> +               }
> +       },
> +       {
> +               .matches = {
> +                       DMI_MATCH(DMI_BOARD_VENDOR, "LENOVO"),
> +                       DMI_MATCH(DMI_PRODUCT_NAME, "21D4"),
> +               }
> +       },
> +       {
> +               .matches = {
> +                       DMI_MATCH(DMI_BOARD_VENDOR, "LENOVO"),
> +                       DMI_MATCH(DMI_PRODUCT_NAME, "21D5"),
> +               }
> +       },
> +       {
> +               .matches = {
> +                       DMI_MATCH(DMI_BOARD_VENDOR, "LENOVO"),
> +                       DMI_MATCH(DMI_PRODUCT_NAME, "21CF"),
> +               }
> +       },
> +       {
> +               .matches = {
> +                       DMI_MATCH(DMI_BOARD_VENDOR, "LENOVO"),
> +                       DMI_MATCH(DMI_PRODUCT_NAME, "21CG"),
> +               }
> +       },
> +       {
> +               .matches = {
> +                       DMI_MATCH(DMI_BOARD_VENDOR, "LENOVO"),
> +                       DMI_MATCH(DMI_PRODUCT_NAME, "21CQ"),
> +               }
> +       },
> +       {
> +               .matches = {
> +                       DMI_MATCH(DMI_BOARD_VENDOR, "LENOVO"),
> +                       DMI_MATCH(DMI_PRODUCT_NAME, "21CR"),
> +               }
> +       },
> +       {
> +               .matches = {
> +                       DMI_MATCH(DMI_BOARD_VENDOR, "LENOVO"),
> +                       DMI_MATCH(DMI_PRODUCT_NAME, "21CM"),
> +               }
> +       },
> +       {
> +               .matches = {
> +                       DMI_MATCH(DMI_BOARD_VENDOR, "LENOVO"),
> +                       DMI_MATCH(DMI_PRODUCT_NAME, "21CN"),
> +               }
> +       },
> +       {
> +               .matches = {
> +                       DMI_MATCH(DMI_BOARD_VENDOR, "LENOVO"),
> +                       DMI_MATCH(DMI_PRODUCT_NAME, "21CH"),
> +               }
> +       },
> +       {
> +               .matches = {
> +                       DMI_MATCH(DMI_BOARD_VENDOR, "LENOVO"),
> +                       DMI_MATCH(DMI_PRODUCT_NAME, "21CJ"),
> +               }
> +       },
> +       {
> +               .matches = {
> +                       DMI_MATCH(DMI_BOARD_VENDOR, "LENOVO"),
> +                       DMI_MATCH(DMI_PRODUCT_NAME, "21CK"),
> +               }
> +       },
> +       {
> +               .matches = {
> +                       DMI_MATCH(DMI_BOARD_VENDOR, "LENOVO"),
> +                       DMI_MATCH(DMI_PRODUCT_NAME, "21CL"),
> +               }
> +       },
> +       {
> +               .matches = {
> +                       DMI_MATCH(DMI_BOARD_VENDOR, "LENOVO"),
> +                       DMI_MATCH(DMI_PRODUCT_NAME, "21EF"),
> +               }
> +       },
> +       {
> +               .matches = {
> +                       DMI_MATCH(DMI_BOARD_VENDOR, "LENOVO"),
> +                       DMI_MATCH(DMI_PRODUCT_NAME, "21EM"),
> +               }
> +       },
> +       {
> +               .matches = {
> +                       DMI_MATCH(DMI_BOARD_VENDOR, "LENOVO"),
> +                       DMI_MATCH(DMI_PRODUCT_NAME, "21EN"),
> +               }
> +       },
> +       {
> +               .matches = {
> +                       DMI_MATCH(DMI_BOARD_VENDOR, "LENOVO"),
> +                       DMI_MATCH(DMI_PRODUCT_NAME, "21HY"),
> +               }
> +       },
> +       {
> +               .matches = {
> +                       DMI_MATCH(DMI_BOARD_VENDOR, "LENOVO"),
> +                       DMI_MATCH(DMI_PRODUCT_NAME, "21J0"),
> +               }
> +       },
> +       {
> +               .matches = {
> +                       DMI_MATCH(DMI_BOARD_VENDOR, "LENOVO"),
> +                       DMI_MATCH(DMI_PRODUCT_NAME, "21J5"),
> +               }
> +       },
> +       {
> +               .matches = {
> +                       DMI_MATCH(DMI_BOARD_VENDOR, "LENOVO"),
> +                       DMI_MATCH(DMI_PRODUCT_NAME, "21J6"),
> +               }
> +       },
> +       {
> +               .matches = {
> +                       DMI_MATCH(DMI_BOARD_VENDOR, "LENOVO"),
> +                       DMI_MATCH(DMI_PRODUCT_NAME, "21JN"),
> +               }
> +       },
> +       {
> +               .matches = {
> +                       DMI_MATCH(DMI_BOARD_VENDOR, "LENOVO"),
> +                       DMI_MATCH(DMI_PRODUCT_NAME, "21M1"),
> +               }
> +       },
> +       {
> +               .matches = {
> +                       DMI_MATCH(DMI_BOARD_VENDOR, "LENOVO"),
> +                       DMI_MATCH(DMI_PRODUCT_NAME, "21M3"),
> +               }
> +       },
> +       {
> +               .matches = {
> +                       DMI_MATCH(DMI_BOARD_VENDOR, "LENOVO"),
> +                       DMI_MATCH(DMI_PRODUCT_NAME, "21M4"),
> +               }
> +       },
> +       {
> +               .matches = {
> +                       DMI_MATCH(DMI_BOARD_VENDOR, "LENOVO"),
> +                       DMI_MATCH(DMI_PRODUCT_NAME, "21M5"),
> +               }
> +       },
> +       {
> +               .matches = {
> +                       DMI_MATCH(DMI_BOARD_VENDOR, "LENOVO"),
> +                       DMI_MATCH(DMI_PRODUCT_NAME, "21M6"),
> +               }
> +       },
> +       {
> +               .matches = {
> +                       DMI_MATCH(DMI_BOARD_VENDOR, "LENOVO"),
> +                       DMI_MATCH(DMI_PRODUCT_NAME, "21ME"),
> +               }
> +       },
> +       {
> +               .matches = {
> +                       DMI_MATCH(DMI_BOARD_VENDOR, "LENOVO"),
> +                       DMI_MATCH(DMI_PRODUCT_NAME, "82QF"),
> +               }
> +       },
> +       {
> +               .matches = {
> +                       DMI_MATCH(DMI_BOARD_VENDOR, "LENOVO"),
> +                       DMI_MATCH(DMI_PRODUCT_NAME, "82TL"),
> +               }
> +       },
> +       {
> +               .matches = {
> +                       DMI_MATCH(DMI_BOARD_VENDOR, "LENOVO"),
> +                       DMI_MATCH(DMI_PRODUCT_NAME, "82UG"),
> +               }
> +       },
> +       {
> +               .matches = {
> +                       DMI_MATCH(DMI_BOARD_VENDOR, "LENOVO"),
> +                       DMI_MATCH(DMI_PRODUCT_NAME, "82UU"),
> +               }
> +       },
> +       {
> +               .matches = {
> +                       DMI_MATCH(DMI_BOARD_VENDOR, "LENOVO"),
> +                       DMI_MATCH(DMI_PRODUCT_NAME, "82V2"),
> +               }
> +       },
> +       {
> +               .matches = {
> +                       DMI_MATCH(DMI_BOARD_VENDOR, "LENOVO"),
> +                       DMI_MATCH(DMI_PRODUCT_NAME, "82YM"),
> +               }
> +       },
> +       {
> +               .matches = {
> +                       DMI_MATCH(DMI_BOARD_VENDOR, "LENOVO"),
> +                       DMI_MATCH(DMI_PRODUCT_NAME, "83AS"),
> +               }
> +       },
> +       {
> +               .matches = {
> +                       DMI_MATCH(DMI_BOARD_VENDOR, "LENOVO"),
> +                       DMI_MATCH(DMI_PRODUCT_NAME, "83BS"),
> +               }
> +       },
> +       {
> +               .matches = {
> +                       DMI_MATCH(DMI_BOARD_VENDOR, "LENOVO"),
> +                       DMI_MATCH(DMI_PRODUCT_NAME, "83HN"),
> +               }
> +       },
> +       {
> +               .matches = {
> +                       DMI_MATCH(DMI_BOARD_VENDOR, "LENOVO"),
> +                       DMI_MATCH(DMI_PRODUCT_NAME, "83L3"),
> +               }
> +       },
> +       {
> +               .matches = {
> +                       DMI_MATCH(DMI_BOARD_VENDOR, "LENOVO"),
> +                       DMI_MATCH(DMI_PRODUCT_NAME, "83N6"),
> +               }
> +       },
> +       {
> +               .matches = {
> +                       DMI_MATCH(DMI_BOARD_VENDOR, "LENOVO"),
> +                       DMI_MATCH(DMI_PRODUCT_NAME, "83Q2"),
> +               }
> +       },
> +       {
> +               .matches = {
> +                       DMI_MATCH(DMI_BOARD_VENDOR, "LENOVO"),
> +                       DMI_MATCH(DMI_PRODUCT_NAME, "83Q3"),
> +               }
> +       },
> +       {
> +               .matches = {
> +                       DMI_MATCH(DMI_BOARD_VENDOR, "LENOVO"),
> +                       DMI_MATCH(DMI_PRODUCT_NAME, "83UU"),
> +               }
> +       },
> +       {
> +               .matches = {
> +                       DMI_MATCH(DMI_BOARD_VENDOR, "LENOVO"),
> +                       DMI_MATCH(DMI_PRODUCT_NAME, "84CS"),
> +               }
> +       },
> +       {
> +               .matches = {
> +                       DMI_MATCH(DMI_BOARD_VENDOR, "LENOVO"),
> +                       DMI_MATCH(DMI_PRODUCT_NAME, "83VD"),
> +               }
> +       },
> +       {
> +               .matches = {
> +                       DMI_MATCH(DMI_BOARD_VENDOR, "RB"),
> +                       DMI_MATCH(DMI_PRODUCT_NAME, "Nitro ANV15-41"),
> +               }
> +       },
> +       {
> +               .matches = {
> +                       DMI_MATCH(DMI_BOARD_VENDOR, "RB"),
> +                       DMI_MATCH(DMI_PRODUCT_NAME, "Nitro AN16-41"),
> +               }
> +       },
> +       {
> +               .matches = {
> +                       DMI_MATCH(DMI_BOARD_VENDOR, "RB"),
> +                       DMI_MATCH(DMI_PRODUCT_NAME, "Nitro AN17-41"),
> +               }
> +       },
> +       {
> +               .matches = {
> +                       DMI_MATCH(DMI_BOARD_VENDOR, "LENOVO"),
> +                       DMI_MATCH(DMI_PRODUCT_NAME, "83J2"),
> +               }
> +       },
> +       {
> +               .matches = {
> +                       DMI_MATCH(DMI_BOARD_VENDOR, "LENOVO"),
> +                       DMI_MATCH(DMI_PRODUCT_NAME, "83J3"),
> +               }
> +       },
> +       {
> +               .matches = {
> +                       DMI_MATCH(DMI_BOARD_VENDOR, "ASUSTeK COMPUTER INC."),
> +                       DMI_MATCH(DMI_PRODUCT_NAME, "UM5302TA"),
> +               }
> +       },
> +       {
> +               .matches = {
> +                       DMI_MATCH(DMI_BOARD_VENDOR, "ASUSTeK COMPUTER INC."),
> +                       DMI_MATCH(DMI_PRODUCT_NAME, "M5402RA"),
> +               }
> +       },
> +       {
> +               .matches = {
> +                       DMI_MATCH(DMI_BOARD_VENDOR, "ASUSTeK COMPUTER INC."),
> +                       DMI_MATCH(DMI_PRODUCT_NAME, "M5602RA"),
> +               }
> +       },
> +       {
> +               .matches = {
> +                       DMI_MATCH(DMI_BOARD_VENDOR, "ASUSTeK COMPUTER INC."),
> +                       DMI_MATCH(DMI_PRODUCT_NAME, "M6400RC"),
> +               }
> +       },
> +       {
> +               .matches = {
> +                       DMI_MATCH(DMI_BOARD_VENDOR, "ASUSTeK COMPUTER INC."),
> +                       DMI_MATCH(DMI_PRODUCT_NAME, "M3402RA"),
> +               }
> +       },
> +       {
> +               .matches = {
> +                       DMI_MATCH(DMI_BOARD_VENDOR, "ASUSTeK COMPUTER INC."),
> +                       DMI_MATCH(DMI_PRODUCT_NAME, "M6500RC"),
> +               }
> +       },
> +       {
> +               .matches = {
> +                       DMI_MATCH(DMI_BOARD_VENDOR, "ASUSTeK COMPUTER INC."),
> +                       DMI_MATCH(DMI_PRODUCT_NAME, "M6500RE"),
> +               }
> +       },
> +       {
> +               .matches = {
> +                       DMI_MATCH(DMI_BOARD_VENDOR, "ASUSTeK COMPUTER INC."),
> +                       DMI_MATCH(DMI_PRODUCT_NAME, "M6501RM"),
> +               }
> +       },
> +       {
> +               .matches = {
> +                       DMI_MATCH(DMI_BOARD_VENDOR, "ASUSTeK COMPUTER INC."),
> +                       DMI_MATCH(DMI_PRODUCT_NAME, "E1404FA"),
> +               }
> +       },
> +       {
> +               .matches = {
> +                       DMI_MATCH(DMI_BOARD_VENDOR, "ASUSTeK COMPUTER INC."),
> +                       DMI_MATCH(DMI_PRODUCT_NAME, "E1504FA"),
> +               }
> +       },
> +       {
> +               .matches = {
> +                       DMI_MATCH(DMI_BOARD_VENDOR, "ASUSTeK COMPUTER INC."),
> +                       DMI_MATCH(DMI_PRODUCT_NAME, "M7600RE"),
> +               }
> +       },
> +       {
> +               .matches = {
> +                       DMI_MATCH(DMI_BOARD_VENDOR, "ASUSTeK COMPUTER INC."),
> +                       DMI_MATCH(DMI_PRODUCT_NAME, "M3502RA"),
> +               }
> +       },
> +       {
> +               .matches = {
> +                       DMI_MATCH(DMI_BOARD_VENDOR, "Micro-Star International Co., Ltd."),
> +                       DMI_MATCH(DMI_PRODUCT_NAME, "Bravo 15 B7ED"),
> +               }
> +       },
> +       {
> +               .matches = {
> +                       DMI_MATCH(DMI_BOARD_VENDOR, "Micro-Star International Co., Ltd."),
> +                       DMI_MATCH(DMI_PRODUCT_NAME, "Crosshair A17 HX D8WFKG"),
> +               }
> +       },
> +       {
> +               .matches = {
> +                       DMI_MATCH(DMI_BOARD_VENDOR, "Micro-Star International Co., Ltd."),
> +                       DMI_MATCH(DMI_PRODUCT_NAME, "Bravo 15 C7VE"),
> +               }
> +       },
> +       {
> +               .matches = {
> +                       DMI_MATCH(DMI_BOARD_VENDOR, "Micro-Star International Co., Ltd."),
> +                       DMI_MATCH(DMI_PRODUCT_NAME, "Bravo 15 C7VF"),
> +               }
> +       },
> +       {
> +               .matches = {
> +                       DMI_MATCH(DMI_BOARD_VENDOR, "Micro-Star International Co., Ltd."),
> +                       DMI_MATCH(DMI_PRODUCT_NAME, "Alpha 17 C7VF"),
> +               }
> +       },
> +       {
> +               .matches = {
> +                       DMI_MATCH(DMI_BOARD_VENDOR, "Micro-Star International Co., Ltd."),
> +                       DMI_MATCH(DMI_PRODUCT_NAME, "Bravo 17 D7VEK"),
> +               }
> +       },
> +       {
> +               .matches = {
> +                       DMI_MATCH(DMI_BOARD_VENDOR, "Micro-Star International Co., Ltd."),
> +                       DMI_MATCH(DMI_PRODUCT_NAME, "Bravo 17 D7VF"),
> +               }
> +       },
> +       {
> +               .matches = {
> +                       DMI_MATCH(DMI_BOARD_VENDOR, "Micro-Star International Co., Ltd."),
> +                       DMI_MATCH(DMI_PRODUCT_NAME, "Vector A16 HX A8WHG"),
> +               }
> +       },
> +       {
> +               .matches = {
> +                       DMI_MATCH(DMI_BOARD_VENDOR, "Micro-Star International Co., Ltd."),
> +                       DMI_MATCH(DMI_PRODUCT_NAME, "Crosshair A16 HX D7WFKG"),
> +               }
> +       },
> +       {
> +               .matches = {
> +                       DMI_MATCH(DMI_SYS_VENDOR, "Micro-Star International Co., Ltd."),
> +                       DMI_MATCH(DMI_PRODUCT_NAME, "Crosshair A16 HX D8WGKG"),
> +               }
> +       },
> +       {
> +               .matches = {
> +                       DMI_EXACT_MATCH(DMI_BOARD_VENDOR, "Micro-Star International Co., Ltd."),
> +                       DMI_EXACT_MATCH(DMI_BOARD_NAME, "MS-184L"),
> +                       DMI_EXACT_MATCH(DMI_PRODUCT_NAME, "Crosshair A18 HX A8WGKG"),
> +               }
> +       },
> +       {
> +               .matches = {
> +                       DMI_MATCH(DMI_BOARD_VENDOR, "Micro-Star International Co., Ltd."),
> +                       DMI_MATCH(DMI_PRODUCT_NAME, "Raider A18 HX A7VHG"),
> +               }
> +       },
> +       {
> +               .matches = {
> +                       DMI_MATCH(DMI_BOARD_VENDOR, "Micro-Star International Co., Ltd."),
> +                       DMI_MATCH(DMI_PRODUCT_NAME, "Vector A16 HX A8WIG"),
> +               }
> +       },
> +       {
> +               .matches = {
> +                       DMI_MATCH(DMI_BOARD_VENDOR, "Micro-Star International Co., Ltd."),
> +                       DMI_MATCH(DMI_PRODUCT_NAME, "Raider A18 HX A9WJG"),
> +               }
> +       },
> +       {
> +               .matches = {
> +                       DMI_MATCH(DMI_BOARD_VENDOR, "Alienware"),
> +                       DMI_MATCH(DMI_PRODUCT_NAME, "Alienware m15 R7 AMD"),
> +               }
> +       },
> +       {
> +               .matches = {
> +                       DMI_MATCH(DMI_BOARD_VENDOR, "Alienware"),
> +                       DMI_MATCH(DMI_PRODUCT_NAME, "Alienware m17 R5 AMD"),
> +               }
> +       },
> +       {
> +               .matches = {
> +                       DMI_MATCH(DMI_BOARD_VENDOR, "Alienware"),
> +                       DMI_MATCH(DMI_PRODUCT_NAME, "Alienware m18 R1 AMD"),
> +               }
> +       },
> +       {
> +               .matches = {
> +                       DMI_MATCH(DMI_BOARD_VENDOR, "TIMI"),
> +                       DMI_MATCH(DMI_PRODUCT_NAME, "Redmi Book Pro 14 2022"),
> +               }
> +       },
> +       {
> +               .matches = {
> +                       DMI_MATCH(DMI_BOARD_VENDOR, "TIMI"),
> +                       DMI_MATCH(DMI_PRODUCT_NAME, "Redmi Book Pro 15 2022"),
> +               }
> +       },
> +       {
> +               .matches = {
> +                       DMI_MATCH(DMI_BOARD_VENDOR, "TIMI"),
> +                       DMI_MATCH(DMI_PRODUCT_NAME, "Xiaomi Book Pro 14 2022"),
> +               }
> +       },
> +       {
> +               .matches = {
> +                       DMI_MATCH(DMI_BOARD_VENDOR, "TIMI"),
> +                       DMI_MATCH(DMI_PRODUCT_NAME, "Redmi G 2022"),
> +               }
> +       },
> +       {
> +               .matches = {
> +                       DMI_MATCH(DMI_BOARD_VENDOR, "Razer"),
> +                       DMI_MATCH(DMI_PRODUCT_NAME, "Blade 14 (2022) - RZ09-0427"),
> +               }
> +       },
> +       {
> +               .matches = {
> +                       DMI_MATCH(DMI_BOARD_VENDOR, "RB"),
> +                       DMI_MATCH(DMI_PRODUCT_NAME, "Swift SFA16-41"),
> +               }
> +       },
> +       {
> +               .matches = {
> +                       DMI_MATCH(DMI_BOARD_VENDOR, "RB"),
> +                       DMI_MATCH(DMI_PRODUCT_NAME, "Nitro AN515-46"),
> +               }
> +       },
> +       {
> +               .matches = {
> +                       DMI_MATCH(DMI_BOARD_VENDOR, "IRBIS"),
> +                       DMI_MATCH(DMI_PRODUCT_NAME, "15NBC1011"),
> +               }
> +       },
> +       {
> +               .matches = {
> +                       DMI_MATCH(DMI_BOARD_VENDOR, "ASUSTeK COMPUTER INC."),
> +                       DMI_MATCH(DMI_PRODUCT_NAME, "ASUS EXPERTBOOK PM1503CDA"),
> +               }
> +       },
> +       {
> +               .matches = {
> +                       DMI_MATCH(DMI_BOARD_VENDOR, "HP"),
> +                       DMI_MATCH(DMI_PRODUCT_NAME, "OMEN by HP Gaming Laptop 16z-n000"),
> +               }
> +       },
> +       {
> +               .matches = {
> +                       DMI_MATCH(DMI_BOARD_VENDOR, "HP"),
> +                       DMI_MATCH(DMI_PRODUCT_NAME, "Victus by HP Gaming Laptop 15-fb1xxx"),
> +               }
> +       },
> +       {
> +               .matches = {
> +                       DMI_MATCH(DMI_BOARD_VENDOR, "HP"),
> +                       DMI_MATCH(DMI_PRODUCT_NAME, "Victus by HP Gaming Laptop 15-fb2xxx"),
> +               }
> +       },
> +       {
> +               .matches = {
> +                       DMI_MATCH(DMI_BOARD_VENDOR, "HP"),
> +                       DMI_MATCH(DMI_BOARD_NAME, "8A42"),
> +               }
> +       },
> +       {
> +               .matches = {
> +                       DMI_MATCH(DMI_BOARD_VENDOR, "HP"),
> +                       DMI_MATCH(DMI_BOARD_NAME, "8A43"),
> +               }
> +       },
> +       {
> +               .matches = {
> +                       DMI_MATCH(DMI_BOARD_VENDOR, "HP"),
> +                       DMI_MATCH(DMI_BOARD_NAME, "8A44"),
> +               }
> +       },
> +       {
> +               .matches = {
> +                       DMI_MATCH(DMI_BOARD_VENDOR, "HP"),
> +                       DMI_MATCH(DMI_BOARD_NAME, "8A22"),
> +               }
> +       },
> +       {
> +               .matches = {
> +                       DMI_MATCH(DMI_BOARD_VENDOR, "HP"),
> +                       DMI_MATCH(DMI_BOARD_NAME, "8D22"),
> +               }
> +       },
> +       {
> +               .matches = {
> +                       DMI_MATCH(DMI_BOARD_VENDOR, "HP"),
> +                       DMI_MATCH(DMI_BOARD_NAME, "8A3E"),
> +               }
> +       },
> +       {
> +               .matches = {
> +                       DMI_MATCH(DMI_BOARD_VENDOR, "HP"),
> +                       DMI_MATCH(DMI_BOARD_NAME, "8A7F"),
> +               }
> +       },
> +       {
> +               .matches = {
> +                       DMI_MATCH(DMI_BOARD_VENDOR, "HP"),
> +                       DMI_MATCH(DMI_BOARD_NAME, "8A81"),
> +               }
> +       },
> +       {
> +               .matches = {
> +                       DMI_MATCH(DMI_BOARD_VENDOR, "HP"),
> +                       DMI_MATCH(DMI_BOARD_NAME, "8B27"),
> +               }
> +       },
> +       {
> +               .matches = {
> +                       DMI_MATCH(DMI_BOARD_VENDOR, "HP"),
> +                       DMI_MATCH(DMI_BOARD_NAME, "8B2F"),
> +               }
> +       },
> +       {
> +               .matches = {
> +                       DMI_MATCH(DMI_BOARD_VENDOR, "HP"),
> +                       DMI_MATCH(DMI_BOARD_NAME, "8BD6"),
> +               }
> +       },
> +       {
> +               .matches = {
> +                       DMI_MATCH(DMI_BOARD_VENDOR, "HP"),
> +                       DMI_MATCH(DMI_BOARD_NAME, "8DC2"),
> +               }
> +       },
> +       {
> +               .matches = {
> +                       DMI_MATCH(DMI_BOARD_VENDOR, "HP"),
> +                       DMI_MATCH(DMI_BOARD_NAME, "8EE3"),
> +               }
> +       },
> +       {
> +               .matches = {
> +                       DMI_MATCH(DMI_BOARD_VENDOR, "HP"),
> +                       DMI_MATCH(DMI_BOARD_NAME, "8EE4"),
> +               }
> +       },
> +       {
> +               .matches = {
> +                       DMI_MATCH(DMI_BOARD_VENDOR, "HP"),
> +                       DMI_MATCH(DMI_BOARD_NAME, "8E35"),
> +               }
> +       },
> +       {
> +               .matches = {
> +                       DMI_MATCH(DMI_BOARD_VENDOR, "HP"),
> +                       DMI_MATCH(DMI_BOARD_NAME, "8F06"),
> +               }
> +       },
> +       {
> +               .matches = {
> +                       DMI_MATCH(DMI_BOARD_VENDOR, "HP"),
> +                       DMI_MATCH(DMI_PRODUCT_NAME, "Victus by HP Laptop 16-e1xxx"),
> +               }
> +       },
> +       {
> +               .matches = {
> +                       DMI_MATCH(DMI_BOARD_VENDOR, "MECHREVO"),
> +                       DMI_MATCH(DMI_BOARD_NAME, "MRID6"),
> +               }
> +       },
> +       {
> +               .matches = {
> +                       DMI_MATCH(DMI_BOARD_VENDOR, "MDC"),
> +                       DMI_MATCH(DMI_BOARD_NAME, "Herbag_MDU"),
> +               }
> +       },
> +       {
> +               .matches = {
> +                       DMI_MATCH(DMI_BOARD_VENDOR, "MDC"),
> +                       DMI_MATCH(DMI_BOARD_NAME, "Herbag2_MDU"),
> +               }
> +       },
> +       {
> +               .matches = {
> +                       DMI_MATCH(DMI_BOARD_VENDOR, "System76"),
> +                       DMI_MATCH(DMI_PRODUCT_VERSION, "pang12"),
> +               }
> +       },
> +       {
> +               .matches = {
> +                       DMI_MATCH(DMI_BOARD_VENDOR, "System76"),
> +                       DMI_MATCH(DMI_PRODUCT_VERSION, "pang13"),
> +               }
> +       },
> +       {
> +               .matches = {
> +                       DMI_MATCH(DMI_BOARD_VENDOR, "Micro-Star International Co., Ltd."),
> +                       DMI_MATCH(DMI_PRODUCT_NAME, "Bravo 15 C7UCX"),
> +               }
> +       },
> +       {
> +               .matches = {
> +                       DMI_MATCH(DMI_BOARD_VENDOR, "HONOR"),
> +                       DMI_MATCH(DMI_PRODUCT_NAME, "GOH-X"),
> +               }
> +       },
> +       {
> +               .matches = {
> +                       DMI_MATCH(DMI_BOARD_VENDOR, "RB"),
> +                       DMI_MATCH(DMI_BOARD_NAME, "XyloD5_RBU"),
> +               }
> +       },
> +       {
> +               .matches = {
> +                       DMI_MATCH(DMI_BOARD_VENDOR, "ASUSTeK COMPUTER INC."),
> +                       DMI_MATCH(DMI_PRODUCT_NAME, "Vivobook_ASUSLaptop M6501RR_M6501RR"),
> +               }
> +       },
> +       {
> +               .matches = {
> +                       DMI_MATCH(DMI_BOARD_VENDOR, "ASUSTeK COMPUTER INC."),
> +                       DMI_MATCH(DMI_PRODUCT_NAME, "ASUS EXPERTBOOK BM1503CDA"),
> +               }
> +       },
> +       {
> +               .matches = {
> +                       DMI_MATCH(DMI_BOARD_VENDOR, "ASUSTeK COMPUTER INC."),
> +                       DMI_MATCH(DMI_BOARD_NAME, "PM1503CDA"),
> +               }
> +       },
> +       {
> +               .matches = {
> +                       DMI_MATCH(DMI_BOARD_VENDOR, "ASUSTeK COMPUTER INC."),
> +                       DMI_MATCH(DMI_BOARD_NAME, "BM1403CDA"),
> +               }
> +       },
> +       {
> +               .matches = {
> +                       DMI_MATCH(DMI_BOARD_VENDOR, "Micro-Star International Co., Ltd."),
> +                       DMI_MATCH(DMI_PRODUCT_NAME, "Thin A15 B7VF"),
> +               }
> +       },
> +       {
> +               .matches = {
> +                       DMI_MATCH(DMI_BOARD_VENDOR, "Micro-Star International Co., Ltd."),
> +                       DMI_MATCH(DMI_PRODUCT_NAME, "Thin A15 B7VE"),
> +               }
> +       },
> +       {
> +               .matches = {
> +                       DMI_MATCH(DMI_BOARD_VENDOR, "Micro-Star International Co., Ltd."),
> +                       DMI_MATCH(DMI_PRODUCT_NAME, "Thin A15 B7UC"),
> +               }
> +       },
> +       {
> +               .matches = {
> +                       DMI_MATCH(DMI_BOARD_VENDOR, "ASUSTeK COMPUTER INC."),
> +                       DMI_MATCH(DMI_PRODUCT_NAME, "M7601RM"),
> +               }
> +       },
> +       {
> +               .matches = {
> +                       DMI_MATCH(DMI_BOARD_VENDOR, "Micro-Star International Co., Ltd."),
> +                       DMI_MATCH(DMI_BOARD_NAME, "MS-17LN"),
> +               }
> +       },
> +       {
> +               .matches = {
> +                       DMI_MATCH(DMI_BOARD_VENDOR, "ASUSTeK COMPUTER INC."),
> +                       DMI_MATCH(DMI_BOARD_NAME, "PM1403CDA"),
> +               }
> +       },
> +       {
> +               .matches = {
> +                       DMI_MATCH(DMI_BOARD_VENDOR, "ASUSTeK COMPUTER INC."),
> +                       DMI_MATCH(DMI_PRODUCT_NAME, "Vivobook_ASUSLaptop M6500RE_M6500RE"),
> +               }
> +       },
> +       {
> +               .matches = {
> +                       DMI_MATCH(DMI_BOARD_VENDOR, "XIAOMI"),
> +                       DMI_MATCH(DMI_BOARD_NAME, "TM2423"),
> +               }
> +       },
> +       {
> +               .matches = {
> +                       DMI_MATCH(DMI_BOARD_VENDOR, "XIAOMI"),
> +                       DMI_MATCH(DMI_BOARD_NAME, "TM2422"),
> +               }
> +       },
> +       {
> +               .matches = {
> +                       DMI_MATCH(DMI_BOARD_VENDOR, "Hewlett-Packard"),
> +                       DMI_MATCH(DMI_PRODUCT_NAME, "HP 255R 15.6 inch G10 Notebook PC"),
> +               }
> +       },
> +       {
> +               .matches = {
> +                       DMI_MATCH(DMI_BOARD_VENDOR, "ASUSTeK COMPUTER INC."),
> +                       DMI_MATCH(DMI_PRODUCT_NAME, "TUF Gaming A16 FA607NUQ"),
> +               }
> +       },
> +       {
> +               .matches = {
> +                       DMI_MATCH(DMI_BOARD_VENDOR, "GIGABYTE"),
> +                       DMI_MATCH(DMI_PRODUCT_NAME, "GIGABYTE EAGLE 9MJ"),
> +               }
> +       },
> +       {}
> +};
> +
> +/**
> + * snd_acp6x_platform_has_dmic - Check whether the platform uses the ACP DMIC.
> + * @pci: the ACP PCI function.
> + *
> + * Firmware is only trusted for a positive verdict: _WOV that evaluates to
> + * zero, a missing method or a failed evaluation all fall back to the board
> + * list, while the AcpDmicConnected property can enable the path on its own.
> + * Anything else means "no consumer", and the caller must leave the block
> + * untouched.
> + *
> + * Return: true if the ACP DMIC path is wired on this platform.
> + */
> +bool snd_acp6x_platform_has_dmic(struct pci_dev *pci)
> +{
> +       struct acpi_device *adev = ACPI_COMPANION(&pci->dev);
> +       const union acpi_object *obj;
> +       acpi_integer wov;
> +
> +       if (!ACPI_HANDLE(&pci->dev) ||
> +           acpi_evaluate_integer(ACPI_HANDLE(&pci->dev), "_WOV", NULL, &wov) ||
> +           !wov)
The original acp6x_probe() treats _WOV == 0 as a hard negative verdict:

         wov_en = dmic_status;   /* dmic_status = 0 */
         if (!wov_en)
                 return -ENODEV; /* returns before check_dmi_entry */

The DMI table is never consulted when _WOV evaluates to zero; the
driver exits immediately. This is intentional: _WOV returning 0 means
the firmware explicitly reports no WOV/DMIC capability.

The new code conflates _WOV == 0 with _WOV evaluation failure:

         if (!ACPI_HANDLE(...) || acpi_evaluate_integer(...) || !wov)
                 return !!dmi_first_match(yc_acp_quirk_table);

When _WOV == 0 the new code falls through to a DMI lookup, which can
return true. A board with _WOV == 0 that also appears in the DMI table
will now get DMIC enabled, whereas before it was hard-disabled. This
is a functional change and contradicts the "No functional change" claim
in the commit message.

Split the conditions so that _WOV == 0 retains the hard-negative
behaviour:

         if (!ACPI_HANDLE(&pci->dev) ||
             acpi_evaluate_integer(ACPI_HANDLE(&pci->dev),
                                   "_WOV", NULL, &wov))
                 return !!dmi_first_match(yc_acp_quirk_table);

         if (!wov)
                 return false;   /* _WOV explicitly says no DMIC */
> +               return !!dmi_first_match(yc_acp_quirk_table);
> +
> +       if (adev && !acpi_dev_get_property(adev, "AcpDmicConnected",
> +                                          ACPI_TYPE_INTEGER, &obj) &&
> +           obj->integer.value == 1)
> +               return true;
> +
> +       return !!dmi_first_match(yc_acp_quirk_table);
dmi_first_match(yc_acp_quirk_table) is called twice. Hoist it to the
top of the function:

         bool dmi_has_dmic = !!dmi_first_match(yc_acp_quirk_table);

and return dmi_has_dmic at both fallback sites. The table walk runs
once instead of potentially twice.
> +}
> +EXPORT_SYMBOL_GPL(snd_acp6x_platform_has_dmic);
> diff --git a/sound/soc/amd/yc/acp6x.h b/sound/soc/amd/yc/acp6x.h
> index 2de7d1edf00b..ae022bfaf7d7 100644
> --- a/sound/soc/amd/yc/acp6x.h
> +++ b/sound/soc/amd/yc/acp6x.h
> @@ -107,4 +107,5 @@ static inline void acp6x_writel(u32 val, void
> __iomem *base_addr)
>   }
>
>   int snd_amd_acp_find_config(struct pci_dev *pci);
> +bool snd_acp6x_platform_has_dmic(struct pci_dev *pci);
>
> --
> 2.56.1

