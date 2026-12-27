Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.19
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798350732;
	b=JdOuBMcoNodDmi8+3CgeAtJ5hoS1GOn31Kdnru4CfBcH4lqeVEY7OdPkmtIYjh/QBHzD
	 /0PASiMxeGBfyuRe61JLLS+MtOpNPVxqA87sUt12/BqamkqHIo1BIq9z/4cAq4Lpy2u2n
	 3/iCmU2Ur1Zq0LnbrytHS7K89oDo4YDrDDvT0u/d+nVfvShYuLdLzidi05b5q0R7un/DQ
	 5/ii/xHunxiBMG6NdYGfeAQcii8mYBEGAbuJVAsl1a/cowCAupdIm17aWgT5qwhgdvOtD
	 ojfHWCaLA23phRj/NYBhkU+ZtlR6e8x6yzMtfe27ULuu1C7NzaX25Sz9oy1StsZ8caA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798350732;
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
	bh=iXbfFXHa344lDOZTTvpZjbB408jNSHzXZz/Bc7p9UOY=;
	b=A4NNQ+qNUuv5HlAsRMPbaQLM4L3VPDe38oQ30j7B4vIwjsldClJf69KBi+2MBe40yTSD
	 0H/Q5GPuzMumkCwgtRD/pu0/QnnggQGsy271HJUw2AlhajGVMNtJSAoBAjjUWq7HngI/W
	 c3aTUlvCUYuN/fM+FltTg7tPEE01d3MOzrW3KkY7RuKxo9EY0kDCsknApgLv8Q+WNFuMQ
	 ECU91tD+5s++Ur4V0enKnHr21dvyZWyTEk1EFiPUT6YpR6jvgiRTY+W5yzOAM+VnI4lAQ
	 C/ToIr/px4up8EH97+djqXyKcPXcQ8an24Yei2hiHHJ3F2LNHVtwMdb7fBll9FWlwyA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=v1FQqGKl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.19
Received: from PH8PR06CU001.outbound.protection.outlook.com (mail-westus3azon11012019.outbound.protection.outlook.com [40.107.209.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 953C1606A31A;
	Sun, 27 Dec 2026 05:52:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 953C1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=v1FQqGKl
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NwVuoUoeqBm2adAsYhKlLwJsF/1ylDP/siWV6iyq6eW6EZCZDxENOOafSs/SvQvtQovRdhHtXhyeMywsNbn5B41dSdJ+BeJNYHNo4XlXtT6ZgZkh4hHOJrVRxVCi5I6TGKLiQ/GSktm5sdUG6PhMQ58R3aJR44U0mpnvku67W+gP0YZKNikVFUWMyB1D0mu+KjP7cP3t9xMIoO1uTX5L6lKJgmlm0lcvWUoh9+C1pHzCaNkcy/8g2df7GDONuYb3hEs0t93HeV0/DfqhfoyuADaOlrHyyvIQhGo7bUJrl0yMtjGV9mB3yNk2+3xMBEXxA5VDCIKLICm1V365pjyAlg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=iXbfFXHa344lDOZTTvpZjbB408jNSHzXZz/Bc7p9UOY=;
 b=VxjRfplOK8um15N5C7mrvdO9cH3hk2gEz2mf1H0pn+TdrAkO1dKx/fQOkWdDNUjP5l23srAGWWnP6VawFNl7KJQ2YRNwgGDSXPPu/X9IqWcZ9H5nYwlxNFqT5tTPYAwbjo3K8x58F/4iYP5ecBUE4IAVa/xKqpcuF2BXNZ0tgljIyy42yMMD0EgMHJFXK5EjfuZfIgXcs8oJnb2iheO+icNZY8ocfe1SpADo7BgrkXkIybV9C21JHERhdDSL+LOsmbfX77/MAByAjtEwe5rA8o86B0CBVxRb/tCGqs+0AI8PSV/DEHshO6DFMiB13XuQAM79yBwQ2fqukdjMz04ehg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=iXbfFXHa344lDOZTTvpZjbB408jNSHzXZz/Bc7p9UOY=;
 b=v1FQqGKlEA2pFankG90XbW+sT4SJagxgoJDaTSssVPMh1PZDf8sba/0NtXXX5Ck1/8l1M5XfIVU5fdphLQeQhTqJczpov2No0r6fahXJLDADYVUzNlOhxknrLnauygzEco2gHD87OGLoDyXOG72QoN5akR7ie6VIDQ97E/uTpCg=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from CY5PR12MB6252.namprd12.prod.outlook.com (2603:10b6:930:20::17)
 by SJ2PR12MB9189.namprd12.prod.outlook.com (2603:10b6:a03:55b::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Sun, 27 Dec
 2026 05:52:08 +0000
Received: from CY5PR12MB6252.namprd12.prod.outlook.com
 ([fe80::ab00:d77:6014:64a2]) by CY5PR12MB6252.namprd12.prod.outlook.com
 ([fe80::ab00:d77:6014:64a2%5]) with mapi id 15.21.0755.013; Sun, 27 Dec 2026
 05:52:08 +0000
Message-ID: <100b4157-fa4d-457c-b977-033a0846b3b4@amd.com>
Date: Sun, 27 Dec 2026 11:20:46 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 02/11] soundwire: amd: add ACP7B/7E/7F hardware backend
To: Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>, vkoul@kernel.org
Cc: yung-chuan.liao@linux.intel.com, Sunil-kumar.Dommati@amd.com,
 venkataprasad.potturu@amd.com, Syed.SabaKareem@amd.com,
 Mario.Limonciello@amd.com, Poojitha.N@amd.com, deep.harsora@dell.com,
 Richard.Gong@amd.com, linux-sound@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261217111601.3595292-1-Vijendar.Mukunda@amd.com>
 <20261217111601.3595292-3-Vijendar.Mukunda@amd.com>
 <88d88cfe-b4e4-495b-b5f4-70c1f10ae0cb@linux.dev>
 <6f24dd28-f335-47ba-a399-77cb459ff998@amd.com>
 <22f9454e-959c-4495-a038-83de5606ef2d@linux.dev>
Content-Language: en-US
From: "Mukunda,Vijendar" <vijendar.mukunda@amd.com>
In-Reply-To: <22f9454e-959c-4495-a038-83de5606ef2d@linux.dev>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MA5P287CA0166.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:1ba::9) To CY5PR12MB6252.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CY5PR12MB6252:EE_|SJ2PR12MB9189:EE_
X-MS-Office365-Filtering-Correlation-Id: fbaf9556-5063-4027-f6cd-08df63dd8af5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|366016|376014|261223233116899003|18002099003|22082099003|10067099003|261026121527099003|261026140227099003|261022075727099003|261022105027099003|261028144727099003|261021121427099003|261021123027099003|261102123227099003|261009223027099003|6133799003|11063799006|4143699003|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info:
	D+WubytyhIgMms5sDdMfRzlGXFa6JvJe8awoMZpfWMjlC/jwC5GCP0fBbiJnq2zhHQ0sZ30LSMVodOZOt8vIR6o92PMZ0Nnw8zfokXn9DmbZMdoV4w2dDTWo2/hT0HXuQOqY/5bDBU5NK+rvnXg7wfbgSr/ASM61DuqTRmkileBnFKcO9J5Icq1NTj1jcOyWLEXTVe5orgmGb9fZTKwSWonPit7wxpVN8kl82AF0e6jnIe0FMfz3r4tFnYNFkiSdpjO0wl0bnp+XqYCOINCfune+E8AgH1+LYM+1euvalsYTnGBe87psgtbE1wjCTJhzAoajFD66dkNSq4ppyKInIMPjjmoEgBy+veipVigh1q07j0hEnzv/Txtt9AnpVjG+o3vUYE2rB7dXZJAPD2+iCZAm1PKfYnhf49eSl+m0hNOdwyuWTX0M/FUknxPwkrI8OfG/uH+mMGDfH6ePNJTEZOSDVVIDqEwXRvycGURhTHCPmRdKJuqPXCR4Ea6JorVw0je9I4IadElduqCDQnifBe8hxtsh53StqoJDYWHZBx+q09h+0usVzEduXtaOZCgjME4ItKSt9Cz0I8yncwqxdyNTUE84BPejA/TTBMcvbHbCQ9vYpi0KGEVyLNFQTWqNFnH2p4OmPdKdJwzNT6CiOJ//4JYSw5ECLJedBOkia9k=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CY5PR12MB6252.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(261223233116899003)(18002099003)(22082099003)(10067099003)(261026121527099003)(261026140227099003)(261022075727099003)(261022105027099003)(261028144727099003)(261021121427099003)(261021123027099003)(261102123227099003)(261009223027099003)(6133799003)(11063799006)(4143699003)(56012099006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?UnlNUUw3U2dNR2h4bVNzSkt5eUk5LzdQbUxCSEwxZCtRQVkwd2ozQTRaWE0v?=
 =?utf-8?B?RUFZWUZCV3JJTDJRUnZlMkdMMnQ3MlZ3UUtXWWd0cWFQRTBFVWVTUTRrZ0Rz?=
 =?utf-8?B?bFFnLy9Od2E2ZXdsTUJkcEhXeFJObUFZdXpoOGpwb1RodU8rUXdSeXczakhB?=
 =?utf-8?B?YW1naHZ1OU9rQnhVUU83NWlmYUk1WE1nSHZLZCs4UnMvNTBnMEdGR3B4ZzVj?=
 =?utf-8?B?dFRCYUpkdEdEWHRDOSszanFkVFprUEJjczVpOWVyUkpQdE1FSDVmVWR6Mmhu?=
 =?utf-8?B?ODU3SlRXSmpQTXBYeEdtT3FscmV5U2h6MkNkNlo4NmczNDZOL0lOb2RlR2li?=
 =?utf-8?B?Z3ArNzh0OXVwV2JTcGRNUWpMTm5vbkVSUXgwV2llZUI1aHpTaHZtWnRBZWls?=
 =?utf-8?B?OWNtd0pESkRPVnBaY1czOUNJQm5EMTlvRjRyMFE2K3pNN3ZRSWtLUkpBSWhr?=
 =?utf-8?B?UTNJcklPWmxYZWp3V05hMEJrTWlSakc3M0hpVFdENVZpcnRYdVJZdVhJUjlY?=
 =?utf-8?B?QUxOdTczcEp1Rk4wVHdSSDhSZmovRmlaR3p5U3IrU1J0Zy9NTEVpdWNGV084?=
 =?utf-8?B?SmloSEdjK051VmhEeUQ0R3YrbWlxZUw2eGhkbDlpS2pRQXEvbFlHR0ZqLzBy?=
 =?utf-8?B?WnVKWCtnOE1vWk5XQS9MQVA3LzBNWlBFV1JicWdlZm5DYk5KTWhIbzNkdGsr?=
 =?utf-8?B?Z2JzQ21KM2xOaGU5WmZFcTZvd2dPVWNtSDdJQks2eE9qYzUvYkZOcEoza1ZW?=
 =?utf-8?B?VTBENzllNDJWaTB2OC9FYnhwZW5xdE8zbHMvaysvdmthTHF5Q3lyOU5YY3RL?=
 =?utf-8?B?VmFxUjZIK3QwWlNZU1c1UU9VdFp4RGxmWTZWT05uNkppYVgxUFlhMk0rZ1FI?=
 =?utf-8?B?dVhTdkEva0dERjROSExQd21COGlrRGpWNTF3Z1YxL2tKWWF6bEJLWUx3VVFu?=
 =?utf-8?B?TFRiY1NLTVZmNDhmT21QVHNrMVBJQ3l5N0lMT1psZ3k5cXhjREdtNG5yQ05R?=
 =?utf-8?B?YlhncDN3S3JXRVNkTi9ZOEJOTm8wL282SG9XYVIzckZPUzN5bWlBUUt5a1hD?=
 =?utf-8?B?YzltNE52SnQ2eVhLbnBNMXZDcXB3MlN1ZWxFNTdkZklST0ZicnZ1dmZHa1Bv?=
 =?utf-8?B?ZlpSNHBzYlc3NS9RUzFPTVl2NGUyOWlmZW14K2srT3V1aE1KQXhNeUQzYWZr?=
 =?utf-8?B?UTV1c1NtYzRxS05rQ08xWW5JUEZ1VXRDd3Z5SXNDZkpTd2hvV2tIWURLRVJ0?=
 =?utf-8?B?cmlFZ29Xcmx1bUQxM3crTHBmMG5xQWx4THlEY2RQaUQ5cGp2dFBPUnNjTXBO?=
 =?utf-8?B?MjFsMVB5THl3UnFOMVhxcXQzNjR6MTVpdU5rOC9CMVhJenJ2elQ4bUlrNitl?=
 =?utf-8?B?cHJoMU40M2owbFc2MzVBMkRnME9EMWhVNWM0eGN6T0krRTZwTW11VnlVY3RC?=
 =?utf-8?B?bTE1dGZUQWRHYldYMlJEQko5L2ZtSnlJcFI1WjR4NnRrbFJ0YXRWQldmNzh5?=
 =?utf-8?B?LzYwdVZVeXNySkdNdnpRV1ZoZnhEK2dEV0lISTV0TW93L2hsK3hUL0NueFEr?=
 =?utf-8?B?Y1JQaGN3OXlvbWM5dTJLWVdqb1JjbkFhNmRZNTNsaHQ2Si9ZdnNQZDVkRzBQ?=
 =?utf-8?B?Si9aSG4zZ1FyUHJyNS83VzFvb0RoR0dFOERNMWhkNzcwU3Nld05QZ0wxanRX?=
 =?utf-8?B?NW9hbXQzT2JLdzFVdUI4ZGJHSU5ua1QzZldHU0tVUHYvb21hZTZrRkVGWHdV?=
 =?utf-8?B?SjJHM2gvRytSTnFlYmN2c1ZUZWpNZWszT1YrWU5sQzQwdldraEJOQ1YwamlZ?=
 =?utf-8?B?dTF2OGxCdzFuSWJlOTZlTFRjS2RpWUlEK0J4UFBGa2h5clpwNGI4TE5iWVdE?=
 =?utf-8?B?SFpDZXJ2ZHIyNzRWb3E0aHBIalMzdUxuU3ExV1dQaU9Kb0pPUGV1MXo2bUJi?=
 =?utf-8?B?dlIvbG1OSlVuVk8rVlUyYkRvYzkxVGJyWmFybGxERXk1aldJWllDbEQwZldE?=
 =?utf-8?B?d3JBRmY1T3ZCWEJ5ODlLcVc4R0d0V1pJOHpxN29Ya0o5K1U2R1NFci80S1lF?=
 =?utf-8?B?TmNPN2RROWN1RUg5YkZzUlJxMUJVbEc2QnpzK0h3UEkzM0RjM0ZsN0JHWGYr?=
 =?utf-8?B?MDJadlhWRGZ0SmFBT1FLTEdydWhOWDQwZ3lUaWlqcysyQjYrS1A1cnpLOVV2?=
 =?utf-8?B?T0svM2lxZXlxZkpldUcvSHJYbnovOVpsYVF1MitoYjIrbWJ4UlNLaDc4aHNR?=
 =?utf-8?B?TDdNK1BwUjJUWEVSYVVHNGg3M3ZuRTdHVHdyRkJuZ1NOc2s1NWNVUlBIdmVJ?=
 =?utf-8?B?enYwYXhsYm9SbkJGZEljTlFNeVI4VXdWenZMUkhjODEzMENSNndtQT09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: fbaf9556-5063-4027-f6cd-08df63dd8af5
X-MS-Exchange-CrossTenant-AuthSource: CY5PR12MB6252.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 27 Dec 2026 05:52:08.3626
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: VtNv5+PPWjTXEyV5IBgqhcQXHqnmMbSMvpvBBbOxYjAEgn7/9T7K1TwxL0Aysbu3nNRNLV/zRjF0vMh114i9Ng==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR12MB9189



On 12/18/26 04:12, Pierre-Louis Bossart wrote:
>>>> +static int amd_acp7x_sdw_suspend(struct amd_sdw_manager *amd_manager)
>>>> +{
>>>> +    struct sdw_bus *bus = &amd_manager->bus;
>>>> +    int ret;
>>>> +
>>>> +    if (bus->prop.hw_disabled) {
>>>> +        dev_dbg(bus->dev, "SoundWire manager %d is disabled,
>>>> ignoring\n", bus->link_id);
>>>> +        return 0;
>>>> +    }
>>>> +    if (amd_manager->power_mode_mask & AMD_SDW_CLK_STOP_MODE) {
>>>> +        acp_disable_sdw_interrupts(amd_manager);
>>>> +        cancel_work_sync(&amd_manager->amd_sdw_irq_thread);
>>>> +        cancel_work_sync(&amd_manager->amd_sdw_work);
>>>> +        acp_sdw_wake_enable(amd_manager, false);
>>>> +        ret = amd_sdw_host_wake_enable_by_rev(amd_manager, false);
>>>> +        if (ret)
>>>> +            return ret;
>>>> +        ret = amd_sdw_clock_stop(amd_manager);
>>>> +        if (ret)
>>>> +            return ret;
>>>> +        acp_enable_sdw_interrupts(amd_manager);
>>>> +    } else if (amd_manager->power_mode_mask & AMD_SDW_POWER_OFF_MODE) {
>>>> +        acp_disable_sdw_interrupts(amd_manager);
>>>> +        cancel_work_sync(&amd_manager->amd_sdw_irq_thread);
>>>> +        cancel_work_sync(&amd_manager->amd_sdw_work);
>>>> +        acp_sdw_wake_enable(amd_manager, false);
>>>> +        ret = amd_sdw_host_wake_enable_by_rev(amd_manager, false);
>>>> +        if (ret)
>>>> +            return ret;
>>>> +        ret = amd_sdw_clock_stop(amd_manager);
>>>> +        if (ret)
>>>> +            return ret;
>>>> +        ret = acp_disable_sdw_manager(amd_manager);
>>>> +        if (ret)
>>>> +            return ret;
>>>> +    }
>>>> +    return acp_sdw_set_device_state(amd_manager,
>>>> AMD_SDW_DEVICE_STATE_D3);
>>>> +}
>>> this routine doesn't seem to have anything specific to ACP7, is this a
>>> missed opportunity to move the code to common parts?
>> ACP7B/7E/7F use a completely different set of hardware registers
>> across the entire suspend sequence compared to ACP6.3/7.0/7.1/7.2.
>> The hw_ops dispatch table abstracts the register-level differences
>> behind common call sites, but the underlying implementation is
>> generation-specific throughout. Merging the two into a common
>> helper would obscure that distinction without reducing the actual
>> per-generation code.
> I think you missed my point. This is a hardware-specific helper with an
> acp7x prefix that relies on other generic abstracted helpers. That mix
> of hardware-specific flows and generic helpers is somewhat odd.
Point taken. The refactoring will remove suspend,
suspend_runtime and resume_runtime from struct
amd_sdw_hw_ops and implement the common PM sequences
directly in amd_suspend(), amd_suspend_runtime() and
amd_resume_runtime() using the existing individual
hw_ops operations. Where platform-specific sequence
deviations are needed, focused hw_ops hooks will be
added at the relevant points.

We will address all other pending review comments in
the next revision. However, since this hw_ops PM ops
refactoring spans two dependent patch series —
ACP6.3/7.0/7.1/7.2 (11 patches) and ACP7B/7E/7F
(11 patches) — could we defer it to a follow-up patch
series and get conditional acceptance of both series
in the meantime?
>>>> +static int amd_acp7x_sdw_post_bank_switch(struct sdw_bus *bus)
>>>> +{
>>>> +    u32 frame_size, frame_rate;
>>>> +    u32 us_delay;
>>>> +
>>>> +    frame_size = bus->params.row * bus->params.col;
>>>> +    if (!frame_size || !bus->params.curr_dr_freq)
>>>> +        return 0;
>>>> +
>>>> +    frame_rate = bus->params.curr_dr_freq / frame_size;
>>>> +    if (!frame_rate)
>>>> +        return 0;
>>>> +
>>>> +    /* Wait for one frame period after switching banks. */
>>>> +    us_delay = 1000000 / frame_rate;
>>>> +    udelay(us_delay);
>>>> +    return 0;
>>>> +}
>>> this is interesting, is the delay to
>>> a) prevent a new command from being sent?
>>> b) prevent any status from being read?
>>> c) all of the above and more?
>> Neither (a) nor (b) — the delay is to prevent DMA from being
>> enabled before the new banked parameters have settled in
>> hardware.
> Wow. I didn't expect this reply at all. The entire design philosophy
> behind the bank switch mechanism was that the DMAs are armed and
> enabled, FIFOs full. The bank switch done at a precise point is the
> final trigger.
>
> To enable a DMA *after* a bank switch makes me wonder how samples will
> be aligned to the transport frames? You'll lose the deterministic
> behavior we worked so hard to define in the standard... I don't quite
> get how this would work in a synchronized multi-link setting that you
> mentioned.
Agreed, the earlier description was imprecise. On ACP7x, DMA
is enabled after the bank switch commits. The ACP hardware
manages FIFO buffering to ensure correct operation without
data loss or sample misalignment. This approach is validated
in production on ACP63, ACP70, ACP71, and ACP72.

The delay in post_bank_switch covers a specific corner case —
clock scaling with a fixed frame shape — where enabling DMA
before the bank switch commits causes bitslot overlap and bus
clash. In all other scenarios the delay has no measurable
impact on stream startup latency.

Rather than a fixed delay, this can be replaced by polling the
Manager's current bank selection register. When it reflects
the new active bank, DMA is enabled at the next frame boundary
— hardware-driven and precise.

AMD multi-manager synchronization has a completely different
design. We will discuss the details when we submit the
follow-up GSYNC patch series.
>
>> After the bank switch response is received, the new banked
>> transport parameters and channel enable settings take additional
>> time to fully propagate in hardware on ACP7B/7E/7F. This affects
>> clock scaling scenarios — both scale-up and scale-down —
>> regardless of whether the frame shape is fixed or dynamic.
>> Enabling DMA before the new parameters settle causes audio
>> corruption, noise, and intermittent bus clash errors.
> This is even more puzzling.
>
> Are the problems for new streams, or would an existing stream be
> impacted as well? The clock scaling does not change how quickly a given
> stream pushes data on the link, and if a stream is already enabled the
> DMA shouldn't expect any change of data rate if the frame size changes.
> In theory a bank switch with a clock change should not result in any
> audio glitches on existing streams that keep going.
A correctly sequenced bank switch does not affect existing streams.
Dropping the delay in post_bank_switch causes no issue in regular
use cases (no clock scaling) or in clock scaling with dynamic
frame shape, where both the clock and frame shape change together
(for example, first stream at 3.072 MHz + 64x2 frame, second
stream addition triggering a scale to 6.144 MHz + 64x4 frame).

The concern is a specific corner case: clock scaling with a fixed
frame shape, where only the clock frequency changes (for example,
frame fixed at 64x8, clock 3.072 MHz to 6.144 MHz). If the new
stream's DMA starts before the bank switch commits, bus clash
errors are reported, and the bitslot overlap between the new
stream and the existing stream causes the existing stream's audio
data to get corrupted. When the new stream is closed, the
existing stream audio is restored cleanly.

The delay — or polling the Manager's current bank selection
register — prevents this by ensuring DMA starts safely on
the frame boundary.
>> The one-frame period (1,000,000 / frame_rate us) was determined
>> empirically and is sufficient across all tested configurations.
>> The delay is applied unconditionally; in non-scaling scenarios
>> it is at most a few tens of microseconds and has no measurable
>> impact on stream startup latency.
>>
>> We will update the comment to document this.
> A software-defined delay is far from great, if this causes samples to be
> handled in unpredictable manners and pushed in different frames.
>
> You may want to let OEMs/integrators disable clock scaling if they do
> need precise timing on the link?
The delay ensures DMA is enabled on the frame boundary after the bank
switch commits, which is critical in clock scaling scenarios.

Alternatively, this can be replaced by polling the SoundWire Manager's
current bank selection register to confirm the new bank is active
before enabling DMA.

The ACP hardware manages FIFO buffering and ensures correct DMA
operation without data loss or sample misalignment on either TX or RX
paths.

This mechanism is already implemented and validated in production
on ACP63, ACP70, ACP71, and ACP72. We therefore do not see a need
for an OEM option to disable clock scaling.
