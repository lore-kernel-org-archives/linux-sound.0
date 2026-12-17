Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.4
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797521031;
	b=ZfKUwdCjuY8kc7whX/hNhCCJiPWJgIcD9tlg3wujY+MhbOB5bj+E6chgGuJqqNTmGN4m
	 sQzWVCbzyXB5R9lxiLshuXQ6HKu1u2W5yVYRPBy0bt4KYEr6GEn5AW6V1tT+T2zVNX80k
	 lqP+rlbhj59BZE0jfPRr/l4rrWBBTPrpurlWNUi37UN55NT78lz/m2fM8QnWRKff7sxOi
	 OB3WF//8Zq+ojV0OXVT3OjABA0pZGL+ytu91JxBsjWLe2AxhyPl+aHRndEQ+Sw/jWvzDa
	 /VziTaFuibukWwmfvKDsOLwi/FU/EkqOJ8XxeJoHgrzuAg8WYSTdkKKNubSFRMIuSRw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797521031;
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
	bh=YMrrfbKGzRLI5APwdoRqMGtKQaH1UoUSzs/5/yiugo4=;
	b=XBPKZWkHXTzrQ8IMaLUMrxIMPukrjVz4gVMmNMmHV03k8l+wWU33UovlmQ4EQMHSzmV0
	 PbB/eyzTFxw+I51hawtQFtOjP2yG36L7vlysasFim1z24Zzf2eQ9PhvTYekvqtGjE1loH
	 dEEfOQJaB9wBcULgaIHt/n3quM2n4lKWAJCjA2MFodWT8Hs+PPFEsqJnTYud0Ul+9YVI2
	 COjm8gZ5bKNtdbyzvVm50zuavgnhwfZY7eagk0rYWsKGxvbgNeSN+DZ5RVsIERUtsPNjP
	 q5Df9ThqqAusJmj0k7p9sCW4/L+PnxigfZD45WfDqBuyg/Cj25ZN9gWdklt1kWbkhmw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b="Sjq/Zv3a";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.4
Received: from CO1PR03CU002.outbound.protection.outlook.com (mail-westus2azon11010004.outbound.protection.outlook.com [52.101.46.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68B2C606A323
	for <linux-sound@vger.kernel.org>; Thu, 17 Dec 2026 15:23:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68B2C606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Sjq/Zv3a
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=PSV+OVyGwc7P/wbaj4PKkZywrbGK/AchEoQ/dFxzpNP83WYi/VxVsYitRStaax/MRpCuPyrW6RVP/shglvroxaGUhKRIbrDt2g6xjKstXIOPtEMaWa3rqbZNh16RSRcaVRBxkTdNrVjnRH1Mxi9F/bnnjqpajOROGlC3OifWtWVzltbZyoOn0De0cT6YamOrNoxuQWoxGdWGW3eVrvvF2lTq8Qu7X34pZhpzQA4yM+drNNKvA0zaYyxh+N+QkXIBN9lrlBbD/aJ8onG770UjG0tefPPw6Cun1Z/prc+mU7gIQya7xsy5ecwzuvhIQhR0VAHhgmjaE1mRdGm0jT7Jfw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=YMrrfbKGzRLI5APwdoRqMGtKQaH1UoUSzs/5/yiugo4=;
 b=ume9xbpO8Gb9XAoWuL8kO7oScJVhWNyIB0RWHPLymRxdCMXhxI2aRquTIa3EAOYkegcxo907lxqI0WjkoPD1XtGjkSRLABiWw75NHRuNcupBlXaRq1ZIiaK9rxDuR32MKTT787cevSditWx0StJU1MrvXFhfOIvZcmRJcsccrTF2idhJEt6XxeTAlSj+Epms+UGECG0d4zY/Verb24DFLz5djnz/DwSnNAjv0k3QP7y4PTQla15NZos92vlSkDYSvHT9v4lPPfHOVQCGOzYGAKsOjWDDM5fTiPdFto/GtYal3F9o3lHVxe2DpL2VXMaM4Cxr9NgqnjXu4OOd25MmpA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=YMrrfbKGzRLI5APwdoRqMGtKQaH1UoUSzs/5/yiugo4=;
 b=Sjq/Zv3a8SHGItKdJrRVJS1moWS6ciA7V9KSwtiXQYjncbdCrkIqxZ/5FSpLqWECA6HOpGo5bj+THWkSGcborV05T3f8DfhSw/ZcWa7suk3arpbfGGE5/39Uzj8Lw9xiGseLPNmco4WeP84Oy+88rZkf1yIj1VNfdU4MTx1I+LU=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from CY5PR12MB6252.namprd12.prod.outlook.com (2603:10b6:930:20::17)
 by DS7PR12MB6264.namprd12.prod.outlook.com (2603:10b6:8:94::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 17 Dec
 2026 15:23:42 +0000
Received: from CY5PR12MB6252.namprd12.prod.outlook.com
 ([fe80::ab00:d77:6014:64a2]) by CY5PR12MB6252.namprd12.prod.outlook.com
 ([fe80::ab00:d77:6014:64a2%5]) with mapi id 15.21.0709.015; Thu, 17 Dec 2026
 15:23:42 +0000
Message-ID: <8be094b9-6abb-4577-bd38-a27e89318a8e@amd.com>
Date: Thu, 17 Dec 2026 20:52:09 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v10 08/23] soundwire: amd: fix missing wake interrupt for
 ACP6.3 in POWER_OFF suspend
To: sashiko-reviews@lists.linux.dev
Cc: linux-sound@vger.kernel.org, Vinod Koul <vkoul@kernel.org>,
 Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
 Bard Liao <yung-chuan.liao@linux.intel.com>,
 "Dommati, Sunil-kumar" <Sunil-kumar.Dommati@amd.com>,
 Mario Limonciello <Mario.Limonciello@amd.com>,
 "Harsora, Deep" <Deep.Harsora@Dell.com>,
 Syed Saba Kareem <syed.sabakareem@amd.com>,
 "Prasad, Prasad" <venkataprasad.potturu@amd.com>,
 "N, Poojitha" <Poojitha.N@amd.com>
References: <20261217110108.3531886-1-Vijendar.Mukunda@amd.com>
 <20261217110108.3531886-9-Vijendar.Mukunda@amd.com>
 <sashiko-outbox-275116@kernel.org>
Content-Language: en-US
From: "Mukunda,Vijendar" <vijendar.mukunda@amd.com>
In-Reply-To: <sashiko-outbox-275116@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MA5P287CA0261.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:1f1::17) To CY5PR12MB6252.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CY5PR12MB6252:EE_|DS7PR12MB6264:EE_
X-MS-Office365-Filtering-Correlation-Id: d227a965-21e6-4d3c-0de5-08df5c51bbc7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|23010399003|366016|1800799024|5023799004|4143699003|11063799006|261022075727099003|261022105027099003|261021121427099003|261026140227099003|261021123027099003|18002099003|22082099003|261102123227099003|261009223027099003|261028144727099003|56012099006|10067099003;
X-Microsoft-Antispam-Message-Info:
	3uAXQnQmYYvt5mMYGQeGgqaT8TwCaa+xcyMjI4aeJa7eLtvRb6ZrnOopJs8FGgSw5wzJ7/KYImnwbaWjEnJlKHOuYDvgy5waf+VlQbje0ySz/Bg+rJpMSt+2uEEEOkGSWOaaUPJBYg+m1i2n8D3dxvgvJNKbx3bDaZjUhdJ96+kh71Q2BYDVhNvPNW7+ka6+oEGZMzPKuz4H+9CSbS76/gcuoKAhdIDbmWPIXcyZo8/fgjE+P6lCsk1KR00nvcMIodLR6ozmg+5GcmuACALd2Yj60lWP4+mR7ZQDrEzloXb0+fvQSmGEt0lREPGpPlhh+3WfShSeTylFwZmDiEbAIuav6QCyqn0aEXvDNG3PNtVbo5yu3ICmNARjUuCqoYkX5AzFtlYHJYq/a0NRqro62/qJ3r0wkc97hZIL0sCeP8vkFFY8Bw/Z5Umk5lV5bAYOb/0+/I7SeoIIs4Wq5Om8QnXJRoYOa4WEqOHSa3bF/s8d8p8hXU0ivC8lJxn21C75TQgpPZ4S1wZr7KFT5uRGgqRU66ACkkwIhUBAL7zekKq1s8MgYSBzaArwSm8EVOucx0Gf8hzVLVD/fIlehFOWUIdXSu4QZGRdzeWgeJRfsjSRwyMc8K138MrnyaAQffh1RFAQPtp9OHeNX1jCVPZrTAUWGW4s4FiOmb7Gu3FLrBw=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CY5PR12MB6252.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(5023799004)(4143699003)(11063799006)(261022075727099003)(261022105027099003)(261021121427099003)(261026140227099003)(261021123027099003)(18002099003)(22082099003)(261102123227099003)(261009223027099003)(261028144727099003)(56012099006)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?UW9OcVpsZU1EZTI4RnZtU3VzM3Y5S1FXWmgrT3A1V2owcEEybDQzMFh1MTlG?=
 =?utf-8?B?MTF6WTlSYjdmZUkxMUJMR2xLa2pQcC8zK3puWkY1VXRPaFhjSU1hL1FTVFBL?=
 =?utf-8?B?WTJNd0k1Q29PYXBET242Njg2RWhJT0Mydk5sR3VxZkxkUnd2ajdBK1lyNzhx?=
 =?utf-8?B?NG1iRFpGZUEwYmtOY25kdFJzZFdVUkJCRWNGemE2WXhzOXQzRWMvS00wWXRq?=
 =?utf-8?B?anp6bW9nSVErVmVOZUJpMGRUUUgrazFCa251TzRtNGpUQzIwOUpycTFEc1Aw?=
 =?utf-8?B?WkR2MW5UbG5wWmt5dUhFTVJZME1kei9aSlZMc0phSXZObG95aGVwTXY5QzlL?=
 =?utf-8?B?MHZFQ0ErT21zbnJ0T1A5ZUR4a1Q1MmNUN0IvbFMyeG4zYjBsT2ZvYzAzdWtt?=
 =?utf-8?B?b04rUEZHbWYxMGdmejBHZHlwZ3VxS3o0Nm1sM0VRaGdCb0tHRGtPSWlBY2Vw?=
 =?utf-8?B?TWpjZHE0RXYyd0lCOXVzYUdDc29JTDc4cHo5WHZJTUlVekJxcFgvUWtJOWp6?=
 =?utf-8?B?NmlCWFloTVZkQlM1cHJMekZzeFVMQllwRXlhdENaWFR2VHI1Y1MrOVhHYTRz?=
 =?utf-8?B?S005a2FFWTN3aC9ScnljZ1ExMjQ0M25uRVczWDZsc1lTdHRNRS9JUkxUZkVm?=
 =?utf-8?B?QjN6MC91dkx1MXVxVm5YV1N6OTJkQU5uZ3NsM3BpVlZEUS9Pdm1sMmxwM2gz?=
 =?utf-8?B?MDIzZHpKeGNSUmZDQi8xUk9WYktmZEF1VUdaUnJrYnExbDJFUy85UGJTRk5U?=
 =?utf-8?B?bHd1WXEvSk5LOVlqT1ZJKzNMcXNsSlltdytTaWJxYXJoNVpZeHdPK2pMV1l4?=
 =?utf-8?B?dmdjK3VVYzF0T1dITGduWFlzTklpQ0JVZXVUWUtPV2JuejFHMkFYeUJtYW1v?=
 =?utf-8?B?WDBGbFNndE5nZGkwNm9JZnF0MDRETVlpTzBUazl0WjhRaGg2WUJZRFdTNEJC?=
 =?utf-8?B?SVg2dWo2UkRRQnF2WUlhTlBSNnhmam13a29ZSmsycWl2eDRKazFWS1lPY0Nl?=
 =?utf-8?B?alo2YytZL0tJTXQ3YUNVZWo5SG15b3dIQVczZXpFeDJWS09GM2w3bGdjQUNB?=
 =?utf-8?B?STQvSDNWSHN0cFliQk41ZmZpSEtBZi9sMi9odWhEdWpjVmllSGVyZGtvU0Ir?=
 =?utf-8?B?T1RYUWlWbm5wcDZzUTFyY0M5NG41K0FUbWxqZjdKanlqUTBtZmtaalhYTUlo?=
 =?utf-8?B?Q1FyZEhGT3pZeUF6MWFiTW1vRFNmWVh2UGlmK05ESGFwOElNd1FtV2JkUXpF?=
 =?utf-8?B?MXlPNFRiamRUT0tybk0zbTUwdUk5NWtxbW56VE9RN3VqV0I1SkY3TXJMZEt1?=
 =?utf-8?B?blhiQUFBeG0xaXZpU0VweEdYZXFoT01mSWtkRlJMZ2FIcDBkbmVETkpUS1RZ?=
 =?utf-8?B?ZWg2VFJkR09iZUlqVmJXa0xJTjk4QjIvdkpwaUhvOHo3dkt4blRwc1hDWWtY?=
 =?utf-8?B?T1B6MjBvczVjaHU2REhWVWs0UWVGUC9tKyswb2d3OVA1bjRvUERmbHpRUjg2?=
 =?utf-8?B?L1RYTEZrR0VPRzlmOTJrZlVIUFg4c3RDVkdaM1phMExOb0cyamlYTDZvWklQ?=
 =?utf-8?B?ekdNRm9hZ2liZzlscitQL0FYR0dtRzRzM0NleGRzeUdPbklhMExaS0J0dS9B?=
 =?utf-8?B?TlVXWWZpODVKemxzNGtEd2g2ZHNXNkxJSWdzdzJwUUtMTTNtdTdCWHVOMVlj?=
 =?utf-8?B?MjlSMitJMEV1VVJJN1Qvd29WUW5KVm96WndrWTBWTEErMHd6a3AvbGdmVHhn?=
 =?utf-8?B?ZWJjYmV6Wk9xYy9heWcydGZ5QlJQVDN6STRrK2tzN0R0dEZRelhQQzRiZ0Ri?=
 =?utf-8?B?Ukl0WDVzRTlkUzc1T0pWdWU1NzJiRUtLWlRwQkF5SGZBWnc1ZkVmNlFUY2NK?=
 =?utf-8?B?bmZNZEV5aWcxOWEreTBUMVpqaXZpcG5QQWw3djVrVVhRNjdMVDBIVjBnK0FD?=
 =?utf-8?B?K0NTWEpXM25tSDE3N0VzQk9MMW5QN044bnVHK1pFZUcrZ2NYbjZZc1FIRm1Y?=
 =?utf-8?B?cHNoaHJXUGk2d3FoMXlBakpsN3llV1dzeE5jVG52ZjhnaFVEcDRGZXkzOE5w?=
 =?utf-8?B?aTNVNmVLeDVsUjdrRWRXRHVwVW9lazBIZVlFeUJhQkwvOEVLbUFqVE9GM3Y2?=
 =?utf-8?B?UEdrbCt4MFRNRjB6MG5QVXRHZTFtbDJWK0Z2WVJMZ28rWlNUd0dJYnRDN1J3?=
 =?utf-8?B?VnlobGFOQlJaNFdSYzBYOThvbzNoS3doNG5QZjFZbkE4ZlhVMDlkTHFqZ2Nr?=
 =?utf-8?B?NzdZaDNzZUNVU2tQREwzR0hIWVNhNjV6Sy9MSGNUa0lRMmdrbWJXM1VTdUlG?=
 =?utf-8?B?QUQ0U3J2ZlBQQi92Nmd2WTA2NmFYQ0xNb1pHaE5HTHIydSszNVdlUT09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d227a965-21e6-4d3c-0de5-08df5c51bbc7
X-MS-Exchange-CrossTenant-AuthSource: CY5PR12MB6252.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 15:23:42.6177
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: FOVHSCEkYYFVvSYMXu8++NfKibQKA8ChwQ9a1iLjbzbUrb33tzn2PaomXeVPg5lSn2hxyri50yoMdqfhSA81EQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR12MB6264



On 12/17/26 16:47, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] soundwire: amd: amd_sdw_irq_thread() clears status after
>    pm_request_resume()
> --
>
> commit c0e443965eff32023f7e0785e7819e5f8c3e929f
> Author: Vijendar Mukunda <Vijendar.Mukunda@amd.com>
>
> soundwire: amd: fix missing wake interrupt for ACP6.3 in POWER_OFF suspend
>
> This commit re-enables the SoundWire instance interrupt bit in
> ACP_EXTERNAL_INTR_CNTL during POWER_OFF_MODE runtime suspend on ACP6.3
> platforms when wake is enabled, so that wake events are delivered to the
> CPU.
>
>> diff --git a/drivers/soundwire/amd_manager.c b/drivers/soundwire/amd_manager.c
>> index 429079fd0ab53..ff697440058ba 100644
>> --- a/drivers/soundwire/amd_manager.c
>> +++ b/drivers/soundwire/amd_manager.c
>> @@ -1467,6 +1467,13 @@ static int __maybe_unused amd_suspend_runtime(struct device *dev)
>>   			ret = amd_sdw_host_wake_enable(amd_manager, true);
>>   			if (ret)
>>   				return ret;
>> +		} else if ((amd_manager->acp_rev == ACP63_PCI_REV_ID) &&
>> +			   amd_manager->wake_en_mask) {
>> +			mutex_lock(amd_manager->acp_sdw_lock);
>> +			val = sdw_manager_reg_mask_array[amd_manager->instance];
>> +			amd_updatel(amd_manager->acp_mmio,
>> +				    ACP_EXTERNAL_INTR_CNTL(amd_manager->instance), val, val);
>> +			mutex_unlock(amd_manager->acp_sdw_lock);
>>   		}
>>   		/*
>>   		 * For ACP 7.0/7.1/7.2: disable OE only; keeper and schmen remain
> [Severity: Medium]
> Can routing ACP6.3 POWER_OFF_MODE wake interrupts through
> amd_sdw_irq_thread() cause it to wipe out newly latched post-resume
> peripheral status?
Marking as false positive.

amd_suspend_runtime() calls amd_disable_sdw_interrupts() and
cancel_work_sync() before re-enabling wake delivery. The wake
interrupt can only be asserted after the SoundWire manager
completes the full suspend sequence and enters D3 state; by the
time interrupt_enabled is set true, the manager is disabled
(amd_disable_sdw_manager()) and the clock is stopped. With the
manager disabled, no PING frame can be issued; STATUS_0TO7 is
zero and STATUS_8TO11 carries only AMD_SDW_WAKE_STAT_MASK, which
is masked away before the tail writes. The tail clears are writes
to already-zero registers.

The described race assumes the peripheral can latch new STATUS
bits while the manager is still disabled — this is not possible.
amd_enable_sdw_interrupts() — called immediately before
amd_enable_sdw_manager() in amd_resume_runtime() — explicitly
clears both STATUS registers before the bus is re-enabled.
>
> When AMD_SDW_WAKE_STAT_MASK is set, amd_sdw_process_wake_event() calls
> pm_request_resume() before amd_sdw_irq_thread() clears
> ACP_SW_STATE_CHANGE_STATUS_8TO11 and ACP_SW_STATE_CHANGE_STATUS_0TO7.
> Nothing serializes amd_sdw_irq_thread() with amd_resume_runtime():
>
> CPU0                                 CPU1
> amd_sdw_irq_thread()
>    amd_sdw_process_wake_event()
>      pm_request_resume()
>                                       amd_resume_runtime()
>                                         amd_init_sdw_manager()
>                                         amd_enable_sdw_interrupts()
>                                         amd_enable_sdw_manager()
>                                         <peripheral attaches / alerts,
>                                          latches STATE_CHANGE_STATUS>
>    writel(0, ..._STATUS_8TO11)
>    writel(0, ..._STATUS_0TO7)         <-- wipes post-resume status
>
> The trailing writes then clear the new status bits before the next
> amd_sdw_irq_thread() reads them, which can drop peripheral re-enumeration
> or alerts after resume.  Clearing the status registers before calling
> pm_request_resume() would avoid wiping post-resume events.
>

