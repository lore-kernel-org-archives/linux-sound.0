Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.65
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796612319;
	b=z9bTdUyO1FgxA7GxJB7JndmjE6Q+LkBikwzRM1VEufTB/pUDwJ0g5EWGZ9Y9zIM7bdgU
	 Gh5/jzXokrhRB8ejvipQUMEvMx+LTeLypWVxaIWap00donTqtfDj8JVDHvPQhM3htOZ0e
	 mLRG9JxlxGNrhV46hgmUKRl64dJ3V5G78CHRj7nlW4B2wJWQ4CyheC3G3Ozvb/FAMnvDY
	 Ji8Imhtz7/dEndAm6rABq8JzEn4c1uQw6BjVs5aNROyu+N+cG2ZbVqib3Ojm0hgHNHtBz
	 4CXbZzqOc7LyhMCJEvBNGR9u+7qZ8je1lspwvCfSFj8uQm6eX/HXJF+3NyFS0HHSNbA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796612319;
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
	bh=/lwkcFrSe/0cso6Ad3No9mK/DZnco7xNzMWBkISx0mM=;
	b=UZn1iJggfZE8x0u5rCSLUnNDHt1taW27hLIzL82abySgaU+Y+zXba1SUTzPlunznJ5EA
	 qpAusiWUaS88EVtB/HK5r/YJiGptXZ46qLz9gr8itxOvIAPt5NnIFHr4uMIUnzUYkVvFC
	 8B5A6VZDUXH3nxbtrd0UjpvEIzMN7LufcdVahkUTkNRJcV9oUG8nElnySh8BSx/NSNeeF
	 bOB6q3RKQqgqtcqFMeTC4UshmWyCoo0rs5jYh6ylUuzVLMftWVgdwRrxLrDrRfiziw0Dq
	 iyG882VZh4TblpSYGVuEnmoo7OeiRkqxUx5bfjEPhaHwPLtyC48e0d403hkOjMt2Oqg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=qq9GkfBR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.65
Received: from CH4PR04CU002.outbound.protection.outlook.com (mail-northcentralusazon11013065.outbound.protection.outlook.com [40.107.201.65])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86FA4606A334
	for <linux-sound@vger.kernel.org>; Mon,  7 Dec 2026 02:58:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86FA4606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=qq9GkfBR
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mh53ryRlEXPVb3HlDIRuK0eGYENzkeBq4Fceh+nXHCPxeHqMuHQ1SFtdrfyFchDLWHAKS+iA12rWu6EAaFvXBQOgUqkA/qAAlFSo5VDI0Mz7jEjkQliY7x/VRdFh8blN5JN45V6kI4C/nYuEdkkOKYwRc0O/m5VCVpWinUq/4pvk2vJOOFrd84aJpAELSebmORjrOl4BKnAQ0tVsFSEZ9R+dcLP0f0k7toPJ9qno46uueqtwrd0sQci7f7Ozq/8+G1kkZYr+RqKzjh5aBNJJaPQtg1ooT6hcFkKuzVA+vAfupfT1K62YWA3lvFXo0uYe3lTxql2LzDL0HSvahcn+xw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/lwkcFrSe/0cso6Ad3No9mK/DZnco7xNzMWBkISx0mM=;
 b=Q1qB3yKmP90C/83zTCdctdsOtra8NC8rHyDQRu3bAYQ6kAcBLdJ6YfgNLcAde1yQFzAOCwJoAikSpwoAJPRa1uR0hxcGF39CRmL0wBnKSGRCsYKkwe2kLMHFqDMdZXxTjihzkQo25E/+5Cqwvz9MKid5OipzdUolZ5ev3/81QlNF4fho6dU0gYv5jF4KEcUYLp/dNXwA1Ns3SjEWBsUb+mVDksAeN8Gd5VUF5mmeOgoMX+QUnaEZknKmXHq3jzvPNgOPdNb/eMQdoq7ce5FeIEWnilX168lOmwxktaB5j+FzSpCPbjAosuXFIs7gXqXFPfNgmpxCxFCbPg/4LP1DXg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=/lwkcFrSe/0cso6Ad3No9mK/DZnco7xNzMWBkISx0mM=;
 b=qq9GkfBRV2VY0sx0h+uUXijt8Dl2aWKoPMx3HKPrtFNl9LZADr9fvbPNJYFSSg4l98kDMyYjmKX3BNIruXmLLHHgu8BSuEf4HEAhT9yiJJtu78wWTEcT9hBBSLAripmzoOH0BTa/uFfXQwm9VPn161a/qOVd2N7V+8s908DoTJw=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from CY5PR12MB6252.namprd12.prod.outlook.com (2603:10b6:930:20::17)
 by SJ0PR12MB6685.namprd12.prod.outlook.com (2603:10b6:a03:478::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 02:58:34 +0000
Received: from CY5PR12MB6252.namprd12.prod.outlook.com
 ([fe80::ab00:d77:6014:64a2]) by CY5PR12MB6252.namprd12.prod.outlook.com
 ([fe80::ab00:d77:6014:64a2%4]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 02:58:34 +0000
Message-ID: <f4a38fe4-a76a-4752-adb2-c8b9b78e0c88@amd.com>
Date: Mon, 7 Dec 2026 08:27:14 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/3] ASoC: amd: Add ES9356 SoundWire support for ACP70
To: "Binye Qi (weearc)" <qby19981121@gmail.com>,
 Mark Brown <broonie@kernel.org>
Cc: Venkata Prasad Potturu <venkataprasad.potturu@amd.com>,
 Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>,
 Takashi Iwai <tiwai@suse.com>, linux-sound@vger.kernel.org
References: <179658004571.33712.7775028229985749120.mechrevo-wujie-audio-v1-0@gmail.com>
 <179658004571.33712.18134050596124059104.mechrevo-wujie-audio-v1-2@gmail.com>
Content-Language: en-US
From: "Mukunda,Vijendar" <vijendar.mukunda@amd.com>
In-Reply-To: <179658004571.33712.18134050596124059104.mechrevo-wujie-audio-v1-2@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: PN2PR01CA0191.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:c01:e8::18) To CY5PR12MB6252.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CY5PR12MB6252:EE_|SJ0PR12MB6685:EE_
X-MS-Office365-Filtering-Correlation-Id: 53ad3879-4b56-4207-ba3f-08df540dfb88
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|11063799006|5023799004|4143699003|6133799003|10067099003|22082099003|18002099003|261021135927099003|56012099006|261021133027099003|261028144727099003|261021123027099003|261102123227099003|261026135527099003|261026140227099003|261022105027099003|261026121527099003|261022115727099003|261021121427099003|261021130227099003|261022075727099003|261026130827099003|261022113327099003|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	wgxb4WSyKFvyU7h9vTbRbgx4RLG0goUSyzw5A27SgsTPMR4k5ptOfTdKG6eJBDKAuIkZ+BcxKoWDt5Y4EWnnx4Rny71JHA72/ocm1c6mYlElreSGJet45U0UbluMqYDOurTT9ESWGgkzCOY5ftAiFFBjMQc5oWdyh9iMoYDauDC70BcZnINiymIHQ97TGoDv5zu8OqinDhs6bqSOiPSTSnln6aZCsigVBApfGyEkANt5zjkl/TP3TfZhGjQ406fznfc+pvXoFYirhnlQQKLiz5HebvNSfKdrJaVVlzMNA6GMNRNr3Gjkdwrdd9+2kQ0Od2/IP9VCkznr1Kn+KOxnvQczlYSZT1NPVGHYP0yMVzNBKLVzB5frBK8yxBycRQe6xo2Eb8XZX6VRXTk874RHHVLfLG5BY9hjjeWrJiNVBJ2Qgg0REv5eWvN80U4QUikxy+vu6HFrDU3BOWMi3lrfHnmKyK85ueuKwinTtAT5UueXAeqXdgVarQ7RG34G4ykNtk2JMKxOidKymm37ZB/nKa4t0vLQdrLxyNv6X07jrUGfki8m8l7tHK9gmkJf89XzAzOmW/N8pTQ7S88elOqhQGXKYIy/JBkaWXcmeztPUHw+vlEqPc/DM98Wnh+8krF2s67qhG7hCG3yz/F+8/AFVBqGKnx+R3W2NGLsWaZGzUc=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CY5PR12MB6252.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(11063799006)(5023799004)(4143699003)(6133799003)(10067099003)(22082099003)(18002099003)(261021135927099003)(56012099006)(261021133027099003)(261028144727099003)(261021123027099003)(261102123227099003)(261026135527099003)(261026140227099003)(261022105027099003)(261026121527099003)(261022115727099003)(261021121427099003)(261021130227099003)(261022075727099003)(261026130827099003)(261022113327099003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?S2p2Z24vWmp0VUVmdklVd1dDRkNJTVhRV3laSXhqdFRFQWVJNnZ4dHFUV3VI?=
 =?utf-8?B?TENNb2YvanVaaklRTVVCOGtERmI0U3ZQZGZVUGdGMU1vdkJPclVzSjZwcjJv?=
 =?utf-8?B?WWVoUVIzYURXNHdKWVh4SU5pSmJyVWNtVkU4TUVsOFVRQ2IvWnJxcEhybHVC?=
 =?utf-8?B?UDJLU3NSS05hMmdKNmwzYzQ0Mm9PdjBVSE1VN0NTYWgyQlhybjRmeXd1ZUpW?=
 =?utf-8?B?WEc4QzVndFI1bzg4blNXZ2RneWppZ1dtcDQySXRIbGlvTU5pL0xNampCL2xJ?=
 =?utf-8?B?MkJzTFhJQ0sreXpLZm5IRWtBbFBuaEF6dm1MWXdqaURwTDkwcjlEcVRMNS8y?=
 =?utf-8?B?Uyt2M1hFeThyc09CQlF6Q2Zmem5vTlkzdDdLdFAzWG0rcTdlY0ZHbTJZeGJL?=
 =?utf-8?B?NFJUV0hYenNxSnoxR0owMHV1b2wrNmNaWVcya04vUUNSTzV1NDJsL25wSU9W?=
 =?utf-8?B?OWpuRWJ2ZDRYMVk5OW9BQlBVZVM5ZnY4TjFFWkJxWjhVbFIrTGljckFmbDdB?=
 =?utf-8?B?bXFmODFoRnVxSVNWOTNrWExYZW5XMlF0a1Y5YVRIbmY1bzRWaTVXL0tTR0VS?=
 =?utf-8?B?VnNOR1liOUZWUDVHVGllNEptNS8xcDJlRFFZRVFPVlRIcHBodFFFbjhYM1Uy?=
 =?utf-8?B?dHFSc25zQlI3NUNubE5Ob0xOMVVoZUZYOXkzNjZjZkNJVGNYUXRqOTcwVnVE?=
 =?utf-8?B?eGgrSWxhbDJFeTBNZTZSWmtXSWVHT3Y1ZC9CR2RVSnFXOHJLdHlPK2VTUUg0?=
 =?utf-8?B?RU1DN3J2VzVDRFFNM0R1VngyUFA3YVdGQmNrN2o0STIxNm91MElDM2RtNlMx?=
 =?utf-8?B?NnJob3l4cklBaDhKQ29KR1pXWmIxckdFdTY5aGdDTG1qeGdrTld5REtnbTIw?=
 =?utf-8?B?UVh0U3JpY1pqUWRNdmtLU3hGV2FvTzNHWTBsVW1VaC8zSm4wM0VPUTBuSk5L?=
 =?utf-8?B?bHhxK3h6UVA4NDZqTHgzQ29YREZBRk1GS3ZHRGxISDdHWlhJcExSNmhHYkRD?=
 =?utf-8?B?YkJQSGFDeU5NVFd5ZmdraUtVUXNNd0tsWkVSOVZUWEhSY3hFdm10VUlMMkFI?=
 =?utf-8?B?M2hhcXpIRkEvbmtJNm1jWDRYUUw5NWZEcVVPMDVpS1I4V2w0aDU4MWhtemVn?=
 =?utf-8?B?eEFyb0FxZmllUERwbVBMWFFIOTNFYURGR1ZKUEJrV3VLanRBcWx1Q0poS0hp?=
 =?utf-8?B?b0svdkh0UFU2UndzVUdKZHZiVGw0ckZQT2J5TXk2MUM1V1czeDVIbmpwdXBy?=
 =?utf-8?B?NkE5M0pVTTlteGVuVGxSMkhoekE4VXNEYXA5V1BXYnRwaGhVNU54VkYwejZl?=
 =?utf-8?B?bnpQK2tEUGVBUmF6T1NpbUFadFdFaE90TTE1eHFvSzBWSW9QM3ZOS0JtV053?=
 =?utf-8?B?bEZqY1RseVlSV1BMeGxaekJjM2Z4MEx1YWZPQzdLUXZvbkV1RjQvNEp3VDBI?=
 =?utf-8?B?Q0hTaGZvOVN0VTBxZ0VjQ3d3YWdBdWQ5Zk1sRGNlRXIzMWhDNXZvNFBNMnZ2?=
 =?utf-8?B?MkhaZnBWcDRVd011MzJPbG1xV0RlbTFvY3lDb1hIeU9CVUgvY0lKYkNLZUdS?=
 =?utf-8?B?KzBzT1E3VVhtMFRiV2E2enQ0VldoVndZcm5xT1FsbEc5Yi9aSi9YNlUvV2Mv?=
 =?utf-8?B?eTBrN3lJTmpVRS9uSk5LcE5qbHdmUVp6M095b1dvS2JxS1ZUUk82NUdLQ0V1?=
 =?utf-8?B?U004Mm9IdHlVREFnZ3NuNFlZcnhrREtyL1dqcFFabVpHQWZ3ZGc3RzNiMUlS?=
 =?utf-8?B?SklPeko0dVRRczVXT0pyc1FoMEFwdXdENHhja3oyOWwvVUlVTXJQU1d3TTJ1?=
 =?utf-8?B?UXEwWHcrcWsrS0pNUlMvMVJBMzlOMEhZWEZxU1hySUc0c0FocW9FOS9iU09T?=
 =?utf-8?B?R0d3aXdzTmRQSnh6ajZ6UGQrcjFaNDRTWmtaMzBGbG5YcVRZRFp6RHNna1V4?=
 =?utf-8?B?L3QrcVZxVS9CMUxLaVQ3RXdNN3VHK0I0d0JJRVZaa0tZdnN5RzBGaFczcG9X?=
 =?utf-8?B?c1M2YnQxWm10ZzhLMVRoVDVkU0RMWVFESjAySjAvNXA2N0gxZlNOcTFoaWk3?=
 =?utf-8?B?M0pBblo5TlFhWm9POWpKdEIzRThKUCswdkpIVHhEcU10UERCNk4vY0wva0Ey?=
 =?utf-8?B?TVZoTlMyWDdzWGk4WTNtV1ArVGttS01wdGZJTktQTnFzSWpNWnRSenpUbE9Y?=
 =?utf-8?B?WXU4bmJLeFduQ2hmY0hRVk03S3JJYkg5Wm9zVFBmQzFjdWtsalZGRWVjMmZ5?=
 =?utf-8?B?dTNNdjhTR3BwTkZIelZObTRVTm1QU1paemFtTHBHbGpKYXNqZzBxVDZyRFJW?=
 =?utf-8?B?STNUQ1NjbllWVDRaQ2t3c2ZlSFZ3ZndSVFFxeEFRVG5kUjluSGlNUT09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 53ad3879-4b56-4207-ba3f-08df540dfb88
X-MS-Exchange-CrossTenant-AuthSource: CY5PR12MB6252.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 02:58:34.5117
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 8giFYmKyKf8J2hM6o+Wz6OQvHvQx1+mesHuhzHyhJ9R/eCrWplfwTwAgElFYlDoC8L5IiaP4TuuJuPQrN0S5bg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR12MB6685



On 12/6/26 23:30, Binye Qi (weearc) wrote:
> [You don't often get email from qby19981121@gmail.com. Learn why this is important at https://aka.ms/LearnAboutSenderIdentification ]
>
> The MECHREVO WUJIE U4GPLNAV board uses a single ES9356
> SoundWire codec on link 0 of the ACP 7.1 controller.
>
> The existing ACP70 machine table does not describe this
> configuration.
>
> Add a machine configuration matching the ES9356 device,
> with endpoints for jack playback, DMIC capture, jack
> capture and speaker playback.
>
> The device address and endpoint layout follow the existing
> ES9356 configuration in the ACP63 machine table.
>
> I investigated the detected audio devices and SoundWire
> topology during debugging, and participated in evaluating
> the missing machine configuration. I built and tested the
> resulting configuration on the affected laptop, including
> speaker playback and internal microphone recording.
>
> ChatGPT (GPT-6.2) was used to assist with source comparison
> and analysis, and to generate the machine configuration
> change and commit message based on the existing ACP63
> implementation and the collected hardware information.
>
> Signed-off-by: Binye Qi (weearc) <qby19981121@gmail.com>
Reviewed-by: Vijendar Mukunda <Vijendar.Mukunda@amd.com>
> ---
>   sound/soc/amd/acp/amd-acp70-acpi-match.c | 30 ++++++++++++++++++++++++
>   1 file changed, 30 insertions(+)
>
> diff --git a/sound/soc/amd/acp/amd-acp70-acpi-match.c b/sound/soc/amd/acp/amd-acp70-acpi-match.c
> index b1278dad8..951d582d8 100644
> --- a/sound/soc/amd/acp/amd-acp70-acpi-match.c
> +++ b/sound/soc/amd/acp/amd-acp70-acpi-match.c
> @@ -903,7 +903,37 @@ static const struct snd_soc_acpi_link_adr acp70_tas2783a_l0_rt712_vb_l1[] = {
>          {}
>   };
>
> +static const struct snd_soc_acpi_endpoint es9356_endpoints[] = {
> +       { .num = 0 }, /* Jack playback */
> +       { .num = 1 }, /* DMIC capture */
> +       { .num = 2 }, /* Jack capture */
> +       { .num = 3 }, /* Speaker playback */
> +};
> +
> +static const struct snd_soc_acpi_adr_device es9356_0_adr[] = {
> +       {
> +               .adr = 0x00003004b3935601ull,
> +               .num_endpoints = ARRAY_SIZE(es9356_endpoints),
> +               .endpoints = es9356_endpoints,
> +               .name_prefix = "es9356",
> +       },
> +};
> +
> +static const struct snd_soc_acpi_link_adr acp70_es9356_only[] = {
> +       {
> +               .mask = BIT(0),
> +               .num_adr = ARRAY_SIZE(es9356_0_adr),
> +               .adr_d = es9356_0_adr,
> +       },
> +       {}
> +};
> +
>   struct snd_soc_acpi_mach snd_soc_acpi_amd_acp70_sdw_machines[] = {
> +       {
> +               .link_mask = BIT(0),
> +               .links = acp70_es9356_only,
> +               .drv_name = "amd_sdw",
> +       },
>          {
>                  .link_mask = BIT(0) | BIT(1),
>                  .links = acp70_tas2783a_l0_rt712_vb_l1,
> --
> 2.56.1

