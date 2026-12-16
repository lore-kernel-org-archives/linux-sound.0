Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.135.77
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797420403;
	b=urs77SIo8cDsN1RL9qFHM58v5WmLpZO1AqKP+0iqZec0USwBdGkJF4r8mXpDEbuw0nts
	 fgKeJURbOYwCIgIvRfwkOeqmVOkaFthk9PtMFqDq+jsJxXwEWfirVTR50QRxtxAlyjGOX
	 Bx8VZw0JVsAWqDXIDrMCclkMU4D6zWWJeX7QkI3kxOHwMiCg+4mcCkvI14i4yG3ukHT0n
	 Ywuj/5atmkyKJBlSKXCZKygdcbaymWEc7uMicn71Mqw4nuSYkS6yDqwzjB2VftAbZnj7w
	 XYsi3Y6Gc1NTgjUf+JVXh5L3QqUzeRfPA52dfkscfD7Picwiep4PI6UOkzlCjsJlmHg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797420403;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:
	 MIME-Version:X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-OriginatorOrg:X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=xwgbhkOWSeuCoW+uJHL7XrteCGQ1cbxB0SXSzd3Ucag=;
	b=FkTcHNdU0ruxY6/QfaMuu/dEaOPlF+R0nkisq8ZyFWflJozJFO1qQNyr6mrYgg+r2qFs
	 EdHd5wl76mrF8q0wh3Je3BZxycpuIA9eb0QEF+femLWHac8cwSWfZGYN303q3bygKZxiB
	 CA7P+O3iKVCl+y8yEWF/NY0ANb1Ormly32F7bqfviNyFbum0wV6nL0jBexCZw8Yv7lsC1
	 h+IdcgKMH98xCr4TbtEapfOS/nuHMhTnbZKVzYlmPTyoIjhtldvEXC4TweyOdocg12lkG
	 aTAcJhnGH2HLZ7HlwtbzTOMc1RWbUYq0uiZfvGhFpLnuyFSYXv8ubHTXh+bpVkvq7cg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=BsSj1dZm;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=z0STNX5K;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.135.77
Received: from mx0a-00128a01.pphosted.com (mx0a-00128a01.pphosted.com [148.163.135.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 998B5606A32C;
	Wed, 16 Dec 2026 11:26:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 998B5606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=BsSj1dZm;
	dkim=pass (2048-bit key) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=z0STNX5K
Received: from pps.filterd (m0167089.ppops.net [127.0.0.1])
	by mx0a-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG8BXQr817157;
	Wed, 16 Dec 2026 06:26:06 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=xwgbhkOWSeuCoW+uJHL7XrteCGQ1cbxB0SXSzd3Ucag=; b=BsSj1dZ
	mKrQBM+eOgXA50yxFFM33RG/i+gc2b9OgIhSxgD123CCC7xbxZ77YjVcuGynshS6
	HkE6HhJ/rYLCV5ESzBOlpcWS62rvfBBAh7iSB3SKyuXiF43UQNzwKaMqxwPZQctD
	+ev8q8EtsgqGBX0tBmrgjYKHZS9vCtLDj/sHG9ULMqxwoIRVcVYHwzC07UMRB6+r
	DLf7pM2+aEnBX4VX0QBe955x7CSdKViphehm0kbjkOh7Yz8hboH8uZlBP3lglGTi
	NbFUkjaiIt5CEZuMxouotakaLxJXCKN4hShVDrH/y9ed7RD3XEYJCpOKn7JgLI+h
	gVU1lU6pjEphBCg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=xwgbh
	kOWSeuCoW+uJHL7XrteCGQ1cbxB0SXSzd3Ucag=; b=z0STNX5KcSzSmQhuBUF2O
	c8nYXA2Vt5hzQzQgN0PSrxouY3dN2hjEJ5x2Uk8td33MfMvu3B8y9/BXD6hBiLQD
	f1yuPxeopa8+Rk1rQYC8a5evCc1Y4unI+ZNGr0hEyw5HBN2O+BOUcdr6oXcP+DJc
	wo1vFBpmgljGUcl9MIDKSIU1uhOA7IfciLlGQ1H9IrOoYKVNkRSitkMD0PN37Bui
	Vkn0GsP9cGNSkCg+zIiih7n6WYLfbOZHE918jD6cVmqW/qA8mX/3Sbc2qL59ozP4
	iIRY3LdYWK7w28ErDDOUV9Q5Zd5L9FjpGi90BA72P5aYTOfDMF/zyxiw+h1MVyoq
	Q==
Received: from cy3pr05cu001.outbound.protection.outlook.com (mail-westcentralusazon11013051.outbound.protection.outlook.com [40.93.201.51])
	by mx0a-00128a01.pphosted.com (PPS) with ESMTPS id 4jkav5vcwf-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 06:26:06 -0500 (EST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=OLN9IjCu4N5G6inT7E8DELISWAAh9/GXwyd52S99xdraNshWAF/038GJc1ddlNIfpVpXSlosZ37OFTgDlrKzZi3zmlgkshoPNgvN5dQTqrhVQau7R3U5xYKGzaNq8es9NrpoBDMh5LlXc1Fl+om3gQAVG7xh7cb9faM/vIzcbgtkQSGav0dhdVYGbtdOjPXLzuCwEsaSeTpCd5bv6vwhq0fog8w2IxwK3xAgieW55oBa+Hy137UwBUUt+s3XOO+2p8ymG3c9Npp+rZtL403EfHPQJo8XhmTglELEB3zVgT0aafHRByxrB//BwxbT7fIfVHgQ4mlUglf9kZud7uuZlw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=xwgbhkOWSeuCoW+uJHL7XrteCGQ1cbxB0SXSzd3Ucag=;
 b=mgUlSA2WNPui9CvWuk4vpPc6gb0Lv8HV7tRYqvf49GHxzdIPHnir3sxyyrLJcgO0zZsKIDA9cZQ3/MgTCMPbwUQdBmdnhL1h0hH6EsKcYMHXc/qW+idPRvITeylZ5bgDSA5n6Zhvi3TmTjIcRfV4Dswtci6Ge/KekkS6LWvTxl7EtypuqzLtXGwRPhJ1oEUfa7HUSAA/2i28u3jx+oDKg5gelE+QRstQ/s9V5qVIieV99eqKoAdox8JVcfFIPxyPJy2cOvOj1e/gmyyMQsuZZrbCW0O6z3lgzCL9mM+QMHU7YSPehwJs/QSTrupUOzQ5PNSeaoxjrZJ0Mq7F7bDIZg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=analog.com; dmarc=pass action=none header.from=analog.com;
 dkim=pass header.d=analog.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=analog.com;
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com (2603:10b6:a03:28a::17)
 by PH0PR03MB5800.namprd03.prod.outlook.com (2603:10b6:510:31::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Wed, 16 Dec
 2026 11:26:04 +0000
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a]) by SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a%5]) with mapi id 15.21.0731.005; Wed, 16 Dec 2026
 11:26:04 +0000
Date: Wed, 16 Dec 2026 11:25:59 +0000
From: =?UTF-8?B?TnVubyBTw6E=?= <nuno.sa@analog.com>
To: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
Cc: Lars-Peter Clausen <lars@metafoo.de>, Liam Girdwood <lgirdwood@gmail.com>,
        Mark Brown <broonie@kernel.org>, Jaroslav Kysela <perex@perex.cz>,
        Takashi Iwai <tiwai@suse.com>,
        Matthias Brugger <matthias.bgg@gmail.com>,
        AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
        Peter Ujfalusi <peter.ujfalusi@linux.intel.com>,
        Linus Walleij <linusw@kernel.org>, linux-sound@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-mediatek@lists.infradead.org
Subject: Re: [PATCH 1/4] ASoC: adau7002: Allocate private data in platform probe
Message-ID: <20261216112559.a295085bacee2727@analog.com>
In-Reply-To: <20261201-s2p-asoc-bind-v1-1-2f9fb8031225@mbzuai.ac.ae>
References: <20261201-s2p-asoc-bind-v1-0-2f9fb8031225@mbzuai.ac.ae>
 <20261201-s2p-asoc-bind-v1-1-2f9fb8031225@mbzuai.ac.ae>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MR1P264CA0188.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:501:58::19) To SJ0PR03MB5469.namprd03.prod.outlook.com
 (2603:10b6:a03:28a::17)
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
X-MS-TrafficTypeDiagnostic: SJ0PR03MB5469:EE_|PH0PR03MB5800:EE_
X-MS-Office365-Filtering-Correlation-Id: e5db8b4e-ad58-4c43-a30d-08df5b675eb4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|7416014|376014|366016|4143699003|11063799006|56012099006|22082099003|18002099003|261026140227099003|261028144727099003|261021123027099003|261022105027099003|261021121427099003|261102123227099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	NfoKDJc69DRrWQ9YuRduFlUwah2dOUjw9k4QYS/ZjGBPoSpYVZZnyfW/vl4GZ/CDSvRxLgPtinHAdjqcVzdgCOnQREMiU2vJ5+UCQHXSNaZdXljFP8ZvwDcKr01s/byBX9QlKx3EFOhf2265sAohQiOj0BTNJ40Zz//IgmI+kkXQrhtJmNnRYQi1hC1VmSI/BUNfPr77DWvm5OD6HQDEJ7Xq9OorngtJycARpBPfnBrwAiNWGviE77htxk5/kpftvI3c+IniLyYmczTAlGWDD/92ZbxlHCfiiFu3AF8yuSfanggWfcs1+nWzNc+iaXYnlASqb1www3aPFJt4drwGxgFGjuKNfwVZlqVqgUoylzFu3VXaOLkpD4yoxqCUKRFko3QxPkQZXAKEH/IIYbf13hodmqVGN5GcOQ3L4J75YtEeK+e3PZzkxVFQqZG78PJxaN6x/j8pGS3aRhejY4gKl4HEGZWf0mtyx537TgIFa3pq6SwNy+93eYAOq+/NrWmYmhDfGuM1gmd2Ko7SVX5aCmwz5lbkMZs5yOSeJoGszdR/DBU84UKa7fly9bkAF3jN4ddsk1B7IE88PZesfIBltlP5VwaA5qyLJ9FZcg8wx/XFWhP8UX8GGyxo2JTeKNZ0GFPlGIN2B/HFZubzjmtFWndH++1/PkcFb8+00MS469o=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR03MB5469.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(7416014)(376014)(366016)(4143699003)(11063799006)(56012099006)(22082099003)(18002099003)(261026140227099003)(261028144727099003)(261021123027099003)(261022105027099003)(261021121427099003)(261102123227099003)(261009223027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?Y250WmdnTmwyVk1kNjJUTWpZTzZSZUU0eEM1OHJialBuQkd2SFhuZWJtcE55?=
 =?utf-8?B?eU9OZDc5WGxLL3o0U2Z4L3p1anBKSThBSlVhczlrR1dsVmNrbFRiUG5KYXQ1?=
 =?utf-8?B?N2pxUFI0VGs1cHBCUTJqZDhDZlcyLy82MVVMZlo0RTZwNVdhR2xHSHEybmsx?=
 =?utf-8?B?MEVNUVQ4dzRRelFNaDYrWWV3bUN4VW1WZDJNN0QrdzUxRHNXaG9oWkJGUjhN?=
 =?utf-8?B?QXAyL1hDRnBGQVdCNGxaRGh6dDFoSVFhZkE2UUdjSzNSUWEwcDg4ZnFBSFEr?=
 =?utf-8?B?bUZzd3M0WjJRZHd3alNpY29lVllvdVNzOWxVVllBakhORzlCZ1VlSnErcUJS?=
 =?utf-8?B?cno1WWJVMTM2M2VlSCtKNHUrbTM5c2hDYlA2RVgram9zdjErT2lrTGo5YXRL?=
 =?utf-8?B?NWtqQ3RKM2o4S3NFL2JrQ2haOWlZWFlZVkNuQ1NLOGpadzhGNXlrdnFsY3Rx?=
 =?utf-8?B?dEQ3TWUrSEZ1STlSUjFWR2NoUkZBN2RWeS9VRitxOGpaOVZVRldNWTRUR1hm?=
 =?utf-8?B?VG9aWkZOcTRJUi9VMU83Q3RsamxkMjIrRkk1MFVoQ2hDSVhmRVpuMEtna3Iz?=
 =?utf-8?B?eHhza2lsT01UelZpUlpvUGR6TlJKb1lCTTFWM2cxS3FGa29ZaVFjNDVHS1NF?=
 =?utf-8?B?bnFuRTBqOFFJTTNOOEk1NExiNHlldDhWOWRqbTBPallyQVRTV2o3VWxJM3Fn?=
 =?utf-8?B?WEgrQ3F0VjZ4VHcxWXZqOElLb2UxUDJ5dXIzam12V0VqaVJnQzBXUzdkOE5x?=
 =?utf-8?B?MWRlWkVMODBBSWVTdnppTWxLUUJHZWZaeWpGZUtDK2RYc29xWkUxQ2tTMTFt?=
 =?utf-8?B?bE4zQXdqQlVWNmlJSlg2WVkyY2FMbkdwaFdid3BOMFVzSlZhVVBLSnVCdGU1?=
 =?utf-8?B?NU9lMktBV2xRTEdHTHdFZWJyeUFRR3dVeEhlMzdsT2pKWFlwanJHZGJIbGUx?=
 =?utf-8?B?UDY5WUh0bVRSb0pIVVNBU1h1QTcwVFo0aWlBbWF2TlVNeWl4MGZ3QzJRNmVy?=
 =?utf-8?B?TlRuZU4rNUJNdjdHS3RFeWFtd1gzZEtPRC9hQzFJa2pqOGQ0NGx5cmtkRWs5?=
 =?utf-8?B?RlVoTzhBV2JNOTBCU3RNZkV2Qm91N1pzSjVpN1AxcWpUOTBxclNCZE16d0ZC?=
 =?utf-8?B?N3NPelFXSG5ZcmN1ZldRdDFGSTRvQmpBbGs1NXp1SlN3bDVDRjR1UDVNaWRl?=
 =?utf-8?B?NFFYMmtMSUdSU2lYeVNBend6WFgxczdiWUhwNmdCNFhGQXJ2MWFzbm5aaG9S?=
 =?utf-8?B?enlMNFJoVVNYQ0FUMVFrVW5UVjUyeW5sbGlaZHhJTmRmNjJZYlB0MG5kN2Nj?=
 =?utf-8?B?cjZxVzBKY0ExYzBwanFYZkd4R2VVMTVIWG1pa0lCaUlkNE0wUlhZWjRuVWIv?=
 =?utf-8?B?TUZoN3VYeGg4Vlp5ejJNNVJydUNnOS9RVVBneDhYWXpOUzlqamZhNFB2cjFs?=
 =?utf-8?B?bHppbTJxNTZRWThJUnNHTXBnS1F6aWl4WHJVWW1vQUM4RGJiRjJNcG1YN01l?=
 =?utf-8?B?N0E4WUMwVnprLy9yT0hiNXgvblZvaC8xSTdFUVR4Vi92OWhDNGduZ1BHMUlW?=
 =?utf-8?B?azlYbGRYWmxuTW56b0JtYnlSTFlTSDU5Umw4aHdINUVlaiszeFFNNDlBZitk?=
 =?utf-8?B?TXpqN1pEMnZwa0VHU0F0dGVRMU8yYzVHdXl0dkZqa3BsbTRKZ1YxRzZ3NFYw?=
 =?utf-8?B?cC9lUDZ6clZhcXFUUmhJZ2FVUEgxWXlkcUp5TlBpalZSclhkMVZRM3E2aERC?=
 =?utf-8?B?d1VjSnVnUTVOMEh5enB4ZUVzT0ZpOThiblFNS1cyaVlLb3JLNjNlY1BPMmpK?=
 =?utf-8?B?OUlvVGI5WEVGUFlQZFcrekRyZ2xXait5SEdvNzBFUlZhNUptZWhMelJBU1Yy?=
 =?utf-8?B?U0llZE9VTUhSeDdsYWJkbTZJMExNMVlMR2p1SktIZE5aZWhlRlY5eSs4V1NE?=
 =?utf-8?B?ckpkVzlIcWJrR0dxaGtab0xwMVNORHliMkdJa1dwZmJPcnZ5RCtFVXljejRu?=
 =?utf-8?B?MUQ0emRUajNYYjVpWjNrRHovTkU4NXRja3REQnlDd0VCUnNJVEZNay8xNnRx?=
 =?utf-8?B?U3BDRkdqYVZKOFJnTWpqZm9wWnNmUkVHNVY2Mmx6ajlGUi9PemV2OTRtK0NV?=
 =?utf-8?B?Z1Z6VUt0ZkM0V2ZJbFRjME00SlFlbUpuelRFRTZselFCRVRPbEFyOWlrMnB5?=
 =?utf-8?B?ZWZvTTZPWHRzQ0YxbVVhTWJFaEpqalVKTmI2VGI1QVJtQzBZd2VXQzJhenJx?=
 =?utf-8?B?RjR0dDY1eHpsaXJHenVZUjVvd3VlWC9Sek0wTi9XdWUveloyekJJOHJ4Z0Qz?=
 =?utf-8?B?cGJHZUlQWkh0UW1BZThzRUVSTnlKamhTc0JJbWIxc3YySFZzV1oxdz09?=
X-Exchange-RoutingPolicyChecked:
	Ecx30xLq29XkvDme+bybuu9nAKoJEHXOTwVPbL8wFp8uYRJjbP25UQQbs1z7aHVxuKwUUmgCHr5+7ONm0t6ky4zGRPx7G1l7s0RVH0bylkELER3b53w9pRFcmXoXer4mvaXKxKdx7Nx1Ne2cXB+edjXeEfT19/TgosntXD15NnkNflyfbvHWYT9vTuDwdLnFXCwZPlqfwgucciXKjdzGmhaUfluXSAq6mZMG8xCvBlUqByGNwHlQw4JxW9fbmxtALIM5ZBY0WRn4PuK4Ar4vrny4A42lBtkuUnnBLpnlA8VcywAMFg8TFAN+KdGHso3PS9Mx7tIY9JqT3FKzSn4o8A==
X-OriginatorOrg: analog.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e5db8b4e-ad58-4c43-a30d-08df5b675eb4
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR03MB5469.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 11:26:04.3530
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: eaa689b4-8f87-40e0-9c6f-7228de4d754a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 5RfhCv5GK6kbnx0EvX2JwxHAzSsX8t1shvWU3Cx+qic5l3CbwPduEQ/nXNM3+RF07i2T+ixIOkS3wZZPFFo2dg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR03MB5800
X-Authority-Analysis: v=2.4 cv=T9oZ3PKQ c=1 sm=1 tr=0 ts=6b22754e cx=c_pps
 a=xsj2MuQvL1s4LVRwU0hgyg==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=0sLvza09kfJOxVLZPwjg:22 a=Z0pTeXoby7EwIRygza74:22
 a=gAnH3GRIAAAA:8 a=npT0jF0YmcEFrmGhBocA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: qt9CyYh1hlNZPOk8aETswau7tmQHD9cM
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0NSBTYWx0ZWRfXwSGBu4AUSmtg
 0ZMwF5SvAz78hk5f2iGi6zKi3QjWA+fP69Ij+UAs1YmU9sTjV/RWLbwIor1SDa6npc7FUgTCa4/
 MnhwjCyLIK6EBIjpsVHEK1SdxWqF/wGlRfDjWz2/0UY1klMMVVEZ2XdFgi3AMXv5CHbNe5kZlNg
 X73uaE4q2ZlexFPjFn5juqIEzOl4Up0qK029rOIjGJGbSShBqwzP2cxeLTXLcdvpQpY0/byvJav
 BqxcUZrtgc/dKxNrv+GWTlTTpQVQmZ48RbvJmRmjJqXKWnlcmYU/fm6/9QbLqwaX2ZhcySkHrP9
 WcBVYFBTFYbYmMJ9LvdWtLsijY916gJb7w+kkbRBM5alsI8Prd1X/1dn4FNVqxPz1ZiWQktzoqC
 vpoJoY6FzUKEooWG6VlYIMETcChtc1d6xbOZQ8GxoeDwNnqD7iQYn2VBTbSZzD9hYOgwTXDxbsq
 PrSEjQjSJe5CqEWUbow==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0NSBTYWx0ZWRfX5nspW9fvpuvh
 JdMBrDBOCvYfxLyP/JIzYLNtY5qP/py1zfoA6gZgYTJI0oPDKcNZaWe1PF+w7E+g2uL1CcYxOrN
 wowU+WxBiuAeIY9AGFeQiz1aoF69eLfZxa9GR9UwQDr8JZJ8yQO3
X-Proofpoint-GUID: qt9CyYh1hlNZPOk8aETswau7tmQHD9cM
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 priorityscore=1501 suspectscore=0 adultscore=0 clxscore=1011
 spamscore=0 malwarescore=0 phishscore=0 lowpriorityscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160045

On Tue, 01 Dec 2026 23:11:57 +0400, Arina Kharlamova wrote:
> adau7002_component_probe() allocates the driver private data with
> devm_kzalloc_obj() on the platform device. The component probe runs
> every time a sound card binds the component, but the allocation is
> released only when the platform device is unbound, so every card bind
> leaves one more allocation behind.
>
> Allocate the private data and read the "wakeup-delay-ms" property in
> adau7002_probe() instead and drop the component probe callback. The
> component is registered on the same device, so
> snd_soc_component_get_drvdata() in adau7002_aif_event() still finds it.
>
> Fixes: 7b57085a33ce ("ASoC: ADAU7002: Add optional delay before start of capture")
> Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
> ---

Makes sense,

Reviewed-by: Nuno Sá <nuno.sa@analog.com>

>  sound/soc/codecs/adau7002.c | 28 +++++++++++-----------------
>  1 file changed, 11 insertions(+), 17 deletions(-)
>
> diff --git a/sound/soc/codecs/adau7002.c b/sound/soc/codecs/adau7002.c
> index 97f54bca1539..3bf48a80153f 100644
> --- a/sound/soc/codecs/adau7002.c
> +++ b/sound/soc/codecs/adau7002.c
> @@ -37,22 +37,6 @@ static int adau7002_aif_event(struct snd_soc_dapm_widget *w,
>  	return 0;
>  }
>  
> -static int adau7002_component_probe(struct snd_soc_component *component)
> -{
> -	struct adau7002_priv *adau7002;
> -
> -	adau7002 = devm_kzalloc_obj(component->dev, *adau7002);
> -	if (!adau7002)
> -		return -ENOMEM;
> -
> -	device_property_read_u32(component->dev, "wakeup-delay-ms",
> -				 &adau7002->wakeup_delay);
> -
> -	snd_soc_component_set_drvdata(component, adau7002);
> -
> -	return 0;
> -}
> -
>  static const struct snd_soc_dapm_widget adau7002_widgets[] = {
>  	SND_SOC_DAPM_AIF_OUT_E("ADAU AIF", "Capture", 0,
>  			       SND_SOC_NOPM, 0, 0, adau7002_aif_event,
> @@ -82,7 +66,6 @@ static struct snd_soc_dai_driver adau7002_dai = {
>  };
>  
>  static const struct snd_soc_component_driver adau7002_component_driver = {
> -	.probe			= adau7002_component_probe,
>  	.dapm_widgets		= adau7002_widgets,
>  	.num_dapm_widgets	= ARRAY_SIZE(adau7002_widgets),
>  	.dapm_routes		= adau7002_routes,
> @@ -94,6 +77,17 @@ static const struct snd_soc_component_driver adau7002_component_driver = {
>  
>  static int adau7002_probe(struct platform_device *pdev)
>  {
> +	struct adau7002_priv *adau7002;
> +
> +	adau7002 = devm_kzalloc_obj(&pdev->dev, *adau7002);
> +	if (!adau7002)
> +		return -ENOMEM;
> +
> +	device_property_read_u32(&pdev->dev, "wakeup-delay-ms",
> +				 &adau7002->wakeup_delay);
> +
> +	platform_set_drvdata(pdev, adau7002);
> +
>  	return devm_snd_soc_register_component(&pdev->dev,
>  			&adau7002_component_driver,
>  			&adau7002_dai, 1);
>
> -- 
> Git-157)

